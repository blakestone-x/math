import PairSchurAdj
open Matrix
open scoped BigOperators

namespace GraphPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [CommRing K]
theorem root_schur_det (q s : K) (b : Matrix Unit ι K) (c : Matrix ι Unit K)
    (D E : Matrix ι ι K) (hDE : D*E=1) (hED : E*D=1)
    (hs : scalarBlock q = scalarBlock s+b*E*c) :
    (fromBlocks (scalarBlock q) b c D).det=s*D.det := by
  rw [root_schur_factor q s b c D E hDE hED hs,det_mul,det_mul]
  simp [rootUpper,rootLower,rootDiag,scalarBlock]
theorem adj_of_inverse (D E : Matrix ι ι K) (hDE : D*E=1) :
    D.adjugate=D.det•E := by
  calc
    _ = D.adjugate*(D*E) := by rw [hDE,Matrix.mul_one]
    _ = _ := by rw [← Matrix.mul_assoc,adjugate_mul,Matrix.smul_mul,Matrix.one_mul]
theorem root_schur_cofactor (q s : K) (b : Matrix Unit ι K) (c : Matrix ι Unit K)
    (D E : Matrix ι ι K) (hDE : D*E=1) (hED : E*D=1)
    (hs : scalarBlock q = scalarBlock s+b*E*c) (v : ι) :
    (fromBlocks (scalarBlock q) b c D).adjugate (Sum.inr v) (Sum.inr v) =
      D.det*(E*c) v ()*(b*E) () v + (fromBlocks (scalarBlock q) b c D).det*E v v := by
  rw [root_schur_adj q s b c D E hDE hED hs,root_schur_det q s b c D E hDE hED hs,adj_of_inverse D E hDE]
  simp [rootLower,rootUpper,fromBlocks_multiply,scalarBlock,Matrix.mul_apply,smul_smul]
  have hsum : (∑ x : ι, s*D.det*E v x*(1 : Matrix ι ι K) x v) = s*D.det*E v v := by
    rw [Finset.sum_eq_single v]
    · simp
    · intro x _ hx; simp [Matrix.one_apply_ne hx]
    · simp
  rw [hsum]
  ring
theorem root_schur_symmetric_cofactor (q s : K) (c : Matrix ι Unit K)
    (D E : Matrix ι ι K) (hDE : D*E=1) (hED : E*D=1) (he : Eᵀ=E)
    (hs : scalarBlock q = scalarBlock s+cᵀ*E*c) (v : ι) :
    (fromBlocks (scalarBlock q) cᵀ c D).adjugate (Sum.inr v) (Sum.inr v) =
      D.det*((E*c) v ())^2 + (fromBlocks (scalarBlock q) cᵀ c D).det*E v v := by
  rw [root_schur_cofactor q s cᵀ c D E hDE hED hs v]
  have h : cᵀ*E = (E*c)ᵀ := by rw [transpose_mul,he]
  rw [h,transpose_apply]
  ring
end GraphPair

#print axioms GraphPair.root_schur_det
#print axioms GraphPair.adj_of_inverse
#print axioms GraphPair.root_schur_cofactor
#print axioms GraphPair.root_schur_symmetric_cofactor
