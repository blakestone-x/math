import AllIntegral
import Laurent
noncomputable section
namespace Orthoscheme
open Complex
theorem phase_norm_one {x : ℂ} (h : ∃ n : ℕ, 0 < n ∧ x^n=1) : ‖x‖=1 := by
  obtain ⟨n,hn,he⟩ := h
  have h' := congrArg norm he
  simp only [norm_pow,norm_one] at h'
  by_contra h
  rcases lt_or_gt_of_ne h with hlt|hgt
  · have H := pow_lt_pow_left₀ hlt (norm_nonneg x) hn.ne'
    rw [h',one_pow] at H
    exact (lt_irrefl _ H)
  · have H := pow_lt_pow_left₀ hgt (zero_le_one : (0:ℝ)≤1) hn.ne'
    rw [h',one_pow] at H
    exact (lt_irrefl _ H)
theorem numberfield_laurent_root_of_unity {K : Type*} [Field K] [NumberField K]
    {x e f : K} {P Q : ℤ} {L : ℕ} (hL : 0 < L) (hx : x ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (hM : L < P.natAbs+Q.natAbs)
    (he : ∃ n : ℕ, 0 < n ∧ e^n=1) (hf : ∃ n : ℕ, 0 < n ∧ f^n=1)
    (hcos : 2*csum (x^L) = -sdiff (e*x^(-P))*sdiff (f*x^(-Q)))
    (hsin : 2*sdiff (x^L) = ((P:K)/L)*csum (e*x^(-P))*sdiff (f*x^(-Q)) +
        ((Q:K)/L)*sdiff (e*x^(-P))*csum (f*x^(-Q))) :
    ∃ n : ℕ, 0 < n ∧ x^n=1 := by
  suffices h : ∀ σ : K →+* ℂ, ‖σ x‖=1 by
    obtain ⟨n,hn,hh⟩ := NumberField.Embeddings.pow_eq_one_of_norm_eq_one K ℂ (laurent_integral hx hP hQ hM he hf hcos) h
    exact ⟨n,hn,hh⟩
  intro σ
  have he' : ‖σ e‖=1 := by
    obtain ⟨n,hn,h⟩ := he
    exact phase_norm_one ⟨n,hn,by simpa using congrArg σ h⟩
  have hf' : ‖σ f‖=1 := by
    obtain ⟨n,hn,h⟩ := hf
    exact phase_norm_one ⟨n,hn,by simpa using congrArg σ h⟩
  have hM' : (L:ℝ) < |(P:ℝ)|+|(Q:ℝ)| := by
    have h : (L:ℝ) < (P.natAbs:ℝ)+(Q.natAbs:ℝ) := by exact_mod_cast hM
    simpa only [Nat.cast_natAbs,Int.cast_abs] using h
  apply laurent_norm_one hL hP hQ hM' ((map_ne_zero σ).mpr hx) he' hf'
  · simpa [csum,sdiff,map_ofNat] using congrArg σ hcos
  · push_cast
    simpa [csum,sdiff,map_ofNat] using congrArg σ hsin
theorem complex_laurent_root_of_unity
    {x e f : ℂ} {P Q : ℤ} {L : ℕ} (hL : 0 < L) (hx : x ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (hM : L < P.natAbs+Q.natAbs)
    (he : ∃ n : ℕ, 0 < n ∧ e^n=1) (hf : ∃ n : ℕ, 0 < n ∧ f^n=1)
    (hcos : 2*csum (x^L) = -sdiff (e*x^(-P))*sdiff (f*x^(-Q)))
    (hsin : 2*sdiff (x^L) = ((P:ℂ)/L)*csum (e*x^(-P))*sdiff (f*x^(-Q)) +
        ((Q:ℂ)/L)*sdiff (e*x^(-P))*csum (f*x^(-Q))) :
    ∃ n : ℕ, 0 < n ∧ x^n=1 := by
  let S : Set ℂ := {x,e,f}
  let K := IntermediateField.adjoin ℚ S
  letI : Finite S := (show S.Finite by simp [S]).to_subtype
  haveI : FiniteDimensional ℚ K := IntermediateField.finiteDimensional_adjoin (fun y hy => by
    have h : y=x ∨ y=e ∨ y=f := by simpa [S] using hy
    rcases h with rfl|rfl|rfl
    · exact (laurent_integral hx hP hQ hM he hf hcos).tower_top
    · exact (root_phase_integral he).1.tower_top
    · exact (root_phase_integral hf).1.tower_top)
  letI : NumberField K := ⟨⟩
  let x' : K := ⟨x,IntermediateField.subset_adjoin ℚ S (show x ∈ S by simp [S])⟩
  let e' : K := ⟨e,IntermediateField.subset_adjoin ℚ S (show e ∈ S by simp [S])⟩
  let f' : K := ⟨f,IntermediateField.subset_adjoin ℚ S (show f ∈ S by simp [S])⟩
  have hx' : x' ≠ 0 := by
    intro h
    exact hx (congrArg Subtype.val h)
  have he' : ∃ n : ℕ, 0 < n ∧ e'^n=1 := by
    obtain ⟨n,hn,h⟩ := he
    exact ⟨n,hn,Subtype.ext h⟩
  have hf' : ∃ n : ℕ, 0 < n ∧ f'^n=1 := by
    obtain ⟨n,hn,h⟩ := hf
    exact ⟨n,hn,Subtype.ext h⟩
  have hc' : 2*csum (x'^L) = -sdiff (e'*x'^(-P))*sdiff (f'*x'^(-Q)) := Subtype.ext hcos
  have hs' : 2*sdiff (x'^L) = ((P:K)/L)*csum (e'*x'^(-P))*sdiff (f'*x'^(-Q)) +
        ((Q:K)/L)*sdiff (e'*x'^(-P))*csum (f'*x'^(-Q)) := Subtype.ext hsin
  obtain ⟨n,hn,h⟩ := numberfield_laurent_root_of_unity hL hx' hP hQ hM he' hf' hc' hs'
  exact ⟨n,hn,congrArg Subtype.val h⟩
end Orthoscheme

#print axioms Orthoscheme.phase_norm_one
#print axioms Orthoscheme.numberfield_laurent_root_of_unity
#print axioms Orthoscheme.complex_laurent_root_of_unity
