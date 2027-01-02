import Mathlib.LinearAlgebra.Matrix.Permanent
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic
open scoped BigOperators Matrix
namespace BapatWedge
variable {I : Type*} [Fintype I] [LinearOrder I]
def orderedPairs : Finset (I×I) := Finset.univ.filter (fun p => p.1<p.2)
def inversions (σ : Equiv.Perm I) : ℕ :=
  (orderedPairs.filter (fun p : I×I => σ p.2<σ p.1)).card
def weight (H : Matrix I I ℝ) (σ : Equiv.Perm I) : ℝ := ∏ i,H i (σ i)
def qPermanent (H : Matrix I I ℝ) (q : ℝ) : ℝ :=
  ∑ σ : Equiv.Perm I,q^(inversions σ)*weight H σ
def endpointDerivative (H : Matrix I I ℝ) : ℝ := ∑ σ : Equiv.Perm I,(inversions σ:ℝ)*weight H σ
theorem qPermanent_one (H : Matrix I I ℝ) : qPermanent H 1=H.permanent := by
  calc
    _ = Hᵀ.permanent := by simp [qPermanent,weight,Matrix.permanent,Matrix.transpose_apply]
    _ = _ := Matrix.permanent_transpose _
theorem endpoint_actual_deriv (H : Matrix I I ℝ) :
  HasDerivAt (qPermanent H) (endpointDerivative H) 1 := by
  unfold qPermanent endpointDerivative
  have h (σ : Equiv.Perm I) : HasDerivAt (fun q : ℝ=>q^(inversions σ)*weight H σ) ((inversions σ:ℝ)*weight H σ) 1 := by
    simpa using (((hasDerivAt_id (1:ℝ)).pow (inversions σ)).mul_const (weight H σ))
  have Hsum := HasDerivAt.sum (u:=Finset.univ) (fun σ _=>h σ)
  convert Hsum using 1
  funext q
  rw [Finset.sum_apply]
def swapAt (i j : I) (σ : Equiv.Perm I) : Equiv.Perm I := (Equiv.swap i j).trans σ
omit [Fintype I] in theorem swapAt_involutive (i j : I) : Function.Involutive (swapAt i j) := by
  intro σ
  apply Equiv.ext
  intro u
  simp [swapAt]
def swapEquiv (i j : I) : Equiv.Perm (Equiv.Perm I) :=
  ⟨swapAt i j,swapAt i j,swapAt_involutive i j,swapAt_involutive i j⟩
omit [Fintype I] in theorem swapAt_left (σ : Equiv.Perm I) (i j : I) : swapAt i j σ i=σ j := by simp [swapAt]
omit [Fintype I] in theorem swapAt_right (σ : Equiv.Perm I) (i j : I) : swapAt i j σ j=σ i := by simp [swapAt]
def completionProduct (H : Matrix I I ℝ) (i j : I) (σ : Equiv.Perm I) : ℝ :=
  ∏ k∈((Finset.univ.erase i).erase j),H k (σ k)
theorem weight_factor (H : Matrix I I ℝ) (i j : I) (hne : i≠j) (σ : Equiv.Perm I) :
  weight H σ=H i (σ i)*H j (σ j)*completionProduct H i j σ := by
  classical
  have hi : i∈(Finset.univ:Finset I) := Finset.mem_univ i
  have hj : j∈(Finset.univ:Finset I).erase i := by simp [hne.symm]
  unfold weight completionProduct
  calc
    _ = (∏ k∈Finset.univ.erase i,H k (σ k))*H i (σ i) := (Finset.prod_erase_mul _ _ hi).symm
    _ = ((∏ k∈(Finset.univ.erase i).erase j,H k (σ k))*H j (σ j))*H i (σ i) := by rw [Finset.prod_erase_mul _ _ hj]
    _ = _ := by ring
theorem completion_swap (H : Matrix I I ℝ) (i j : I) (σ : Equiv.Perm I) :
  completionProduct H i j (swapAt i j σ)=completionProduct H i j σ := by
  unfold completionProduct
  apply Finset.prod_congr rfl
  intro u hu
  have huj := (Finset.mem_erase.mp hu).1
  have hui := (Finset.mem_erase.mp (Finset.mem_erase.mp hu).2).1
  simp [swapAt,Equiv.swap_apply_of_ne_of_ne hui huj]
theorem weight_difference (H : Matrix I I ℝ) (i j : I) (hne : i≠j) (σ : Equiv.Perm I) :
  weight H σ-weight H (swapAt i j σ)=
    (H i (σ i)*H j (σ j)-H i (σ j)*H j (σ i))*completionProduct H i j σ := by
  rw [weight_factor H i j hne σ,weight_factor H i j hne (swapAt i j σ),swapAt_left,swapAt_right,completion_swap]
  ring
