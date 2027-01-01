import PairBorderAll
open Matrix
open scoped BigOperators

namespace GraphPair
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {R : Type*} [CommRing R]
def pencil (A B : Matrix ι ι R) (z : R) : Matrix ι ι R := z^2 • 1 - z • A - B
def companion (A B : Matrix ι ι R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks A B 1 0
def spectralBlock (A B : Matrix ι ι R) (z : R) : Matrix (ι⊕ι) (ι⊕ι) R :=
  fromBlocks (z • 1 - A) (-B) (-1) (z • 1)
omit [Fintype ι] in
theorem spectralBlock_eq (A B : Matrix ι ι R) (z : R) :
    spectralBlock A B z = z • 1 - companion A B := by
  ext i j
  rcases i with i|i <;> rcases j with j|j <;> simp [spectralBlock,companion,Matrix.one_apply]
def upper (V : Matrix ι ι R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks 1 V 0 1
def lower (V : Matrix ι ι R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks 1 0 V 1
theorem upper_det (V : Matrix ι ι R) : (upper V).det=1 := by simp [upper]
theorem lower_det (V : Matrix ι ι R) : (lower V).det=1 := by simp [lower]
def rotation : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks 0 (-1) 1 0
theorem rotation_fact : (rotation : Matrix (ι⊕ι) (ι⊕ι) R) =
    upper (-1 : Matrix ι ι R) * lower 1 * upper (-1) := by
  simp [rotation,upper,lower,fromBlocks_multiply]
theorem rotation_det : (rotation : Matrix (ι⊕ι) (ι⊕ι) R).det=1 := by
  rw [rotation_fact,det_mul,det_mul,upper_det,lower_det]
  simp
theorem spectral_elimination (A B : Matrix ι ι R) (z : R) :
    upper (z • 1-A) * spectralBlock A B z * rotation = fromBlocks (pencil A B z) 0 (z • 1) 1 := by
  simp [upper,spectralBlock,rotation,fromBlocks_multiply,pencil,sub_eq_add_neg,add_comm,add_left_comm,smul_smul,pow_two]
theorem companion_det (A B : Matrix ι ι R) (z : R) :
    (z • 1 - companion A B).det = (pencil A B z).det := by
  have h := congrArg Matrix.det (spectral_elimination A B z)
  rw [det_mul,det_mul,upper_det,rotation_det,one_mul,mul_one,det_fromBlocks_zero₁₂,det_one,mul_one,spectralBlock_eq] at h
  exact h
omit [Fintype ι] in
theorem pencil_scale (A B : Matrix ι ι R) (r z : R) :
    pencil (r•A) (r^2•B) (r*z) = r^2 • pencil A B z := by
  unfold pencil
  simp only [smul_sub,smul_smul]
  rw [show (r*z)^2=r^2*z^2 by ring,show r*z*r=r^2*z by ring]
theorem determinant_scale (A B : Matrix ι ι R) (r z : R) :
    (pencil (r•A) (r^2•B) (r*z)).det = r^(2*Fintype.card ι)*(pencil A B z).det := by
  rw [pencil_scale,det_smul,← pow_mul]
def scaleMatrix (r : R) : Matrix (ι⊕ι) (ι⊕ι) R := fromBlocks (r•1) 0 0 1
theorem weighted_intertwining (A B : Matrix ι ι R) (r : R) :
    companion (r•A) (r^2•B) * scaleMatrix r = scaleMatrix r * (r • companion A B) := by
  simp [companion,scaleMatrix,fromBlocks_smul,fromBlocks_multiply,smul_smul,pow_two]
end GraphPair

#print axioms GraphPair.pencil
#print axioms GraphPair.companion
#print axioms GraphPair.spectralBlock
#print axioms GraphPair.spectralBlock_eq
#print axioms GraphPair.upper
#print axioms GraphPair.lower
#print axioms GraphPair.upper_det
#print axioms GraphPair.lower_det
#print axioms GraphPair.rotation
#print axioms GraphPair.rotation_fact
#print axioms GraphPair.rotation_det
#print axioms GraphPair.spectral_elimination
#print axioms GraphPair.companion_det
#print axioms GraphPair.pencil_scale
#print axioms GraphPair.determinant_scale
#print axioms GraphPair.scaleMatrix
#print axioms GraphPair.weighted_intertwining
