import Scaled
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace Fenn
open Set Metric Classical
noncomputable section

def scaledU (x y a b e : ℝ) :=
    (gDiff x y a b 1+e*hDiff (Lu x y) (Mu x y) a b 1+
      e^3*kDiffLocal (Lu x y) (Mu x y) (N12 x y) (M12 x y) a b 1)/2
def scaledV (x y a b e : ℝ) :=
    r*(gDiff (Pv x y/r) (Qv x y/r) (rotA a b) (rotB a b) 1+
      e*hDiff (Lv x y) (Mv x y) (rotA a b) (rotB a b) 1+
      e^3*kDiffLocal (Lv x y) (Mv x y) (-N12 x y) (-M12 x y) (rotA a b) (rotB a b) 1)/2-
      scaledU x y a b e

theorem scaled_center_from_pair (x y a b e : ℝ) (hu : du x y a b e=0) (hv : dv x y a b e=0) :
    a=e*scaledU x y a b e ∧ b=e*scaledV x y a b e := by
  unfold scaledV scaledU
  unfold du halfDifference at hu
  unfold dv halfDifference at hv
  have hr : r*rotA a b=a+b := by unfold rotA; field_simp [r_ne]
  constructor
  · linear_combination -hu/2
  · linear_combination -r*hv/2+hu/2-hr

def obstruction (x y a b e : ℝ) :=
  fourth x y (scaledU x y a b e) (scaledV x y a b e)+
    e^2*sixthRem x y (scaledU x y a b e) (scaledV x y a b e) e

theorem obstruction_from_balance (x y a b e : ℝ) (he : e≠0)
    (hu : du x y a b e=0) (hv : dv x y a b e=0) (hz : balance x y a b e=0) :
    obstruction x y a b e=0 := by
  obtain ⟨ha,hb⟩ := scaled_center_from_pair x y a b e hu hv
  have hu' : du x y (e*scaledU x y a b e) (e*scaledV x y a b e) e=0 := by rw [← ha,← hb]; exact hu
  have hv' : dv x y (e*scaledU x y a b e) (e*scaledV x y a b e) e=0 := by rw [← ha,← hb]; exact hv
  have H := balance_scaled x y (scaledU x y a b e) (scaledV x y a b e) e he hu' hv'
  rw [← ha,← hb,hz] at H
  exact (mul_eq_zero.mp H.symm).resolve_left (pow_ne_zero _ he)

theorem du_zero (x y a b : ℝ) : du x y a b 0= -2*a := by
  simp [du,halfDifference]
theorem dv_zero (x y a b : ℝ) : dv x y a b 0= -2*rotA a b := by
  simp [dv,halfDifference]

theorem obstruction_zero_center (x y : ℝ) (h : x^2+y^2=1) : obstruction x y 0 0 0= -1/2 := by
  have hAu : scaledU x y 0 0 0=Au x := by
    simp [scaledU,gDiff,gFrame,re3,im3,Au]; ring
  have hBu : scaledV x y 0 0 0=Bu x y := by
    unfold scaledV
    rw [hAu]
    simp only [rotA,rotB,sub_zero,zero_div,gDiff,gFrame,re3,im3,zero_mul,mul_zero,add_zero,
      mul_one,one_pow,zero_pow (by decide : (3:ℕ)≠0)]
    unfold Au Bu Pv
    field_simp [r_ne]
    ring
  unfold obstruction
  rw [hAu,hBu,fourth_at_center x y h]
  simp

abbrev Params := ℝ×ℝ×ℝ×ℝ×ℝ
def duParam (p : Params) := du p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2
def dvParam (p : Params) := dv p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2
def obstructionParam (p : Params) := obstruction p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2

theorem continuous_du : Continuous duParam := by
  unfold duParam du halfDifference gDiff hDiff kDiffLocal gFrame hFrame kFrame
    N12 M12 Lu Mu re3 im3 re6 im6 re12 im12
  fun_prop
theorem continuous_dv : Continuous dvParam := by
  unfold dvParam dv halfDifference gDiff hDiff kDiffLocal gFrame hFrame kFrame
    rotA rotB Pv Qv Lv Mv N12 M12 Lu Mu re3 im3 re6 im6 re12 im12
  fun_prop

theorem continuous_scaledU :
    Continuous (fun p : Params => scaledU p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2) := by
  unfold scaledU gDiff hDiff kDiffLocal gFrame hFrame kFrame
    N12 M12 Lu Mu re3 im3 re6 im6 re12 im12
  fun_prop

theorem continuous_scaledV :
    Continuous (fun p : Params => scaledV p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2) := by
  unfold scaledV
  apply Continuous.sub _ continuous_scaledU
  unfold gDiff hDiff kDiffLocal gFrame hFrame kFrame rotA rotB Pv Qv Lv Mv N12 M12 Lu Mu re3 im3 re6 im6 re12 im12
  fun_prop

theorem continuous_fourth :
    Continuous (fun p : Params => fourth p.1 p.2.1 p.2.2.1 p.2.2.2.1) := by
  unfold fourth linearDiff eU eV g1 g2 g3 h1 h2 kDiff kCircle Pv Qv Lv Mv N12 M12 Lu Mu
  fun_prop

theorem continuous_sixth :
    Continuous (fun p : Params => sixthRem p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2) := by
  unfold sixthRem linearDiff remU remV g1
    rotA rotB Pv Qv Lv Mv N12 M12 Lu Mu
  fun_prop

