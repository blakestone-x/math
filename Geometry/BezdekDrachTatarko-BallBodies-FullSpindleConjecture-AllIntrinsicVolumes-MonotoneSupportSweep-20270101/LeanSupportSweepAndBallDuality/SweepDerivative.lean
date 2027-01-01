import SweepMax
import Mathlib.Analysis.Calculus.Deriv.MeanValue
open Set Filter
open scoped Topology
namespace SpindleSweep

theorem slope_continuous (b:ℝ) (hb:0<b) : Continuous (slopeT b) := by
  unfold slopeT
  exact continuous_id.div (Real.continuous_sqrt.comp (continuous_const.add (continuous_id.pow 2)))
    (fun v=>(sqrt_pos_pair b v hb).ne')

theorem support_derivative (b z l:ℝ) (hb:0<b) :
    HasDerivAt (support b z) (z-slopeT b l) l := by
  have h:HasDerivAt (fun v:ℝ=>b^2+v^2) (2*l) l := by
    convert ((hasDerivAt_id l).pow 2).const_add (b^2) using 1 ; simp
  have hR:=h.sqrt (show b^2+l^2≠0 by positivity)
  have ht:=((hasDerivAt_const l (1:ℝ)).sub hR)
  have hp:HasDerivAt (fun v:ℝ=>v*z) z l := by simpa using (hasDerivAt_id l).mul_const z
  convert hp.add ht using 1 ; simp [slopeT]
  field_simp [(sqrt_pos_pair b l hb).ne'] ; ring

theorem branch_meets (b z l:ℝ) (hb:0<b) (hl:0≤l) (hz:0≤z) (hz1:z≤1) (ht:z=slopeT b l) :
    sweepValue b z l=support b z l := by
  obtain ⟨⟨v,hv,he⟩,hmax⟩:=sweep_exact b z l hb hz hz1 hl
  exact le_antisymm (he ▸ endpoint_max b z l hb hl ht.ge v hv) (hmax l ⟨hl,le_rfl⟩)

theorem sweep_derivative (b z l:ℝ) (hb:0<b) (hl:0≤l) (hz:0≤z) (hz1:z≤1) :
    HasDerivAt (sweepValue b z) (max 0 (z-slopeT b l)) l := by
  let c:=1-b*Real.sqrt (1-z^2)
  have hc:ContinuousAt (slopeT b) l:=(slope_continuous b hb).continuousAt
  rcases lt_trichotomy z (slopeT b l) with hlt|he|hgt
  · rw [max_eq_left (sub_nonpos.mpr hlt.le)]
    apply (hasDerivAt_const l c).congr_of_eventuallyEq
    filter_upwards [continuousAt_const.eventually_lt hc hlt] with v hv
    exact if_pos hv.le
  · have hdz : z-slopeT b l=0 := sub_eq_zero.mpr he
    rw [hdz,max_self]
    let A:Set ℝ:={v|z≤slopeT b v}
    have hA:HasDerivWithinAt (sweepValue b z) 0 A l := by
      apply (hasDerivAt_const l c).hasDerivWithinAt.congr
      · intro v hv; exact if_pos hv
      · exact if_pos he.le
    have hB:HasDerivWithinAt (sweepValue b z) 0 Aᶜ l := by
      have hd:=support_derivative b z l hb
      rw [hdz] at hd
      apply hd.hasDerivWithinAt.congr
      · intro v hv; exact if_neg hv
      · exact branch_meets b z l hb hl hz hz1 he
    have H:=hA.union hB
    rw [Set.union_compl_self,hasDerivWithinAt_univ] at H
    exact H
  · rw [max_eq_right (sub_nonneg.mpr hgt.le)]
    apply (support_derivative b z l hb).congr_of_eventuallyEq
    filter_upwards [hc.eventually_lt continuousAt_const hgt] with v hv
    exact if_neg (not_le.mpr hv)

end SpindleSweep

#print axioms SpindleSweep.slope_continuous
#print axioms SpindleSweep.support_derivative
#print axioms SpindleSweep.branch_meets
#print axioms SpindleSweep.sweep_derivative
