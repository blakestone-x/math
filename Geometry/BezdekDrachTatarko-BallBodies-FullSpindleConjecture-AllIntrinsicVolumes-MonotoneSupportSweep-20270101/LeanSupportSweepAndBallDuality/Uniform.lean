import SweepDerivative
import Mathlib.Analysis.Calculus.Deriv.MeanValue
open Set Filter
open scoped Topology
namespace SpindleSweep

theorem uniform_sweep_derivative (b l:ℝ) (hb:0<b) (hl:0<l) (ε:ℝ) (hε:0<ε) :
    ∃δ>0,∀z∈Set.Icc (0:ℝ) 1,∀h:ℝ,h≠0→|h|<δ→
      |(sweepValue b z (l+h)-sweepValue b z l)/h-max 0 (z-slopeT b l)|<ε := by
  have hc:=Metric.continuousAt_iff.mp ((slope_continuous b hb).continuousAt (x:=l))
  obtain ⟨d,hd,hD⟩:=hc ε hε
  let δ:=min d l
  have hδ:0<δ:=lt_min hd hl
  refine ⟨δ,hδ,?_⟩
  intro z hz h hne hh
  have hhd:|h|<d:=hh.trans_le (min_le_left _ _)
  have hhl:|h|<l:=hh.trans_le (min_le_right _ _)
  have hL:0≤l+h:=by have H:=neg_le_abs h; linarith
  have hfun (v:ℝ) (hv:0≤v):HasDerivAt (sweepValue b z) (max 0 (z-slopeT b v)) v :=
    sweep_derivative b z v hb hv hz.1 hz.2
  have hM (a c:ℝ) (ha:0≤a) (hac:a<c):
      ∃v∈Set.Ioo a c,max 0 (z-slopeT b v)=(sweepValue b z c-sweepValue b z a)/(c-a) :=
    exists_hasDerivAt_eq_slope _ _ hac
      (fun v hv=>(hfun v (ha.trans hv.1)).continuousAt.continuousWithinAt)
      (fun v hv=>hfun v (ha.trans hv.1.le))
  have hE:∃v:ℝ,|v-l|<d ∧ max 0 (z-slopeT b v)=(sweepValue b z (l+h)-sweepValue b z l)/h := by
    rcases lt_or_gt_of_ne hne with hp|hp
    · obtain ⟨v,hv,he⟩:=hM (l+h) l hL (by linarith)
      refine ⟨v,?_,?_⟩
      · rw [abs_of_neg (by linarith [hv.2])]
        rw [abs_of_neg hp] at hhd
        linarith [hv.1]
      · rw [he]
        field_simp [hne]; ring
    · obtain ⟨v,hv,he⟩:=hM l (l+h) hl.le (by linarith)
      refine ⟨v,?_,?_⟩
      · rw [abs_of_pos (by linarith [hv.1])]
        rw [abs_of_pos hp] at hhd
        linarith [hv.2]
      · rwa [show l+h-l=h by ring] at he
  obtain ⟨v,hv,he⟩:=hE
  have H:=hD (by simpa [Real.dist_eq] using hv)
  rw [Real.dist_eq] at H
  rw [←he]
  apply lt_of_le_of_lt (abs_max_sub_max_le_max 0 (z-slopeT b v) 0 (z-slopeT b l))
  simp only [sub_self,abs_zero]
  rw [max_eq_right (abs_nonneg (z-slopeT b v-(z-slopeT b l)))]
  rw [show z-slopeT b v-(z-slopeT b l)=slopeT b l-slopeT b v by ring,abs_sub_comm]
  exact H

end SpindleSweep

#print axioms SpindleSweep.uniform_sweep_derivative
