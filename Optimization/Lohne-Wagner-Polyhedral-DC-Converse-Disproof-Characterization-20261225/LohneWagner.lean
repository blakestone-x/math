import Mathlib.Analysis.MeanInequalities
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace LohneWagner

/-- The everywhere-finite, quadrantwise convex quadratic obstruction. -/
def f (x y : ℝ) : ℝ := (|x| - |y|)^2

/-- No finite horizontal unit-step Lipschitz compensator can make even
    these translated horizontal midpoint inequalities hold.  Global
    convexity would imply the midpoint inequalities; every finite
    polyhedral convex compensator has such a Lipschitz bound.
    The classical reduction from arbitrary polyhedral functions to
    max-affine functions is not formalized here. -/
theorem no_bounded_compensator
    (h : ℝ → ℝ → ℝ) (L : ℝ) (hL : 0 ≤ L)
    (hminus : ∀ y : ℝ, h (-1) y ≤ h 0 y + L)
    (hplus : ∀ y : ℝ, h 1 y ≤ h 0 y + L)
    (hmid : ∀ y : ℝ, 2 * (f 0 y + h 0 y) ≤
      (f (-1) y + h (-1) y) + (f 1 y + h 1 y)) :
    False := by
  let y : ℝ := L + 2
  have hy : 0 ≤ y := by
    dsimp [y]
    linarith
  have hyEq : y = L + 2 := rfl
  have hm := hmid y
  have hn := hminus y
  have hp := hplus y
  norm_num [f, abs_of_nonneg hy] at hm
  nlinarith [hm, hn, hp, hyEq]


/-- Finite max-affine functions satisfy a common horizontal unit-step bound.
    The hypotheses say that h is an attained maximum of the indexed affine
    functions, without making a choice of index at any point. -/
theorem no_finite_max_affine {ι : Type*} [Fintype ι]
    (a b c : ι → ℝ) (h : ℝ → ℝ → ℝ)
    (hupper : ∀ (x y : ℝ) (i : ι), a i * x + b i * y + c i ≤ h x y)
    (hattain : ∀ x y : ℝ, ∃ i : ι, h x y = a i * x + b i * y + c i)
    (hmid : ∀ y : ℝ, 2 * (f 0 y + h 0 y) ≤
      (f (-1) y + h (-1) y) + (f 1 y + h 1 y)) :
    False := by
  classical
  let L : ℝ := ∑ i, |a i|
  have hL : 0 ≤ L := Finset.sum_nonneg fun i _ => abs_nonneg (a i)
  have hAi (i : ι) : |a i| ≤ L :=
    Finset.single_le_sum (fun j _ => abs_nonneg (a j)) (Finset.mem_univ i)
  apply no_bounded_compensator h L hL _ _ hmid
  · intro y
    obtain ⟨i, hi⟩ := hattain (-1) y
    have hz := hupper 0 y i
    have ha := hAi i
    have hneg := neg_le_abs (a i)
    nlinarith
  · intro y
    obtain ⟨i, hi⟩ := hattain 1 y
    have hz := hupper 0 y i
    have ha := hAi i
    have hpos := le_abs_self (a i)
    nlinarith

theorem abs_mix_same_sign (x z s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h : (0 ≤ x ∧ 0 ≤ z) ∨ (x ≤ 0 ∧ z ≤ 0)) :
    |s * x + t * z| = s * |x| + t * |z| := by
  rcases h with ⟨hx, hz⟩ | ⟨hx, hz⟩
  · rw [abs_of_nonneg (add_nonneg (mul_nonneg hs hx) (mul_nonneg ht hz)),
      abs_of_nonneg hx, abs_of_nonneg hz]
  · rw [abs_of_nonpos (add_nonpos (mul_nonpos_of_nonneg_of_nonpos hs hx)
      (mul_nonpos_of_nonneg_of_nonpos ht hz)), abs_of_nonpos hx, abs_of_nonpos hz]
    ring

theorem square_convex_combo (a b s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hst : s + t = 1) : (s * a + t * b)^2 ≤ s * a^2 + t * b^2 := by
  have h := mul_nonneg (mul_nonneg hs ht) (sq_nonneg (a-b))
  calc
    (s*a+t*b)^2 ≤ (s*a+t*b)^2+s*t*(a-b)^2 := le_add_of_nonneg_right h
    _ = s*a^2+t*b^2 := by
      rw [show t = 1-s by linarith]
      ring

