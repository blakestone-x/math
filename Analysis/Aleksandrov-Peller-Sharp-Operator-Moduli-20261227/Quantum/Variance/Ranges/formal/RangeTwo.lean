import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.Real.Sqrt

namespace ScalarRange
open LinearMap

variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℂ H] [FiniteDimensional ℂ H]

/-! Four copies of H with the sum of squared norms. In the Hilbert
case this is the Hilbert direct sum. The two quadratic forms are the
differences of the first and second pairs of squared norms. -/

def pairTarget (H : Type*) [NormedAddCommGroup H] [NormedSpace ℂ H] (t : ℝ) : Prop :=
  ∃ X Y Z W : H × ℂ →ₗ[ℂ] H, ∀ (s : H) (z : ℂ),
    ‖X (s,z)‖^2 + ‖Y (s,z)‖^2 + ‖Z (s,z)‖^2 + ‖W (s,z)‖^2 = ‖s‖^2 + ‖z‖^2 ∧
    ‖X (s,z)‖^2 - ‖Y (s,z)‖^2 = t * (‖s‖^2 / 2) ∧
    ‖Z (s,z)‖^2 - ‖W (s,z)‖^2 = t * (‖s‖^2 / 2 - ‖z‖^2)

omit [FiniteDimensional ℂ H] in
theorem scaled_half (s : H) :
    ‖(↑(Real.sqrt (1/2)) : ℂ) • s‖^2 = ‖s‖^2 / 2 := by
  rw [norm_smul, Complex.norm_real, Real.norm_eq_abs, mul_pow, sq_abs,
      Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 1/2)]
  ring

omit [FiniteDimensional ℂ H] in
theorem neutral_pair :
    ∃ X Y Z W : H × H →ₗ[ℂ] H, ∀ (v w : H),
      ‖X (v,w)‖^2 + ‖Y (v,w)‖^2 + ‖Z (v,w)‖^2 + ‖W (v,w)‖^2 = ‖v‖^2 + ‖w‖^2 ∧
      ‖X (v,w)‖^2 - ‖Y (v,w)‖^2 = 0 ∧ ‖Z (v,w)‖^2 - ‖W (v,w)‖^2 = 0 := by
  let c : ℂ := ↑(Real.sqrt (1/2))
  refine ⟨c • fst ℂ H H, c • fst ℂ H H, c • snd ℂ H H, c • snd ℂ H H, ?_⟩
  intro v w
  change ‖c • v‖^2 + ‖c • v‖^2 + ‖c • w‖^2 + ‖c • w‖^2 = ‖v‖^2 + ‖w‖^2 ∧
    ‖c • v‖^2 - ‖c • v‖^2 = 0 ∧ ‖c • w‖^2 - ‖c • w‖^2 = 0
  unfold c
  rw [scaled_half, scaled_half]
  exact ⟨by ring, sub_self _, sub_self _⟩

omit [FiniteDimensional ℂ H] in
theorem pair_endpoint (u : H) (hu : ‖u‖ = 1) : pairTarget H 1 := by
  let A := (↑(Real.sqrt (1/2)) : ℂ) • fst ℂ H ℂ
  refine ⟨A, 0, A, (toSpanSingleton ℂ H u).comp (snd ℂ H ℂ), ?_⟩
  intro s z
  let c : ℂ := ↑(Real.sqrt (1/2))
  change ‖c • s‖^2 + ‖(0 : H)‖^2 + ‖c • s‖^2 + ‖z • u‖^2 = ‖s‖^2 + ‖z‖^2 ∧
    ‖c • s‖^2 - ‖(0 : H)‖^2 = 1 * (‖s‖^2 / 2) ∧
    ‖c • s‖^2 - ‖z • u‖^2 = 1 * (‖s‖^2 / 2 - ‖z‖^2)
  unfold c
  rw [scaled_half, norm_zero, norm_smul, hu]
  exact ⟨by ring, by ring, by ring⟩

