import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
open BigOperators
namespace Gerling
noncomputable section
abbrev V := Fin 3 → ℝ
abbrev Faces := Fin 4
def dot (v w : V) : ℝ := v 0*w 0+v 1*w 1+v 2*w 2
def cross (v w : V) : V :=
    ![v 1*w 2-v 2*w 1,v 2*w 0-v 0*w 2,v 0*w 1-v 1*w 0]
def triple (u v w : V) : ℝ := dot u (cross v w)
theorem triple_swap₂₃ (u v w : V) : triple u v w = -triple u w v := by
  simp [triple,cross,dot]; ring
theorem triple_cycle (u v w : V) : triple u v w=triple v w u := by
  simp [triple,cross,dot]; ring
theorem cramer_identity (u v w z : V) :
    triple u v w • z =
      triple z v w • u + triple u z w • v + triple u v z • w := by
  funext i
  fin_cases i <;> simp [triple,cross,dot] <;> ring
theorem dot_smul_left (a : ℝ) (u v : V) : dot (a • u) v=a*dot u v := by
  simp [dot]; ring
theorem dot_smul_right (a : ℝ) (u v : V) : dot u (a • v)=a*dot u v := by
  simp [dot]; ring
theorem dot_add_right (u v w : V) : dot u (v+w)=dot u v+dot u w := by
  simp [dot]; ring
theorem dot_zero_right (v : V) : dot v 0=0 := by simp [dot]
theorem dot_sum_smul (v : V) (A : Faces→ℝ) (n : Faces→V) :
    dot v (∑ i, A i • n i)=∑ i,A i*dot v (n i) := by
  simp [dot,Fin.sum_univ_succ]
  ring
def areaIndependent (A : Faces→ℝ) : Prop :=
    ∀ c : Faces→ℤ, (∀ i, -2≤c i ∧ c i≤2) → (∃ i,c i≠0) →
      (∑ i,(c i:ℝ)*A i)≠0
def axisAlternatives (v : V) (n : Faces→V) : Prop :=
    ∀ i j, i≠j → triple v (n i) (n j)=0 ∨ dot v (n i)+dot v (n j)=0 ∨ dot v (n i)-dot v (n j)=0
theorem spanning_axis_pair (v : V) (hv : dot v v=1) (n : Faces→V)
    (hspan : ∃ i j k,triple (n i) (n j) (n k)≠0) :
    ∃ i j,i≠j ∧ triple v (n i) (n j)≠0 := by
  obtain ⟨i,j,k,hT⟩:=hspan
  by_contra! h
  have ht : ∀ a b,triple v (n a) (n b)=0 := by
    intro a b
    by_cases hab : a=b
    · subst b
      have hh := triple_swap₂₃ v (n a) (n a)
      linarith
    · exact h a b hab
  have e := cramer_identity (n i) (n j) (n k) v
  rw [ht j k, triple_cycle (n i) v (n k),ht k i,triple_cycle (n i) (n j) v,triple_cycle (n j) v (n i),ht i j] at e
  simp only [zero_smul,add_zero] at e
  have hv0 : v=0 := by
    funext a
    have hh := congrFun e a
    change triple (n i) (n j) (n k)*v a=0 at hh
    exact (mul_eq_zero.mp hh).resolve_left hT
  rw [hv0,dot_zero_right] at hv
  norm_num at hv
theorem equal_projection_nonzero (v : V) (hv : dot v v=1) (n : Faces→V)
    (hspan : ∃ i j k,triple (n i) (n j) (n k)≠0) (c : ℝ)
    (h : ∀ i, |dot v (n i)|=c) : 0<c := by
  have hc : 0≤c := (h 0) ▸ abs_nonneg _
  by_contra! hnc
  have he : c=0 := le_antisymm hnc hc
  have hz : ∀ i,dot v (n i)=0 := fun i => abs_eq_zero.mp ((h i).trans he)
  obtain ⟨i,j,k,hT⟩:=hspan
  have hC := congrArg (dot v) (cramer_identity (n i) (n j) (n k) v)
  rw [dot_smul_right,hv,mul_one,dot_add_right,dot_add_right,dot_smul_right,dot_smul_right,dot_smul_right,hz,hz,hz] at hC
  apply hT
  linarith