theorem pair_difference_sum (H : Matrix I I ℝ) (i j : I) (hne : i≠j) :
  (∑ σ : Equiv.Perm I, if σ i<σ j then weight H σ-weight H (swapAt i j σ) else 0)=
  ∑ σ : Equiv.Perm I, if σ i<σ j then weight H σ else -weight H σ := by
  classical
  have hSwap :
      (∑ σ : Equiv.Perm I, if σ i<σ j then weight H (swapAt i j σ) else 0)=
      ∑ σ : Equiv.Perm I, if σ j<σ i then weight H σ else 0 := by
    apply Fintype.sum_equiv (swapEquiv i j)
    intro σ
    change _ = (if swapAt i j σ j<swapAt i j σ i then weight H (swapAt i j σ) else 0)
    rw [swapAt_left,swapAt_right]
  calc
    _ = (∑ σ : Equiv.Perm I, if σ i<σ j then weight H σ else 0)-
      ∑ σ : Equiv.Perm I, if σ i<σ j then weight H (swapAt i j σ) else 0 := by
        rw [←Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro σ hσ
        by_cases h : σ i<σ j <;> simp [h]
    _ = (∑ σ : Equiv.Perm I, if σ i<σ j then weight H σ else 0)-
      ∑ σ : Equiv.Perm I, if σ j<σ i then weight H σ else 0 := by rw [hSwap]
    _ = _ := by
      rw [←Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro σ hσ
      have hne' : σ i≠σ j := fun h=>hne (σ.injective h)
      rcases lt_or_gt_of_ne hne' with h|h
      · simp [h,not_lt_of_ge h.le]
      · simp [h,not_lt_of_ge h.le]
theorem sign_sum_fixed_perm (H : Matrix I I ℝ) (σ : Equiv.Perm I) :
  (∑ p∈(orderedPairs : Finset (I×I)),if σ p.1<σ p.2 then weight H σ else -weight H σ)=
    ((orderedPairs : Finset (I×I)).card:ℝ)*weight H σ-2*(inversions σ:ℝ)*weight H σ := by
  classical
  have he : ∀ p∈(orderedPairs : Finset (I×I)),(if σ p.1<σ p.2 then weight H σ else -weight H σ)
    = weight H σ-2*(if σ p.2<σ p.1 then weight H σ else 0) := by
    intro p hp
    have hp' : p.1<p.2 := (Finset.mem_filter.mp hp).2
    have hne : σ p.1≠σ p.2 := fun h=>hp'.ne (σ.injective h)
    rcases lt_or_gt_of_ne hne with h|h
    · simp [h,not_lt_of_ge h.le]
    · simp [h,not_lt_of_ge h.le]; ring
  rw [Finset.sum_congr rfl he,Finset.sum_sub_distrib,←Finset.mul_sum]
  have hcount : (∑ p∈(orderedPairs : Finset (I×I)),if σ p.2<σ p.1 then weight H σ else 0)
      =(inversions σ:ℝ)*weight H σ := by
    rw [←Finset.sum_filter]
    simp [inversions]
  rw [hcount]
  simp [mul_assoc]
def minorWedgeSum (H : Matrix I I ℝ) : ℝ :=
  ∑ p∈(orderedPairs : Finset (I×I)),∑ σ : Equiv.Perm I,
    if σ p.1<σ p.2 then
      (H p.1 (σ p.1)*H p.2 (σ p.2)-H p.1 (σ p.2)*H p.2 (σ p.1))*completionProduct H p.1 p.2 σ
    else 0
theorem endpoint_minor_identity (H : Matrix I I ℝ) :
  2*endpointDerivative H=((orderedPairs : Finset (I×I)).card:ℝ)*H.permanent-minorWedgeSum H := by
  have Hm : minorWedgeSum H=((orderedPairs : Finset (I×I)).card:ℝ)*H.permanent-2*endpointDerivative H := by
    unfold minorWedgeSum
    calc
      _ = ∑ p∈(orderedPairs : Finset (I×I)),∑ σ : Equiv.Perm I,
          if σ p.1<σ p.2 then weight H σ-weight H (swapAt p.1 p.2 σ) else 0 := by
        apply Finset.sum_congr rfl
        intro p hp
        have hne : p.1≠p.2 := (Finset.mem_filter.mp hp).2.ne
        simp only [weight_difference H p.1 p.2 hne]
      _ = ∑ p∈(orderedPairs : Finset (I×I)),∑ σ : Equiv.Perm I,
          if σ p.1<σ p.2 then weight H σ else -weight H σ := by
        exact Finset.sum_congr rfl (fun p hp=>pair_difference_sum H p.1 p.2 (Finset.mem_filter.mp hp).2.ne)
      _ = ∑ σ : Equiv.Perm I,∑ p∈(orderedPairs : Finset (I×I)),if σ p.1<σ p.2 then weight H σ else -weight H σ := Finset.sum_comm
      _ = _ := by
        simp_rw [sign_sum_fixed_perm,Finset.sum_sub_distrib,←Finset.mul_sum,mul_assoc]
        have hw : ∑ σ : Equiv.Perm I,weight H σ=H.permanent := by
          simpa [qPermanent] using qPermanent_one H
        rw [hw,endpointDerivative,Finset.mul_sum]
  linarith
end BapatWedge
#print axioms BapatWedge.orderedPairs
#print axioms BapatWedge.inversions
#print axioms BapatWedge.weight
#print axioms BapatWedge.qPermanent
#print axioms BapatWedge.endpointDerivative
#print axioms BapatWedge.qPermanent_one
#print axioms BapatWedge.endpoint_actual_deriv
#print axioms BapatWedge.swapAt
#print axioms BapatWedge.swapAt_involutive
#print axioms BapatWedge.swapEquiv
#print axioms BapatWedge.swapAt_left
#print axioms BapatWedge.swapAt_right
#print axioms BapatWedge.completionProduct
#print axioms BapatWedge.weight_factor
#print axioms BapatWedge.completion_swap
#print axioms BapatWedge.weight_difference
#print axioms BapatWedge.pair_difference_sum
#print axioms BapatWedge.sign_sum_fixed_perm
#print axioms BapatWedge.minorWedgeSum
#print axioms BapatWedge.endpoint_minor_identity
