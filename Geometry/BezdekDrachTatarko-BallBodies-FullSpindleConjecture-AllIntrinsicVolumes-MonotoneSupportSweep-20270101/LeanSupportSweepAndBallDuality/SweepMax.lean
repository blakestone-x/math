import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic
namespace SpindleSweep
open scoped RealInnerProductSpace

noncomputable def radius (b v:ℝ) := 1-Real.sqrt (b^2+v^2)
noncomputable def slopeT (b v:ℝ) := v/Real.sqrt (b^2+v^2)
noncomputable def support (b z v:ℝ) := v*z+radius b v

theorem sqrt_pos_pair (b v:ℝ) (hb:0<b) : 0<Real.sqrt (b^2+v^2) :=
  Real.sqrt_pos.2 (by positivity)

theorem radial_support_cs (b z v:ℝ) (hb:0<b) (hz:0≤z) (hz1:z≤1) (_hv:0≤v) :
    b*Real.sqrt (1-z^2)+v*z ≤ Real.sqrt (b^2+v^2) := by
  have hs:=Real.sq_sqrt (show 0≤1-z^2 by nlinarith)
  have hR:=Real.sq_sqrt (show 0≤b^2+v^2 by positivity)
  have hs0:=Real.sqrt_nonneg (1-z^2)
  have hr0:=Real.sqrt_nonneg (b^2+v^2)
  have h1 : (b*Real.sqrt (1-z^2)+v*z)^2 ≤ (Real.sqrt (b^2+v^2))^2 := by
    calc
      _ = b^2+v^2-(b*z-v*Real.sqrt (1-z^2))^2 := by linear_combination b^2*hs+v^2*hs
      _ ≤ _ := by rw [hR]; nlinarith [sq_nonneg (b*z-v*Real.sqrt (1-z^2))]
  exact le_of_sq_le_sq h1 hr0

theorem radial_tangent (b l v:ℝ) (hb:0<b) (_hl:0≤l) (_hv:0≤v) :
    (b^2+l*v)/Real.sqrt (b^2+l^2) ≤ Real.sqrt (b^2+v^2) := by
  let L:=Real.sqrt (b^2+l^2)
  let V:=Real.sqrt (b^2+v^2)
  have hL : 0<L:=sqrt_pos_pair b l hb
  have hV : 0<V:=sqrt_pos_pair b v hb
  have hLs : L^2=b^2+l^2:=Real.sq_sqrt (by positivity)
  have hVs : V^2=b^2+v^2:=Real.sq_sqrt (by positivity)
  have H : (b^2+l*v)^2 ≤ (L*V)^2 := by
    rw [mul_pow,hLs,hVs]
    nlinarith [sq_nonneg (b*(l-v))]
  exact (div_le_iff₀ hL).2 (by simpa [mul_comm L V] using le_of_sq_le_sq H (mul_nonneg hL.le hV.le))

