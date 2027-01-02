import TupleAverage
import Mathlib.Data.Nat.Choose.Basic
open scoped BigOperators
namespace CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A] {j : ℕ}
omit [Fintype A] in
theorem sum_admissible (E : Finset A) (F : Tuple A j→ℂ) (hF : ZeroOutside F)
    (t : Tuple A j) (ht : Function.Injective t) (i : Fin j) :
    (∑ x∈E,F (replace t i x))=∑ x∈admissibleIn E t i,F (replace t i x) := by
  symm
  apply Finset.sum_subset Finset.sdiff_subset
  intro x hx hbad
  apply hF
  rw [replace_injective_iff t ht i]
  intro hu
  exact hbad (Finset.mem_sdiff.mpr ⟨hx,hu⟩)
theorem projection_deletion_identity (E : Finset A) (f : Tuple A j→ℂ)
    (hf : ZeroOutside f) (hdel : DeleteZero f)
    (t : Tuple A j) (ht : Function.Injective t) (i : Fin j) (hi : t i∈E) :
    ((admissibleIn E t i).card:ℂ)*projection E f t=
      -(∑ x∈admissibleIn Eᶜ t i,projection E f (replace t i x)) := by
  let F := projection E f
  have hh := projection_deleteZero E hdel t i
  have hsum : (∑ x∈E,F (replace t i x))+(∑ x∈Eᶜ,F (replace t i x))=0 := by
    rw [Finset.sum_add_sum_compl]
    exact hh
  rw [sum_admissible E F (projection_zeroOutside E hf) t ht i,
      sum_admissible Eᶜ F (projection_zeroOutside E hf) t ht i] at hsum
  have he : (∑ x∈admissibleIn E t i,F (replace t i x))=((admissibleIn E t i).card:ℂ)*F t := by
    calc
      _ = ∑ _x∈admissibleIn E t i,F t := by
        apply Finset.sum_congr rfl
        intro x hx
        exact projection_replace_equal_inside E f t ht i hi x (Finset.mem_sdiff.mp hx).1 (Finset.mem_sdiff.mp hx).2
      _ = _ := by simp [nsmul_eq_mul]
  rw [he] at hsum
  exact eq_neg_of_add_eq_zero_left hsum
theorem choose_rising_step (a d : ℕ) :
    (a+d+1).choose (d+1)*(d+1)=(a+d).choose d*(a+d+1) := by
  have h := Nat.choose_mul_succ_eq (a+d) a
  have h1 : (a+d+1)-a=d+1 := by omega
  rw [h1] at h
  rw [Nat.choose_symm_add (a:=a) (b:=d)] at h
  have hs : (a+d+1).choose a=(a+d+1).choose (d+1) := by
    rw [show a+d+1=a+(d+1) by omega,Nat.choose_symm_add]
  rw [hs] at h
  exact h.symm
noncomputable def ratio (a m d : ℕ) : ℝ := ((a+d).choose d:ℝ)/(m.choose d:ℝ)
theorem ratio_succ (a m d : ℕ) (hd : d<m) :
    ratio a m (d+1)=((a+d+1:ℕ):ℝ)/((m-d:ℕ):ℝ)*ratio a m d := by
  unfold ratio
  have hn0 : (0:ℝ)<(m.choose d:ℝ) := by exact_mod_cast Nat.choose_pos hd.le
  have hn1 : (0:ℝ)<(m.choose (d+1):ℝ) := by exact_mod_cast Nat.choose_pos (by omega : d+1≤m)
  have hm : (0:ℝ)<((m-d:ℕ):ℝ) := by exact_mod_cast Nat.sub_pos_of_lt hd
  have hd1 : (0:ℝ)<((d+1:ℕ):ℝ) := by positivity
  have hn : ((a+d+1).choose (d+1):ℝ)*((d+1:ℕ):ℝ)=((a+d).choose d:ℝ)*((a+d+1:ℕ):ℝ) := by
    exact_mod_cast choose_rising_step a d
  have hh : (m.choose (d+1):ℝ)*((d+1:ℕ):ℝ)=(m.choose d:ℝ)*((m-d:ℕ):ℝ) := by
    exact_mod_cast Nat.choose_succ_right_eq m d
  rw [←Nat.add_assoc a d 1]
  rw [(eq_div_iff hd1.ne').2 hn,(eq_div_iff hd1.ne').2 hh]
  field_simp
end CaputoTuple

#print axioms CaputoTuple.sum_admissible
#print axioms CaputoTuple.projection_deletion_identity
#print axioms CaputoTuple.choose_rising_step
#print axioms CaputoTuple.ratio
#print axioms CaputoTuple.ratio_succ