/-- Direct Jensen inequality on every closed quadrant, including its axes. -/
theorem quadrant_convexity (x₁ y₁ x₂ y₂ s t : ℝ)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hst : s + t = 1)
    (hx : (0 ≤ x₁ ∧ 0 ≤ x₂) ∨ (x₁ ≤ 0 ∧ x₂ ≤ 0))
    (hy : (0 ≤ y₁ ∧ 0 ≤ y₂) ∨ (y₁ ≤ 0 ∧ y₂ ≤ 0)) :
    f (s*x₁+t*x₂) (s*y₁+t*y₂) ≤ s*f x₁ y₁+t*f x₂ y₂ := by
  unfold f
  rw [abs_mix_same_sign x₁ x₂ s t hs ht hx,
      abs_mix_same_sign y₁ y₂ s t hs ht hy]
  have he : s*|x₁|+t*|x₂|-(s*|y₁|+t*|y₂|) =
      s*(|x₁|-|y₁|)+t*(|x₂|-|y₂|) := by ring
  rw [he]
  exact square_convex_combo (|x₁|-|y₁|) (|x₂|-|y₂|) s t hs ht hst


/-- Quantitative Lipschitz bound on every square [-R,R]^2 in the L1
    metric, hence local Lipschitz continuity on the entire plane. -/
theorem bounded_box_lipschitz (R x₁ y₁ x₂ y₂ : ℝ)
    (hx₁ : |x₁| ≤ R) (hy₁ : |y₁| ≤ R)
    (hx₂ : |x₂| ≤ R) (hy₂ : |y₂| ≤ R) :
    |f x₁ y₁ - f x₂ y₂| ≤ 2*R*(|x₁-x₂|+|y₁-y₂|) := by
  let A : ℝ := |x₁|-|y₁|
  let B : ℝ := |x₂|-|y₂|
  have hA : |A| ≤ R := by
    apply abs_le.mpr
    dsimp [A]
    constructor <;> linarith [abs_nonneg x₁, abs_nonneg y₁]
  have hB : |B| ≤ R := by
    apply abs_le.mpr
    dsimp [B]
    constructor <;> linarith [abs_nonneg x₂, abs_nonneg y₂]
  have hdiff : |A-B| ≤ |x₁-x₂|+|y₁-y₂| := by
    have he : A-B = (|x₁|-|x₂|)-(|y₁|-|y₂|) := by dsimp [A,B]; ring
    rw [he]
    have htri := abs_sub_le (|x₁|-|x₂|) 0 (|y₁|-|y₂|)
    simp only [sub_zero, zero_sub, abs_neg] at htri
    exact htri.trans
      (add_le_add (abs_abs_sub_abs_le_abs_sub x₁ x₂)
        (abs_abs_sub_abs_le_abs_sub y₁ y₂))
  have hsum : |A+B| ≤ 2*R := by
    calc
      |A+B| ≤ |A|+|B| := abs_add_le _ _
      _ ≤ 2*R := by linarith
  have he : f x₁ y₁ - f x₂ y₂ = (A-B)*(A+B) := by
    unfold f
    dsimp [A,B]
    ring
  rw [he, abs_mul]
  calc
    |A-B| * |A+B| ≤ (|x₁-x₂|+|y₁-y₂|)*(2*R) :=
      mul_le_mul hdiff hsum (abs_nonneg _) (add_nonneg (abs_nonneg _) (abs_nonneg _))
    _ = 2*R*(|x₁-x₂|+|y₁-y₂|) := by ring


/-- No decomposition of the concrete function into a convex function g
    and an attained finite max-affine function h.  The midpoint condition
    on g is a necessary consequence of convexity, and is all that is used. -/
theorem no_dc_decomposition {ι : Type*} [Fintype ι]
    (a b c : ι → ℝ) (g h : ℝ → ℝ → ℝ)
    (hupper : ∀ (x y : ℝ) (i : ι), a i * x + b i * y + c i ≤ h x y)
    (hattain : ∀ x y : ℝ, ∃ i : ι, h x y = a i * x + b i * y + c i)
    (heq : ∀ x y : ℝ, f x y = g x y - h x y)
    (hconvex : ∀ y : ℝ, 2 * g 0 y ≤ g (-1) y + g 1 y) :
    False := by
  apply no_finite_max_affine a b c h hupper hattain
  intro y
  have h0 := heq 0 y
  have h1 := heq 1 y
  have hm := heq (-1) y
  linarith [hconvex y]

end LohneWagner
