import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Topology.UniformSpace.Dini



namespace Crofton
open MeasureTheory Set Filter intervalIntegral
theorem cut_identity (a b c d E F:ℝ) :
    (a+b+E)*(c+d+E)+(a+d+F)*(b+c+F)-(a+c+E+F)*(b+d+E+F)=2*(a*c+b*d-E*F) := by ring
theorem cut_ptolemy {a b c d E F:ℝ} (ha:0≤a) (hb:0≤b) (hc:0≤c) (hd:0≤d) (hF:0≤F)
    (hp:(a+c+E+F)*(b+d+E+F)≤(a+b+E)*(c+d+E)+(a+d+F)*(b+c+F)) :
    E*F≤(a+d+F)*(b+c+F) := by
  have H:=cut_identity a b c d E F
  have H1:E*F≤a*c+b*d:=by linarith
  calc
    _≤a*c+b*d:=H1
    _≤(a+d)*(b+c):=by nlinarith [mul_nonneg ha hb,mul_nonneg hc hd]
    _≤(a+d+F)*(b+c+F):=mul_le_mul (by linarith) (by linarith) (by positivity) (by positivity)
theorem rectangle_mass_bound {a b c d E F M C:ℝ} (ha:0≤a) (hb:0≤b) (hc:0≤c) (hd:0≤d)
    (hF:0≤F) (_hM:0≤M) (hMF:M≤F) (hC:0<C) (hCE:C≤E)
    (hp:(a+c+E+F)*(b+d+E+F)≤(a+b+E)*(c+d+E)+(a+d+F)*(b+c+F)) :
    M≤(a+d+F)*(b+c+F)/C := by
  apply (le_div_iff₀ hC).mpr
  calc
    M*C≤F*E:=mul_le_mul hMF hCE hC.le hF
    _=E*F:=mul_comm _ _
    _≤_:=cut_ptolemy ha hb hc hd hF hp
noncomputable def tail (g:ℝ→ℝ) (b q0 x:ℝ) : ℝ := q0-∫ t in b..x,g t
theorem tail_at_b (g:ℝ→ℝ) (b q0:ℝ) : tail g b q0 b=q0 := by simp [tail]
theorem tail_ge {g:ℝ→ℝ} {a b q0 x:ℝ} (_hab:a≤b) (hx:x∈Icc a b)
    (_hg:IntervalIntegrable g volume a b) (hn:∀ t∈Icc a b,0≤g t) :
    q0≤tail g b q0 x := by
  unfold tail
  rw [integral_symm]
  have H:0≤∫ t in x..b,g t := integral_nonneg hx.2 (fun t ht=>hn t ⟨hx.1.trans ht.1,ht.2⟩)
  linarith
theorem tail_diff_bound {g:ℝ→ℝ} {a b q0 B x y:ℝ} (hab:a≤b)
    (hx:x∈Icc a b) (hy:y∈Icc a b) (hg:IntervalIntegrable g volume a b)
    (hB:∀ t∈Icc a b, |g t|≤B) :
    |tail g b q0 x-tail g b q0 y|≤B*|x-y| := by
  have hbx:IntervalIntegrable g volume b x := hg.mono_set (by rw [uIcc_comm b x,uIcc_of_le hx.2,uIcc_of_le hab]; exact Icc_subset_Icc_left hx.1)
  have hby:IntervalIntegrable g volume b y := hg.mono_set (by rw [uIcc_comm b y,uIcc_of_le hy.2,uIcc_of_le hab]; exact Icc_subset_Icc_left hy.1)
  unfold tail
  have H: (q0-∫ t in b..x,g t)-(q0-∫ t in b..y,g t)=∫ t in x..y,g t := by
    rw [←integral_interval_sub_left hby hbx]
    ring
  rw [H]
  have H' := norm_integral_le_of_norm_le_const (a:=x) (b:=y) (C:=B) (f:=g) (fun t ht=>by
    rw [Real.norm_eq_abs]
    apply hB
    have hxy:t∈uIcc x y:=uIoc_subset_uIcc ht
    exact ⟨le_trans (le_min hx.1 hy.1) hxy.1,le_trans hxy.2 (max_le hx.2 hy.2)⟩)
  rw [Real.norm_eq_abs,abs_sub_comm] at H' 
  exact H'