theorem continuous_obstruction : Continuous obstructionParam := by
  let F : Params→Params := fun p => (p.1,p.2.1,
    scaledU p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2,
    scaledV p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2,p.2.2.2.2)
  have hf : Continuous F := continuous_fst.prodMk (continuous_snd.fst.prodMk
    (continuous_scaledU.prodMk (continuous_scaledV.prodMk continuous_snd.snd.snd.snd)))
  exact (continuous_fourth.comp hf).add ((continuous_snd.snd.snd.snd.pow 2).mul (continuous_sixth.comp hf))

def badParams : Set Params := {p | p.1^2+p.2.1^2=1 ∧ duParam p=0 ∧ dvParam p=0 ∧ obstructionParam p=0}
def box : Set Params := Icc (-1) 1 ×ˢ (Icc (-1) 1 ×ˢ (Icc (-1) 1 ×ˢ (Icc (-1) 1 ×ˢ Icc 0 1)))

theorem badParams_closed : IsClosed badParams := by
  exact (isClosed_eq (continuous_fst.pow 2 |>.add (continuous_snd.fst.pow 2)) continuous_const).inter
    ((isClosed_eq continuous_du continuous_const).inter
      ((isClosed_eq continuous_dv continuous_const).inter (isClosed_eq continuous_obstruction continuous_const)))

theorem badProjection_closed : IsClosed ((fun p : Params => p.2.2.2.2) '' (box∩badParams)) := by
  have hK : IsCompact box := isCompact_Icc.prod (isCompact_Icc.prod (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)))
  exact ((hK.inter_right badParams_closed).image continuous_snd.snd.snd.snd).isClosed

theorem zero_not_badProjection : (0:ℝ)∉(fun p : Params => p.2.2.2.2) '' (box∩badParams) := by
  rintro ⟨⟨x,y,a,b,e⟩,⟨_,h⟩,he⟩
  change e=0 at he
  subst e
  obtain ⟨hxy,hu,hv,hz⟩ := h
  change du x y a b 0=0 at hu
  change dv x y a b 0=0 at hv
  rw [du_zero] at hu
  have ha:a=0 := by linarith
  subst a
  rw [dv_zero,rotA,zero_add] at hv
  have hb:b=0 := by
    have H : b/r=0 := by linarith
    exact (div_eq_zero_iff.mp H).resolve_right r_ne
  subst b
  change obstruction x y 0 0 0=0 at hz
  rw [obstruction_zero_center x y hxy] at hz
  norm_num at hz

theorem uniform_local_obstruction :
    ∃ δ>0,∀ e x y a b : ℝ, 0<e → e<δ → x^2+y^2=1 →
      a∈Icc (-1:ℝ) 1 → b∈Icc (-1:ℝ) 1 →
      ¬(du x y a b e=0 ∧ dv x y a b e=0 ∧ balance x y a b e=0) := by
  let S := ((fun p : Params => p.2.2.2.2) '' (box∩badParams))ᶜ
  have hS : IsOpen S := badProjection_closed.isOpen_compl
  have h0 : (0:ℝ)∈S := zero_not_badProjection
  obtain ⟨δ,hδ,hball⟩ := Metric.isOpen_iff.mp hS 0 h0
  refine ⟨min δ 1,lt_min hδ zero_lt_one,?_⟩
  intro e x y a b he hed hxy ha hb hbad
  have he1 : e≤1 := (hed.trans_le (min_le_right _ _)).le
  have hbox : ((x,y,a,b,e):Params)∈box := by
    refine ⟨⟨?_,?_⟩,⟨⟨?_,?_⟩,ha,hb,he.le,he1⟩⟩ <;> nlinarith [sq_nonneg x,sq_nonneg y]
  have hbp : ((x,y,a,b,e):Params)∈badParams := ⟨hxy,hbad.1,hbad.2.1,
    obstruction_from_balance x y a b e he.ne' hbad.1 hbad.2.1 hbad.2.2⟩
  have hmem : e∈ball (0:ℝ) δ := by rw [mem_ball,Real.dist_eq,sub_zero,abs_of_pos he]; exact hed.trans_le (min_le_left _ _)
  exact hball hmem ⟨(x,y,a,b,e),⟨hbox,hbp⟩,rfl⟩
end
end Fenn

#print axioms Fenn.scaledU
#print axioms Fenn.scaledV
#print axioms Fenn.scaled_center_from_pair
#print axioms Fenn.obstruction
#print axioms Fenn.obstruction_from_balance
#print axioms Fenn.du_zero
#print axioms Fenn.dv_zero
#print axioms Fenn.obstruction_zero_center
#print axioms Fenn.Params
#print axioms Fenn.duParam
#print axioms Fenn.dvParam
#print axioms Fenn.obstructionParam
#print axioms Fenn.continuous_du
#print axioms Fenn.continuous_dv
#print axioms Fenn.continuous_scaledU
#print axioms Fenn.continuous_scaledV
#print axioms Fenn.continuous_fourth
#print axioms Fenn.continuous_sixth
#print axioms Fenn.continuous_obstruction
#print axioms Fenn.badParams
#print axioms Fenn.box
#print axioms Fenn.badParams_closed
#print axioms Fenn.badProjection_closed
#print axioms Fenn.zero_not_badProjection
#print axioms Fenn.uniform_local_obstruction
