import Transfer
namespace SpindleTransfer
open scoped InnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

def antipodalLens (a:ℝ) (p:E) : Set E := {x|‖x-a•p‖≤1 ∧ ‖x+a•p‖≤1}

theorem antipodal_radius (a b:ℝ) (p x:E) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hp:‖p‖=1) (hx:x∈antipodalLens a p) : ‖x‖≤b := by
  have hpN:‖a•p‖=a := by rw [norm_smul,Real.norm_eq_abs,abs_of_pos ha,hp,mul_one]
  have H1:=norm_sub_sq_real x (a•p)
  have H2:=norm_add_sq_real x (a•p)
  rw [hpN] at H1 H2
  obtain ⟨hx1,hx2⟩:=hx
  have h1sq:‖x-a•p‖^2≤1 := by nlinarith [norm_nonneg (x-a•p),mul_nonneg (norm_nonneg (x-a•p)) (sub_nonneg.mpr hx1)]
  have h2sq:‖x+a•p‖^2≤1 := by nlinarith [norm_nonneg (x+a•p),mul_nonneg (norm_nonneg (x+a•p)) (sub_nonneg.mpr hx2)]
  exact le_of_sq_le_sq (by linarith) hb.le

theorem terminal_one_minus_lens (a b z:ℝ) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hz:0≤z) (hz1:z≤1) :
    SpindleSweep.sweepValue b z a=1-SpindleLens.lensValue a b z := by
  rw [SpindleSweep.terminal_sweep a b z ha hb hc hz hz1]
  unfold SpindleLens.lensValue
  split_ifs <;> ring

theorem antipodal_dual_support_pos (a b z:ℝ) (p u:E) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hp:‖p‖=1) (hu:‖u‖=1) (hup:⟪u,p⟫_ℝ=z) (hz:0≤z) :
    (∃y∈dual (antipodalLens a p),⟪u,y⟫_ℝ=SpindleSweep.sweepValue b z a) ∧
      (∀y∈dual (antipodalLens a p),⟪u,y⟫_ℝ≤SpindleSweep.sweepValue b z a) := by
  have hz1:z≤1 := by rw [←hup]; exact real_inner_le_one_of_norm_eq_one hu hp
  obtain ⟨⟨v,hv,he⟩,_⟩:=SpindleSweep.sweep_exact b z a hb hz hz1 ha.le
  let r:=SpindleSweep.radius b v
  have hr:0≤r:=rounded_nonnegative a b v ha hb hc hv.1 hv.2
  let y:=v•p+r•u
  have hy:y∈dual (antipodalLens a p) := by
    intro x hx
    have hxB:=antipodal_radius a b p x ha hb hc hp hx
    have hdist:=scaled_contact_bound a b v p x ha hb hc hp hv.1 hv.2 hxB hx.1
    change ‖v•p+r•u-x‖≤1
    rw [show v•p+r•u-x= -(x-v•p)+r•u by abel]
    calc
      _ ≤ ‖-(x-v•p)‖+‖r•u‖ := norm_add_le _ _
      _ = ‖x-v•p‖+r := by rw [norm_neg,norm_smul,Real.norm_eq_abs,abs_of_nonneg hr,hu,mul_one]
      _ ≤ Real.sqrt (b^2+v^2)+r := add_le_add hdist le_rfl
      _ = 1 := by unfold r SpindleSweep.radius; ring
  refine ⟨⟨y,hy,?_⟩,?_⟩
  · unfold y
    rw [inner_add_right,real_inner_smul_right,real_inner_smul_right,real_inner_self_eq_norm_sq,hu,one_pow,mul_one,hup]
    exact he
  · intro Y hY
    obtain ⟨⟨x,h1,h2,hx⟩,_,_⟩:=SpindleLens.exact_lens_support a b z p (-u) ha hb hc hp
      (by rw [norm_neg,hu]) (by rw [inner_neg_left,hup]) hz
    have H:=real_inner_le_norm u (Y-x)
    rw [hu,one_mul,inner_sub_right] at H
    have H2:=hY x ⟨h1,h2⟩
    rw [inner_neg_left] at hx
    rw [terminal_one_minus_lens a b z ha hb hc hz hz1]
    linarith

theorem antipodal_lens_sym (a:ℝ) (p:E) : antipodalLens a (-p)=antipodalLens a p := by
  ext x
  simp [antipodalLens,smul_neg,sub_eq_add_neg,neg_neg,and_comm]

theorem antipodal_dual_exact_support (a b:ℝ) (p u:E) (ha:0<a) (hb:0<b) (hc:a^2+b^2=1)
    (hp:‖p‖=1) (hu:‖u‖=1) :
    (∃y∈dual (antipodalLens a p),⟪u,y⟫_ℝ=SpindleSweep.sweepValue b |⟪u,p⟫_ℝ| a) ∧
      (∀y∈dual (antipodalLens a p),⟪u,y⟫_ℝ≤SpindleSweep.sweepValue b |⟪u,p⟫_ℝ| a) := by
  by_cases h:0≤⟪u,p⟫_ℝ
  · rw [abs_of_nonneg h]
    exact antipodal_dual_support_pos a b _ p u ha hb hc hp hu rfl h
  · have hneg:=lt_of_not_ge h
    rw [abs_of_neg hneg]
    have H:=antipodal_dual_support_pos a b (-⟪u,p⟫_ℝ) (-p) u ha hb hc
      (by rw [norm_neg,hp]) hu (by rw [inner_neg_right]) (by linarith)
    rwa [antipodal_lens_sym] at H

end SpindleTransfer

#print axioms SpindleTransfer.antipodal_radius
#print axioms SpindleTransfer.terminal_one_minus_lens
#print axioms SpindleTransfer.antipodal_dual_support_pos
#print axioms SpindleTransfer.antipodal_lens_sym
#print axioms SpindleTransfer.antipodal_dual_exact_support
