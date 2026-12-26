import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

open scoped BigOperators
open Finset

namespace SinaiFinite

noncomputable section

/-- Potential weights of a nearest-neighbour birth-death chain with rates at sites 1,2,... . -/
def weight (p q : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | k+1 => weight p q k * q (k+1) / p (k+1)

theorem weight_pos (p q : ℕ → ℝ) (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i) (k : ℕ) :
    0 < weight p q k := by
  induction k with
  | zero => simp [weight]
  | succ k ih => exact div_pos (mul_pos ih (hq _)) (hp _)

theorem weight_balance (p q : ℕ → ℝ) (hp : ∀ i, 0 < p i) (k : ℕ) :
    p (k+1) * weight p q (k+1) = q (k+1) * weight p q k := by
  simp only [weight]
  field_simp [ne_of_gt (hp (k+1))]


def scaleSum (w : ℕ → ℝ) (j : ℕ) : ℝ := ∑ k ∈ range j, w k

theorem scaleSum_succ (w : ℕ → ℝ) (j : ℕ) : scaleSum w (j+1) = scaleSum w j + w j := by
  simp [scaleSum, sum_range_succ]

theorem scaleSum_pos (w : ℕ → ℝ) (hw : ∀ i, 0 < w i) (N : ℕ) (hN : 0 < N) :
    0 < scaleSum w N := by
  unfold scaleSum
  apply sum_pos'
  · exact fun k hk => (hw k).le
  · exact ⟨0, mem_range.mpr hN, hw 0⟩

/-- Absorbing boundaries are 0 and N. -/
def access (w : ℕ → ℝ) (N j : ℕ) : ℝ := scaleSum w j / scaleSum w N

theorem access_boundary (w : ℕ → ℝ) (hw : ∀ i, 0 < w i) (N : ℕ) (hN : 0 < N) :
    access w N 0 = 0 ∧ access w N N = 1 := by
  constructor
  · simp [access, scaleSum]
  · exact div_self (ne_of_gt (scaleSum_pos w hw N hN))

theorem access_gradient (w : ℕ → ℝ) (N j : ℕ) :
    access w N (j+1) - access w N j = w j / scaleSum w N := by
  unfold access
  rw [scaleSum_succ, add_div]
  ring

/-- Actual harmonic generator equation at the interior sites. -/
theorem access_harmonic (p q w : ℕ → ℝ)
    (hbal : ∀ k, p (k+1) * w (k+1) = q (k+1) * w k) (N k : ℕ) :
    p (k+1) * (access w N (k+2) - access w N (k+1)) +
      q (k+1) * (access w N k - access w N (k+1)) = 0 := by
  have hh : access w N k - access w N (k+1) = -(w k / scaleSum w N) := by
    linarith [access_gradient w N k]
  rw [hh, show k+2 = (k+1)+1 by omega, access_gradient]
  rw [mul_neg, ← mul_div_assoc, ← mul_div_assoc, hbal]
  ring

/-- Uniqueness from the first increment, then the boundary at N. -/
theorem access_unique (p q w f : ℕ → ℝ) (N : ℕ) (hN : 0 < N)
    (hp : ∀ i, 0 < p i) (hw : ∀ i, 0 < w i)
    (hbal : ∀ k, p (k+1) * w (k+1) = q (k+1) * w k)
    (h0 : f 0 = 0) (h1 : f N = 1)
    (heq : ∀ k, k+1 < N →
      p (k+1) * (f (k+2) - f (k+1)) + q (k+1) * (f k - f (k+1)) = 0) :
    ∀ j ≤ N, f j = access w N j := by
  let c := (f 1 - f 0) / w 0
  have hc : ∀ k < N, f (k+1) - f k = c * w k := by
    intro k
    induction k with
    | zero =>
      intro hk
      dsimp [c]
      field_simp [ne_of_gt (hw 0)]
    | succ k ih =>
      intro hk
      have he := heq k hk
      have hi := ih (by omega)
      have hb := hbal k
      have hm := congrArg (fun x : ℝ => c*x) hb
      have hp' := hp (k+1)
      apply (mul_left_cancel₀ (ne_of_gt hp'))
      have he' : p (k+1) * (f (k+2) - f (k+1)) = q (k+1) * (f (k+1)-f k) := by linarith only [he]
      rw [show k+1+1=k+2 by omega, he', hi]
      calc
        q (k+1) * (c*w k) = c*(q (k+1)*w k) := by ring
        _ = c*(p (k+1)*w (k+1)) := by rw [hb]
        _ = p (k+1)*(c*w (k+1)) := by ring
  have hf : ∀ j ≤ N, f j = c * scaleSum w j := by
    intro j
    induction j with
    | zero => intro hj; simp [h0, scaleSum]
    | succ j ih =>
      intro hj
      rw [scaleSum_succ, mul_add]
      linarith [ih (by omega), hc j (by omega)]
  have ht := hf N le_rfl
  rw [h1] at ht
  intro j hj
  rw [hf j hj, access]
  apply (eq_div_iff (ne_of_gt (scaleSum_pos w hw N hN))).mpr
  calc
    c * scaleSum w j * scaleSum w N = (c * scaleSum w N) * scaleSum w j := by ring
    _ = scaleSum w j := by rw [← ht, one_mul]

/-- Reversible mass at site k+1 (unnormalized). -/
def mass (p w : ℕ → ℝ) (k : ℕ) := 1 / (w (k+1) * p (k+1))

/-- Gradient of the reflected mean-time solution; n is last site. -/
def gradient (p w : ℕ → ℝ) (n j : ℕ) := w j * ∑ k ∈ Ico j n, mass p w k

def meanHit (p w : ℕ → ℝ) (n i : ℕ) := ∑ j ∈ range i, gradient p w n j

theorem meanHit_gradient (p w : ℕ → ℝ) (n j : ℕ) :
    meanHit p w n (j+1) - meanHit p w n j = gradient p w n j := by
  unfold meanHit
  rw [sum_range_succ]
  ring

theorem tail_split (g : ℕ → ℝ) (n j : ℕ) (hj : j < n) :
    (∑ k ∈ Ico j n, g k) = g j + ∑ k ∈ Ico (j+1) n, g k := by
  rw [sum_Ico_eq_sub _ (by omega : j ≤ n), sum_Ico_eq_sub _ (by omega : j+1 ≤ n),
    sum_range_succ]
  ring

theorem gradient_equation (p q w : ℕ → ℝ) (n j : ℕ) (hj : j < n)
    (hp : ∀ i, 0 < p i) (hw : ∀ i, 0 < w i)
    (hbal : ∀ k, p (k+1) * w (k+1) = q (k+1) * w k) :
    q (j+1) * gradient p w n j - p (j+1) * gradient p w n (j+1) = 1 := by
  unfold gradient
  rw [tail_split (mass p w) n j hj, ← mul_assoc, ← mul_assoc, ← hbal]
  unfold mass
  have hpn := hp (j+1)
  have hwn := hw (j+1)
  have hterm : p (j+1) * w (j+1) * (1 / (w (j+1) * p (j+1))) = 1 := by
    field_simp
  rw [mul_add, hterm]
  ring

theorem meanHit_boundary (p w : ℕ → ℝ) (n : ℕ) :
    meanHit p w n 0 = 0 ∧ gradient p w n n = 0 := by
  simp [meanHit, gradient]

/-- Interior Poisson equation. At last site, the right gradient vanishes so
this equation is also exactly the reflected boundary Poisson equation. -/
theorem meanHit_poisson (p q w : ℕ → ℝ) (n j : ℕ) (hj : j < n)
    (hp : ∀ i, 0 < p i) (hw : ∀ i, 0 < w i)
    (hbal : ∀ k, p (k+1) * w (k+1) = q (k+1) * w k) :
    p (j+1) * (meanHit p w n (j+2) - meanHit p w n (j+1)) +
    q (j+1) * (meanHit p w n j - meanHit p w n (j+1)) = -1 := by
  have hh : meanHit p w n j - meanHit p w n (j+1) = -gradient p w n j := by
    linarith [meanHit_gradient p w n j]
  rw [hh, show j+2 = (j+1)+1 by omega, meanHit_gradient]
  linarith [gradient_equation p q w n j hj hp hw hbal]

theorem meanHit_reflected (p q w : ℕ → ℝ) (n : ℕ) (hn : 0 < n)
    (hp : ∀ i, 0 < p i) (hw : ∀ i, 0 < w i)
    (hbal : ∀ k, p (k+1) * w (k+1) = q (k+1) * w k) :
    q n * (meanHit p w n (n-1) - meanHit p w n n) = -1 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  have he := gradient_equation p q w (j+1) j (by omega) hp hw hbal
  have hg := (meanHit_boundary p w (j+1)).2
  have hm := meanHit_gradient p w (j+1) j
  change q (j+1) * (meanHit p w (j+1) j - meanHit p w (j+1) (j+1)) = -1
  rw [hg, mul_zero, sub_zero] at he
  have hh : meanHit p w (j+1) j - meanHit p w (j+1) (j+1) = -gradient p w (j+1) j := by linarith
  rw [hh, mul_neg, he]

/-- A deterministic drawdown bound: W_j/W_(k+1) bounded by E for j≤k,
and every right rate bounded below by P. -/
theorem meanHit_drawdown_bound (p w : ℕ → ℝ) (n i : ℕ) (hi : i ≤ n)
    (P E : ℝ) (hP : 0 < P) (hE : 0 ≤ E) (hw : ∀ k, 0 < w k)
    (hp : ∀ k < n, P ≤ p (k+1))
    (hdraw : ∀ j k, j ≤ k → k < n → w j / w (k+1) ≤ E) :
    0 ≤ meanHit p w n i ∧ meanHit p w n i ≤ (n : ℝ)^2 * E / P := by
  have hterm : ∀ j k, j ≤ k → k < n →
      0 ≤ w j * mass p w k ∧ w j * mass p w k ≤ E / P := by
    intro j k hj hk
    have hpk : 0 < p (k+1) := hP.trans_le (hp k hk)
    constructor
    · exact mul_nonneg (hw _).le (div_nonneg (by norm_num) (mul_nonneg (hw _).le hpk.le))
    · have hrewrite : w j * mass p w k = (w j / w (k+1)) / p (k+1) := by
        unfold mass
        field_simp
      rw [hrewrite]
      have h1 := div_le_div_of_nonneg_right (hdraw j k hj hk) hpk.le
      exact h1.trans (div_le_div_of_nonneg_left hE hP (hp k hk))
  unfold meanHit gradient
  simp_rw [mul_sum]
  constructor
  · apply sum_nonneg
    intro j hj
    apply sum_nonneg
    intro k hk
    exact (hterm j k (mem_Ico.mp hk).1 (mem_Ico.mp hk).2).1
  · calc
      (∑ j ∈ range i, ∑ k ∈ Ico j n, w j * mass p w k)
          ≤ ∑ j ∈ range i, (n : ℝ) * (E / P) := by
            apply sum_le_sum
            intro j hj
            calc
              (∑ k ∈ Ico j n, w j * mass p w k) ≤ ∑ _k ∈ Ico j n, E/P := by
                apply sum_le_sum
                intro k hk
                exact (hterm j k (mem_Ico.mp hk).1 (mem_Ico.mp hk).2).2
              _ ≤ (n : ℝ) * (E/P) := by
                simp only [sum_const, nsmul_eq_mul, Nat.card_Ico]
                exact mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.sub_le n j) (div_nonneg hE hP.le)
      _ = (i : ℝ) * ((n : ℝ) * (E/P)) := by simp
      _ ≤ (n : ℝ)^2 * E / P := by
        rw [show (n : ℝ)^2 * E / P = (n : ℝ) * ((n : ℝ) * (E/P)) by ring]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast hi) (mul_nonneg (by positivity) (div_nonneg hE hP.le))


/-- The reflected Poisson equation is uniquely solved by the double sum.
For the recurrence at final site, reflection is encoded by f(n+1)=f(n). -/
theorem meanHit_unique (p q w f : ℕ → ℝ) (n : ℕ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i) (hw : ∀ i, 0 < w i)
    (hbal : ∀ k, p (k+1) * w (k+1) = q (k+1) * w k)
    (h0 : f 0 = 0) (hflat : f (n+1) = f n)
    (heq : ∀ j < n, p (j+1) * (f (j+2) - f (j+1)) +
      q (j+1) * (f j - f (j+1)) = -1) :
    ∀ i ≤ n, f i = meanHit p w n i := by
  have hdiff : ∀ d j, n-j = d → j ≤ n →
      f (j+1)-f j = gradient p w n j := by
    intro d
    induction d with
    | zero =>
      intro j hj hle
      have he : j = n := by omega
      subst j
      rw [hflat, sub_self, (meanHit_boundary p w n).2]
    | succ d ih =>
      intro j hj hle
      have hjn : j < n := by omega
      have hi := ih (j+1) (by omega) (by omega)
      have he := heq j hjn
      have hg := gradient_equation p q w n j hjn hp hw hbal
      apply mul_left_cancel₀ (ne_of_gt (hq (j+1)))
      have he' : q (j+1)*(f (j+1)-f j) = p (j+1)*(f (j+2)-f (j+1))+1 := by linarith only [he]
      rw [he', show j+2=(j+1)+1 by omega, hi]
      linarith only [hg]
  intro i
  induction i with
  | zero => intro hi; simp [h0, meanHit]
  | succ i ih =>
    intro hi
    have h1 := ih (by omega)
    have h2 := hdiff (n-i) i rfl (by omega)
    have h3 := meanHit_gradient p w n i
    linarith

/-- Convert the source logarithmic potential to actual weights. -/
theorem weight_of_potential (p q V : ℕ → ℝ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (h0 : V 0 = 0)
    (hV : ∀ k, V (k+1) = V k + Real.log (q (k+1) / p (k+1))) :
    ∀ k, weight p q k = Real.exp (V k) := by
  intro k
  induction k with
  | zero => simp [weight, h0]
  | succ k ih =>
    rw [weight, ih, hV, Real.exp_add, Real.exp_log (div_pos (hq _) (hp _))]
    ring

/-- Literal potential version of the bound, with all rates possibly different. -/
theorem meanHit_potential_bound (p q V : ℕ → ℝ) (n i : ℕ) (hi : i ≤ n)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (h0 : V 0 = 0)
    (hV : ∀ k, V (k+1) = V k + Real.log (q (k+1) / p (k+1)))
    (P a : ℝ) (hP : 0 < P) (hpmin : ∀ k < n, P ≤ p (k+1))
    (hdraw : ∀ j k, j ≤ k → k < n → V j - V (k+1) ≤ a) :
    0 ≤ meanHit p (weight p q) n i ∧
      meanHit p (weight p q) n i ≤ (n : ℝ)^2 * Real.exp a / P := by
  apply meanHit_drawdown_bound p (weight p q) n i hi P (Real.exp a) hP (Real.exp_pos a).le
    (weight_pos p q hp hq) hpmin
  intro j k hj hk
  rw [weight_of_potential p q V hp hq h0 hV j, weight_of_potential p q V hp hq h0 hV (k+1), ← Real.exp_sub]
  exact Real.exp_le_exp.mpr (hdraw j k hj hk)

theorem access_one (p q : ℕ → ℝ) (N : ℕ) :
    access (weight p q) N 1 = 1 / scaleSum (weight p q) N := by
  simp [access, scaleSum, weight]


/-- Source access bounds: every scale weight contributes to normalization. -/
theorem access_one_bounds (p q : ℕ → ℝ) (N m : ℕ) (hm : m < N)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (W : ℝ) (hW : ∀ k < N, weight p q k ≤ W) :
    1 / ((N : ℝ)*W) ≤ access (weight p q) N 1 ∧
      access (weight p q) N 1 ≤ 1 / weight p q m := by
  rw [access_one]
  have hpos := scaleSum_pos (weight p q) (weight_pos p q hp hq) N (by omega)
  have hsum : scaleSum (weight p q) N ≤ (N : ℝ)*W := by
    unfold scaleSum
    calc
      _ ≤ ∑ k ∈ range N, W := sum_le_sum (fun k hk => hW k (mem_range.mp hk))
      _ = _ := by simp
  have hm' : weight p q m ≤ scaleSum (weight p q) N := by
    unfold scaleSum
    exact single_le_sum (fun k hk => (weight_pos p q hp hq k).le) (mem_range.mpr hm)
  exact ⟨one_div_le_one_div_of_le hpos hsum,
    one_div_le_one_div_of_le (weight_pos p q hp hq m) hm'⟩

/-- Starting just left of the deep site, probability scale factor for
reaching the preceding left endpoint before returning right. Here L is
the interval length and shifted weights use the actual original scale. -/
theorem left_exit_last (w : ℕ → ℝ) (hw : ∀ i, 0 < w i) (L : ℕ) :
    1-access w (L+1) L = w L / scaleSum w (L+1) := by
  have hpos := scaleSum_pos w hw (L+1) (by omega)
  unfold access
  apply (eq_div_iff (ne_of_gt hpos)).mpr
  field_simp [ne_of_gt hpos]
  rw [scaleSum_succ]
  ring

theorem deep_site_left_exit_bound (V : ℕ → ℝ) (m L : ℕ) (a : ℝ)
    (hdrop : a ≤ V m - V (m+L)) :
    1 - access (fun k => Real.exp (V (m+k))) (L+1) L ≤ Real.exp (-a) := by
  let w := fun k => Real.exp (V (m+k))
  have hw : ∀ i, 0 < w i := fun i => Real.exp_pos _
  change 1-access w (L+1) L ≤ Real.exp (-a)
  rw [left_exit_last w hw L]
  have hsum : w 0 ≤ scaleSum w (L+1) := by
    unfold scaleSum
    exact single_le_sum (fun k hk => (hw k).le) (mem_range.mpr (by omega))
  calc
    w L / scaleSum w (L+1) ≤ w L / w 0 :=
      div_le_div_of_nonneg_left (hw L).le (hw 0) hsum
    _ = Real.exp (V (m+L)-V m) := by simp [w, Real.exp_sub]
    _ ≤ Real.exp (-a) := Real.exp_le_exp.mpr (by linarith)

end
end SinaiFinite

#print axioms SinaiFinite.weight_pos
#print axioms SinaiFinite.weight_balance
#print axioms SinaiFinite.scaleSum_succ
#print axioms SinaiFinite.scaleSum_pos
#print axioms SinaiFinite.access_boundary
#print axioms SinaiFinite.access_gradient
#print axioms SinaiFinite.access_harmonic
#print axioms SinaiFinite.access_unique
#print axioms SinaiFinite.meanHit_gradient
#print axioms SinaiFinite.tail_split
#print axioms SinaiFinite.gradient_equation
#print axioms SinaiFinite.meanHit_boundary
#print axioms SinaiFinite.meanHit_poisson
#print axioms SinaiFinite.meanHit_reflected
#print axioms SinaiFinite.meanHit_drawdown_bound
#print axioms SinaiFinite.meanHit_unique
#print axioms SinaiFinite.weight_of_potential
#print axioms SinaiFinite.meanHit_potential_bound
#print axioms SinaiFinite.access_one
#print axioms SinaiFinite.access_one_bounds
#print axioms SinaiFinite.left_exit_last
#print axioms SinaiFinite.deep_site_left_exit_bound
