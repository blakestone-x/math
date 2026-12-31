import GradeModel
noncomputable section
namespace GrauR14
open scoped BigOperators

def swapTopVec (v:Vec) : Vec := fun k=>if k=12 then v 13 else if k=13 then v 12 else v k

def swapTop : Vec →ₗ[F] Vec where
  toFun := swapTopVec
  map_add' x y:=by funext k; by_cases h:k=12 <;> by_cases h':k=13 <;> simp [swapTopVec,h,h']
  map_smul' r x:=by funext k; by_cases h:k=12 <;> by_cases h':k=13 <;> simp [swapTopVec,h,h']

def rotTop (d:ℕ) : Vec →ₗ[F] Vec := if d%2=0 then LinearMap.id else swapTop
def rotTopVec (d:ℕ) (v:Vec) : Vec := if d%2=0 then v else swapTopVec v
lemma rotTop_apply (d:ℕ) (v:Vec) : rotTop d v=rotTopVec d v := by
  unfold rotTop rotTopVec; split <;> rfl

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
lemma top_basis_rotate (i j:Fin 14) : ∀ k:Fin 14,grade i+grade j=4→
    mulBasis j i k=rotTopVec (grade i) (mulBasis i j) k := by
  fin_cases i <;> revert j <;> decide
#print axioms top_basis_rotate

lemma top_basis_rotate_vec (i j:Fin 14) (h:grade i+grade j=4) :
    mulBasis j i=rotTop (grade i) (mulBasis i j) := by
  rw [rotTop_apply]; funext k; exact top_basis_rotate i j k h

lemma top_rotate_vec (d e:ℕ) (h:d+e=4) (x y:Vec) :
    mulVec (mask e y) (mask d x)=rotTop d (mulVec (mask d x) (mask e y)) := by
  unfold mulVec
  rw [map_sum]
  simp_rw [map_sum,map_smul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  by_cases hi':grade i=d
  · by_cases hj':grade j=e
    · have hrotate:=top_basis_rotate_vec i j (by rw [hi',hj']; exact h)
      rw [hrotate,hi',mul_comm (mask e y j) (mask d x i)]
    · simp [mask,hj']
  · simp [mask,hi']
#print axioms top_rotate_vec

theorem top_zero_rotate_ring (i j:ℕ) (h:i+j=4) (x y:R14)
    (hz:piece i x*piece j y=0) : piece j y*piece i x=0 := by
  apply ring_val_injective
  have h0:mulVec (mask i x.val) (mask j y.val)=0:=congrArg R14.val hz
  change mulVec (mask j y.val) (mask i x.val)=0
  rw [top_rotate_vec i j h,h0,map_zero]
#print axioms top_zero_rotate_ring
end GrauR14
