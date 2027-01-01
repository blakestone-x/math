import InitialRay

namespace Polyharmonic
open Classical Real
noncomputable section
theorem critical_dimension_nonmonotone_scalar {m:ℕ} (hm:5≤m) :
    ∃ a b c:ℝ,0<a ∧ a<b ∧ b<c ∧
      (∀ t:ℝ,0≤t→t≤a→∀ ell,scalarPolynomialCriterion m (integerOffsets m (4*m) ell) t) ∧
      ¬(∀ ell,scalarPolynomialCriterion m (integerOffsets m (4*m) ell) b) ∧
      (∀ t≥c,∀ ell,scalarPolynomialCriterion m (integerOffsets m (4*m) ell) t) := by
  have hm':0<m:=by omega
  obtain ⟨c0,hc0,hsmall⟩:=critical_small_positive_ray hm'
  obtain ⟨b,hb,hbad⟩:=critical_positive_failure hm
  obtain ⟨C,hC,hlarge⟩:=scalar_eventual_ray hm' (n:=4*m) le_rfl
  let a:=min c0 (b/2)
  let c:=max C (b+1)
  have ha:0<a:=lt_min hc0 (by positivity)
  have hab:a<b:= (min_le_right _ _).trans_lt (by linarith)
  have hbc:b<c:= (show b<b+1 by linarith).trans_le (le_max_right _ _)
  exact ⟨a,b,c,ha,hab,hbc,fun t ht hta=>hsmall t ht (hta.trans (min_le_left _ _)),fun h=>hbad (h 0),fun t ht=>hlarge t ((le_max_left _ _).trans ht)⟩
end
end Polyharmonic

#print axioms Polyharmonic.critical_dimension_nonmonotone_scalar
