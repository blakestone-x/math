import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

open scoped BigOperators
namespace CayleyHyperplane

abbrev V (d : ℕ) := Fin d → ZMod 2

def dot {d : ℕ} (u x : V d) : ZMod 2 := ∑ i, u i * x i

theorem dot_sub_left {d : ℕ} (a b x : V d) :
    dot (a-b) x = dot a x - dot b x := by
  simp only [dot, Pi.sub_apply, sub_mul, Finset.sum_sub_distrib]

theorem dot_add_right {d : ℕ} (a x y : V d) :
    dot a (x+y) = dot a x + dot a y := by
  simp only [dot, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem dot_sub_right {d : ℕ} (a x y : V d) :
    dot a (x-y) = dot a x - dot a y := by
  simp only [dot, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]

theorem dot_zero_right {d : ℕ} (u : V d) : dot u 0 = 0 := by
  simp [dot]

theorem all_bits (z : ZMod 2) : z = 0 ∨ z = 1 := by
  have h : ∀ z : Fin 2, z = 0 ∨ z = 1 := by decide
  exact h z

theorem annihilator_of_fewer (m : ℕ) (g : Fin m → V (m+1)) :
    ∃ u : V (m+1), u ≠ 0 ∧ ∀ j, dot u (g j) = 0 := by
  let T : V (m+1) → V m := fun u j => dot u (g j)
  have hcard : Fintype.card (V m) < Fintype.card (V (m+1)) := by
    simp only [V,Fintype.card_fun,ZMod.card,Fintype.card_fin,pow_succ]
    have h : 0 < 2^m := by positivity
    omega
  have hn : ¬ Function.Injective T := fun h => not_le_of_gt hcard
    (Fintype.card_le_of_injective T h)
  obtain ⟨a,b,heq,hne⟩ := Function.not_injective_iff.mp hn
  refine ⟨a-b,sub_ne_zero.mpr hne,?_⟩
  intro j
  rw [dot_sub_left]
  exact sub_eq_zero.mpr (congrFun heq j)

theorem exists_dot_one {d : ℕ} (u : V d) (hu : u ≠ 0) :
    ∃ e : V d, dot u e = 1 := by
  classical
  have h : ∃ i : Fin d, u i ≠ 0 := by
    by_contra hn
    push Not at hn
    apply hu
    funext i
    exact hn i
  obtain ⟨i,hi⟩ := h
  have hi1 : u i = 1 := (all_bits (u i)).resolve_left hi
  let e : V d := fun j => if j = i then 1 else 0
  refine ⟨e,?_⟩
  unfold dot
  rw [Finset.sum_eq_single i]
  · simp [e,hi1]
  · intro j hj hji
    simp [e,hji]
  · simp

def cut {d : ℕ} (u : V d) : Finset (V d) := Finset.univ.filter fun x => dot u x = 0

theorem mem_cut {d : ℕ} (u x : V d) : x ∈ cut u ↔ dot u x = 0 := by
  simp [cut]

theorem cut_nonempty {d : ℕ} (u : V d) : (cut u).Nonempty := by
  exact ⟨0,(mem_cut u 0).2 (dot_zero_right u)⟩

theorem cut_half {d : ℕ} (u : V d) (hu : u ≠ 0) :
    2 * (cut u).card = Fintype.card (V d) := by
  classical
  obtain ⟨e,he⟩ := exists_dot_one u hu
  let E : {x : V d // dot u x = 0} ≃ {x : V d // dot u x ≠ 0} :=
    { toFun := fun x => ⟨x.1+e,by
        rw [dot_add_right,x.2,he,zero_add]
        decide⟩
      invFun := fun y => ⟨y.1-e,by
        rw [dot_sub_right,he,(all_bits (dot u y.1)).resolve_left y.2,sub_self]⟩
      left_inv := fun x => Subtype.ext (add_sub_cancel_right _ _)
      right_inv := fun y => Subtype.ext (sub_add_cancel _ _) }
  have hcard := Fintype.card_congr E
  rw [Fintype.card_subtype_compl] at hcard
  have hc : Fintype.card {x : V d // dot u x=0} = (cut u).card := Fintype.card_subtype _
  rw [hc] at hcard
  have hle : (cut u).card ≤ Fintype.card (V d) :=
    Finset.card_le_univ _
  omega

def boundary {d : ℕ} (S : Finset (V d)) (g : V d) : ℕ :=
  (S.filter fun x => x+g ∉ S).card

theorem boundary_le {d : ℕ} (S : Finset (V d)) (g : V d) :
    boundary S g ≤ S.card := Finset.card_filter_le _ _

theorem boundary_zero {d : ℕ} (u g : V d) (h : dot u g = 0) :
    boundary (cut u) g = 0 := by
  unfold boundary
  apply Finset.card_eq_zero.mpr
  apply Finset.filter_eq_empty_iff.mpr
  intro x hx hxnot
  apply hxnot
  rw [mem_cut,dot_add_right,(mem_cut u x).mp hx,h,zero_add]

theorem exact_hyperplane_cut (m r : ℕ) (g : Fin m → V (m+1)) (h : Fin r → V (m+1)) :
    ∃ S : Finset (V (m+1)), S.Nonempty ∧
       2*S.card = Fintype.card (V (m+1)) ∧
       (∀ j, boundary S (g j) = 0) ∧
       (∑ j, boundary S (g j)) + (∑ j, boundary S (h j)) ≤ r*S.card := by
  obtain ⟨u,hu,hg⟩ := annihilator_of_fewer m g
  refine ⟨cut u,cut_nonempty u,cut_half u hu,fun j => boundary_zero u (g j) (hg j),?_⟩
  have hsum : (∑ j, boundary (cut u) (g j)) = 0 := by
    simp [fun j => boundary_zero u (g j) (hg j)]
  rw [hsum,zero_add]
  calc
    _ ≤ ∑ _j : Fin r, (cut u).card := Finset.sum_le_sum fun j _ => boundary_le _ _
    _ = r*(cut u).card := by simp

noncomputable def conductance {d k : ℕ} (S : Finset (V d)) (g : Fin k → V d) : ℝ :=
  ((∑ j, boundary S (g j) : ℕ) : ℝ) / ((k : ℝ)*(S.card : ℝ))

theorem actual_generator_tuple_cut (m r : ℕ) (hk : 0 < m+r)
    (g : Fin (m+r) → V (m+1)) :
    ∃ S : Finset (V (m+1)), S.Nonempty ∧ S.card = 2^m ∧
      2*S.card = Fintype.card (V (m+1)) ∧
      conductance S g ≤ (r : ℝ)/((m+r : ℕ) : ℝ) := by
  obtain ⟨S,hne,hhalf,_,hbound⟩ := exact_hyperplane_cut m r
    (fun j => g (Fin.castAdd r j)) (fun j => g (Fin.natAdd m j))
  have hpower : S.card=2^m := by
    have hh := hhalf
    simp only [V,Fintype.card_fun,ZMod.card,Fintype.card_fin,pow_succ] at hh
    omega
  have hsum : ∑ j, boundary S (g j) ≤ r*S.card := by
    rw [Fin.sum_univ_add]
    exact hbound
  have hk' : 0 < ((m+r : ℕ) : ℝ) := by exact_mod_cast hk
  have hS' : 0 < (S.card : ℝ) := by exact_mod_cast Finset.card_pos.mpr hne
  refine ⟨S,hne,hpower,hhalf,?_⟩
  unfold conductance
  calc
    _ ≤ ((r : ℝ)*(S.card : ℝ))/(((m+r : ℕ) : ℝ)*(S.card : ℝ)) :=
      div_le_div_of_nonneg_right (by exact_mod_cast hsum) (by positivity)
    _ = (r : ℝ)/((m+r : ℕ) : ℝ) := by
      field_simp

#print axioms actual_generator_tuple_cut
#print axioms annihilator_of_fewer
#print axioms exists_dot_one
#print axioms cut_half
#print axioms boundary_zero
#print axioms exact_hyperplane_cut
end CayleyHyperplane
