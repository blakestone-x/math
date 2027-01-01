import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic
namespace SpindleLens
open scoped InnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

noncomputable def lensValue (a b z : ℝ) := if z≤a then b*Real.sqrt (1-z^2) else 1-a*z

theorem transverse_norm (p u:E) (z:ℝ) (hp:‖p‖=1) (hu:‖u‖=1) (hup:⟪u, p⟫_ℝ = -z)
    (hz:0≤z) (_hz1:z<1) :
    ⟪u+z•p, p⟫_ℝ =0 ∧ ‖u+z•p‖=Real.sqrt (1-z^2) ∧ ⟪u, u+z•p⟫_ℝ =1-z^2 := by
  have H:=real_inner_self_eq_norm_sq p
  have H':=real_inner_self_eq_norm_sq u
  rw [hp,one_pow] at H
  rw [hu,one_pow] at H'
  have hsq:=norm_add_sq_real u (z•p)
  rw [real_inner_smul_right,hup,norm_smul,Real.norm_eq_abs,abs_of_nonneg hz,hu,hp] at hsq
  have hN : ‖u+z•p‖=Real.sqrt (1-z^2) := by
    symm
    apply (Real.sqrt_eq_iff_eq_sq (by nlinarith) (norm_nonneg _)).2
    nlinarith
  exact ⟨by rw [inner_add_left,real_inner_smul_left,hup,H]; ring,
    hN,by rw [inner_add_right,real_inner_smul_right,hup,H']; ring⟩

set_option maxHeartbeats 1500000 in
theorem cap_small (a b z:ℝ) (p u:E) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hp:‖p‖=1) (hu:‖u‖=1) (hup:⟪u, p⟫_ℝ = -z) (hz:0≤z) (hza:z≤a) :
    ∃y:E, ‖y‖=b ∧ ‖y-a•p‖=1 ∧ ‖y+a•p‖=1 ∧ ⟪u, y⟫_ℝ =b*Real.sqrt (1-z^2) ∧
      (∀x:E,‖x‖≤b→‖x-a•p‖≤1→⟪u, x⟫_ℝ ≤b*Real.sqrt (1-z^2)) := by
  have ha1 : a<1 := by nlinarith
  have hz1:=hza.trans_lt ha1
  let s:=Real.sqrt (1-z^2)
  have hs:0<s:=Real.sqrt_pos.2 (by nlinarith)
  have hss:s^2=1-z^2:=Real.sq_sqrt (by nlinarith)
  let w:=u+z•p
  obtain ⟨hwp,hwn,huw⟩:=transverse_norm p u z hp hu hup hz hz1
  let y:=(b/s)•w
  have hy : ‖y‖=b := by
    unfold y w
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity),hwn]
    change b/s*s=b
    field_simp [hs.ne']
  have hyp:⟪y, p⟫_ℝ =0 := by unfold y w; rw [real_inner_smul_left,hwp,mul_zero]
  have hpy:⟪p, y⟫_ℝ =0 := by rw [real_inner_comm,hyp]
  have hys:⟪y, y⟫_ℝ =b^2 := by rw [real_inner_self_eq_norm_sq,hy]
  have hpp:⟪p, p⟫_ℝ =1 := by rw [real_inner_self_eq_norm_sq,hp,one_pow]
  have hpN:‖a•p‖=a := by rw [norm_smul,Real.norm_eq_abs,abs_of_pos ha,hp,mul_one]
  have hm:‖y-a•p‖=1 := by
    have H:=norm_sub_sq_real y (a•p)
    rw [hy,hpN,real_inner_smul_right,hyp,mul_zero] at H
    nlinarith [norm_nonneg (y-a•p)]
  have hplus:‖y+a•p‖=1 := by
    have H:=norm_add_sq_real y (a•p)
    rw [hy,hpN,real_inner_smul_right,hyp,mul_zero] at H
    nlinarith [norm_nonneg (y+a•p)]
  have huy : ⟪u, y⟫_ℝ =b*s := by
    unfold y w
    rw [real_inner_smul_right,huw]
    field_simp [hs.ne']; nlinarith [congrArg (fun x=>b*x) hss]
  refine ⟨y,hy,hm,hplus,huy,?_⟩
  intro x hx hx1
  have hA : ⟪y, x⟫_ℝ ≤b^2 := by
    have H:=real_inner_le_norm y x
    rw [hy] at H
    nlinarith [mul_nonneg hb.le (sub_nonneg.mpr hx)]
  have hB : ⟪y, x⟫_ℝ -a*⟪p, x⟫_ℝ ≤b^2 := by
    have H:=real_inner_le_norm (y-a•p) (x-a•p)
    rw [hm,one_mul] at H
    simp only [inner_sub_left,inner_sub_right,real_inner_smul_left,real_inner_smul_right,hyp,hpp] at H
    linarith
  have hrel:⟪u, x⟫_ℝ =s/b*⟪y, x⟫_ℝ -z*⟪p, x⟫_ℝ  := by
    unfold y w
    rw [real_inner_smul_left,inner_add_left,real_inner_smul_left]
    field_simp [hb.ne',hs.ne']
    ring
  have hcoef : 0≤s/b-z/a := by
    have hsq : (b*z)^2≤(a*s)^2 := by
      rw [mul_pow,mul_pow,hss]
      nlinarith [congrArg (fun q=>z^2*q) hc, sq_nonneg (a-z),mul_nonneg hz (sub_nonneg.mpr hza)]
    have HH:=le_of_sq_le_sq hsq (mul_nonneg ha.le hs.le)
    apply sub_nonneg.mpr
    apply (div_le_div_iff₀ ha hb).2
    nlinarith
  have H1:=mul_le_mul_of_nonneg_left hA hcoef
  have H2:=mul_le_mul_of_nonneg_left hB (show 0≤z/a by positivity)
  rw [hrel]
  have H3 : z/a*a=z := by field_simp [ha.ne']
  have H4 : s/b*b^2=b*s := by field_simp [hb.ne']
  nlinarith

theorem cap_large (a b z:ℝ) (p u:E) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hp:‖p‖=1) (hu:‖u‖=1) (hup:⟪u, p⟫_ℝ = -z) (haz:a≤z) :
    ∃y:E, ‖y‖≤b ∧ ‖y-a•p‖=1 ∧ ‖y+a•p‖≤1 ∧ ⟪u, y⟫_ℝ =1-a*z ∧
      (∀x:E,‖x-a•p‖≤1→⟪u, x⟫_ℝ ≤1-a*z) := by
  let y:=u+a•p
  have hpN:‖a•p‖=a := by rw [norm_smul,Real.norm_eq_abs,abs_of_pos ha,hp,mul_one]
  have H:=norm_add_sq_real u (a•p)
  rw [hu,hpN,real_inner_smul_right,hup] at H
  have hy : ‖y‖≤b := by
    have H1 : ‖y‖^2≤b^2 := by unfold y; nlinarith [mul_nonneg ha.le (sub_nonneg.mpr haz)]
    exact le_of_sq_le_sq H1 hb.le
  have hm:‖y-a•p‖=1 := by dsimp[y]; rw [add_sub_cancel_right,hu]
  have hp2:‖(2*a)•p‖=2*a := by rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity),hp,mul_one]
  have H2:=norm_add_sq_real u ((2*a)•p)
  rw [hu,hp2,real_inner_smul_right,hup] at H2
  have hplus:‖y+a•p‖≤1 := by
    have he : y+a•p=u+(2*a)•p := by dsimp[y]; rw [add_assoc,←add_smul]; congr 2; ring
    rw [he]
    apply le_of_sq_le_sq _ (by norm_num)
    nlinarith [mul_nonneg ha.le (sub_nonneg.mpr haz)]
  have huy : ⟪u, y⟫_ℝ =1-a*z := by
    unfold y
    rw [inner_add_right,real_inner_self_eq_norm_sq,hu,real_inner_smul_right,hup]; ring
  refine ⟨y,hy,hm,hplus,huy,?_⟩
  intro x hx
  have H3:=real_inner_le_norm u (x-a•p)
  rw [hu,one_mul,inner_sub_right,real_inner_smul_right,hup] at H3
  linarith

theorem exact_lens_support (a b z:ℝ) (p u:E) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hp:‖p‖=1) (hu:‖u‖=1) (hup:⟪u, p⟫_ℝ = -z) (hz:0≤z) :
    (∃y:E, ‖y-a•p‖≤1 ∧ ‖y+a•p‖≤1 ∧ ⟪u, y⟫_ℝ =lensValue a b z) ∧
    (∀x:E,‖x‖≤b→‖x-a•p‖≤1→⟪u, x⟫_ℝ ≤lensValue a b z) ∧
    (∀x:E,‖x-a•p‖≤1→‖x+a•p‖≤1→⟪u, x⟫_ℝ ≤lensValue a b z) := by
  have hnorm (x:E) (h1:‖x-a•p‖≤1) (h2:‖x+a•p‖≤1):‖x‖≤b := by
    have hpN:‖a•p‖=a := by rw [norm_smul,Real.norm_eq_abs,abs_of_pos ha,hp,mul_one]
    have H1:=norm_sub_sq_real x (a•p)
    have H2:=norm_add_sq_real x (a•p)
    rw [hpN] at H1 H2
    have h1sq:‖x-a•p‖^2≤1 := by nlinarith [norm_nonneg (x-a•p),sq_nonneg (1-‖x-a•p‖)]
    have h2sq:‖x+a•p‖^2≤1 := by nlinarith [norm_nonneg (x+a•p),sq_nonneg (1-‖x+a•p‖)]
    apply le_of_sq_le_sq _ hb.le
    linarith
  unfold lensValue
  split_ifs with hza
  · obtain ⟨y,_,hm,hp',he,hmax⟩:=cap_small a b z p u ha hb hc hp hu hup hz hza
    exact ⟨⟨y,hm.le,hp'.le,he⟩,hmax,fun x h1 h2=>hmax x (hnorm x h1 h2) h1⟩
  · obtain ⟨y,_,hm,hp',he,hmax⟩:=cap_large a b z p u ha hb hc hp hu hup (le_of_not_ge hza)
    exact ⟨⟨y,hm.le,hp',he⟩,fun x _ h1=>hmax x h1,fun x h1 _=>hmax x h1⟩

end SpindleLens

#print axioms SpindleLens.transverse_norm
#print axioms SpindleLens.cap_small
#print axioms SpindleLens.cap_large
#print axioms SpindleLens.exact_lens_support
