import RiisSharpCutoff51ArithmeticFormal
noncomputable section
namespace RiisSharpCutoff51
open RiisP16Tail
set_option maxHeartbeats 1000000
/-- Exact high-residual original-probability cutoff, eliminating the need
    for logarithmic length estimates in the adaptive root bridge. -/
theorem nu_bound_44 (z o:Nat) (ho:4≤o) (hprob:u z o≤(1:Real)/2^44):
    ((z+o:Nat):Real)*u z o≤380/(2^44:Real) := by
  by_cases H:z+o≤380
  · calc
      _ ≤ (380:Real)*(1/2^44) := mul_le_mul (by exact_mod_cast H) hprob (by unfold u;positivity) (by norm_num)
      _ = _ := by ring
  · have E:=nu_monotone 376 4 z o (by omega) (by omega) ho
    exact E.trans (by norm_num [u])

theorem factor_44 (z o:Nat) (ho:4≤o) (hprob:u z o≤(1:Real)/2^44):
    (21/4:Real)*(((z+o:Nat):Real)*u z o)<(1:Real)/2^33 := by
  have E:=mul_le_mul_of_nonneg_left (nu_bound_44 z o ho hprob) (by norm_num:(0:Real)≤21/4)
  exact E.trans_lt (by norm_num)
end RiisSharpCutoff51
#print axioms RiisSharpCutoff51.factor_44
