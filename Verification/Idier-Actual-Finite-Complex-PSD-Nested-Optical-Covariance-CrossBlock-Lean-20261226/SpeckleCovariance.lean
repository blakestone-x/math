import Mathlib.Analysis.Matrix.Order

/-! Actual finite nested-support optical covariance identification. -/
open Matrix
open scoped MatrixOrder ComplexOrder
namespace SpeckleCovariance
noncomputable section
set_option linter.unusedSectionVars false

variable {n m p : Type*} [Fintype n] [DecidableEq n]
  [Fintype m] [Fintype p]

abbrev Sq := Matrix n n ℂ

def observation (H : Matrix m n ℂ) (R Q : Matrix n n ℂ) : Matrix m m ℂ :=
  H * R * Q * Q * R * Hᴴ

def compressed (P R Q : Matrix n n ℂ) : Matrix n n ℂ :=
  P * R * Q

def innerBlock (R Q : Matrix n n ℂ) : Matrix n n ℂ :=
  Q * R * Q

def covBlock (P R Q : Matrix n n ℂ) : Matrix n n ℂ :=
  P * R * Q * Q * R * P

theorem innerBlock_psd (R Q : Matrix n n ℂ)
    (hR : R.PosSemidef) (hQ : Q.IsHermitian) :
    (innerBlock R Q).PosSemidef := by
  simpa only [innerBlock, hQ.eq] using hR.conjTranspose_mul_mul_same Q

theorem covBlock_factorization (P R Q : Matrix n n ℂ)
    (hP : P.IsHermitian) (hR : R.IsHermitian) (hQ : Q.IsHermitian) :
    covBlock P R Q = compressed P R Q * (compressed P R Q)ᴴ := by
  simp only [covBlock, compressed, conjTranspose_mul, hP.eq, hR.eq, hQ.eq, Matrix.mul_assoc]

theorem inner_square (P R Q : Matrix n n ℂ)
    (hPQ : P * Q = Q) (hQP : Q * P = Q) :
    Q * covBlock P R Q * Q = innerBlock R Q * innerBlock R Q := by
  simp only [covBlock, innerBlock]
  calc
    Q * (P * R * Q * Q * R * P) * Q =
        (Q * P) * R * Q * Q * R * (P * Q) := by
          simp only [Matrix.mul_assoc]
    _ = Q * R * Q * (Q * R * Q) := by
      rw [hQP, hPQ]
      simp only [Matrix.mul_assoc]

theorem cross_block (P R Q : Matrix n n ℂ)
    (hP : P.IsHermitian) (hR : R.IsHermitian) (hQ : Q.IsHermitian)
    (hQP : Q * P = Q) :
    Q * covBlock P R Q = innerBlock R Q * (compressed P R Q)ᴴ := by
  simp only [covBlock, innerBlock, compressed, conjTranspose_mul, hP.eq, hR.eq, hQ.eq]
  simp only [← Matrix.mul_assoc, hQP]

theorem psd_square_injective (B₁ B₂ : Matrix n n ℂ)
    (h₁ : B₁.PosSemidef) (h₂ : B₂.PosSemidef)
    (h : B₁ * B₁ = B₂ * B₂) : B₁ = B₂ := by
  have hsq : B₁ ^ 2 = B₂ ^ 2 := by simpa only [pow_two] using h
  rw [← CFC.sqrt_sq B₁ h₁.nonneg, ← CFC.sqrt_sq B₂ h₂.nonneg, hsq]

theorem psd_sandwich_null (R Q : Matrix n n ℂ) (X : Matrix n p ℂ)
    (hR : R.PosSemidef) (hQ : Q.IsHermitian)
    (h : innerBlock R Q * X = 0) : R * Q * X = 0 := by
  ext i j
  let x := X.col j
  have hz : innerBlock R Q *ᵥ x = 0 := by
    funext a
    change (innerBlock R Q * X) a j = 0
    rw [h]
    rfl
  have hq : Q *ᵥ (R *ᵥ (Q *ᵥ x)) = 0 := by
    simpa only [Matrix.mulVec_mulVec, innerBlock, Matrix.mul_assoc] using hz
  have hquad : star (Q *ᵥ x) ⬝ᵥ (R *ᵥ (Q *ᵥ x)) = 0 := by
    rw [Matrix.star_mulVec, hQ.eq, ← Matrix.dotProduct_mulVec, hq, dotProduct_zero]
  have hv := (hR.dotProduct_mulVec_zero_iff (Q *ᵥ x)).mp hquad
  change ((R * Q) *ᵥ x) i = 0
  rw [← Matrix.mulVec_mulVec, hv]
  rfl

