import FWExact
import Mathlib.Data.Real.StarOrdered

noncomputable section
open scoped Matrix

namespace FactorWidth
open Matrix
open scoped Matrix

theorem integer_gram_A (K : Type*) [Field K] [CharZero K] :
    A K = (WZ*WZᵀ).map (Int.castRingHom K) := by
  ext a b
  simp [A,WK,Matrix.mul_apply,Matrix.transpose_apply ]

theorem real_A_posSemidef : (A ℝ).PosSemidef := by
  have h := Matrix.posSemidef_self_mul_conjTranspose (WK ℝ)
  have he : (WK ℝ)ᴴ=(WK ℝ)ᵀ := by ext a b; simp
  rw [he] at h
  exact h

theorem exact_sharp_integer_psd_witness :
    ∃ J : Matrix Row Row ℤ, A ℝ=J.map (Int.castRingHom ℝ) ∧ A ℂ=J.map (Int.castRingHom ℂ) ∧
      (A ℝ).PosSemidef ∧ Fintype.card Row=55 ∧ (A ℝ).rank=5 ∧
      RealWidthFactor 10 ∧ (∀ n,RealWidthFactor n → 10≤n) ∧
      ComplexWidthFactor 5 ∧ (∀ n,ComplexWidthFactor n → 5≤n) :=
  ⟨WZ*WZᵀ,integer_gram_A ℝ,integer_gram_A ℂ,real_A_posSemidef,exact_sharp_ratio⟩

end FactorWidth

#print axioms FactorWidth.integer_gram_A
#print axioms FactorWidth.real_A_posSemidef
#print axioms FactorWidth.exact_sharp_integer_psd_witness