theorem positive_block (X : H × ℂ →ₗ[ℂ] H)
    (h : ∀ s : H, X (s,0) = 0 → s = 0) :
    ∃ s : H, X (s,1) = 0 := by
  have inj : Function.Injective (X.comp (inl ℂ H ℂ)) := by
    intro s u eq
    replace eq : X (s,0) = X (u,0) := eq
    apply sub_eq_zero.mp
    apply h
    have step := map_sub X (s,0) (u,0)
    simpa [eq] using step
  obtain ⟨s, hs⟩ := LinearMap.surjective_of_injective inj (-X (0,1))
  replace hs : X (s,0) = -X (0,1) := hs
  exact ⟨s, by simpa [hs] using map_add X (s,0) (0,1)⟩

theorem missing_segment {t : ℝ} (ht : 0 < t) (ht' : t < 1) :
    ¬pairTarget H t := by
  rintro ⟨X, Y, Z, W, h⟩
  have kill (s : H) (z : ℂ) (hx : X (s,z) = 0) : s = 0 ∧ Y (s,z) = 0 := by
    have h' := (h s z).2.1
    rw [hx, norm_zero] at h'
    have hn := mul_nonneg ht.le (sq_nonneg ‖s‖)
    have hy : ‖Y (s,z)‖^2 = 0 := by nlinarith [sq_nonneg ‖Y (s,z)‖]
    have hs : t * ‖s‖^2 = 0 := by linarith
    exact ⟨norm_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp hs).resolve_left ht.ne')),
      norm_eq_zero.mp (sq_eq_zero_iff.mp hy)⟩
  obtain ⟨s, hx⟩ := positive_block X (fun s hx => (kill s 0 hx).1)
  obtain ⟨hs, hy⟩ := kill s 1 hx
  subst s
  obtain ⟨r, hz⟩ := positive_block Z (by
    intro s hs
    have h' := (h s 0).2.2
    rw [hs, norm_zero, norm_zero] at h'
    have hs' : t * ‖s‖^2 = 0 := by
      nlinarith [sq_nonneg ‖W (s,0)‖, mul_nonneg ht.le (sq_nonneg ‖s‖)]
    exact norm_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp hs').resolve_left ht.ne')))
  have h0 := (h r 0).1
  obtain ⟨h1, _, h2⟩ := h r 1
  have xp : X (r,1) = X (r,0) := by simpa [hx] using map_add X (r,0) (0,1)
  have yp : Y (r,1) = Y (r,0) := by simpa [hy] using map_add Y (r,0) (0,1)
  rw [xp, yp, hz, norm_zero, norm_one] at h1
  rw [hz, norm_zero, norm_one] at h2
  rw [norm_zero] at h0
  nlinarith [sq_nonneg ‖Z (r,0)‖, sq_nonneg ‖W (r,0)‖, mul_nonneg ht.le (sq_nonneg ‖r‖)]

theorem pair_dimensions (H : Type*) [NormedAddCommGroup H] [NormedSpace ℂ H]
    [FiniteDimensional ℂ H] :
    Module.finrank ℂ (H × H) + 2 = 2 * Module.finrank ℂ (H × ℂ) ∧
    Module.finrank ℂ ((H × H) × (H × H)) + 4 = 4 * Module.finrank ℂ (H × ℂ) := by
  simp only [Module.finrank_prod, Module.finrank_self]
  constructor <;> ring

theorem pair_hole (u : H) (hu : ‖u‖ = 1) :
    (∃ X Y Z W : H × H →ₗ[ℂ] H, ∀ (v w : H),
      ‖X (v,w)‖^2 + ‖Y (v,w)‖^2 + ‖Z (v,w)‖^2 + ‖W (v,w)‖^2 = ‖v‖^2 + ‖w‖^2 ∧
      ‖X (v,w)‖^2 - ‖Y (v,w)‖^2 = 0 ∧ ‖Z (v,w)‖^2 - ‖W (v,w)‖^2 = 0) ∧
    pairTarget H 1 ∧ ∀ t : ℝ, 0 < t → t < 1 → ¬pairTarget H t :=
  ⟨neutral_pair, pair_endpoint u hu, fun _ ht ht' => missing_segment ht ht'⟩

end ScalarRange

#print axioms ScalarRange.scaled_half
#print axioms ScalarRange.neutral_pair
#print axioms ScalarRange.pair_endpoint
#print axioms ScalarRange.positive_block
#print axioms ScalarRange.missing_segment
#print axioms ScalarRange.pair_dimensions
#print axioms ScalarRange.pair_hole
