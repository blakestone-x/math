import PairSimilarity
open Matrix
open scoped BigOperators

namespace GraphPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [CommRing K]
theorem root_schur_root_cofactor (q s : K) (b : Matrix Unit ι K) (c : Matrix ι Unit K)
    (D E : Matrix ι ι K) (hDE : D*E=1) (hED : E*D=1)
    (hs : scalarBlock q = scalarBlock s+b*E*c) :
    (fromBlocks (scalarBlock q) b c D).adjugate (Sum.inl ()) (Sum.inl ())=D.det := by
  rw [root_schur_adj q s b c D E hDE hED hs]
  simp [rootLower,rootUpper,fromBlocks_multiply,scalarBlock]
end GraphPair

#print axioms GraphPair.root_schur_root_cofactor