theorem covariance_cross_unique (P Q R₁ R₂ : Matrix n n ℂ)
    (hP : P.IsHermitian) (hQ : Q.IsHermitian)
    (h₁ : R₁.PosSemidef) (h₂ : R₂.PosSemidef)
    (hPQ : P * Q = Q) (hQP : Q * P = Q)
    (hC : covBlock P R₁ Q = covBlock P R₂ Q) :
    compressed P R₁ Q = compressed P R₂ Q := by
  let A₁ := compressed P R₁ Q
  let A₂ := compressed P R₂ Q
  let B₁ := innerBlock R₁ Q
  let B₂ := innerBlock R₂ Q
  have hBsq : B₁ * B₁ = B₂ * B₂ := by
    rw [← inner_square P R₁ Q hPQ hQP, ← inner_square P R₂ Q hPQ hQP, hC]
  have hB : B₁ = B₂ := psd_square_injective _ _
    (innerBlock_psd _ _ h₁ hQ) (innerBlock_psd _ _ h₂ hQ) hBsq
  have hG : B₁ * A₁ᴴ = B₂ * A₂ᴴ := by
    rw [← cross_block P R₁ Q hP h₁.isHermitian hQ hQP,
      ← cross_block P R₂ Q hP h₂.isHermitian hQ hQP, hC]
  let X := A₁ᴴ - A₂ᴴ
  have hn₁ : B₁ * X = 0 := by
    rw [show X = A₁ᴴ - A₂ᴴ from rfl, Matrix.mul_sub, hG, hB, sub_self]
  have hn₂ : B₂ * X = 0 := hB ▸ hn₁
  have hnull₁ := psd_sandwich_null R₁ Q X h₁ hQ hn₁
  have hnull₂ := psd_sandwich_null R₂ Q X h₂ hQ hn₂
  have hA₁ : A₁ * X = 0 := by
    change (P * R₁ * Q) * X = 0
    rw [Matrix.mul_assoc P R₁ Q, Matrix.mul_assoc P, hnull₁, Matrix.mul_zero]
  have hA₂ : A₂ * X = 0 := by
    change (P * R₂ * Q) * X = 0
    rw [Matrix.mul_assoc P R₂ Q, Matrix.mul_assoc P, hnull₂, Matrix.mul_zero]
  have hXX : Xᴴ * X = 0 := by
    change (A₁ᴴ - A₂ᴴ)ᴴ * X = 0
    simp only [conjTranspose_sub, conjTranspose_conjTranspose, Matrix.sub_mul, hA₁, hA₂, sub_self]
  have hX : X = 0 := conjTranspose_mul_self_eq_zero.mp hXX
  exact conjTranspose_injective (sub_eq_zero.mp hX)

theorem deconvolved_covariance (H : Matrix m n ℂ) (L : Matrix n m ℂ)
    (P R Q : Matrix n n ℂ) (hLH : L * H = P) (hP : P.IsHermitian) :
    L * observation H R Q * Lᴴ = covBlock P R Q := by
  simp only [observation, covBlock, ← Matrix.mul_assoc, hLH]
  have hHP : Hᴴ * Lᴴ = P := by rw [← conjTranspose_mul, hLH, hP.eq]
  simp only [Matrix.mul_assoc, hHP]

theorem nested_observation_unique (H : Matrix m n ℂ) (L : Matrix n m ℂ)
    (P Q R₁ R₂ : Matrix n n ℂ)
    (hLH : L * H = P) (hP : P.IsHermitian) (hQ : Q.IsHermitian)
    (h₁ : R₁.PosSemidef) (h₂ : R₂.PosSemidef)
    (hPQ : P * Q = Q) (hQP : Q * P = Q)
    (h : observation H R₁ Q = observation H R₂ Q) :
    compressed P R₁ Q = compressed P R₂ Q := by
  apply covariance_cross_unique P Q R₁ R₂ hP hQ h₁ h₂ hPQ hQP
  rw [← deconvolved_covariance H L P R₁ Q hLH hP,
    ← deconvolved_covariance H L P R₂ Q hLH hP, h]

theorem observation_factorization_iff (H : Matrix m n ℂ) (L : Matrix n m ℂ)
    (P Q R₁ R₂ : Matrix n n ℂ)
    (hLH : L * H = P) (hHP : H * P = H)
    (hP : P.IsHermitian) (hQ : Q.IsHermitian)
    (h₁ : R₁.PosSemidef) (h₂ : R₂.PosSemidef)
    (hPQ : P * Q = Q) (hQP : Q * P = Q) :
    observation H R₁ Q = observation H R₂ Q ↔
      compressed P R₁ Q = compressed P R₂ Q := by
  constructor
  · exact nested_observation_unique H L P Q R₁ R₂ hLH hP hQ h₁ h₂ hPQ hQP
  · intro h
    have hA (R : Matrix n n ℂ) : H * compressed P R Q = H * R * Q := by
      simp only [compressed, ← Matrix.mul_assoc, hHP]
    have hF (R : Matrix n n ℂ) (hR : R.IsHermitian) :
        observation H R Q = (H * compressed P R Q) * (H * compressed P R Q)ᴴ := by
      rw [hA]
      simp only [observation, conjTranspose_mul, hR.eq, hQ.eq, Matrix.mul_assoc]
    rw [hF R₁ h₁.isHermitian, hF R₂ h₂.isHermitian, h]

#print axioms observation_factorization_iff
#print axioms innerBlock_psd
#print axioms covBlock_factorization
#print axioms inner_square
#print axioms cross_block
#print axioms psd_square_injective
#print axioms psd_sandwich_null
#print axioms covariance_cross_unique
#print axioms deconvolved_covariance
#print axioms nested_observation_unique
end
end SpeckleCovariance
