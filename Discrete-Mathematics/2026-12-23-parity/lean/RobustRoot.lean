import RobustTransfer
import RootTwo

namespace Robust
open Transfer
set_option maxHeartbeats 1000000

theorem seed {a b : ℕ} (hb : 0<b) (h : (a+b)^2 < 2*b^2) :
    Certificate a b := by
  let t := 2*(a+b)+2
  have ht : 0<t := by unfold t;omega
  have gap : (a*t+1+b*t)^2 < 2*(b*t)^2 := by
    calc
      _ = (a+b)^2*t^2+2*(a+b)*t+1 := by ring
      _ < ((a+b)^2+1)*t^2 := by unfold t;nlinarith
      _ ≤ 2*b^2*t^2 := Nat.mul_le_mul_right _ h
      _ = _ := by ring
  apply (finite_criterion a b hb).1.mpr
  exact ⟨a*t+1,b*t,Nat.mul_pos hb ht,by nlinarith,Parity.rational _ _ (Nat.mul_pos hb ht) gap⟩

/-- One threshold factor works for every multiplicity, even if
the multiplicity grows with the degree. -/
theorem robust_root (c : ℝ) (hc : c < Real.sqrt 2 - 1) :
    ∃ D₀ : ℕ, ∀ m : ℕ, 0 < m → ∀ D ≥ m*D₀,
      ∃ N : ℕ, c*(D : ℝ)^2 < (m : ℝ)*N ∧ Strong N D m := by
  obtain ⟨a,b,hb,h,low⟩ := Parity.below c hc
  obtain ⟨D₀,g⟩ := from_certificate (seed hb h)
  refine ⟨D₀,fun m hm D hd => ?_⟩
  obtain ⟨N,hn,t⟩ := g m hm D hd
  refine ⟨N,?_,t⟩
  apply lt_of_mul_lt_mul_left _ (Nat.cast_nonneg b)
  calc
    _ = c*b*(D:ℝ)^2 := by ring
    _ ≤ (a:ℝ)*D^2 := mul_le_mul_of_nonneg_right low (sq_nonneg _)
    _ < b*((m:ℝ)*N) := by exact_mod_cast hn

#print axioms robust_root
end Robust