theorem endpoint_max (b z l:ℝ) (hb:0<b) (hl:0≤l) (ht:slopeT b l≤z) :
    ∀v ∈ Set.Icc 0 l,support b z v≤support b z l := by
  intro v hv
  let L:=Real.sqrt (b^2+l^2)
  have hL : 0<L:=sqrt_pos_pair b l hb
  have hLs : L^2=b^2+l^2:=Real.sq_sqrt (by positivity)
  have h1:=radial_tangent b l v hb hl hv.1
  have h2 : (b^2+l*v)/L=L+(v-l)*slopeT b l := by
    unfold slopeT
    change (b^2+l*v)/L=L+(v-l)*(l/L)
    field_simp [hL.ne']; nlinarith
  rw [h2] at h1
  have H:=mul_nonneg (sub_nonneg.mpr hv.2) (sub_nonneg.mpr ht)
  unfold support radius
  change v*z+ (1-Real.sqrt (b^2+v^2))≤l*z+(1-L)
  nlinarith

theorem interior_max (b z l:ℝ) (hb:0<b) (hl:0≤l) (hz:0≤z) (hz1:z<1)
    (ht:z≤slopeT b l) :
    ∃v∈Set.Icc 0 l, support b z v=1-b*Real.sqrt (1-z^2) ∧
      ∀u∈Set.Icc 0 l,support b z u≤support b z v := by
  let s:=Real.sqrt (1-z^2)
  let L:=Real.sqrt (b^2+l^2)
  have hs : 0<s:=Real.sqrt_pos.2 (by nlinarith)
  have hss : s^2=1-z^2:=Real.sq_sqrt (by nlinarith)
  have hL : 0<L:=sqrt_pos_pair b l hb
  have hLs : L^2=b^2+l^2:=Real.sq_sqrt (by positivity)
  have hineq : z*L≤l := (le_div_iff₀ hL).1 ht
  have hsq : (z*L)^2≤l^2:=by gcongr
  rw [mul_pow,hLs] at hsq
  have hzbl : (b*z)^2≤(l*s)^2 := by rw [mul_pow,mul_pow,hss]; nlinarith
  have hv : b*z/s≤l := (div_le_iff₀ hs).2 (le_of_sq_le_sq hzbl (mul_nonneg hl hs.le))
  have hR : Real.sqrt (b^2+(b*z/s)^2)=b/s := by
    apply (Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity)).2
    field_simp [hs.ne']; nlinarith [congrArg (fun x=>b^2*x) hss]
  have heq : support b z (b*z/s)=1-b*s := by
    unfold support radius
    rw [hR]; field_simp [hs.ne']; nlinarith
  refine ⟨b*z/s,⟨by positivity,hv⟩,heq,?_⟩
  intro u hu
  rw [heq]
  unfold support radius
  exact (by dsimp [s] at *; linarith [radial_support_cs b z u hb hz hz1.le hu.1])

theorem threshold_lt_one (b l:ℝ) (hb:0<b) (hl:0≤l) : slopeT b l<1 := by
  have hL:=sqrt_pos_pair b l hb
  have hLs:=Real.sq_sqrt (show 0≤b^2+l^2 by positivity)
  apply (div_lt_one hL).2
  nlinarith

noncomputable def sweepValue (b z l:ℝ) := if z≤slopeT b l then 1-b*Real.sqrt (1-z^2) else support b z l

theorem sweep_exact (b z l:ℝ) (hb:0<b) (hz:0≤z) (_hz1:z≤1) (hl:0≤l) :
    (∃v∈Set.Icc 0 l,support b z v=sweepValue b z l) ∧
      (∀v∈Set.Icc 0 l,support b z v≤sweepValue b z l) := by
  unfold sweepValue
  split_ifs with h
  · obtain ⟨v,hv,he,hmax⟩:=interior_max b z l hb hl hz (h.trans_lt (threshold_lt_one b l hb hl)) h
    exact ⟨⟨v,hv,he⟩,fun u hu=>(hmax u hu).trans_eq he⟩
  · exact ⟨⟨l,⟨hl,le_rfl⟩,rfl⟩,endpoint_max b z l hb hl (le_of_not_ge h)⟩

theorem terminal_sweep (a b z:ℝ) (_ha:0<a) (_hb:0<b) (hcircle:a^2+b^2=1)
    (_hz:0≤z) (_hz1:z≤1) :
    sweepValue b z a = if z≤a then 1-b*Real.sqrt (1-z^2) else a*z := by
  have H : Real.sqrt (b^2+a^2)=1 := by rw [show b^2+a^2=1 by linarith,Real.sqrt_one]
  unfold sweepValue slopeT support radius
  simp [H]

end SpindleSweep

#print axioms SpindleSweep.sqrt_pos_pair
#print axioms SpindleSweep.radial_support_cs
#print axioms SpindleSweep.radial_tangent
#print axioms SpindleSweep.endpoint_max
#print axioms SpindleSweep.interior_max
#print axioms SpindleSweep.threshold_lt_one
#print axioms SpindleSweep.sweep_exact
#print axioms SpindleSweep.terminal_sweep
