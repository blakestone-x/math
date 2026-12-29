import Threshold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
namespace Ising
open Real Set
noncomputable def sinhNumerator (x:ℝ):ℝ:=x*cosh x-sinh x
noncomputable def cothNumerator (x:ℝ):ℝ:=sinh x*cosh x-x

theorem sinhNumerator_deriv (x:ℝ):HasDerivAt sinhNumerator (x*sinh x) x := by
  have h:=((hasDerivAt_id x).mul (Real.hasDerivAt_cosh x)).sub (Real.hasDerivAt_sinh x)
  convert h using 1
  simp

theorem cothNumerator_deriv (x:ℝ):HasDerivAt cothNumerator (2*sinh x^2) x := by
  have h:=((Real.hasDerivAt_sinh x).mul (Real.hasDerivAt_cosh x)).sub (hasDerivAt_id x)
  convert h using 1
  nlinarith [Real.cosh_sq_sub_sinh_sq x]

theorem sinhNumerator_pos {x:ℝ} (hx:0<x):0<sinhNumerator x := by
  have h:StrictMonoOn sinhNumerator (Ici 0):=by
    apply strictMonoOn_of_deriv_pos (convex_Ici _)
    · intro y hy; exact (sinhNumerator_deriv y).continuousAt.continuousWithinAt
    · rw [interior_Ici]
      intro y hy
      rw [(sinhNumerator_deriv y).deriv]
      exact mul_pos hy (Real.sinh_pos_iff.mpr hy)
  have he:=h (show (0:ℝ)∈Ici 0 from mem_Ici.mpr le_rfl) (show x∈Ici 0 from hx.le) hx
  simpa [sinhNumerator] using he

theorem cothNumerator_pos {x:ℝ} (hx:0<x):0<cothNumerator x := by
  have h:StrictMonoOn cothNumerator (Ici 0):=by
    apply strictMonoOn_of_deriv_pos (convex_Ici _)
    · intro y hy; exact (cothNumerator_deriv y).continuousAt.continuousWithinAt
    · rw [interior_Ici]
      intro y hy
      rw [(cothNumerator_deriv y).deriv]
      exact mul_pos (by norm_num) (pow_pos (Real.sinh_pos_iff.mpr hy) _)
  have he:=h (show (0:ℝ)∈Ici 0 from mem_Ici.mpr le_rfl) (show x∈Ici 0 from hx.le) hx
  simpa [cothNumerator] using he

theorem sinh_div_strict : StrictMonoOn (fun x:ℝ=>sinh x/x) (Ioi 0) := by
  have hd (x:ℝ) (hx:0<x):HasDerivAt (fun y:ℝ=>sinh y/y) (sinhNumerator x/x^2) x := by
    have h:=(Real.hasDerivAt_sinh x).div (hasDerivAt_id x) hx.ne'
    convert h using 1
    simp [sinhNumerator]; ring
  apply strictMonoOn_of_deriv_pos (convex_Ioi _)
  · intro x hx; exact (hd x hx).continuousAt.continuousWithinAt
  · rw [interior_Ioi]
    intro x hx
    rw [(hd x hx).deriv]
    exact div_pos (sinhNumerator_pos hx) (pow_pos hx _)

theorem x_coth_strict : StrictMonoOn (fun x:ℝ=>x*cosh x/sinh x) (Ioi 0) := by
  have hd (x:ℝ) (hx:0<x):HasDerivAt (fun y:ℝ=>y*cosh y/sinh y) (cothNumerator x/(sinh x)^2) x := by
    have h:=((hasDerivAt_id x).mul (Real.hasDerivAt_cosh x)).div (Real.hasDerivAt_sinh x) (Real.sinh_pos_iff.mpr hx).ne'
    convert h using 1
    simp [cothNumerator]
    congr 1
    nlinarith [Real.cosh_sq_sub_sinh_sq x]
  apply strictMonoOn_of_deriv_pos (convex_Ioi _)
  · intro x hx; exact (hd x hx).continuousAt.continuousWithinAt
  · rw [interior_Ioi]
    intro x hx
    rw [(hd x hx).deriv]
    exact div_pos (cothNumerator_pos hx) (pow_pos (Real.sinh_pos_iff.mpr hx) _)