theorem equal_projections_impossible (v : V) (hv : dot v v=1) (n : Faces→V) (A : Faces→ℝ)
    (hspan : ∃ i j k,triple (n i) (n j) (n k)≠0) (hA : areaIndependent A)
    (hbal : ∑ i, A i • n i=0) (c : ℝ) (h : ∀ i,|dot v (n i)|=c) : False := by
  have hc := equal_projection_nonzero v hv n hspan c h
  let s : Faces→ℤ := fun i=>if 0≤dot v (n i) then 1 else -1
  have hs : ∀ i,-2≤s i ∧ s i≤2 := by intro i; dsimp [s]; split <;> norm_num
  have hsn : ∃ i,s i≠0 := ⟨0,by dsimp [s]; split <;> norm_num⟩
  have hse : ∀ i,dot v (n i)=(s i:ℝ)*c := by
    intro i
    dsimp [s]
    split
    · rename_i H
      have hh := h i
      rw [abs_of_nonneg H] at hh
      simpa using hh
    · rename_i H
      have H' : dot v (n i)<0 := lt_of_not_ge H
      have hh := h i
      rw [abs_of_neg H'] at hh
      push_cast
      linarith
  have hdot := congrArg (dot v) hbal
  rw [dot_sum_smul,dot_zero_right] at hdot
  simp_rw [hse] at hdot
  have he : ∑ i,A i*((s i:ℝ)*c) = c*(∑ i,(s i:ℝ)*A i) := by rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; ring
  rw [he] at hdot
  exact hA s hs hsn (mul_eq_zero.mp hdot |>.resolve_left hc.ne')
theorem plane_alternatives_equal_cosine_face (v : V) (hv : dot v v=1) (n : Faces→V) (A : Faces→ℝ)
    (hunit : ∀ i,dot (n i) (n i)=1)
    (hspan : ∃ i j k,triple (n i) (n j) (n k)≠0)
    (hparallel : ∀ i j,i≠j → ¬∃ a : ℝ,n i=a • n j)
    (hA : areaIndependent A) (hbal : ∑ i,A i • n i=0)
    (haxis : axisAlternatives v n) :
    ∃ k : Faces,∀ j l,j≠k → l≠k → |dot (n k) (n j)|=|dot (n k) (n l)| := by
  obtain ⟨i,j,hij,hT⟩:=spanning_axis_pair v hv n hspan
  let c := |dot v (n i)|
  have hEq : ∀ a b,a≠b → triple v (n a) (n b)≠0 → |dot v (n a)|=|dot v (n b)| := by
    intro a b hab hne
    rcases (haxis a b hab).resolve_left hne with he|he
    · have hh : dot v (n a)= -dot v (n b) := by linarith
      rw [hh,abs_neg]
    · have hh : dot v (n a)=dot v (n b) := by linarith
      rw [hh]
  have hjc : |dot v (n j)|=c := (hEq i j hij hT).symm
  have hbad : ∃ k, |dot v (n k)|≠c := by
    by_contra! he
    exact equal_projections_impossible v hv n A hspan hA hbal c he
  have hcol : ∀ k,|dot v (n k)|≠c → ∃ a : ℝ,n k=a • v := by
    intro k hk
    have hki : k≠i := by intro he; apply hk; rw [he]
    have hkj : k≠j := by intro he; apply hk; rw [he,hjc]
    have h1 : triple v (n i) (n k)=0 := by
      by_contra hne
      exact hk ((hEq i k hki.symm hne).symm)
    have h2 : triple v (n j) (n k)=0 := by
      by_contra hne
      exact hk ((hEq j k hkj.symm hne).symm.trans hjc)
    have h3 : triple v (n k) (n j)=0 := by rw [triple_swap₂₃,h2,neg_zero]
    have he := cramer_identity v (n i) (n j) (n k)
    rw [h1,h3,zero_smul,zero_smul,add_zero,add_zero] at he
    refine ⟨triple (n k) (n i) (n j)/triple v (n i) (n j),?_⟩
    funext a
    have hh := congrFun he a
    change triple v (n i) (n j)*n k a = triple (n k) (n i) (n j)*v a at hh
    change n k a=(triple (n k) (n i) (n j)/triple v (n i) (n j))*v a
    rw [div_mul_eq_mul_div,eq_div_iff hT,mul_comm (n k a),hh]
  obtain ⟨k,hk⟩:=hbad
  obtain ⟨a,ha⟩:=hcol k hk
  have ha0 : a≠0 := by
    intro he
    have hh := hunit k
    rw [ha,he,zero_smul,dot_zero_right] at hh
    norm_num at hh
  have hrest : ∀ l,l≠k → |dot v (n l)|=c := by
    intro l hl
    by_contra hne
    obtain ⟨b,hb⟩:=hcol l hne
    apply hparallel l k hl
    refine ⟨b/a,?_⟩
    rw [hb,ha,smul_smul,div_mul_cancel₀ _ ha0]
  refine ⟨k,?_⟩
  intro l m hl hm
  rw [ha,dot_smul_left,dot_smul_left,abs_mul,abs_mul,hrest l hl,hrest m hm]
end
end Gerling

#print axioms Gerling.V
#print axioms Gerling.Faces
#print axioms Gerling.dot
#print axioms Gerling.cross
#print axioms Gerling.triple
#print axioms Gerling.triple_swap₂₃
#print axioms Gerling.triple_cycle
#print axioms Gerling.cramer_identity
#print axioms Gerling.dot_smul_left
#print axioms Gerling.dot_smul_right
#print axioms Gerling.dot_add_right
#print axioms Gerling.dot_zero_right
#print axioms Gerling.dot_sum_smul
#print axioms Gerling.areaIndependent
#print axioms Gerling.axisAlternatives
#print axioms Gerling.spanning_axis_pair
#print axioms Gerling.equal_projection_nonzero
#print axioms Gerling.equal_projections_impossible
#print axioms Gerling.plane_alternatives_equal_cosine_face
