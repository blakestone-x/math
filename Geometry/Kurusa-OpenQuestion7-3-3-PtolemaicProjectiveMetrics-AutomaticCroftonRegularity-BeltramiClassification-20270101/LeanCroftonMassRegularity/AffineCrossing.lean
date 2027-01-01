import IncidenceFubini
namespace Crofton
open Classical MeasureTheory Set
noncomputable def affineCrossingLength (A B α β h:ℝ) : ℝ :=
  (volume.restrict (Icc A B)).real {s:ℝ| |α*s+β|≤h}
theorem affineCrossingLength_le_interval {A B α β h:ℝ} (hAB:A≤B) :
    affineCrossingLength A B α β h≤B-A := by
  unfold affineCrossingLength
  have H:=measureReal_mono (μ:=volume.restrict (Icc A B)) (subset_univ ({s:ℝ| |α*s+β|≤h}))
  rwa [measureReal_restrict_apply_univ,Real.volume_real_Icc_of_le hAB] at H
theorem affineCrossingLength_le_slope {A B α β h:ℝ} (hα:α≠0) (hh:0≤h) :
    affineCrossingLength A B α β h≤2*h/|α| := by
  have hmeas:MeasurableSet {s:ℝ| |α*s+β|≤h}:=measurableSet_le (show Measurable (fun s:ℝ=>|α*s+β|) from (show Continuous (fun s:ℝ=>|α*s+β|) by fun_prop).measurable) measurable_const
  unfold affineCrossingLength
  rw [measureReal_restrict_apply hmeas]
  have hsub:({s:ℝ| |α*s+β|≤h}∩Icc A B)⊆Icc (-(β/α)-h/|α|) (-(β/α)+h/|α|):=by
    intro s hs
    have hs':|α*s+β|≤h:=hs.1
    have Hfac:α*(s+β/α)=α*s+β:=by field_simp
    have H:|s+β/α|≤h/|α| := by
      apply (le_div_iff₀ (abs_pos.mpr hα)).mpr
      rw [mul_comm,←abs_mul,Hfac]
      exact hs'
    rw [abs_le] at H
    exact ⟨by linarith [H.1],by linarith [H.2]⟩
  have HF:volume (Icc (-(β/α)-h/|α|) (-(β/α)+h/|α|))≠⊤ := by rw [Real.volume_Icc]; exact ENNReal.ofReal_ne_top
  have H:=measureReal_mono hsub HF
  rw [Real.volume_real_Icc_of_le (by linarith [div_nonneg hh (abs_nonneg α)])] at H
  calc
    _≤_:=H
    _=2*h/|α|:=by ring
theorem affineCrossingLength_potential_bound {A B α β H r ρ C₂:ℝ}
    (hAB:A≤B) (hH:1≤H) (hr:0<r) (hC₂:0<C₂)
    (hgeom: (∃ s∈Icc A B,|α*s+β|≤H*r)→ρ≤C₂*|α|+H*r) :
    affineCrossingLength A B α β (H*r)≤max ((B-A)*2*H) (4*H*C₂)*(r/max r ρ) := by
  let L:=max ((B-A)*2*H) (4*H*C₂)
  have hL:0≤L:=by dsimp [L]; positivity
  have hR:0<H*r:=by positivity
  by_cases hcross:∃ s∈Icc A B,|α*s+β|≤H*r
  · have hg:=hgeom hcross
    by_cases hnear:ρ≤2*H*r
    · have hmax: max r ρ≤2*H*r := max_le (by nlinarith) hnear
      have hmaxpos:=hr.trans_le (le_max_left r ρ)
      have Hlen:=affineCrossingLength_le_interval (α:=α) (β:=β) (h:=H*r) hAB
      refine Hlen.trans ?_
      rw [show L*(r/max r ρ)=(L*r)/(max r ρ) by ring]
      apply (le_div_iff₀ hmaxpos).mpr
      calc
        (B-A)*max r ρ≤(B-A)*(2*H*r):=mul_le_mul_of_nonneg_left hmax (sub_nonneg.mpr hAB)
        _=((B-A)*2*H)*r:=by ring
        _≤L*r:=mul_le_mul_of_nonneg_right (le_max_left _ _) hr.le
    · have hfar:2*H*r<ρ:=lt_of_not_ge hnear
      have hρ:0<ρ:=by linarith
      have hα:0 < |α| :=by
        by_contra h
        have hz:|α|=0:=le_antisymm (le_of_not_gt h) (abs_nonneg α)
        rw [hz,mul_zero,zero_add] at hg
        linarith
      have hslope:=affineCrossingLength_le_slope (A:=A) (B:=B) (β:=β) (abs_pos.mp hα) hR.le
      refine hslope.trans ?_
      rw [max_eq_right (by nlinarith [mul_nonneg (sub_nonneg.mpr hH) hr.le] :r≤ρ)]
      calc
        2*(H*r)/|α|≤(4*H*C₂)*(r/ρ):=by
          have Hgeom:ρ≤2*C₂*|α|:=by linarith
          have Hmul:=mul_le_mul_of_nonneg_left Hgeom (show 0≤2*H*r by positivity)
          rw [show (4*H*C₂)*(r/ρ)=(4*H*C₂*r)/ρ by ring]
          apply (div_le_div_iff₀ hα hρ).mpr
          nlinarith
        _≤L*(r/ρ):=mul_le_mul_of_nonneg_right (le_max_right _ _) (div_nonneg hr.le hρ.le)
  · have Hset: {s:ℝ| |α*s+β|≤H*r}∩Icc A B=∅:=by
      apply Set.eq_empty_iff_forall_notMem.mpr
      intro s hs
      exact hcross ⟨s,hs.2,hs.1⟩
    have hmeas:MeasurableSet {s:ℝ| |α*s+β|≤H*r}:=measurableSet_le (show Measurable (fun s:ℝ=>|α*s+β|) from (show Continuous (fun s:ℝ=>|α*s+β|) by fun_prop).measurable) measurable_const
    unfold affineCrossingLength
    rw [measureReal_restrict_apply hmeas,Hset,measureReal_empty]
    exact mul_nonneg hL (div_nonneg hr.le (hr.le.trans (le_max_left _ _)))
end Crofton

#print axioms Crofton.affineCrossingLength
#print axioms Crofton.affineCrossingLength_le_interval
#print axioms Crofton.affineCrossingLength_le_slope
#print axioms Crofton.affineCrossingLength_potential_bound
