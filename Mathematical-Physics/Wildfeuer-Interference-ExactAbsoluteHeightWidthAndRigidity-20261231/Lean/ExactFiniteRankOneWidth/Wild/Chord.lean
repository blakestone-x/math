import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FunProp
open Set Real
namespace Wild
noncomputable section

def aux (C a x : ℝ) := C*cos x+a*x*sin x
def auxD (C a x : ℝ) := (a-C)*sin x+a*x*cos x
def slope (C a x : ℝ) := auxD C a x/(2*x)
def gap (x : ℝ) := sin x-x*cos x

theorem gap_deriv (x : ℝ) : HasDerivAt gap (x*sin x) x := by
  unfold gap
  convert (hasDerivAt_sin x).sub ((hasDerivAt_id x).mul (hasDerivAt_cos x)) using 1
  simp [id]

theorem gap_pos {x : ℝ} (hx : 0<x) (hp : x<π) : 0<gap x := by
  have hz : gap 0=0 := by simp [gap]
  rw [←hz]
  apply (strictMonoOn_of_deriv_pos (convex_Icc (0:ℝ) x) ?_ ?_) ⟨le_rfl,hx.le⟩ ⟨hx.le,le_rfl⟩ hx
  · unfold gap; fun_prop
  · intro z hz
    rw [interior_Icc] at hz
    rw [(gap_deriv z).deriv]
    exact mul_pos hz.1 (sin_pos_of_pos_of_lt_pi hz.1 (hz.2.trans hp))

theorem aux_deriv (C a x : ℝ) : HasDerivAt (aux C a) (auxD C a x) x := by
  unfold aux auxD
  convert ((hasDerivAt_cos x).const_mul C).add (((hasDerivAt_id x).mul (hasDerivAt_sin x)).const_mul a) using 1
  · funext y; simp [id]; ring
  · simp [id]; ring

theorem auxD_deriv (C a x : ℝ) : HasDerivAt (auxD C a) ((2*a-C)*cos x-a*x*sin x) x := by
  unfold auxD
  convert ((hasDerivAt_sin x).const_mul (a-C)).add (((hasDerivAt_id x).mul (hasDerivAt_cos x)).const_mul a) using 1
  · funext y; simp [id]; ring
  · simp [id]; ring

theorem slope_deriv (C a x : ℝ) (hx : x≠0) :
    HasDerivAt (slope C a) (((C-a)*gap x-a*x^2*sin x)/(2*x^2)) x := by
  unfold slope gap
  convert (auxD_deriv C a x).div ((hasDerivAt_id x).const_mul 2) (mul_ne_zero (by norm_num) hx) using 1
  unfold auxD
  simp only [id_eq]
  field_simp [hx]
  ring

theorem slope_strictAnti {u : ℝ} (hu : 0<u) (hp : u<π) :
    StrictAntiOn (slope (cos u) (sin u/u)) (Ioo 0 u) := by
  have ha : 0<sin u/u := div_pos (sin_pos_of_pos_of_lt_pi hu hp) hu
  have hc : cos u<sin u/u := by
    apply (lt_div_iff₀ hu).2
    have hg := gap_pos hu hp
    unfold gap at hg
    linarith
  apply strictAntiOn_of_deriv_neg (convex_Ioo _ _) ?_ ?_
  · intro x hx
    exact (slope_deriv _ _ x hx.1.ne').continuousAt.continuousWithinAt
  · intro x hx
    rw [interior_Ioo] at hx
    rw [(slope_deriv _ _ x hx.1.ne').deriv]
    apply div_neg_of_neg_of_pos _ (mul_pos (by norm_num) (sq_pos_of_pos hx.1))
    have h1 := mul_neg_of_neg_of_pos (sub_neg.mpr hc) (gap_pos hx.1 (hx.2.trans hp))
    have h2 := mul_pos (mul_pos ha (sq_pos_of_pos hx.1)) (sin_pos_of_pos_of_lt_pi hx.1 (hx.2.trans hp))
    linarith

theorem aux_chord_strict {u x : ℝ} (hu : 0<u) (hp : u<π) (hx : 0<x) (hxu : x<u) :
    cos u+(x/u)^2*(1-cos u)<aux (cos u) (sin u/u) x := by
  let C := cos u
  let a := sin u/u
  let f := aux C a
  have hf : Continuous f := by
    change Continuous (fun x=> C*cos x+a*x*sin x)
    fun_prop
  have hg : Continuous (fun x : ℝ => x^2) := by fun_prop
  have hd (z : ℝ) : HasDerivAt f (auxD C a z) z := aux_deriv _ _ _
  have hg' (z : ℝ) : HasDerivAt (fun x : ℝ=>x^2) (2*z) z := by
    simpa using (hasDerivAt_id z).pow 2
  obtain ⟨c,hc,hec⟩ := exists_ratio_hasDerivAt_eq_ratio_slope f (auxD C a) hx hf.continuousOn (fun z _=>hd z)
    (fun z : ℝ=>z^2) (fun z=>2*z) hg.continuousOn (fun z _=>hg' z)
  obtain ⟨d,hdm,hed⟩ := exists_ratio_hasDerivAt_eq_ratio_slope f (auxD C a) hxu hf.continuousOn (fun z _=>hd z)
    (fun z : ℝ=>z^2) (fun z=>2*z) hg.continuousOn (fun z _=>hg' z)
  have hstrict := slope_strictAnti hu hp ⟨hc.1,hc.2.trans hxu⟩ ⟨hx.trans hdm.1,hdm.2⟩ (hc.2.trans hdm.1)
  change slope C a d<slope C a c at hstrict
  have hfc : f 0=C := by simp [f,aux]
  have hfu : f u=1 := by
    dsimp [f,aux,C,a]
    field_simp [hu.ne']
    nlinarith [congrArg (fun t : ℝ=>t*u) (sin_sq_add_cos_sq u)]
  rw [hfc] at hec
  rw [hfu] at hed
  have hxc : 0<2*c := by linarith [hc.1]
  have hxd : 0<2*d := by linarith [hdm.1]
  have hxx : 0<x^2 := sq_pos_of_pos hx
  have huu : 0<u^2-x^2 := by nlinarith [mul_pos (sub_pos.mpr hxu) (show 0<u+x by positivity)]
  have he1 : slope C a c=(f x-C)/x^2 := by
    unfold slope
    field_simp [hxc.ne',hx.ne',hc.1.ne']
    simp at hec
    linarith
  have he2 : slope C a d=(1-f x)/(u^2-x^2) := by
    unfold slope
    field_simp [hxd.ne',huu.ne',(show d≠0 by linarith [hdm.1])]
    linarith
  rw [he1,he2] at hstrict
  have hs := (div_lt_div_iff₀ huu hxx).mp hstrict
  change C+(x/u)^2*(1-C)<f x
  field_simp [hu.ne']
  nlinarith
end
end Wild

#print axioms Wild.aux
#print axioms Wild.auxD
#print axioms Wild.slope
#print axioms Wild.gap
#print axioms Wild.gap_deriv
#print axioms Wild.gap_pos
#print axioms Wild.aux_deriv
#print axioms Wild.auxD_deriv
#print axioms Wild.slope_deriv
#print axioms Wild.slope_strictAnti
#print axioms Wild.aux_chord_strict
