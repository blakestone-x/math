import Annulus.Series
open Real MeasureTheory Set intervalIntegral
namespace Annulus
noncomputable section

theorem integral_nat_pow (a b : ℝ) (n : ℕ) :
    (∫ x in a..b,x^n)=(b^(n+1)-a^(n+1))/(n+1:ℝ) := by
  have hc : Continuous (fun x : ℝ=>x^n) := by fun_prop
  have hn : (n+1:ℝ)≠0 := by positivity
  calc
    _ = b^(n+1)/(n+1:ℝ)-a^(n+1)/(n+1:ℝ) := by
      apply integral_eq_sub_of_hasDerivAt (f:=fun x : ℝ=>x^(n+1)/(n+1:ℝ)) _ (hc.intervalIntegrable _ _)
      intro x _
      convert ((hasDerivAt_id x).pow (n+1)).div_const (n+1:ℝ) using 1
      simp only [id_eq, Nat.cast_add,Nat.cast_one,add_tsub_cancel_right,mul_one]
      field_simp
    _ = _ := by ring

def innerMean (h u : ℝ) (F : ℝ→ℝ) : ℝ := ∫ v in h..u,v^3*F (v/u)
def orderedMean (h : ℝ) (F : ℝ→ℝ) : ℝ := ∫ u in h..1,u^4*innerMean h u F
def mean4 (h : ℝ) (F : ℝ→ℝ) : ℝ := 32/(1-h^4)^2*orderedMean h F

theorem innerMean_Fplus (h u : ℝ) (hu : u≠0) :
    innerMean h u Fplus=(u^4-h^4)/4+(3/(8*u^2))*((u^6-h^6)/6)-
      (1/(64*u^4))*((u^8-h^8)/8) := by
  have hc₃ : Continuous (fun v : ℝ=>v^3) := by fun_prop
  have hc₅ : Continuous (fun v : ℝ=>3/(8*u^2)*v^5) := by fun_prop
  have hc₇ : Continuous (fun v : ℝ=>1/(64*u^4)*v^7) := by fun_prop
  unfold innerMean
  calc
    _ = ∫ v in h..u,v^3+3/(8*u^2)*v^5-1/(64*u^4)*v^7 := by
      apply integral_congr
      intro v _
      dsimp [Fplus]
      field_simp
    _ = _ := by
      let P (v : ℝ) := v^4/4+(3/(8*u^2))*(v^6/6)-(1/(64*u^4))*(v^8/8)
      have hd (v : ℝ) : HasDerivAt P (v^3+3/(8*u^2)*v^5-1/(64*u^4)*v^7) v := by
        unfold P
        have hx := hasDerivAt_id v
        convert (((hx.pow 4).div_const 4).add (((hx.pow 6).div_const 6).const_mul (3/(8*u^2)))).sub (((hx.pow 8).div_const 8).const_mul (1/(64*u^4))) using 1
        simp only [id_eq]
        ring
      have he := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun v _=>hd v) (((hc₃.add hc₅).sub hc₇).intervalIntegrable h u)
      change (∫ v in h..u,v^3+3/(8*u^2)*v^5-1/(64*u^4)*v^7)=P u-P h at he
      rw [he]
      unfold P
      ring

def outerPoly (h u : ℝ) : ℝ :=
    (u^8-h^4*u^4)/4+(u^8-h^6*u^2)/16-(u^8-h^8)/512

theorem outerPoly_eq (h u : ℝ) (hu : u≠0) : u^4*innerMean h u Fplus=outerPoly h u := by
  rw [innerMean_Fplus h u hu]
  unfold outerPoly
  field_simp
  ring

theorem outerPoly_integral (h : ℝ) :
    (∫ u in h..1,outerPoly h u)=m4 h/(2160*32) := by
  let P (u : ℝ) := (u^9/9-h^4*u^5/5)/4+(u^9/9-h^6*u^3/3)/16-(u^9/9-h^8*u)/512
  have hd (u : ℝ) : HasDerivAt P (outerPoly h u) u := by
    unfold P outerPoly
    have hu := hasDerivAt_id u
    convert (((((hu.pow 9).div_const 9).sub (((hu.pow 5).const_mul (h^4)).div_const 5)).div_const 4).add
      ((((hu.pow 9).div_const 9).sub (((hu.pow 3).const_mul (h^6)).div_const 3)).div_const 16)).sub
      ((((hu.pow 9).div_const 9).sub (hu.const_mul (h^8))).div_const 512) using 1
    simp only [id_eq]
    ring
  have hc : Continuous (outerPoly h) := by unfold outerPoly;fun_prop
  rw [integral_eq_sub_of_hasDerivAt (fun u _=>hd u) (hc.intervalIntegrable h 1)]
  unfold P m4
  ring

