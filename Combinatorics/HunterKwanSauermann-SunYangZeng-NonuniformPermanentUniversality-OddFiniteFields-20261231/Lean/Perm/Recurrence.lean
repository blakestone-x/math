import Mathlib.Data.Real.Basic
import Mathlib.Tactic
namespace Perm
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

-- This is the exact deterministic iteration used in (18), with e any
-- uniform upper bound for the one-step error on indices n ≥ N.
theorem recurrence_iterate (G : ℕ → ℕ → ℝ) (a α B e : ℝ) (N : ℕ)
    (ha : 0 ≤ a) (ha1 : a ≤ 1) (hα : 0 ≤ α) (hB : 0 ≤ B) (he : 0 ≤ e)
    (hdiag : ∀ n, G n n = 0)
    (hgeom : ∀ n k, k ≤ n → G n k ≤ B * α ^ (k+1))
    (hstep : ∀ n k, N ≤ n → k < n →
      G n k ≤ a * G (n-1) k + (1-a) * G n (k+1) + e) :
    ∀ t n k, N+t ≤ n → k ≤ n →
      G n k ≤ (t : ℝ)*e + B * α^(k+1) * (a+(1-a)*α)^t := by
  have hb : 0 ≤ 1-a := by linarith
  have hr : 0 ≤ a+(1-a)*α := by positivity
  intro t
  induction t with
  | zero => intro n k hn hk; simpa using hgeom n k hk
  | succ t ih =>
    intro n k hn hk
    by_cases hkn : k = n
    · subst k; rw [hdiag]; positivity
    · have hlt : k < n := by omega
      have h₁ := ih (n-1) k (by omega) (by omega)
      have h₂ := ih n (k+1) (by omega) (by omega)
      calc
        G n k ≤ a * G (n-1) k + (1-a)*G n (k+1) + e := hstep n k (by omega) hlt
        _ ≤ a * ((t:ℝ)*e + B*α^(k+1)*(a+(1-a)*α)^t) +
          (1-a)*((t:ℝ)*e + B*α^(k+1+1)*(a+(1-a)*α)^t) + e := by gcongr
        _ = ((t+1:ℕ):ℝ)*e + B*α^(k+1)*(a+(1-a)*α)^(t+1) := by
          push_cast; rw [pow_succ α (k+1),pow_succ (a+(1-a)*α) t]; ring

-- Strict contraction factor in the binomial terminal expression.
theorem recurrence_factor (a α : ℝ) (ha : 0 ≤ a) (ha1 : a < 1) (hα : 0 ≤ α) (hα1 : α < 1) :
    0 ≤ a+(1-a)*α ∧ a+(1-a)*α < 1 := by
  constructor
  · have hb : 0 ≤ 1-a := by linarith
    positivity
  · nlinarith [mul_pos (sub_pos.mpr ha1) (sub_pos.mpr hα1)]

end Perm

#print axioms Perm.recurrence_iterate
#print axioms Perm.recurrence_factor
