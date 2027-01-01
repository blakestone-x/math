import SweepMax
import Balanced
import Mathlib.Analysis.Convex.Hull
namespace SpindleTransfer
open scoped InnerProductSpace BigOperators
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

def centers (a:ℝ) (P:Finset E) : Set E := {x|∀p∈P,‖x-a•p‖≤1}
def dual (A:Set E) : Set E := {y|∀x∈A,‖y-x‖≤1}
def roundedSweep (b l:ℝ) (Q:Set E) : Set E :=
  {y|∃v∈Set.Icc 0 l,∃q∈Q,∃w:E,‖w‖≤SpindleSweep.radius b v ∧ y=v•q+w}

theorem scaled_contact_bound (a b v:ℝ) (p x:E) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hp:‖p‖=1) (hv:0≤v) (hva:v≤a) (hx:‖x‖≤b) (hxp:‖x-a•p‖≤1) :
    ‖x-v•p‖≤Real.sqrt (b^2+v^2) := by
  have haN:‖a•p‖=a := by rw [norm_smul,Real.norm_eq_abs,abs_of_pos ha,hp,mul_one]
  have hvN:‖v•p‖=v := by rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg hv,hp,mul_one]
  have H:=norm_sub_sq_real x (a•p)
  have H':=norm_sub_sq_real x (v•p)
  rw [real_inner_smul_right,haN] at H
  rw [real_inner_smul_right,hvN] at H'
  have hx2:‖x‖^2≤b^2:=by nlinarith [norm_nonneg x,mul_nonneg (norm_nonneg x) (sub_nonneg.mpr hx)]
  have hp2:‖x-a•p‖^2≤1:=by nlinarith [norm_nonneg (x-a•p),mul_nonneg (norm_nonneg (x-a•p)) (sub_nonneg.mpr hxp)]
  have hcoef:0≤a-v:=sub_nonneg.mpr hva
  have hA:=mul_le_mul_of_nonneg_left hx2 hcoef
  have hB:=mul_le_mul_of_nonneg_left hp2 hv
  have hsq : ‖x-v•p‖^2≤b^2+v^2 := by
    apply (le_of_mul_le_mul_left ?_ ha)
    nlinarith only [congrArg (fun r=>a*r) H',congrArg (fun r=>v*r) H,hA,hB,
      congrArg (fun r=>v*r) hc]
  apply le_of_sq_le_sq _ (Real.sqrt_nonneg _)
  rw [Real.sq_sqrt (by positivity)]
  exact hsq

theorem rounded_nonnegative (a b v:ℝ) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hv:0≤v) (hva:v≤a) : 0≤SpindleSweep.radius b v := by
  unfold SpindleSweep.radius
  have h:=Real.sq_sqrt (show 0≤b^2+v^2 by positivity)
  have H:Real.sqrt (b^2+v^2)≤1 := by
    have H0: (Real.sqrt (b^2+v^2))^2≤1^2 := by rw [h]; nlinarith [mul_nonneg hv (sub_nonneg.mpr hva)]
    exact le_of_sq_le_sq H0 (by norm_num)
  linarith

theorem rounded_sweep_in_dual (P:Finset E) (c:E→ℝ) (a b:ℝ)
    (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hunit:∀p∈P,‖p‖=1) (hn:∀p∈P,0≤c p) (hs:∑p∈P,c p=1)
    (hbal:∑p∈P,c p•p=0) :
    roundedSweep b a (convexHull ℝ (↑P:Set E)) ⊆ dual (centers a P) := by
  rintro y ⟨v,hv,q,hq,w,hw,rfl⟩ x hx
  have hxB:=SpindleLens.balanced_contact_radius P c a b x ha hb hc hunit hn hs hbal hx
  let K:Set E := {p|‖x-v•p‖≤Real.sqrt (b^2+v^2)}
  have hK:Convex ℝ K := by
    intro p hp p' hp' α β hα hβ hsum
    change ‖x-v•(α•p+β•p')‖≤Real.sqrt (b^2+v^2)
    have he:x-v•(α•p+β•p')=α•(x-v•p)+β•(x-v•p') := by
      calc
        _ = (α+β)•x-v•(α•p+β•p') := by rw [hsum,one_smul]
        _ = _ := by module
    rw [he]
    calc
      _ ≤ ‖α•(x-v•p)‖+‖β•(x-v•p')‖ := norm_add_le _ _
      _ = α*‖x-v•p‖+β*‖x-v•p'‖ := by rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg hα,abs_of_nonneg hβ]
      _ ≤ α*Real.sqrt (b^2+v^2)+β*Real.sqrt (b^2+v^2) :=
        add_le_add (mul_le_mul_of_nonneg_left hp hα) (mul_le_mul_of_nonneg_left hp' hβ)
      _ = _ := by rw [←add_mul,hsum,one_mul]
  have hP:(↑P:Set E)⊆K := fun p hp=>scaled_contact_bound a b v p x ha hb hc (hunit p hp) hv.1 hv.2 hxB (hx p hp)
  have hqK:=convexHull_min hP hK hq
  change ‖x-v•q‖≤Real.sqrt (b^2+v^2) at hqK
  change ‖v•q+w-x‖≤1
  have he:v•q+w-x= -(x-v•q)+w := by abel
  rw [he]
  calc
    _ ≤ ‖-(x-v•q)‖+‖w‖ := norm_add_le _ _
    _ = ‖x-v•q‖+‖w‖ := by rw [norm_neg]
    _ ≤ Real.sqrt (b^2+v^2)+SpindleSweep.radius b v := add_le_add hqK hw
    _ = 1 := by unfold SpindleSweep.radius; ring

theorem sweep_set_exact_support (Q:Set E) (b l z:ℝ) (u q₀:E)
    (hb:0<b) (hl:0≤l) (hz:0≤z) (hz1:z≤1)
    (hu:‖u‖=1) (hq₀:q₀∈Q) (heq:⟪u,q₀⟫_ℝ=z)
    (hQ:∀q∈Q,⟪u,q⟫_ℝ≤z) (hr:∀v∈Set.Icc 0 l,0≤SpindleSweep.radius b v) :
    (∃y∈roundedSweep b l Q,⟪u,y⟫_ℝ=SpindleSweep.sweepValue b z l) ∧
    (∀y∈roundedSweep b l Q,⟪u,y⟫_ℝ≤SpindleSweep.sweepValue b z l) := by
  obtain ⟨⟨v,hv,he⟩,hmax⟩:=SpindleSweep.sweep_exact b z l hb hz hz1 hl
  refine ⟨⟨v•q₀+SpindleSweep.radius b v•u,⟨v,hv,q₀,hq₀,SpindleSweep.radius b v•u,?_,rfl⟩,?_⟩,?_⟩
  · rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (hr v hv),hu,mul_one]
  · rw [inner_add_right,real_inner_smul_right,real_inner_smul_right,real_inner_self_eq_norm_sq,hu,one_pow,heq,mul_one]
    exact he
  · rintro y ⟨v',hv',q,hq,w,hw,rfl⟩
    have H:=real_inner_le_norm u w
    rw [hu,one_mul] at H
    rw [inner_add_right,real_inner_smul_right]
    exact (add_le_add (mul_le_mul_of_nonneg_left (hQ q hq) hv'.1) (H.trans hw)).trans (hmax v' hv')

end SpindleTransfer

#print axioms SpindleTransfer.scaled_contact_bound
#print axioms SpindleTransfer.rounded_nonnegative
#print axioms SpindleTransfer.rounded_sweep_in_dual
#print axioms SpindleTransfer.sweep_set_exact_support
