import CutAndReciprocal

namespace Crofton
open MeasureTheory Set Filter intervalIntegral
noncomputable def tailMass (M:ℝ→ℝ) (r:ℝ) : ℝ := ∫ t in Ioi r,M t/t^2
theorem tailMass_integrable {M:ℝ→ℝ} {r B:ℝ} (hr:0<r) (hM:Measurable M)
    (hn:∀ t,0≤M t) (hB:∀ t,M t≤B) :
    IntegrableOn (fun t=>M t/t^2) (Ioi r) := by
  have H:IntegrableOn (fun t:ℝ=>t^(-2:ℝ)) (Ioi r):=integrableOn_Ioi_rpow_of_lt (by norm_num) hr
  apply (H.const_mul B).mono' (hM.div (measurable_id.pow_const 2)).aestronglyMeasurable
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  have htpos:=hr.trans ht
  rw [Real.norm_eq_abs,abs_of_nonneg (by positivity [hn t]),Real.rpow_neg htpos.le]
  simpa [div_eq_mul_inv] using mul_le_mul_of_nonneg_right (hB t) (by positivity :0≤(t^2)⁻¹)
theorem tailMass_split {M:ℝ→ℝ} {a b B:ℝ} (ha:0<a) (hab:a≤b)
    (hM:Measurable M) (hn:∀ t,0≤M t) (hB:∀ t,M t≤B) :
    tailMass M a =tail (fun t=>M t/t^2) b (tailMass M b) a := by
  have Hi:=tailMass_integrable ha hM hn hB
  have H1:IntegrableOn (fun t=>M t/t^2) (Ioc a b):=Hi.mono_set Ioc_subset_Ioi_self
  have H2:IntegrableOn (fun t=>M t/t^2) (Ioi b):=Hi.mono_set (Ioi_subset_Ioi hab)
  unfold tailMass tail
  rw [←Ioc_union_Ioi_eq_Ioi hab,setIntegral_union (by exact disjoint_left.mpr (fun t ht ht'=>not_lt_of_ge ht.2 ht')) measurableSet_Ioi H1 H2]
  rw [intervalIntegral.integral_symm a b,intervalIntegral.integral_of_le hab]
  ring
theorem tailMass_intervalIntegrable {M:ℝ→ℝ} {a b B:ℝ} (ha:0<a) (hab:a≤b)
    (hM:Measurable M) (hn:∀ t,0≤M t) (hB:∀ t,M t≤B) :
    IntervalIntegrable (fun t=>M t/t^2) volume a b := by
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab]
  exact (tailMass_integrable ha hM hn hB).mono_set Ioc_subset_Ioi_self
theorem tailMass_ge_mass {M:ℝ→ℝ} {r B:ℝ} (hr:0<r) (hM:Measurable M)
    (hn:∀ t,0≤M t) (hB:∀ t,M t≤B) (hm:Monotone M) :
    M r/r≤tailMass M r := by
  have H:IntegrableOn (fun t:ℝ=>t^(-2:ℝ)) (Ioi r):=integrableOn_Ioi_rpow_of_lt (by norm_num) hr
  have H2:=tailMass_integrable hr hM hn hB
  have H3: (∫ t in Ioi r, M r*t^(-2:ℝ))≤tailMass M r:=by
    apply integral_mono_ae (H.const_mul _) H2
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    have htpos:=hr.trans ht
    rw [Real.rpow_neg htpos.le]
    simpa [div_eq_mul_inv] using mul_le_mul_of_nonneg_right (hm ht.le) (by positivity :0≤(t^2)⁻¹)
  rw [MeasureTheory.integral_const_mul,integral_Ioi_rpow_of_lt (by norm_num :(-2:ℝ)< -1) hr] at H3
  norm_num at H3
  simpa [div_eq_mul_inv,Real.rpow_neg hr.le] using H3
