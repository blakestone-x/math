import Projection
namespace BosonicTwoUse
open Matrix Finset
def extremeLeak (u s:ℝ) : ℝ := sqNorm (fun i:Fin 2=>Hextreme u s i 0)
theorem extreme_reference_orthogonal (u s:ℝ) :
    dotProduct (fun i:Fin 2=>Gextreme u s i 0) (fun i:Fin 2=>Hextreme u s i 0)=0 := by
  simp [Gextreme,Hextreme,dotProduct,Fin.sum_univ_two,Matrix.smul_apply]
theorem extreme_reference_kernel_zero (u s:ℝ) (hu:u≠0) (hs:s≠0) (v:Fin 1→ℝ)
    (h:(Gextreme u s).mulVec v=0) : v=0 := by
  have h0:=congrFun h (0:Fin 2)
  simp [Gextreme,Matrix.mulVec,dotProduct,Matrix.smul_apply] at h0
  funext j
  fin_cases j
  simpa [hs,hu] using h0
theorem extremeLeak_formula (u s:ℝ) (hs:s^2=1/2) : extremeLeak u s=u^2 := by
  unfold extremeLeak sqNorm
  simp [Hextreme,Fin.sum_univ_two,Matrix.smul_apply]
  nlinarith only [congrArg (fun x:ℝ=>2*x*u^2) hs]
noncomputable def totalLeakage (t r a b s:ℝ) : ℝ :=
    extremeLeak (a*r) s - extremeLeak (a*t) s + blockLeak (a*t) (b*r) s - blockLeak (a*r) (-b*t) s
theorem totalLeakage_raw (t r a b s:ℝ) (ht:0<t) (hr:0<r) (ha:0<a)
    (hb:b=r^2-t^2) (hs:s^2=1/2) :
    totalLeakage t r a b s =
      a^2*b+4*a^2*t^2*r^2*b^2*(1/(2*b^2*r^2+a^2*t^2)-1/(2*b^2*t^2+a^2*r^2)) := by
  rw [totalLeakage,extremeLeak_formula _ _ hs,extremeLeak_formula _ _ hs,
    blockLeak_formula _ _ _ (mul_ne_zero ha.ne' ht.ne') hs,
    blockLeak_formula _ _ _ (mul_ne_zero ha.ne' hr.ne') hs]
  rw [hb]
  ring
theorem leakage_rational_identity (T R b A:ℝ) (hT:0<T) (hR:0<R) (hb:b=R-T) (hA:A=2*R*T) :
    A*b+4*A*T*R*b^2*(1/(2*b^2*R+A*T)-1/(2*b^2*T+A*R)) =
      A*b*(R*T*(4*b^2+R*T)/((b^2+T^2)*(b^2+R^2))) := by
  subst b
  subst A
  have h1:0<2*(R-T)^2*R+(2*R*T)*T:=by positivity
  have h2:0<2*(R-T)^2*T+(2*R*T)*R:=by positivity
  have h3:0<(R-T)^2+T^2:=by positivity
  have h4:0<(R-T)^2+R^2:=by positivity
  field_simp [h1.ne',h2.ne',h3.ne',h4.ne']
  ring
theorem totalLeakage_rational (t r a b s:ℝ) (ht:0<t) (hr:0<r) (ha:0<a)
    (hb:b=r^2-t^2) (hA:a^2=2*r^2*t^2) (hs:s^2=1/2) :
    totalLeakage t r a b s =
      a^2*b*(r^2*t^2*(4*b^2+r^2*t^2)/((b^2+t^2*t^2)*(b^2+r^2*r^2))) := by
  rw [totalLeakage_raw t r a b s ht hr ha hb hs]
  have h:=leakage_rational_identity (t^2) (r^2) b (a^2) (by positivity) (by positivity) hb hA
  convert h using 1; ring
theorem totalLeakage_positive (t r a b s:ℝ) (ht:0<t) (hr:0<r) (ha:0<a) (hbpos:0<b)
    (hb:b=r^2-t^2) (hA:a^2=2*r^2*t^2) (hs:s^2=1/2) :
    0<totalLeakage t r a b s := by
  rw [totalLeakage_rational t r a b s ht hr ha hb hA hs]
  positivity
noncomputable def beamT (τ:ℝ) : ℝ := Real.sqrt τ
noncomputable def beamR (τ:ℝ) : ℝ := Real.sqrt (1-τ)
noncomputable def beamA (τ:ℝ) : ℝ := Real.sqrt 2*beamT τ*beamR τ
noncomputable def beamB (τ:ℝ) : ℝ := beamR τ^2-beamT τ^2
noncomputable def beamS : ℝ := 1/Real.sqrt 2
theorem beamS_sq : beamS^2=1/2 := by
  rw [beamS,div_pow,Real.sq_sqrt (by norm_num)]
  norm_num
theorem two_use_single_photon_positive (τ:ℝ) (ht:0<τ) (hτ:τ<1/2) :
    0<totalLeakage (beamT τ) (beamR τ) (beamA τ) (beamB τ) beamS := by
  have hT : 0<beamT τ:=Real.sqrt_pos.mpr ht
  have hR : 0<beamR τ:=Real.sqrt_pos.mpr (by linarith)
  have hA : 0<beamA τ:=by unfold beamA; positivity
  have hB : 0<beamB τ := by
    unfold beamB beamT beamR
    rw [Real.sq_sqrt ht.le,Real.sq_sqrt (by linarith : 0≤1-τ)]
    linarith
  have hAsq:beamA τ^2=2*beamR τ^2*beamT τ^2 := by
    unfold beamA
    rw [mul_pow,mul_pow,Real.sq_sqrt (by norm_num)]
    ring
  exact totalLeakage_positive _ _ _ _ _ hT hR hA hB rfl hAsq beamS_sq
end BosonicTwoUse

#print axioms BosonicTwoUse.extremeLeak
#print axioms BosonicTwoUse.extreme_reference_orthogonal
#print axioms BosonicTwoUse.extreme_reference_kernel_zero
#print axioms BosonicTwoUse.extremeLeak_formula
#print axioms BosonicTwoUse.totalLeakage
#print axioms BosonicTwoUse.totalLeakage_raw
#print axioms BosonicTwoUse.leakage_rational_identity
#print axioms BosonicTwoUse.totalLeakage_rational
#print axioms BosonicTwoUse.totalLeakage_positive
#print axioms BosonicTwoUse.beamT
#print axioms BosonicTwoUse.beamR
#print axioms BosonicTwoUse.beamA
#print axioms BosonicTwoUse.beamB
#print axioms BosonicTwoUse.beamS
#print axioms BosonicTwoUse.beamS_sq
#print axioms BosonicTwoUse.two_use_single_photon_positive
