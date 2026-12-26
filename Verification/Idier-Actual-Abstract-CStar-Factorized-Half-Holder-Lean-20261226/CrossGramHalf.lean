import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Order
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Linarith

/-! Actual C*-algebra half-Hölder factorized cross-Gram stability. -/
namespace CrossGramHalf
noncomputable section

variable {A : Type*} [CStarAlgebra A] [PartialOrder A] [StarOrderedRing A]

theorem selfadjoint_norm_of_bounds [Nontrivial A] (X : A)
    (hX : IsSelfAdjoint X) (s : ℝ)
    (hlo : -(algebraMap ℝ A s) ≤ X)
    (hhi : X ≤ algebraMap ℝ A s) : ‖X‖ ≤ s := by
  have hhi' := (le_algebraMap_iff_spectrum_le hX).mp hhi
  have hlo' : algebraMap ℝ A (-s) ≤ X := by simpa only [map_neg] using hlo
  have hlo'' := (algebraMap_le_iff_le_spectrum hX).mp hlo'
  rcases CStarAlgebra.norm_or_neg_norm_mem_spectrum hX with h | h
  · exact hhi' _ h
  · have hh := hlo'' _ h
    linarith

theorem positive_square_upper (B₁ B₂ : A) (h₁ : 0 ≤ B₁) (h₂ : 0 ≤ B₂)
    (ε : ℝ) (he : 0 ≤ ε) (hE : ‖B₁^2 - B₂^2‖ ≤ ε) :
    B₁ ≤ B₂ + algebraMap ℝ A (Real.sqrt ε) := by
  let s := Real.sqrt ε
  let J : A := algebraMap ℝ A s
  have hs : 0 ≤ s := Real.sqrt_nonneg _
  have hJ : 0 ≤ J := algebraMap_nonneg A hs
  have hX : IsSelfAdjoint (B₁^2 - B₂^2) :=
    ((IsSelfAdjoint.of_nonneg h₁).pow 2).sub ((IsSelfAdjoint.of_nonneg h₂).pow 2)
  have hbound : B₁^2 - B₂^2 ≤ algebraMap ℝ A ε :=
    hX.le_algebraMap_norm_self.trans (algebraMap_mono A hE)
  have hbound' : B₁^2 ≤ B₂^2 + algebraMap ℝ A ε := by
    simpa only [add_comm] using (sub_le_iff_le_add.mp hbound)
  have hJB : 0 ≤ J * B₂ := by
    change 0 ≤ algebraMap ℝ A s * B₂
    rw [← Algebra.smul_def]
    exact smul_nonneg hs h₂
  have hBJ : B₂ * J = J * B₂ := (Algebra.commutes s B₂).symm
  have hJJ : J * J = algebraMap ℝ A ε := by
    change algebraMap ℝ A s * algebraMap ℝ A s = algebraMap ℝ A ε
    rw [← map_mul, Real.mul_self_sqrt he]
  have hshift : B₂^2 + algebraMap ℝ A ε ≤ (B₂ + J)^2 := by
    have ht : 0 ≤ J*B₂ + J*B₂ := add_nonneg hJB hJB
    calc
      B₂^2 + algebraMap ℝ A ε ≤
          B₂^2 + algebraMap ℝ A ε + (J*B₂ + J*B₂) := by exact le_add_of_nonneg_right ht
      _ = (B₂+J)^2 := by
        rw [pow_two (B₂+J), add_mul, mul_add, mul_add, hBJ, hJJ]
        rw [pow_two B₂]
        abel
  have hsqrt := CFC.sqrt_le_sqrt _ _ (hbound'.trans hshift)
  rw [CFC.sqrt_sq B₁ h₁, CFC.sqrt_sq (B₂+J) (add_nonneg h₂ hJ)] at hsqrt
  exact hsqrt

theorem positive_square_norm_bound [Nontrivial A] (B₁ B₂ : A)
    (h₁ : 0 ≤ B₁) (h₂ : 0 ≤ B₂) (ε : ℝ) (he : 0 ≤ ε)
    (hE : ‖B₁^2 - B₂^2‖ ≤ ε) :
    ‖B₁-B₂‖ ≤ Real.sqrt ε := by
  have hE' : ‖B₂^2-B₁^2‖ ≤ ε := by rwa [norm_sub_rev]
  have hhi := positive_square_upper B₁ B₂ h₁ h₂ ε he hE
  have hlo := positive_square_upper B₂ B₁ h₂ h₁ ε he hE'
  apply selfadjoint_norm_of_bounds (B₁-B₂) ((IsSelfAdjoint.of_nonneg h₁).sub
    (IsSelfAdjoint.of_nonneg h₂)) (Real.sqrt ε)
  · exact neg_le_sub_iff_le_add.mpr hlo
  · exact sub_le_iff_le_add.mpr (by simpa only [add_comm] using hhi)

theorem factorized_half_holder [Nontrivial A] (B₁ B₂ T₁ T₂ : A)
    (h₁ : 0 ≤ B₁) (h₂ : 0 ≤ B₂)
    (K ε : ℝ) (hK : 0 ≤ K) (he : 0 ≤ ε)
    (hT₁ : ‖T₁‖ ≤ K) (hT₂ : ‖T₂‖ ≤ K)
    (hF : ‖B₁^2-B₂^2‖ ≤ ε)
    (hG : ‖B₁^2*T₁ - B₂^2*T₂‖ ≤ ε) :
    ‖B₁*T₁ - B₂*T₂‖ ≤ (Real.sqrt (2*K*(1+K)) + K)*Real.sqrt ε := by
  let U := T₁-T₂
  have hU : ‖U‖ ≤ 2*K := by
    calc
      ‖U‖ ≤ ‖T₁‖+‖T₂‖ := norm_sub_le _ _
      _ ≤ 2*K := by linarith
  have halg : B₁^2*U = (B₁^2*T₁-B₂^2*T₂) - (B₁^2-B₂^2)*T₂ := by
    dsimp [U]
    noncomm_ring
  have hFU : ‖B₁^2*U‖ ≤ (1+K)*ε := by
    rw [halg]
    calc
      _ ≤ ‖B₁^2*T₁-B₂^2*T₂‖ + ‖(B₁^2-B₂^2)*T₂‖ := norm_sub_le _ _
      _ ≤ ε + ‖B₁^2-B₂^2‖ * ‖T₂‖ := add_le_add hG (norm_mul_le _ _)
      _ ≤ ε + ε*K := add_le_add (le_refl _) (mul_le_mul hF hT₂ (norm_nonneg _) he)
      _ = (1+K)*ε := by ring
  have hsq : ‖B₁*U‖^2 = ‖star U * (B₁^2*U)‖ := by
    rw [pow_two, ← CStarRing.norm_star_mul_self, star_mul,
      (IsSelfAdjoint.of_nonneg h₁).star_eq, pow_two]
    simp only [mul_assoc]
  have hsqle : ‖B₁*U‖^2 ≤ 2*K*(1+K)*ε := by
    rw [hsq]
    calc
      _ ≤ ‖star U‖ * ‖B₁^2*U‖ := norm_mul_le _ _
      _ ≤ (2*K)*((1+K)*ε) := by
        rw [norm_star]
        exact mul_le_mul hU hFU (norm_nonneg _) (by positivity)
      _ = 2*K*(1+K)*ε := by ring
  have hBU : ‖B₁*U‖ ≤ Real.sqrt (2*K*(1+K))*Real.sqrt ε := by
    rw [← Real.sqrt_mul (by positivity)]
    exact (Real.le_sqrt (norm_nonneg _) (by positivity)).mpr hsqle
  have hB := positive_square_norm_bound B₁ B₂ h₁ h₂ ε he hF
  have hsplit : B₁*T₁-B₂*T₂ = B₁*U+(B₁-B₂)*T₂ := by
    dsimp [U]
    noncomm_ring
  rw [hsplit]
  calc
    _ ≤ ‖B₁*U‖ + ‖(B₁-B₂)*T₂‖ := norm_add_le _ _
    _ ≤ Real.sqrt (2*K*(1+K))*Real.sqrt ε + ‖B₁-B₂‖*‖T₂‖ :=
      add_le_add hBU (norm_mul_le _ _)
    _ ≤ Real.sqrt (2*K*(1+K))*Real.sqrt ε + Real.sqrt ε*K :=
      add_le_add (le_refl _) (mul_le_mul hB hT₂ (norm_nonneg _) (Real.sqrt_nonneg _))
    _ = (Real.sqrt (2*K*(1+K))+K)*Real.sqrt ε := by ring

#print axioms selfadjoint_norm_of_bounds
#print axioms positive_square_upper
#print axioms positive_square_norm_bound
#print axioms factorized_half_holder
end
end CrossGramHalf