theorem quadratic_mass_bootstrap {M:ℝ→ℝ} {a b B C:ℝ} (ha:0<a) (hab:a≤b) (hC:0<C)
    (hM:Measurable M) (hn:∀ t,0≤M t) (hB:∀ t,M t≤B) (hm:Monotone M)
    (hineq:∀ t∈Icc a b,M t≤C*(t*tailMass M t)^2)
    (hsmall:b*tailMass M b≤1/(2*C)) :
    M a≤a^2/(C*b^2) := by
  have hb:=ha.trans_le hab
  have hq0:0≤tailMass M b:=integral_nonneg (fun t=>div_nonneg (hn t) (sq_nonneg t))
  by_cases hz:tailMass M b=0
  · have H:=tailMass_ge_mass hb hM hn hB hm
    rw [hz] at H
    have H0:M b≤0:=by simpa using (div_le_iff₀ hb).mp H
    exact (hm hab).trans (H0.trans (by positivity))
  · have hq:0<tailMass M b:=lt_of_le_of_ne hq0 (Ne.symm hz)
    have hi:=tailMass_intervalIntegrable ha hab hM hn hB
    have hB0:0≤B:=(hn a).trans (hB a)
    have hbound:∀ t∈Icc a b, |M t/t^2|≤B/a^2 := by
      intro t ht
      have htpos:=ha.trans_le ht.1
      rw [abs_of_nonneg (by positivity [hn t])]
      refine (div_le_div_of_nonneg_right (hB t) (sq_nonneg t)).trans ?_
      apply div_le_div_of_nonneg_left hB0 (sq_pos_of_pos ha)
      nlinarith [mul_nonneg (sub_nonneg.mpr ht.1) (show 0≤a+t by linarith)]
    have hgineq:∀ t∈Icc a b,M t/t^2≤C*(tail (fun t=>M t/t^2) b (tailMass M b) t)^2 := by
      intro t ht
      rw [←tailMass_split (ha.trans_le ht.1) ht.2 hM hn hB]
      apply (div_le_iff₀ (sq_pos_of_pos (ha.trans_le ht.1))).mpr
      convert hineq t ht using 1
      ring
    have H:=reciprocal_growth_bound (q0:=tailMass M b) (B:=B/a^2) hab hq (by positivity) hi
      (fun t _=>div_nonneg (hn t) (sq_nonneg t)) hbound hgineq
    rw [←tailMass_split ha hab hM hn hB] at H
    have hs:2*C*b*tailMass M b≤1 := by
      have Hs: (b*tailMass M b)*(2*C)≤1:=(le_div_iff₀ (by positivity :0<2*C)).mp hsmall
      linarith
    have Hrec:2*C*b≤(tailMass M b)⁻¹:=by
      rw [←one_div]
      apply (le_div_iff₀ hq).mpr
      simpa [one_div] using hs
    have Hrec2:C*b≤(tailMass M a)⁻¹:=by nlinarith
    have hqa:0<tailMass M a:=by
      rw [tailMass_split ha hab hM hn hB]
      exact hq.trans_le (tail_ge hab ⟨le_rfl,hab⟩ hi (fun t _=>div_nonneg (hn t) (sq_nonneg t)))
    have hqaBound:tailMass M a≤1/(C*b):=by
      apply (le_div_iff₀ (mul_pos hC hb)).mpr
      have Ht: (C*b)*tailMass M a≤1:=(le_div_iff₀ hqa).mp (by simpa [one_div] using Hrec2)
      linarith
    calc
      M a≤C*(a*tailMass M a)^2:=hineq a ⟨le_rfl,hab⟩
      _≤C*(a*(1/(C*b)))^2:=by
        have HH:=mul_le_mul_of_nonneg_left hqaBound ha.le
        nlinarith [mul_nonneg hC.le (mul_nonneg (sub_nonneg.mpr HH) (show 0≤a*tailMass M a+a*(1/(C*b)) by positivity))]
      _=a^2/(C*b^2):=by field_simp
end Crofton

#print axioms Crofton.tailMass
#print axioms Crofton.tailMass_integrable
#print axioms Crofton.tailMass_split
#print axioms Crofton.tailMass_intervalIntegrable
#print axioms Crofton.tailMass_ge_mass
#print axioms Crofton.quadratic_mass_bootstrap
