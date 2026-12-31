import RingModel
import GradedCriterion
noncomputable section
namespace GrauR14
open scoped BigOperators

def grade (i:Fin 14) : ℕ := (basisWord i).length

def mask (d:ℕ) (a:Vec) : Vec := fun k=>if grade k=d then a k else 0

def piece (d:ℕ) : R14 →+ R14 where
  toFun a:=⟨mask d a.val⟩
  map_zero':=by apply ring_val_injective; funext k; simp [mask]
  map_add' a b:=by apply ring_val_injective; funext k; by_cases h:grade k=d <;> simp [mask,h]
@[simp] lemma piece_val (d:ℕ) (a:R14) : (piece d a).val=mask d a.val := rfl

lemma grade_le (i:Fin 14) : grade i≤4 := by fin_cases i <;> decide
lemma decompose_vec (a:Vec) : (∑ d∈Finset.range 5,mask d a)=a := by
  funext k
  simp only [Finset.sum_apply,mask]
  rw [Finset.sum_ite_eq]
  simp [Finset.mem_range,show grade k<5 from Nat.lt_succ_of_le (grade_le k)]

lemma decompose_ring (a:R14) : (∑ d∈Finset.range (4+1),piece d a)=a := by
  apply ring_val_injective
  have h : ∀ s:Finset ℕ,(∑ d∈s,piece d a).val=∑ d∈s,mask d a.val := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | @insert i s hi ih => simp [Finset.sum_insert hi,ih]
  rw [h]; exact decompose_vec a.val
#print axioms decompose_ring

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
lemma mulBasis_support (i j k:Fin 14) : grade k≠grade i+grade j→mulBasis i j k=0 := by
  fin_cases i <;> revert j k <;> decide
#print axioms mulBasis_support

lemma product_support (i j:ℕ) (x y:Vec) (k:Fin 14) (h:grade k≠i+j) :
    mulVec (mask i x) (mask j y) k=0 := by
  unfold mulVec
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  apply Finset.sum_eq_zero
  intro a ha
  apply Finset.sum_eq_zero
  intro b hb
  by_cases hA:grade a=i
  · by_cases hB:grade b=j
    · have hz:mulBasis a b k=0:=mulBasis_support a b k (by simpa [hA,hB] using h)
      simp [mask,hA,hB,hz]
    · simp [mask,hB]
  · simp [mask,hA]
#print axioms product_support

lemma mask_homogeneous (i j d:ℕ) (x y:Vec) :
    mask d (mulVec (mask i x) (mask j y))=if d=i+j then mulVec (mask i x) (mask j y) else 0 := by
  funext k
  by_cases hd:d=i+j
  · simp only [hd,if_true,mask]
    split
    · rfl
    · rename_i hk
      exact (product_support i j x y k hk).symm
  · simp only [if_neg hd,mask,Pi.zero_apply]
    split
    · rename_i hk
      exact product_support i j x y k (by simpa [hk] using hd)
    · rfl
lemma homogeneous_ring (i j d:ℕ) (x y:R14) :
    piece d (piece i x*piece j y)=if d=i+j then piece i x*piece j y else 0 := by
  apply ring_val_injective
  simp only [piece_val,ring_mul]
  split <;> rename_i h <;> simp [mask_homogeneous,h]
#print axioms homogeneous_ring

lemma vanish_ring (i j:ℕ) (h:4 < i+j) (x y:R14) : piece i x*piece j y=0 := by
  apply ring_val_injective
  funext k
  simp only [ring_mul,piece_val,ring_zero,Pi.zero_apply]
  exact product_support i j x.val y.val k (by have hh:=grade_le k; omega)
#print axioms vanish_ring
end GrauR14