theorem reciprocal_tail_lipschitz {g:ℝ→ℝ} {a b q0 B:ℝ} (hab:a≤b) (hq:0<q0) (hB0:0≤B)
    (hg:IntervalIntegrable g volume a b) (hn:∀ t∈Icc a b,0≤g t) (hB:∀ t∈Icc a b, |g t|≤B) :
    LipschitzOnWith ⟨B/q0^2,by positivity⟩ (fun x=>(tail g b q0 x)⁻¹) (uIcc a b) := by
  apply LipschitzOnWith.of_dist_le_mul
  rw [uIcc_of_le hab]
  intro x hx y hy
  have hxq:=tail_ge (q0:=q0) hab hx hg hn
  have hyq:=tail_ge (q0:=q0) hab hy hg hn
  have hxpos:=hq.trans_le hxq
  have hypos:=hq.trans_le hyq
  have H:=tail_diff_bound hab hx hy hg hB (q0:=q0)
  rw [Real.dist_eq,Real.dist_eq]
  change |(tail g b q0 x)⁻¹-(tail g b q0 y)⁻¹|≤B/q0^2*|x-y|
  rw [show (tail g b q0 x)⁻¹-(tail g b q0 y)⁻¹=(tail g b q0 y-tail g b q0 x)/(tail g b q0 x*tail g b q0 y) by field_simp,abs_div,abs_of_pos (mul_pos hxpos hypos),abs_sub_comm]
  have hden:q0^2≤tail g b q0 x*tail g b q0 y:=by
    rw [pow_two]
    exact mul_le_mul hxq hyq hq.le hxpos.le
  calc
    _≤(B*|x-y|)/(tail g b q0 x*tail g b q0 y):=div_le_div_of_nonneg_right H (by positivity)
    _≤(B*|x-y|)/q0^2:=div_le_div_of_nonneg_left (by positivity) (by positivity) hden
    _=B/q0^2*|x-y|:=by ring
theorem reciprocal_tail_deriv_ae {g:ℝ→ℝ} {a b q0:ℝ} (hab:a≤b) (hq:0<q0)
    (hg:IntervalIntegrable g volume a b) (hn:∀ t∈Icc a b,0≤g t) :
    ∀ᵐ x:ℝ,x∈Icc a b→HasDerivAt (fun x=>(tail g b q0 x)⁻¹) (g x/(tail g b q0 x)^2) x := by
  filter_upwards [hg.ae_hasDerivAt_integral] with x hx hmem
  have H:=hx (by simpa [uIcc_of_le hab] using hmem) b (by simp)
  have ht:HasDerivAt (tail g b q0) (-g x) x := by
    simpa [tail] using (hasDerivAt_const x q0).sub H
  have hpos:=hq.trans_le (tail_ge hab hmem hg hn)
  simpa using ht.inv hpos.ne'
theorem reciprocal_growth_bound {g:ℝ→ℝ} {a b q0 B C:ℝ} (hab:a≤b) (hq:0<q0) (hB0:0≤B)
    (hg:IntervalIntegrable g volume a b) (hn:∀ t∈Icc a b,0≤g t) (hB:∀ t∈Icc a b, |g t|≤B)
    (hineq:∀ t∈Icc a b,g t≤C*(tail g b q0 t)^2) :
    q0⁻¹-(tail g b q0 a)⁻¹≤C*(b-a) := by
  let f:=fun x=>(tail g b q0 x)⁻¹
  have hac:AbsolutelyContinuousOnInterval f a b :=
    (reciprocal_tail_lipschitz hab hq hB0 hg hn hB).absolutelyContinuousOnInterval
  have hderiv:∀ᵐ x:ℝ,x∈Icc a b→deriv f x≤C := by
    filter_upwards [reciprocal_tail_deriv_ae hab hq hg hn] with x hx hmem
    have H:=hx hmem
    rw [H.deriv]
    have hpos:=hq.trans_le (tail_ge hab hmem hg hn)
    exact (div_le_iff₀ (sq_pos_of_pos hpos)).mpr (hineq x hmem)
  have H: (∫ t in a..b,deriv f t)≤∫ t in a..b,C := by
    apply integral_mono_ae_restrict hab hac.intervalIntegrable_deriv (intervalIntegral.intervalIntegrable_const)
    exact (ae_restrict_iff' measurableSet_Icc).mpr hderiv
  rw [hac.integral_deriv_eq_sub,intervalIntegral.integral_const,smul_eq_mul] at H
  dsimp [f] at H
  rw [tail_at_b] at H
  simpa [mul_comm] using H
end Crofton

#print axioms Crofton.cut_identity
#print axioms Crofton.cut_ptolemy
#print axioms Crofton.rectangle_mass_bound
#print axioms Crofton.tail
#print axioms Crofton.tail_at_b
#print axioms Crofton.tail_ge
#print axioms Crofton.tail_diff_bound
#print axioms Crofton.reciprocal_tail_lipschitz
#print axioms Crofton.reciprocal_tail_deriv_ae
#print axioms Crofton.reciprocal_growth_bound
