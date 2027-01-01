import Transfer
namespace SpindleTransfer
open scoped InnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem radius_concavity (b v w α β:ℝ) (hb:0<b) (hv:0≤v) (hw:0≤w)
    (hα:0≤α) (hβ:0≤β) (hs:α+β=1) :
    α*SpindleSweep.radius b v+β*SpindleSweep.radius b w≤SpindleSweep.radius b (α*v+β*w) := by
  let t:=α*v+β*w
  let R:=Real.sqrt (b^2+t^2)
  have ht:0≤t:=by positivity
  have hR:0<R:=SpindleSweep.sqrt_pos_pair b t hb
  have hRs:R^2=b^2+t^2:=Real.sq_sqrt (by positivity)
  have H1:=SpindleSweep.radial_tangent b t v hb ht hv
  have H2:=SpindleSweep.radial_tangent b t w hb ht hw
  have H3:=add_le_add (mul_le_mul_of_nonneg_left H1 hα) (mul_le_mul_of_nonneg_left H2 hβ)
  have H4:α*((b^2+t*v)/R)+β*((b^2+t*w)/R)=R := by
    field_simp [hR.ne']
    nlinarith [congrArg (fun x=>b^2*x) hs,show t=α*v+β*w from rfl,
       congrArg (fun x=>t*x) (show t=α*v+β*w from rfl)]
  change α*((b^2+t*v)/R)+β*((b^2+t*w)/R)≤_ at H3
  rw [H4] at H3
  unfold SpindleSweep.radius
  change α*(1-Real.sqrt (b^2+v^2))+β*(1-Real.sqrt (b^2+w^2))≤1-R
  linarith

theorem roundedSweep_convex (Q:Set E) (b l:ℝ) (hb:0<b) (hQ:Convex ℝ Q) :
    Convex ℝ (roundedSweep b l Q) := by
  rintro y ⟨v,hv,q,hq,r,hr,rfl⟩ y' ⟨w,hw,q',hq',s,hs,rfl⟩ α β hα hβ hsum
  let t:=α*v+β*w
  have ht: t∈Set.Icc 0 l := by
    constructor
    · exact add_nonneg (mul_nonneg hα hv.1) (mul_nonneg hβ hw.1)
    · calc
        t ≤ α*l+β*l := add_le_add (mul_le_mul_of_nonneg_left hv.2 hα) (mul_le_mul_of_nonneg_left hw.2 hβ)
        _ = l := by rw [←add_mul,hsum,one_mul]
  have hnorm:‖α•r+β•s‖≤SpindleSweep.radius b t := by
    calc
      _ ≤ ‖α•r‖+‖β•s‖:=norm_add_le _ _
      _ = α*‖r‖+β*‖s‖ := by rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg hα,abs_of_nonneg hβ]
      _ ≤ α*SpindleSweep.radius b v+β*SpindleSweep.radius b w :=
        add_le_add (mul_le_mul_of_nonneg_left hr hα) (mul_le_mul_of_nonneg_left hs hβ)
      _ ≤ _ := radius_concavity b v w α β hb hv.1 hw.1 hα hβ hsum
  by_cases ht0:t=0
  · refine ⟨t,ht,q,hq,α•r+β•s,hnorm,?_⟩
    have h1:α*v=0 := by nlinarith [mul_nonneg hα hv.1,mul_nonneg hβ hw.1,show α*v+β*w=0 from ht0]
    have h2:β*w=0 := by nlinarith [mul_nonneg hα hv.1,mul_nonneg hβ hw.1,show α*v+β*w=0 from ht0]
    rw [ht0,zero_smul,zero_add]
    simp only [smul_add,smul_smul,h1,h2,zero_smul,zero_add]
  · have htpos:0<t:=lt_of_le_of_ne ht.1 (Ne.symm ht0)
    let c:=α*v/t
    let d:=β*w/t
    have hc:0≤c:=div_nonneg (mul_nonneg hα hv.1) htpos.le
    have hd:0≤d:=div_nonneg (mul_nonneg hβ hw.1) htpos.le
    have hcD:c+d=1 := by unfold c d; rw [←add_div]; change t/t=1; exact div_self ht0
    have hq'' : c•q+d•q'∈Q := hQ hq hq' hc hd hcD
    refine ⟨t,ht,c•q+d•q',hq'',α•r+β•s,hnorm,?_⟩
    have he1:t*c=α*v := by unfold c; field_simp
    have he2:t*d=β*w := by unfold d; field_simp
    simp only [smul_add,smul_smul,he1,he2]
    abel

end SpindleTransfer

#print axioms SpindleTransfer.radius_concavity
#print axioms SpindleTransfer.roundedSweep_convex