theorem scaled_sinh_div_strict (t:ℝ) (ht:0<t):
    StrictMonoOn (fun r:ℝ=>sinh (r*t)/r) (Ioi 0) := by
  intro r hr s hs hrs
  have hr':0<r:=hr
  have hs':0<s:=hs
  have h:=sinh_div_strict (show r*t∈Ioi 0 from mul_pos hr' ht)
    (show s*t∈Ioi 0 from mul_pos hs' ht) (mul_lt_mul_of_pos_right hrs ht)
  have h1:sinh (r*t)/r=t*(sinh (r*t)/(r*t)):=by field_simp
  have h2:sinh (s*t)/s=t*(sinh (s*t)/(s*t)):=by field_simp
  change sinh (r*t)/r<sinh (s*t)/s
  rw [h1,h2]
  exact mul_lt_mul_of_pos_left h ht

theorem scaled_x_coth_strict (t:ℝ) (ht:0<t):
    StrictMonoOn (fun r:ℝ=>r*cosh (r*t)/sinh (r*t)) (Ioi 0) := by
  intro r hr s hs hrs
  have hr':0<r:=hr
  have hs':0<s:=hs
  have h:=x_coth_strict (show r*t∈Ioi 0 from mul_pos hr' ht)
    (show s*t∈Ioi 0 from mul_pos hs' ht) (mul_lt_mul_of_pos_right hrs ht)
  have h1:r*cosh (r*t)/sinh (r*t)=((r*t)*cosh (r*t)/sinh (r*t))/t:=by field_simp
  have h2:s*cosh (s*t)/sinh (s*t)=((s*t)*cosh (s*t)/sinh (s*t))/t:=by field_simp
  change r*cosh (r*t)/sinh (r*t)<s*cosh (s*t)/sinh (s*t)
  rw [h1,h2]
  exact div_lt_div_of_pos_right h ht

noncomputable def logSinhRatio (t1 t2 r:ℝ):ℝ:=log (sinh (r*t2))-log (sinh (r*t1))

theorem logSinhRatio_deriv (t1 t2 r:ℝ) (h1:0<t1) (h2:t1<t2) (hr:0<r):
    HasDerivAt (logSinhRatio t1 t2)
      (t2*cosh (r*t2)/sinh (r*t2)-t1*cosh (r*t1)/sinh (r*t1)) r := by
  have hA:HasDerivAt (fun u:ℝ=>u*t1) t1 r := by simpa using (hasDerivAt_id r).mul_const t1
  have hB:HasDerivAt (fun u:ℝ=>u*t2) t2 r := by simpa using (hasDerivAt_id r).mul_const t2
  have hC := (Real.hasDerivAt_log (Real.sinh_pos_iff.mpr (mul_pos hr (h1.trans h2))).ne').comp r
      ((Real.hasDerivAt_sinh _).comp r hB)
  have hD := (Real.hasDerivAt_log (Real.sinh_pos_iff.mpr (mul_pos hr h1)).ne').comp r
      ((Real.hasDerivAt_sinh _).comp r hA)
  have hh:HasDerivAt (logSinhRatio t1 t2)
      ((sinh (r*t2))⁻¹*(cosh (r*t2)*t2)-(sinh (r*t1))⁻¹*(cosh (r*t1)*t1)) r := hC.sub hD
  convert hh using 1
  ring

theorem sinh_ratio_strict (t1 t2:ℝ) (h1:0<t1) (h2:t1<t2):
    StrictMonoOn (fun r:ℝ=>sinh (r*t2)/sinh (r*t1)) (Ioi 0) := by
  have hlog:StrictMonoOn (logSinhRatio t1 t2) (Ioi 0):=by
    apply strictMonoOn_of_deriv_pos (convex_Ioi _)
    · intro r hr; exact (logSinhRatio_deriv t1 t2 r h1 h2 hr).continuousAt.continuousWithinAt
    · rw [interior_Ioi]
      intro r hr
      rw [(logSinhRatio_deriv t1 t2 r h1 h2 hr).deriv]
      have he:=x_coth_strict (show r*t1∈Ioi 0 from mul_pos hr h1)
        (show r*t2∈Ioi 0 from mul_pos hr (h1.trans h2)) (mul_lt_mul_of_pos_left h2 hr)
      have hA:(r*t1)*cosh (r*t1)/sinh (r*t1)=r*(t1*cosh (r*t1)/sinh (r*t1)):=by ring
      have hB:(r*t2)*cosh (r*t2)/sinh (r*t2)=r*(t2*cosh (r*t2)/sinh (r*t2)):=by ring
      change (r*t1)*cosh (r*t1)/sinh (r*t1)<(r*t2)*cosh (r*t2)/sinh (r*t2) at he
      rw [hA,hB] at he
      exact sub_pos.mpr ((mul_lt_mul_iff_of_pos_left hr).1 he)
  intro r hr s hs hrs
  have h:=hlog hr hs hrs
  unfold logSinhRatio at h
  rw [←Real.log_div (Real.sinh_pos_iff.mpr (mul_pos hr (h1.trans h2))).ne'
      (Real.sinh_pos_iff.mpr (mul_pos hr h1)).ne',
    ←Real.log_div (Real.sinh_pos_iff.mpr (mul_pos hs (h1.trans h2))).ne'
      (Real.sinh_pos_iff.mpr (mul_pos hs h1)).ne'] at h
  exact Real.strictMonoOn_log.lt_iff_lt (div_pos (Real.sinh_pos_iff.mpr (mul_pos hr (h1.trans h2))) (Real.sinh_pos_iff.mpr (mul_pos hr h1)))
    (div_pos (Real.sinh_pos_iff.mpr (mul_pos hs (h1.trans h2))) (Real.sinh_pos_iff.mpr (mul_pos hs h1))) |>.mp h
end Ising

#print axioms Ising.sinhNumerator_deriv
#print axioms Ising.cothNumerator_deriv
#print axioms Ising.sinhNumerator_pos
#print axioms Ising.cothNumerator_pos
#print axioms Ising.sinh_div_strict
#print axioms Ising.x_coth_strict
#print axioms Ising.scaled_sinh_div_strict
#print axioms Ising.scaled_x_coth_strict
#print axioms Ising.logSinhRatio_deriv
#print axioms Ising.sinh_ratio_strict
