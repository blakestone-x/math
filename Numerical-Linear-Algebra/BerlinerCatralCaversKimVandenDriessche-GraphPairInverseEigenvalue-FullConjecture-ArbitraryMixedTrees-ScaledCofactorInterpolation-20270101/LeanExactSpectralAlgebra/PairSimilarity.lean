import PairScaling
open Matrix
open scoped BigOperators

namespace GraphPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [Field K]
theorem scaleMatrix_inverse (r : K) (hr : r≠0) :
    scaleMatrix (ι:=ι) r * scaleMatrix r⁻¹=1 := by
  simp [scaleMatrix,fromBlocks_multiply,smul_smul,hr,fromBlocks_one]
theorem weighted_similarity (A B : Matrix ι ι K) (r : K) (hr : r≠0) :
    companion (r•A) (r^2•B)=scaleMatrix r*(r•companion A B)*scaleMatrix r⁻¹ := by
  rw [← weighted_intertwining A B r,Matrix.mul_assoc,scaleMatrix_inverse r hr,Matrix.mul_one]
end GraphPair

#print axioms GraphPair.scaleMatrix_inverse
#print axioms GraphPair.weighted_similarity
