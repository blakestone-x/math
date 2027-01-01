import PairLeading
open Matrix
open scoped BigOperators

namespace GraphPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [CommRing K]
def rootDiag (s : K) (D : Matrix ι ι K) : Matrix (Unit ⊕ ι) (Unit ⊕ ι) K :=
  fromBlocks (scalarBlock s) 0 0 D
theorem rootDiag_adj (s : K) (D : Matrix ι ι K) :
    (rootDiag s D).adjugate =
      fromBlocks (scalarBlock D.det) 0 0 (s • D.adjugate) := by
  classical
  ext i j
  rw [adjugate_apply]
  rcases i with i|i <;> rcases j with j|j
  · cases i; cases j
    have he : (rootDiag s D).updateRow (Sum.inl ()) (Pi.single (Sum.inl ()) 1) =
      fromBlocks (1 : Matrix Unit Unit K) (0 : Matrix Unit ι K) (0 : Matrix ι Unit K) D := by
      ext i j
      rcases i with i|i <;> rcases j with j|j
      · cases i; cases j; simp [Matrix.updateRow]
      · cases i; simp [Matrix.updateRow]
      · simp [rootDiag,Matrix.updateRow]
      · simp [rootDiag,Matrix.updateRow]
    rw [he,det_fromBlocks_zero₂₁,det_one,one_mul]
    rfl
  · cases i
    have he : (rootDiag s D).updateRow (Sum.inr j) (Pi.single (Sum.inl ()) 1) =
      fromBlocks (scalarBlock s) (0 : Matrix Unit ι K) (edgeCol j 1) (D.updateRow j 0) := by
      ext a b
      rcases a with a|a <;> rcases b with b|b
      · simp [rootDiag,Matrix.updateRow]
      · simp [rootDiag,Matrix.updateRow]
      · cases b; by_cases h : a=j <;> simp [rootDiag,edgeCol,Matrix.updateRow,h]
      · by_cases h : a=j <;> simp [rootDiag,Matrix.updateRow,h]
    have hz : (D.updateRow j 0).det=0 := Matrix.det_eq_zero_of_row_eq_zero j (by intro w; simp)
    rw [he,det_fromBlocks_zero₁₂,hz,mul_zero]
    rfl
  · cases j
    have he : (rootDiag s D).updateRow (Sum.inl ()) (Pi.single (Sum.inr i) 1) =
      fromBlocks (0 : Matrix Unit Unit K) (edgeRow i 1) (0 : Matrix ι Unit K) D := by
      ext a b
      rcases a with a|a <;> rcases b with b|b
      · cases a; cases b; simp [Matrix.updateRow]
      · cases a; by_cases h : b=i <;> simp [edgeRow,Matrix.updateRow,h]
      · simp [rootDiag,Matrix.updateRow]
      · simp [rootDiag,Matrix.updateRow]
    rw [he,det_fromBlocks_zero₂₁,det_unique,Matrix.zero_apply,zero_mul]
    rfl
  · have he : (rootDiag s D).updateRow (Sum.inr j) (Pi.single (Sum.inr i) 1) =
      fromBlocks (scalarBlock s) (0 : Matrix Unit ι K) (0 : Matrix ι Unit K) (D.updateRow j (Pi.single i 1)) := by
      ext a b
      rcases a with a|a <;> rcases b with b|b
      · simp [rootDiag,Matrix.updateRow]
      · simp [rootDiag,Matrix.updateRow]
      · by_cases h : a=j <;> simp [rootDiag,Matrix.updateRow,h]
      · by_cases h : a=j <;> simp [rootDiag,Matrix.updateRow,h,Pi.single_apply]
    rw [he,det_fromBlocks_zero₂₁,scalarBlock_det,← adjugate_apply]
    rfl
def rootUpper (b : Matrix Unit ι K) : Matrix (Unit⊕ι) (Unit⊕ι) K := fromBlocks 1 b 0 1
def rootLower (c : Matrix ι Unit K) : Matrix (Unit⊕ι) (Unit⊕ι) K := fromBlocks 1 0 c 1
theorem rootUpper_adj (b : Matrix Unit ι K) : (rootUpper b).adjugate=rootUpper (-b) := by
  have h : rootUpper b * rootUpper (-b)=1 := by
    simp [rootUpper,fromBlocks_multiply,fromBlocks_one]
  calc
    _ = (rootUpper b).adjugate * (rootUpper b * rootUpper (-b)) := by rw [h,Matrix.mul_one]
    _ = _ := by rw [← Matrix.mul_assoc,adjugate_mul]; simp [rootUpper]
theorem rootLower_adj (c : Matrix ι Unit K) : (rootLower c).adjugate=rootLower (-c) := by
  have h : rootLower c * rootLower (-c)=1 := by
    simp [rootLower,fromBlocks_multiply,fromBlocks_one]
  calc
    _ = (rootLower c).adjugate * (rootLower c * rootLower (-c)) := by rw [h,Matrix.mul_one]
    _ = _ := by rw [← Matrix.mul_assoc,adjugate_mul]; simp [rootLower]
theorem root_schur_factor (q s : K) (b : Matrix Unit ι K) (c : Matrix ι Unit K)
    (D E : Matrix ι ι K) (hDE : D*E=1) (hED : E*D=1)
    (hs : scalarBlock q = scalarBlock s+b*E*c) :
    fromBlocks (scalarBlock q) b c D = rootUpper (b*E)*rootDiag s D*rootLower (E*c) := by
  simp only [rootUpper,rootDiag,rootLower,fromBlocks_multiply]
  simp [hs,Matrix.mul_assoc,hED]
  rw [← Matrix.mul_assoc,hDE,Matrix.one_mul]
theorem root_schur_adj (q s : K) (b : Matrix Unit ι K) (c : Matrix ι Unit K)
    (D E : Matrix ι ι K) (hDE : D*E=1) (hED : E*D=1)
    (hs : scalarBlock q = scalarBlock s+b*E*c) :
    (fromBlocks (scalarBlock q) b c D).adjugate =
      rootLower (-(E*c))*fromBlocks (scalarBlock D.det) 0 0 (s•D.adjugate)*rootUpper (-(b*E)) := by
  rw [root_schur_factor q s b c D E hDE hED hs,adjugate_mul_distrib,adjugate_mul_distrib,
    rootDiag_adj,rootUpper_adj,rootLower_adj,Matrix.mul_assoc]
end GraphPair

#print axioms GraphPair.rootDiag
#print axioms GraphPair.rootDiag_adj
#print axioms GraphPair.rootUpper
#print axioms GraphPair.rootLower
#print axioms GraphPair.rootUpper_adj
#print axioms GraphPair.rootLower_adj
#print axioms GraphPair.root_schur_factor
#print axioms GraphPair.root_schur_adj
