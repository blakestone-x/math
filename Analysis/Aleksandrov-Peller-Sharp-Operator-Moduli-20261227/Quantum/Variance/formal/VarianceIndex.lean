import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic.Linarith

/-!
The finite-dimensional index arguments. P sees the negative space: the
quadratic coefficient Q is nonnegative on ker P. The field is ordered
and can in particular be the real numbers. No topology is assumed here.
-/

namespace Variance
open Module

variable {K E F A : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
  [AddCommGroup E] [Module K E]
  [AddCommGroup F] [Module K F] [FiniteDimensional K F]
  [AddCommGroup A] [Module K A] [FiniteDimensional K A]

/-- Four rotations, used for the two-plane index bound. -/
theorem four_index (L : E →ₗ[K] F) (P : E →ₗ[K] A)
    (J₁ J₂ J₃ : E →ₗ[K] E) (Q : E → K)
    (nonneg : ∀ y, P y = 0 → 0 ≤ Q y)
    (neg : ∀ y, L y = 0 → y ≠ 0 →
       Q y + Q (J₁ y) + Q (J₂ y) + Q (J₃ y) < 0) :
    finrank K E ≤ finrank K F + 4 * finrank K A := by
  let W := L.prod ((P.prod (P.comp J₁)).prod ((P.comp J₂).prod (P.comp J₃)))
  have inj : Function.Injective W := by
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    intro y eq
    have h : (L y, (P y, P (J₁ y)), P (J₂ y), P (J₃ y)) = (0, (0, 0), 0, 0) := eq
    simp only [Prod.mk.injEq] at h
    obtain ⟨hL, ⟨h0,h1⟩, h2,h3⟩ := h
    by_contra ne
    exact (not_lt_of_ge (add_nonneg (add_nonneg (add_nonneg
      (nonneg _ h0) (nonneg _ h1)) (nonneg _ h2)) (nonneg _ h3))) (neg _ hL ne)
  have h := LinearMap.finrank_le_finrank_of_injective inj
  simp only [finrank_prod] at h
  omega

/-- A complex-linear derivative with a nonzero stationary residual.
L maps a variation of the chosen two factors to all three edges.
I is multiplication by i on the edge coordinates, J is the opposite
complex structure on the chosen two factors. The missing two real
directions are inserted explicitly using the residual c and I c. -/
theorem opposite_index [FiniteDimensional K E] (L : E →ₗ[K] F) (P : E →ₗ[K] A)
    (I : F →ₗ[K] F) (J : E →ₗ[K] E) (c : F) (l : F →ₗ[K] K)
    (Q : E → K) (hc : l c ≠ 0) (hi : l (I c) = 0) (hi2 : I (I c) = -c)
    (stationary : ∀ y, l (L y) = 0) (linear : ∀ y, I (L y) = L (J y))
    (nonneg : ∀ y, P y = 0 → 0 ≤ Q y)
    (neg : ∀ y, L y = 0 → y ≠ 0 → Q y + Q (J y) < 0) :
    finrank K E + 2 ≤ finrank K F + 2 * finrank K A := by
  let x := LinearMap.fst K E (K × K)
  let a := (LinearMap.fst K K K).comp (LinearMap.snd K E (K × K))
  let b := (LinearMap.snd K K K).comp (LinearMap.snd K E (K × K))
  let W := (L.comp x + a.smulRight c + b.smulRight (I c)).prod
    ((P.comp x).prod ((P.comp J).comp x))
  have inj : Function.Injective W := by
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    rintro ⟨y,s,t⟩ eq
    have h : (L y + s • c + t • I c, P y, P (J y)) = (0, 0, 0) := eq
    simp only [Prod.mk.injEq] at h
    obtain ⟨hL,h0,h1⟩ := h
    have h' := congrArg l hL
    simp only [map_add, map_smul, stationary, hi, smul_eq_mul, mul_zero, zero_add,
      add_zero, map_zero] at h'
    have hs : s = 0 := (mul_eq_zero.mp h').resolve_right hc
    subst s
    rw [zero_smul, add_zero] at hL
    have h'' := congrArg l (congrArg I hL)
    simp only [map_add, linear, stationary, map_smul, hi2, map_neg, smul_eq_mul,
      zero_add, map_zero] at h''
    have ht : t = 0 := (mul_eq_zero.mp h'').resolve_right (neg_ne_zero.mpr hc)
    subst t
    rw [zero_smul, add_zero] at hL
    have hy : y = 0 := by
      by_contra ne
      exact (not_lt_of_ge (add_nonneg (nonneg _ h0) (nonneg _ h1))) (neg _ hL ne)
    subst y
    rfl
  have h := LinearMap.finrank_le_finrank_of_injective inj
  simp only [finrank_prod, Module.finrank_self] at h
  omega

end Variance

#print axioms Variance.four_index
#print axioms Variance.opposite_index