theorem mean4_Fplus {h : ℝ} (hh : 0<h) (h1 : h<1) : mean4 h Fplus=Mplus h := by
  unfold mean4 orderedMean
  have he : (∫ u in h..1,u^4*innerMean h u Fplus)=∫ u in h..1,outerPoly h u := by
    apply integral_congr
    intro u hu
    rw [uIcc_of_le h1.le] at hu
    exact outerPoly_eq h u (lt_of_lt_of_le hh hu.1).ne'
  rw [he,outerPoly_integral]
  unfold Mplus denomM
  have hb : 0<1-h^4 := by linarith [pow_lt_pow_left₀ h1 hh.le (show 4≠0 by decide)]
  field_simp

theorem innerMean_mono {h u : ℝ} (hh : 0<h) (hu : h≤u) {F : ℝ→ℝ}
    (hcont : ContinuousOn F (Icc 0 1)) (hbound : ∀ s∈Icc (0:ℝ) 1,F s≤Fplus s) :
    innerMean h u F≤ innerMean h u Fplus := by
  have hu0 : 0<u := hh.trans_le hu
  have hmap : MapsTo (fun v : ℝ=>v/u) (Icc h u) (Icc 0 1) := by
    intro v hv
    exact ⟨div_nonneg (hh.le.trans hv.1) hu0.le,(div_le_one hu0).mpr hv.2⟩
  have hc : ContinuousOn (fun v : ℝ=>v/u) (Icc h u) := by fun_prop
  have hF : ContinuousOn (fun v : ℝ=>v^3*F (v/u)) (Icc h u) :=
    (continuous_id.pow 3).continuousOn.mul (hcont.comp hc hmap)
  have hP : Continuous (fun v : ℝ=>v^3*Fplus (v/u)) := by unfold Fplus;fun_prop
  unfold innerMean
  apply integral_mono_on hu (hF.intervalIntegrable_of_Icc hu) (hP.intervalIntegrable _ _)
  intro v hv
  exact mul_le_mul_of_nonneg_left (hbound _ (hmap hv)) (pow_nonneg (hh.le.trans hv.1) _)

theorem mean4_upper {h : ℝ} (hh : 0<h) (h1 : h<1) {F : ℝ→ℝ}
    (hcont : ContinuousOn F (Icc 0 1)) (hbound : ∀ s∈Icc (0:ℝ) 1,F s≤Fplus s)
    (hint : IntervalIntegrable (fun u : ℝ=>u^4*innerMean h u F) volume h 1) :
    mean4 h F≤Mplus h := by
  have hp : Continuous (outerPoly h) := by unfold outerPoly;fun_prop
  have hM : orderedMean h F≤∫ u in h..1,outerPoly h u := by
    unfold orderedMean
    apply integral_mono_on h1.le hint (hp.intervalIntegrable _ _)
    intro u hu
    rw [←outerPoly_eq h u (lt_of_lt_of_le hh hu.1).ne']
    exact mul_le_mul_of_nonneg_left (innerMean_mono hh hu.1 hcont hbound) (pow_nonneg (hh.le.trans hu.1) _)
  unfold mean4
  have hb : 0<1-h^4 := by linarith [pow_lt_pow_left₀ h1 hh.le (show 4≠0 by decide)]
  rw [show Mplus h=32/(1-h^4)^2*(∫ u in h..1,outerPoly h u) by
    rw [outerPoly_integral]
    unfold Mplus denomM
    field_simp]
  exact mul_le_mul_of_nonneg_left hM (by positivity)

end
end Annulus

#print axioms Annulus.integral_nat_pow
#print axioms Annulus.innerMean
#print axioms Annulus.orderedMean
#print axioms Annulus.mean4
#print axioms Annulus.innerMean_Fplus
#print axioms Annulus.outerPoly
#print axioms Annulus.outerPoly_eq
#print axioms Annulus.outerPoly_integral
#print axioms Annulus.mean4_Fplus
#print axioms Annulus.innerMean_mono
#print axioms Annulus.mean4_upper
