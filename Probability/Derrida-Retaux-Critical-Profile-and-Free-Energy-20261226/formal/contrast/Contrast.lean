import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Filter Topology Set

namespace GeometricTransition

/-- An increasing map on the line whose positive displacement is
invariant under the map must be a translation. -/
theorem translation_of_invariant {u : ℝ → ℝ}
    (hp : ∀ x, 0 < u x) (hm : Monotone (fun x => x + u x))
    (hi : ∀ x, u (x + u x) = u x) : ∀ x y, u x = u y := by
  have inv (x : ℝ) (n : ℕ) : u (x + (n : ℝ) * u x) = u x := by
    induction n with
    | zero => simp
    | succ n ih =>
      have h := hi (x + (n : ℝ) * u x)
      rw [ih] at h
      simpa only [Nat.cast_succ, add_mul, one_mul, ← add_assoc] using h
  have order (x y : ℝ) (h : x ≤ y) (n : ℕ) :
      x + (n : ℝ) * u x ≤ y + (n : ℝ) * u y := by
    induction n with
    | zero => simpa using h
    | succ n ih =>
      have hs := hm ih
      dsimp only at hs
      rw [inv, inv] at hs
      simpa only [Nat.cast_succ, add_mul, one_mul, ← add_assoc] using hs
  have inc : Monotone u := by
    intro x y h
    by_contra! hn
    obtain ⟨n, hgt⟩ := exists_nat_gt ((y-x)/(u x - u y))
    have hf := (div_lt_iff₀ (sub_pos.mpr hn)).mp hgt
    linarith [order x y h n]
  have rev (x y : ℝ) : u y ≤ u x := by
    obtain ⟨n, hgt⟩ := exists_nat_gt ((y-x)/u x)
    have hf := (div_lt_iff₀ (hp x)).mp hgt
    have h := inc (show y ≤ x + (n : ℝ) * u x by linarith)
    rwa [inv] at h
  exact fun x y => le_antisymm (rev y x) (rev x y)

/-- A constant positive contrast implies an exponential growth law.
The two hypotheses about the envelope are the upper bound on the
contrast and its attainment in the interior, with denominators cleared. -/
theorem constant_contrast {G D : ℝ → ℝ} {L C : ℝ}
    (hG : ∀ x, 0 < G x) (hL : 0 < L)
    (hg : StrictMono G) (hd : Monotone D)
    (hderiv : ∀ x, HasDerivAt G (D x) x)
    (bound : ∀ x v : ℝ, v ∈ Ioo (0 : ℝ) 1 →
      (1 + L * (v - C)) * G x ≤ G (x + v))
    (attain : ∀ x : ℝ, ∃ v ∈ Ioo (0 : ℝ) 1,
      G (x + v) = (1 + L * (v - C)) * G x) :
    ∃ c : ℝ, 0 < c ∧ ∀ x, G x = G 0 * Real.exp (c * x) := by
  choose u hu he using attain
  let B (x : ℝ) := 1 + L * (u x - C)
  have eqn (x : ℝ) : G (x + u x) = B x * G x := he x
  have pos (x : ℝ) : 0 < B x := by
    have h := hG (x + u x)
    rw [eqn] at h
    exact pos_of_mul_pos_left h (hG x).le
  have stat (x : ℝ) : D (x + u x) = L * G x := by
    have hm : IsLocalMin (fun v => G (x + v) - (1 + L * (v - C)) * G x) (u x) := by
      filter_upwards [Ioo_mem_nhds (hu x).1 (hu x).2] with v hv
      rw [he x, sub_self]
      exact sub_nonneg.mpr (bound x v hv)
    have h₁ := (hderiv (x + u x)).comp (u x) ((hasDerivAt_id' (u x)).const_add x)
    have h₂ := ((((hasDerivAt_id' (u x)).sub_const C).const_mul L).const_add 1).mul_const (G x)
    simpa only [mul_one, sub_eq_zero] using hm.hasDerivAt_eq_zero (h₁.sub h₂)
  have env (x : ℝ) : D (x + u x) = B x * D x := by
    have hm : IsLocalMin (fun y => G (y + u x) - B x * G y) x := by
      filter_upwards with y
      rw [eqn x, sub_self]
      exact sub_nonneg.mpr (bound y (u x) (hu x))
    have h₁ := (hderiv (x + u x)).comp x ((hasDerivAt_id' x).add_const (u x))
    simpa only [mul_one, sub_eq_zero] using
      hm.hasDerivAt_eq_zero (h₁.sub ((hderiv x).const_mul (B x)))
  have hm : StrictMono (fun x => x + u x) := by
    intro x y h
    exact hd.reflect_lt (by rw [stat, stat]; exact mul_lt_mul_of_pos_left (hg h) hL)
  have hinv (x : ℝ) : u (x + u x) = u x := by
    have heq : B (x + u x) * D (x + u x) = B x * D (x + u x) := by
      rw [← env (x + u x), stat (x + u x), stat x, eqn x]
      ring
    have h := mul_right_cancel₀
      (show D (x + u x) ≠ 0 by rw [stat]; exact (mul_pos hL (hG x)).ne') heq
    exact sub_left_inj.mp (mul_left_cancel₀ hL.ne' (add_left_cancel h))
  have hc := translation_of_invariant (fun x => (hu x).1) hm.monotone hinv
  let c := L / B 0
  have d (x : ℝ) : D x = c * G x := by
    have hx : B x = B 0 := by unfold B; rw [hc x 0]
    have hd' := (env x).symm.trans (stat x)
    rw [hx, mul_comm (B 0)] at hd'
    rw [show c = L / B 0 from rfl, div_mul_eq_mul_div]
    exact (eq_div_iff (pos 0).ne').mpr hd'
  refine ⟨c, div_pos hL (pos 0), fun x => ?_⟩
  have h0 (t : ℝ) : HasDerivAt (fun y => G y * Real.exp (-(c * y))) 0 t := by
    have h := (hderiv t).mul (((hasDerivAt_id' t).const_mul c).neg.exp)
    convert h using 1
    rw [d t]
    ring
  have heq := is_const_of_deriv_eq_zero (fun t => (h0 t).differentiableAt)
    (fun t => (h0 t).deriv) x 0
  simp only [mul_zero, neg_zero, Real.exp_zero, mul_one, Real.exp_neg] at heq
  exact (mul_inv_eq_iff_eq_mul₀ (Real.exp_pos (c * x)).ne').mp heq

#print axioms translation_of_invariant
#print axioms constant_contrast
end GeometricTransition
