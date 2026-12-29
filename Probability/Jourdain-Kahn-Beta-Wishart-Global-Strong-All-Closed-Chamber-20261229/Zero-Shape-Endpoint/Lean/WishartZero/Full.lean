import Mathlib.Tactic
open Finset
namespace WishartZero
variable {n : ℕ}
noncomputable def ratio (x : Fin n → ℝ) (i j : Fin n) := x i/(x i-x j)
noncomputable def drift (δ β gam : ℝ) (x : Fin n → ℝ) (i : Fin n) :=
  δ-2*gam*x i+2*β*∑ j,ratio x i j
def face (x : Fin n → ℝ) : Fin (n+1) → ℝ := Fin.cases 0 x
theorem face_strict (x : Fin n → ℝ) (hx : StrictMono x) (hp : ∀ i,0 < x i) :
    StrictMono (face x) := by
  intro i j h
  cases i using Fin.cases <;> cases j using Fin.cases
  · exact (lt_irrefl _ h).elim
  · simpa [face] using hp _
  · exact (Fin.not_lt_zero _ h).elim
  · simpa [face] using hx (Fin.succ_lt_succ_iff.mp h)
theorem face_zero_drift (x : Fin n → ℝ) (β gam : ℝ) :
    drift 0 β gam (face x) 0=0 := by simp [drift,ratio,face]
theorem face_rank_reduction (x : Fin n → ℝ) (hp : ∀ i, 0<x i) (β gam : ℝ) (i : Fin n) :
    drift 0 β gam (face x) i.succ = drift (2*β) β gam x i := by
  unfold drift
  rw [Fin.sum_univ_succ]
  simp [ratio,face, ne_of_gt (hp i)]
  ring
theorem smallest_drift_bound (x : Fin (n+1) → ℝ) (hx : StrictMono x)
    (hn : 0≤ x 0) (β gam : ℝ) (hβ : 0≤β) :
    drift 0 β gam x 0≤ -2*gam*x 0 := by
  have h : ∑ j, ratio x 0 j≤0 := by
    apply sum_nonpos
    intro j _
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [ratio]
    · exact div_nonpos_of_nonneg_of_nonpos hn (sub_nonpos.mpr (hx ((Fin.succ_pos _))).le)
  unfold drift
  nlinarith [mul_nonpos_of_nonneg_of_nonpos (show 0≤2*β by positivity) h]
theorem cutoff_theta_bound (x : Fin (n+1) → ℝ) (hx : Monotone x) (hε : 0 < ε)
    (d c : ℝ) (hd : 0≤d) (hc : 0≤c) (hc1 : c≤1)
    (hcut : x 0≤ε/2 → c=0) (i : Fin (n+1)) :
    |d*c/(2*Real.sqrt (x i))| ≤ d/(2*Real.sqrt (ε/2)) := by
  by_cases h : x 0≤ε/2
  · rw [hcut h]; simp; positivity
  · have hxi : ε/2 < x i := lt_of_lt_of_le (lt_of_not_ge h) (hx (Fin.zero_le i))
    have hp : 0 < Real.sqrt (ε/2) := Real.sqrt_pos.2 (by positivity)
    have hps : 0 < Real.sqrt (x i) := Real.sqrt_pos.2 (by linarith)
    have hs : Real.sqrt (ε/2) ≤ Real.sqrt (x i) := Real.sqrt_le_sqrt hxi.le
    rw [abs_of_nonneg (by positivity)]
    apply (div_le_div_iff₀ (by positivity : 0<2*Real.sqrt (x i)) (by positivity : 0<2*Real.sqrt (ε/2))).2
    have h1 : d*c≤d := by nlinarith
    have h2 := mul_le_mul_of_nonneg_right h1 (show 0≤2*Real.sqrt (ε/2) by positivity)
    have h3 := mul_le_mul_of_nonneg_left (show 2*Real.sqrt (ε/2)≤2*Real.sqrt (x i) by linarith) hd
    linarith
end WishartZero
#print axioms WishartZero.face_strict
#print axioms WishartZero.face_zero_drift
#print axioms WishartZero.face_rank_reduction
#print axioms WishartZero.smallest_drift_bound
#print axioms WishartZero.cutoff_theta_bound
