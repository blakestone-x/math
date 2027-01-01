import LocalUnitary
import Mathlib.Analysis.SpecialFunctions.Sqrt
open Matrix BigOperators Complex
namespace OwnChoi
noncomputable section
def schmidtVector (a b : ℝ) : QPair→ℂ := fun p =>
    if p=(0,0) then a else if p=(1,1) then b else 0
def witnessPlus : QPair→ℂ := fun p => if p=(0,1) ∨ p=(1,0) then 1 else 0
def witnessMinus : QPair→ℂ := fun p => if p=(0,1) then 1 else if p=(1,0) then -1 else 0
def basisPair (p : QPair) : QPair→ℂ := fun q => if p=q then 1 else 0
theorem partialTranspose_schmidt_eigenvectors (a b : ℝ) :
    let W := partialTranspose (rankOne (schmidtVector a b))
    W.mulVec (basisPair (0,0)) = (a^2:ℂ) • basisPair (0,0) ∧
    W.mulVec (basisPair (1,1)) = (b^2:ℂ) • basisPair (1,1) ∧
    W.mulVec witnessPlus = (a*b:ℂ) • witnessPlus ∧
    W.mulVec witnessMinus = (-(a*b):ℂ) • witnessMinus := by
  dsimp
  repeat' constructor
  all_goals
    funext p
    rcases p with ⟨i,j⟩
    fin_cases i <;> fin_cases j <;>
      simp [partialTranspose,rankOne,schmidtVector,basisPair,witnessPlus,witnessMinus,Matrix.mulVec,dotProduct,Fintype.sum_prod_type,Fin.sum_univ_two,pow_two] <;> ring
theorem four_witness_vectors_span (v : QPair→ℂ) :
    v = (v (0,0)) • basisPair (0,0)+(v (1,1)) • basisPair (1,1)+
      ((v (0,1)+v (1,0))/2) • witnessPlus+((v (0,1)-v (1,0))/2) • witnessMinus := by
  funext p
  rcases p with ⟨i,j⟩
  fin_cases i <;> fin_cases j <;>
    simp [basisPair,witnessPlus,witnessMinus] <;> ring
theorem witness_spectral_diameter_scalar (t : ℝ) (ht : 0≤t) (ht1 : t≤1) :
    let a := Real.sqrt ((1+t)/2)
    let b := Real.sqrt ((1-t)/2)
    a^2≥b^2 ∧ a^2≥a*b ∧ b^2≥-(a*b) ∧ a*b≥-(a*b) ∧
      a^2-(-(a*b))=(1+t+Real.sqrt (1-t^2))/2 := by
  dsimp
  let a := Real.sqrt ((1+t)/2)
  let b := Real.sqrt ((1-t)/2)
  have ha : 0≤a := Real.sqrt_nonneg _
  have hb : 0≤b := Real.sqrt_nonneg _
  have ha2 : a^2=(1+t)/2 := Real.sq_sqrt (by positivity)
  have hb2 : b^2=(1-t)/2 := Real.sq_sqrt (by linarith)
  have hab : b≤a := Real.sqrt_le_sqrt (by linarith)
  have hprod : a*b=Real.sqrt (1-t^2)/2 := by
    have hsq : (a*b)^2=(Real.sqrt (1-t^2)/2)^2 := by
      rw [mul_pow,ha2,hb2,div_pow,Real.sq_sqrt (by nlinarith)]
      ring
    exact (sq_eq_sq₀ (mul_nonneg ha hb) (by positivity : 0≤Real.sqrt (1-t^2)/2)).mp hsq
  change a^2≥b^2 ∧ a^2≥a*b ∧ b^2≥-(a*b) ∧ a*b≥-(a*b) ∧ a^2-(-(a*b))=_
  refine ⟨by linarith,by nlinarith [mul_le_mul_of_nonneg_left hab ha],by nlinarith [mul_nonneg ha hb],by nlinarith [mul_nonneg ha hb],?_⟩
  rw [ha2,hprod]
  ring
end
end OwnChoi

#print axioms OwnChoi.schmidtVector
#print axioms OwnChoi.witnessPlus
#print axioms OwnChoi.witnessMinus
#print axioms OwnChoi.basisPair
#print axioms OwnChoi.partialTranspose_schmidt_eigenvectors
#print axioms OwnChoi.four_witness_vectors_span
#print axioms OwnChoi.witness_spectral_diameter_scalar
