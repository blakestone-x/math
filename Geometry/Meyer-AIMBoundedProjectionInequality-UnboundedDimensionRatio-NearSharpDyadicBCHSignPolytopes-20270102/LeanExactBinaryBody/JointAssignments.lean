import BinarySigns
noncomputable section
namespace MeyerSign
open scoped BigOperators
variable {P I : Type*} [Fintype P] [Fintype I]

def ProductOrthogonal (s : P→I→ℝ) : Prop :=
    ∀ T : Finset I,T.Nonempty→T.card≤4→(∑ p,∏ i∈T,s p i)=0

theorem sign_same_or_neg {x y : ℝ} (hx:x^2=1) (hy:y^2=1) (hne:x≠y) : x*y= -1 := by
  have h : (x-y)*(x+y)=0 := by nlinarith
  have hz : x+y=0 := (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr hne)
  nlinarith [congrArg (fun t:ℝ=>t*y) hz]

omit [Fintype P] in
theorem assignment_factor_product (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (η : I→ℝ) (hη:∀i,η i^2=1) (T : Finset I) (p : P) :
    (∏ i∈T,(1+η i*s p i))=
      if ∀i∈T,s p i=η i then (2:ℝ)^T.card else 0 := by
  classical
  by_cases he:∀i∈T,s p i=η i
  · rw [if_pos he]
    have hh (i : I) (hi:i∈T) : 1+η i*s p i=2 := by
      rw [he i hi]
      nlinarith [hη i]
    rw [Finset.prod_congr rfl hh,Finset.prod_const]
  · rw [if_neg he]
    push Not at he
    obtain ⟨i,hi,hne⟩:=he
    exact Finset.prod_eq_zero hi (by rw [sign_same_or_neg (hη i) (hs p i) (Ne.symm hne),add_neg_cancel])

def assignmentCount (s : P→I→ℝ) (η : I→ℝ) (T : Finset I) : ℝ :=
  ∑ p,if ∀i∈T,s p i=η i then 1 else 0

theorem exact_joint_assignment_count (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (horth:ProductOrthogonal s) (η : I→ℝ) (hη:∀i,η i^2=1)
    (T : Finset I) (hc:T.card≤4) :
    assignmentCount s η T*(2:ℝ)^T.card=Fintype.card P := by
  classical
  have he : (∑ p: P,∏ i∈T,(1+η i*s p i))=
      (∑ p: P,if ∀i∈T,s p i=η i then (2:ℝ)^T.card else 0) :=
    by
      apply Finset.sum_congr rfl
      intro p _
      have h:=assignment_factor_product s hs η hη T p
      by_cases he:∀i∈T,s p i=η i <;> simp_all
  have hcount : (∑ p: P,if ∀i∈T,s p i=η i then (2:ℝ)^T.card else 0)=
      assignmentCount s η T*(2:ℝ)^T.card := by
    unfold assignmentCount
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro p _
    by_cases hp:∀i∈T,s p i=η i <;> simp [hp]
  simp_rw [Finset.prod_one_add] at he
  rw [Finset.sum_comm] at he
  have hz (U : Finset I) (hU:U∈T.powerset) :
      (∑ p:P,∏ i∈U,η i*s p i)=if U=∅ then (Fintype.card P:ℝ) else 0 := by
    by_cases h:U=∅
    · subst U; simp
    · rw [if_neg h]
      have hne : U.Nonempty :=Finset.nonempty_iff_ne_empty.mpr h
      simp_rw [Finset.prod_mul_distrib,← Finset.mul_sum]
      rw [horth U hne ((Finset.card_le_card (Finset.mem_powerset.mp hU)).trans hc),mul_zero]
  rw [Finset.sum_congr rfl hz] at he
  have hsum : (∑ U∈T.powerset,if U=∅ then (Fintype.card P:ℝ) else 0)=Fintype.card P := by simp
  rw [hsum,hcount] at he
  exact he.symm

theorem binary_joint_assignment_count (F : Type*) [Field F] [Fintype F] [CharP F 2]
    [Algebra (ZMod 2) F] (η : F→ℝ) (hη:∀x,η x^2=1) (T : Finset F) (hc:T.card≤4) :
    assignmentCount (sign F) η T*(2:ℝ)^T.card=Fintype.card (Param F) :=
  exact_joint_assignment_count (sign F) (sign_sq F) (fourwise_product_zero F) η hη T hc

end MeyerSign

#print axioms MeyerSign.ProductOrthogonal
#print axioms MeyerSign.sign_same_or_neg
#print axioms MeyerSign.assignment_factor_product
#print axioms MeyerSign.assignmentCount
#print axioms MeyerSign.exact_joint_assignment_count
#print axioms MeyerSign.binary_joint_assignment_count
