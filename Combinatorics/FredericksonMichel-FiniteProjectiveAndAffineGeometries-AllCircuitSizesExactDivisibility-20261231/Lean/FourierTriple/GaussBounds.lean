import FourierTriple
import Mathlib.NumberTheory.GaussSum
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic
namespace GaussBounds
open scoped BigOperators
open Finset

variable {F : Type*} [Field F] [Fintype F]

theorem mulChar_norm_unit (χ : MulChar F ℂ) (x : F) (hx : x ≠ 0) : ‖χ x‖ = 1 := by
  classical
  let u : Fˣ := Units.mk0 x hx
  have h := congrArg (fun a : Fˣ => (a : F)) (pow_card_eq_one (x := u))
  have hp0 : x ^ Fintype.card Fˣ = 1 := by
    exact_mod_cast h
  have hp : χ x ^ Fintype.card Fˣ = 1 := by
    rw [←map_pow χ,hp0,MulChar.map_one]
  have hh := congrArg norm hp
  rw [norm_pow,norm_one] at hh
  apply (pow_left_inj₀ (norm_nonneg _) (by norm_num : (0:ℝ)≤1)
    (ne_of_gt (Fintype.card_pos (α := Fˣ)))).mp
  simpa using hh

theorem mulChar_inv_conj (χ : MulChar F ℂ) (x : F) :
    χ⁻¹ x = (starRingEnd ℂ) (χ x) := by
  by_cases hx : x = 0
  · rw [hx,MulChar.map_zero,MulChar.map_zero,map_zero]
  · rw [MulChar.inv_apply_eq_inv']
    exact Complex.inv_eq_conj (mulChar_norm_unit χ x hx)

theorem addChar_inv_conj (ψ : AddChar F ℂ) (x : F) :
    ψ⁻¹ x = (starRingEnd ℂ) (ψ x) := by
  rw [AddChar.inv_apply, AddChar.map_neg_eq_inv]
  exact AddChar.inv_apply_eq_conj ψ x

theorem gauss_conj (χ : MulChar F ℂ) (ψ : AddChar F ℂ) :
    (starRingEnd ℂ) (gaussSum χ ψ) = gaussSum χ⁻¹ ψ⁻¹ := by
  simp only [gaussSum,map_sum,map_mul,mulChar_inv_conj,addChar_inv_conj]

/-- The exact classical Gauss magnitude, directly from Mathlib's Gauss
product identity and the complex conjugation conversion proved above. -/
theorem gauss_normSq (χ : MulChar F ℂ) (ψ : AddChar F ℂ)
    (hχ : χ ≠ 1) (hψ : ψ ≠ 1) :
    Complex.normSq (gaussSum χ ψ) = (Fintype.card F : ℝ) := by
  have h := gaussSum_mul_gaussSum_eq_card hχ (AddChar.IsPrimitive.of_ne_one hψ)
  rw [←gauss_conj,Complex.mul_conj] at h
  exact_mod_cast h

theorem gauss_one_mulChar (ψ : AddChar F ℂ) (hψ : ψ ≠ 1) :
    gaussSum (1 : MulChar F ℂ) ψ = -1 := by
  classical
  have hsum : ∑ x : F, ψ x = 0 := AddChar.sum_eq_zero_of_ne_one hψ
  have he := Finset.sum_erase_add Finset.univ (fun x : F => ψ x)
    (Finset.mem_univ (0:F))
  change (∑ x ∈ (Finset.univ : Finset F).erase 0, ψ x) + ψ 0 = ∑ x,ψ x at he
  rw [hsum,AddChar.map_zero_eq_one] at he
  have hcalc : gaussSum (1 : MulChar F ℂ) ψ =
      ∑ x ∈ (Finset.univ : Finset F).erase 0, ψ x := by
    unfold gaussSum
    have hh := Finset.sum_erase_add Finset.univ
      (fun x : F => (1 : MulChar F ℂ) x * ψ x) (Finset.mem_univ (0:F))
    change (∑ x ∈ (Finset.univ : Finset F).erase 0, (1 : MulChar F ℂ) x*ψ x) +
      (1 : MulChar F ℂ) 0*ψ 0 = ∑ x, (1 : MulChar F ℂ) x*ψ x at hh
    rw [MulChar.map_zero,zero_mul,add_zero] at hh
    rw [←hh]
    apply Finset.sum_congr rfl
    intro x hx
    rw [MulChar.one_apply ((isUnit_iff_ne_zero).mpr (Finset.mem_erase.mp hx).1),one_mul]
  rw [hcalc]
  exact eq_neg_of_add_eq_zero_left he

theorem gauss_one_addChar (χ : MulChar F ℂ) (hχ : χ ≠ 1) :
    gaussSum χ (1 : AddChar F ℂ) = 0 := by
  simp [gaussSum,MulChar.sum_eq_zero_of_ne_one hχ]

theorem gauss_normSq_bound (χ : MulChar F ℂ) (ψ : AddChar F ℂ)
    (h : χ ≠ 1 ∨ ψ ≠ 1) :
    Complex.normSq (gaussSum χ ψ) ≤ (Fintype.card F : ℝ) := by
  by_cases hχ : χ = 1
  · have hψ := h.resolve_left (not_not.mpr hχ)
    subst χ
    rw [gauss_one_mulChar ψ hψ]
    simp [Complex.normSq_apply]
    exact_mod_cast (Nat.succ_le_of_lt (Fintype.card_pos (α := F)) : 1 ≤ Fintype.card F)
  · by_cases hψ : ψ = 1
    · subst ψ
      rw [gauss_one_addChar χ hχ]
      simp
    · exact (gauss_normSq χ ψ hχ hψ).le

theorem gauss_norm_bound (χ : MulChar F ℂ) (ψ : AddChar F ℂ)
    (h : χ ≠ 1 ∨ ψ ≠ 1) :
    ‖gaussSum χ ψ‖ ≤ Real.sqrt (Fintype.card F) := by
  have hh := gauss_normSq_bound χ ψ h
  rw [Complex.normSq_eq_norm_sq] at hh
  have hp := Real.sqrt_le_sqrt hh
  simpa [Real.sqrt_sq_eq_abs,abs_of_nonneg (norm_nonneg _)] using hp


section Cosets
variable {Q Ξ : Type*} [AddCommGroup Q] [Fintype Q] [DecidableEq Q] [Fintype Ξ]
variable (D : FourierTriple.DualSystem (G := Q) (Ξ := Ξ))

noncomputable def mulCoeff (χ : MulChar F ℂ) (c : F) (j : ℕ) : ℂ :=
  (χ c)⁻¹ ^ j

noncomputable def mulIndicator (χ : MulChar F ℂ) (c x : F) : ℂ := by
  classical
  exact if x ≠ 0 ∧ χ x = χ c then 1 else 0

omit [Fintype F] in
theorem mulChar_power_at_unit (χ : MulChar F ℂ) {x : F} (hx : x ≠ 0) (j : ℕ) :
    (χ^j) x = χ x^j := by
  by_cases hj : j = 0
  · subst j
    rw [pow_zero,pow_zero,MulChar.one_apply (isUnit_iff_ne_zero.mpr hx)]
  · exact MulChar.pow_apply' χ hj x

theorem multiplicative_indicator_expansion
    (χ : MulChar F ℂ) (k : ℕ) (_hk : 0 < k) (hχ : χ^k = 1)
    (c : F) (hc : c ≠ 0) (x : F) :
    ∑ j : Fin k, mulCoeff χ c j * (χ^(j:ℕ)) x = (k : ℂ) * mulIndicator χ c x := by
  classical
  by_cases hx : x = 0
  · subst x
    simp [mulIndicator,MulChar.map_zero]
  · have hcx : χ c ≠ 0 := by
      intro hz
      simpa [hz] using mulChar_norm_unit χ c hc
    have hxpow : χ x ^ k = 1 := by rw [←mulChar_power_at_unit χ hx,hχ,MulChar.one_apply (isUnit_iff_ne_zero.mpr hx)]
    have hcpow : χ c ^ k = 1 := by rw [←mulChar_power_at_unit χ hc,hχ,MulChar.one_apply (isUnit_iff_ne_zero.mpr hc)]
    let z := χ x / χ c
    have hz : z^k=1 := by simp [z,div_pow,hxpow,hcpow]
    have hterms (j : Fin k) : mulCoeff χ c j * (χ^(j:ℕ)) x = z^(j:ℕ) := by
      rw [mulChar_power_at_unit χ hx]
      simp [mulCoeff,z,div_eq_mul_inv,mul_pow,mul_comm]
    simp_rw [hterms]
    rw [Fin.sum_univ_eq_sum_range]
    by_cases he : χ x = χ c
    · simp [z,he,hcx,mulIndicator,hx]
    · have hz1 : z ≠ 1 := by simpa [z,div_eq_one_iff_eq hcx] using he
      rw [geom_sum_eq hz1,hz,sub_self,zero_div]
      simp [mulIndicator,hx,he]

theorem dual_zero (t : Ξ) : D.char t 0 = 1 := by
  have h := D.add t 0 0
  rw [add_zero] at h
  have hne : D.char t 0 ≠ 0 := by
    intro hz
    simpa [hz] using D.unit t 0
  apply mul_left_cancel₀ hne
  simpa using h.symm

noncomputable def pullChar (π : F →+ Q) (t : Ξ) : AddChar F ℂ where
  toFun x := D.char t (π x)
  map_zero_eq_one' := by rw [map_zero,dual_zero D]
  map_add_eq_mul' x y := by rw [map_add,D.add]

noncomputable def addCoeff (b : Q) (t : Ξ) : ℂ := D.char t (-b)

noncomputable def affIndicator (π : F →+ Q) (b : Q) (x : F) : ℂ :=
  if π x = b then 1 else 0

omit [Fintype F] in
theorem affine_indicator_expansion (π : F →+ Q) (b : Q) (x : F) :
    ∑ t : Ξ, addCoeff D b t * pullChar D π t x =
      (Fintype.card Q : ℂ) * affIndicator π b x := by
  simp only [addCoeff,pullChar,AddChar.coe_mk,←D.add]
  rw [D.orthogonality]
  by_cases h : π x = b
  · simp [h,affIndicator]
  · have hn : -b + π x ≠ 0 := by
      intro he
      apply h
      exact sub_eq_zero.mp (by simpa [sub_eq_add_neg,add_comm] using he)
    simp [affIndicator,h,hn]

noncomputable def cosetWeight (χ : MulChar F ℂ) (c : F) (π : F →+ Q)
    (b : Q) (ψ : AddChar F ℂ) : ℂ :=
  ∑ x : F, mulIndicator χ c x * affIndicator π b x * ψ x

/-- Exact character expansion of a multiplicative coset intersected with an
    affine additive-quotient fiber, tested by an additive character. -/
theorem coset_weight_expansion
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (c : F) (hc : c ≠ 0) (π : F →+ Q) (b : Q) (ψ : AddChar F ℂ) :
    (k : ℂ) * (Fintype.card Q : ℂ) * cosetWeight χ c π b ψ =
      ∑ j : Fin k, ∑ t : Ξ, mulCoeff χ c j * addCoeff D b t *
        gaussSum (χ^(j:ℕ)) (ψ * pullChar D π t) := by
  classical
  calc
    _ = ∑ x : F, ((k:ℂ)*mulIndicator χ c x) *
        ((Fintype.card Q:ℂ)*affIndicator π b x) * ψ x := by
      simp only [cosetWeight,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro x hx
      ring
    _ = ∑ x : F, (∑ j : Fin k, mulCoeff χ c j * (χ^(j:ℕ)) x) *
        (∑ t : Ξ, addCoeff D b t * pullChar D π t x) * ψ x := by
      simp_rw [multiplicative_indicator_expansion χ k hk hχ c hc,
        affine_indicator_expansion D π b]
    _ = _ := by
      simp only [gaussSum,AddChar.mul_apply,Finset.sum_mul,Finset.mul_sum]
      rw [Finset.sum_comm (s := (Finset.univ : Finset F)) (t := (Finset.univ : Finset Ξ))]
      calc
        _ = ∑ t : Ξ, ∑ j : Fin k, ∑ x : F,
            mulCoeff χ c j * (χ^(j:ℕ)) x * (addCoeff D b t * pullChar D π t x) * ψ x := by
          apply Finset.sum_congr rfl
          intro t ht
          rw [Finset.sum_comm]
        _ = _ := by
          rw [Finset.sum_comm (s := (Finset.univ : Finset Ξ)) (t := (Finset.univ : Finset (Fin k)))]
          apply Finset.sum_congr rfl
          intro j hj
          apply Finset.sum_congr rfl
          intro t ht
          apply Finset.sum_congr rfl
          intro x hx
          ring


include D in
theorem card_dual : Fintype.card Ξ = Fintype.card Q := by
  have h := D.orthogonality 0
  simp only [dual_zero D,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one,
    if_true] at h
  exact_mod_cast h

omit [Fintype F] in
theorem pull_nontrivial_of_kernel
    (π : F →+ Q) (ψ : AddChar F ℂ) (t : Ξ)
    (h : ∃ x : F, π x = 0 ∧ ψ x ≠ 1) :
    ψ * pullChar D π t ≠ 1 := by
  obtain ⟨x,hx,hn⟩ := h
  intro hh
  have he := DFunLike.congr_fun hh x
  simp only [AddChar.mul_apply,pullChar,AddChar.coe_mk,AddChar.one_apply,hx,
    dual_zero D,mul_one] at he
  exact hn he

theorem mulCoeff_norm (χ : MulChar F ℂ) (c : F) (hc : c ≠ 0) (j : ℕ) :
    ‖mulCoeff χ c j‖ = 1 := by
  simp [mulCoeff,norm_pow,norm_inv,mulChar_norm_unit χ c hc]

include D in
theorem coset_fourier_bound
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (c : F) (hc : c ≠ 0) (π : F →+ Q) (b : Q) (ψ : AddChar F ℂ)
    (h : ∃ x : F, π x = 0 ∧ ψ x ≠ 1) :
    ‖cosetWeight χ c π b ψ‖ ≤ Real.sqrt (Fintype.card F) := by
  classical
  have hn :
      ‖(k : ℂ) * (Fintype.card Q : ℂ) * cosetWeight χ c π b ψ‖ ≤
        (k : ℝ) * (Fintype.card Q : ℝ) * Real.sqrt (Fintype.card F) := by
    rw [coset_weight_expansion D χ k hk hχ c hc π b ψ]
    calc
      _ ≤ ∑ j : Fin k, ‖∑ t : Ξ, mulCoeff χ c j * addCoeff D b t *
        gaussSum (χ^(j:ℕ)) (ψ * pullChar D π t)‖ := norm_sum_le _ _
      _ ≤ ∑ j : Fin k, ∑ t : Ξ, ‖mulCoeff χ c j * addCoeff D b t *
        gaussSum (χ^(j:ℕ)) (ψ * pullChar D π t)‖ := by
        apply Finset.sum_le_sum
        intro j hj
        exact norm_sum_le _ _
      _ ≤ ∑ _ : Fin k, ∑ _ : Ξ, Real.sqrt (Fintype.card F) := by
        apply Finset.sum_le_sum
        intro j hj
        apply Finset.sum_le_sum
        intro t ht
        simp only [norm_mul,mulCoeff_norm χ c hc,addCoeff,D.unit,one_mul]
        exact gauss_norm_bound _ _ (Or.inr (pull_nontrivial_of_kernel D π ψ t h))
      _ = _ := by simp [nsmul_eq_mul,card_dual D,mul_assoc]
  simp only [norm_mul,Complex.norm_natCast] at hn
  by_contra! hbad
  have hpos : (0:ℝ) < (k:ℝ)*(Fintype.card Q:ℝ) := by positivity
  exact (not_lt_of_ge hn) (mul_lt_mul_of_pos_left hbad hpos)

end Cosets
end GaussBounds

#print axioms GaussBounds.mulChar_norm_unit
#print axioms GaussBounds.mulChar_inv_conj
#print axioms GaussBounds.addChar_inv_conj
#print axioms GaussBounds.gauss_conj
#print axioms GaussBounds.gauss_normSq
#print axioms GaussBounds.gauss_one_mulChar
#print axioms GaussBounds.gauss_one_addChar
#print axioms GaussBounds.gauss_normSq_bound
#print axioms GaussBounds.gauss_norm_bound
#print axioms GaussBounds.mulCoeff
#print axioms GaussBounds.mulIndicator
#print axioms GaussBounds.mulChar_power_at_unit
#print axioms GaussBounds.multiplicative_indicator_expansion
#print axioms GaussBounds.dual_zero
#print axioms GaussBounds.pullChar
#print axioms GaussBounds.addCoeff
#print axioms GaussBounds.affIndicator
#print axioms GaussBounds.affine_indicator_expansion
#print axioms GaussBounds.cosetWeight
#print axioms GaussBounds.coset_weight_expansion
#print axioms GaussBounds.card_dual
#print axioms GaussBounds.pull_nontrivial_of_kernel
#print axioms GaussBounds.mulCoeff_norm
#print axioms GaussBounds.coset_fourier_bound
