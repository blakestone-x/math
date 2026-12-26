import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/-!
Scalar part of the cluster estimate. The variables z are the nonnegative
square roots of the normalized retained masses. No bound on list length.
The graph construction and the resistance estimate are separate inputs.
-/
namespace MemoryWalk
noncomputable section

def moment (d : ℕ) : List ℝ → ℝ
  | [] => 0
  | x :: xs => x^d + moment d xs

theorem defect (z : List ℝ) (h : ∀ x ∈ z, 0 ≤ x) (a : ℝ) (ha : 0 ≤ a) :
    3*a^2 * moment 2 z - 2*a^3 * moment 1 z ≤ moment 4 z := by
  induction z with
  | nil => simp [moment]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hp : 0 ≤ x * (x + 2*a) * (x-a)^2 := by positivity
    simp only [moment, pow_one]
    linarith only [ht, hp]

theorem mass (z : List ℝ) (h : ∀ x ∈ z, 0 ≤ x)
    (norm : moment 2 z = 1) (a W B : ℝ)
    (ha : 0 ≤ a) (hs : a * moment 1 z = 1)
    (hw : 0 ≤ W) (hb : W ≤ a^2 * B^2) :
    W * (1 - moment 4 z) / 2 ≤ B^2 / 8 := by
  have low := defect z h a ha
  rw [norm] at low
  have hl : a^2 ≤ moment 4 z := by
    linarith only [low, congrArg (fun x : ℝ => a^2*x) hs]
  by_cases hc : 1 ≤ moment 4 z
  · have hi := mul_nonpos_of_nonneg_of_nonpos hw (sub_nonpos.mpr hc)
    linarith only [hi, sq_nonneg B]
  · have hp := mul_nonneg (sub_nonneg.mpr hb)
        (sub_nonneg.mpr (le_of_not_ge hc))
    have hq := mul_nonneg (sq_nonneg a) (mul_nonneg (sq_nonneg B) (sub_nonneg.mpr hl))
    have hr := mul_nonneg (sq_nonneg B) (sq_nonneg (2*a^2-1))
    linarith only [hp, hq, hr]

theorem cubic (n B c : ℝ) (hn : 0 ≤ n) (hb : 0 ≤ B) (hc : 0 ≤ c) :
    c*(n-B)*B^2/8 ≤ c*n^3/54 := by
  have hp : 0 ≤ c * (B-2*n/3)^2 * (B+n/3) := by positivity
  linarith only [hp]

theorem transfer (n B c k W S K err : ℝ) (hn : 0 ≤ n) (hb : 0 ≤ B)
    (hk : 0 ≤ k) (hc : 2/11 ≤ c) (size : 0 ≤ n-B-497*k)
    (hw : W ≤ B^2) (hs : S ≤ B^2/8)
    (bound : K ≤ c*(n-B-497*k)*S + 15*k*W/2 + err) :
    K + 3*k*B^2 ≤ c*n^3/54 + err := by
  have h0 : 0 ≤ c := by linarith
  have p := mul_nonneg (mul_nonneg h0 size) (sub_nonneg.mpr hs)
  have q := mul_nonneg hk (sub_nonneg.mpr hw)
  have r := mul_nonneg (mul_nonneg hk (sq_nonneg B)) (sub_nonneg.mpr hc)
  have t := mul_nonneg hk (sq_nonneg B)
  linarith only [bound, p, q, r, t, cubic n B c hn hb h0]

-- The voltage and flow equations at an oriented pair, for arbitrary arc data.
theorem ohm (ai aj Hi Hj bi bj gi gj f : ℝ)
    (hi : gi = Hi - ai*(bi-f)) (hj : gj = Hj - aj*(bj+f)) (hf : f = gi-gj) :
    (1-ai-aj)*f = Hi-Hj-ai*bi+aj*bj := by
  linarith

theorem tangent (d : ℝ) (hd : 0 < d) :
    (1/2 - 1/d)/2 ≤ 1/20 + d/50 := by
  field_simp
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  nlinarith [sq_nonneg (d-5)]

-- Exact certificate of the minimum for the symmetric K4 parallel reduction.
theorem four_clique (f g h : ℝ) (flow : f + g + h = 1) :
    1/2 + f^2/2 + 5*(g^2+h^2)/6 ≥ 8/11 := by
  have t : 0 ≤ (f-5/11)^2/2 + 5*((g-3/11)^2+(h-3/11)^2)/6 := by positivity
  linarith only [flow, t]

theorem four_clique_equality :
    (1:ℝ)/2 + (5/11:ℝ)^2/2 + 5*((3/11:ℝ)^2+(3/11:ℝ)^2)/6 = 8/11 := by
  norm_num

end
#print axioms defect
#print axioms mass
#print axioms cubic
#print axioms transfer
#print axioms ohm
#print axioms tangent
#print axioms four_clique
#print axioms four_clique_equality
end MemoryWalk
