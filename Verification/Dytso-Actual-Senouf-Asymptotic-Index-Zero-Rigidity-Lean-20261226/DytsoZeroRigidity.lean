import Mathlib
open Filter Set
open scoped Topology
set_option linter.unnecessarySeqFocus false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
namespace Dytso
def Expanded (u : ℕ→ℝ) (L γ η : ℝ) : Prop :=
  0<L ∧ Tendsto (fun n : ℕ=>((n:ℝ)+γ)*(u n-L*(n+γ))) atTop (𝓝 η)
def diff (f : ℕ→ℝ) (n : ℕ) : ℝ := f (n+1)-f n
def diff2 (f : ℕ→ℝ) (n : ℕ) : ℝ := diff f (n+1)-diff f n
theorem shift_nat_tendsto (k : ℕ) : Tendsto (fun n : ℕ=>n+k) atTop atTop := by
  exact tendsto_atTop_atTop.mpr (fun b=>⟨b,fun n hn=>by omega⟩)
theorem cast_shift_tendsto (γ : ℝ) : Tendsto (fun n : ℕ=>(n:ℝ)+γ) atTop atTop :=
  tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
theorem base_tendsto {L : ℝ} (hL : 0<L) (γ : ℝ) :
    Tendsto (fun n : ℕ=>L*((n:ℝ)+γ)) atTop atTop :=
  Tendsto.const_mul_atTop hL (cast_shift_tendsto γ)
theorem expanded_error_zero {u : ℕ→ℝ} {L γ η : ℝ} (h : Expanded u L γ η) :
    Tendsto (fun n : ℕ=>u n-L*((n:ℝ)+γ)) atTop (𝓝 0) := by
  have ht := (cast_shift_tendsto γ).inv_tendsto_atTop
  have hh := h.2.mul ht
  rw [mul_zero] at hh
  apply hh.congr'
  filter_upwards [(cast_shift_tendsto γ).eventually_gt_atTop 0] with n hn
  change ((n:ℝ)+γ)*(u n-L*((n:ℝ)+γ))*(((n:ℝ)+γ)⁻¹)=u n-L*((n:ℝ)+γ)
  field_simp [ne_of_gt hn]
theorem diff_tendsto_zero {f : ℕ→ℝ} {a : ℝ} (hf : Tendsto f atTop (𝓝 a)) :
    Tendsto (diff f) atTop (𝓝 0) := by
  simpa [diff] using (hf.comp (shift_nat_tendsto 1)).sub hf
theorem diff2_tendsto_zero {f : ℕ→ℝ} {a : ℝ} (hf : Tendsto f atTop (𝓝 a)) :
    Tendsto (diff2 f) atTop (𝓝 0) :=
  diff_tendsto_zero (diff_tendsto_zero hf)
theorem int_tendsto_zero_eventual {z : ℕ→ℤ} (hz : Tendsto (fun n=>(z n:ℝ)) atTop (𝓝 0)) :
    ∀ᶠ n in atTop,z n=0 := by
  filter_upwards [(tendsto_order.mp hz).1 (-1) (by norm_num),(tendsto_order.mp hz).2 1 (by norm_num)] with n h1 h2
  have h1' : (-1:ℤ)<z n := by exact_mod_cast h1
  have h2' : z n<(1:ℤ) := by exact_mod_cast h2
  omega
theorem cast_diff2_eventually_affine (j : ℕ→ℕ) (h : Tendsto (diff2 (fun n=>(j n:ℝ))) atTop (𝓝 0)) :
    ∃ a b : ℤ, ∃ N : ℕ, ∀ n≥N, (j n:ℤ)=a*(n:ℤ)+b := by
  let z : ℕ→ℤ := fun n=>(j (n+2):ℤ)-(j (n+1):ℤ)-(j (n+1):ℤ)+(j n:ℤ)
  have hz : Tendsto (fun n=>(z n:ℝ)) atTop (𝓝 0) := by
    apply h.congr'
    filter_upwards with n
    unfold z diff2 diff
    push_cast
    ring
  obtain ⟨N,hN⟩ := eventually_atTop.mp (int_tendsto_zero_eventual hz)
  let a : ℤ := (j (N+1):ℤ)-(j N:ℤ)
  let b : ℤ := (j N:ℤ)-a*(N:ℤ)
  have hd : ∀ n≥N,(j (n+1):ℤ)-(j n:ℤ)=a := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n hn ih =>
      have hh := hN n hn
      unfold z at hh
      change (j (n+2):ℤ)-(j (n+1):ℤ)=a
      linarith
  refine ⟨a,b,N,?_⟩
  intro n hn
  induction n, hn using Nat.le_induction with
  | base => unfold b; ring
  | succ n hn ih =>
    have hh := hd n hn
    push_cast
    linarith

theorem shifted_pow_second_bound (r a : ℝ) (hr1 : 1<r) (hr2 : r<2) (ha : 0<a) :
    |(a+2)^r-2*(a+1)^r+a^r|≤r*(r-1)*a^(r-2) := by
  let f : ℝ→ℝ := fun t=>(t+1)^r-t^r
  have hf (x : ℝ) (hx : x∈Icc a (a+1)) :
      HasDerivAt f (r*((x+1)^(r-1)-x^(r-1))) x := by
    have hx0 : 0<x := ha.trans_le hx.1
    convert ((Real.hasDerivAt_rpow_const (p:=r) (Or.inl (by linarith : x+1≠0))).comp x ((hasDerivAt_id x).add_const 1)).sub
      (Real.hasDerivAt_rpow_const (p:=r) (Or.inl hx0.ne')) using 1
    simp
    ring
  have hb (x : ℝ) (hx : x∈Icc a (a+1)) :
      ‖deriv f x‖≤r*(r-1)*a^(r-2) := by
    have hx0 : 0<x := ha.trans_le hx.1
    have hM := Convex.norm_image_sub_le_of_norm_deriv_le
      (f:=fun t : ℝ=>t^(r-1)) (s:=Icc x (x+1)) (C:=(r-1)*a^(r-2))
      (fun t ht=>(Real.hasDerivAt_rpow_const (p:=r-1) (Or.inl (hx0.trans_le ht.1).ne')).differentiableAt)
      (fun t ht=>by
        have ht0 := hx0.trans_le ht.1
        rw [(Real.hasDerivAt_rpow_const (p:=r-1) (Or.inl ht0.ne')).deriv]
        have hpow := Real.rpow_le_rpow_of_nonpos ha (hx.1.trans ht.1) (by linarith : r-2≤0)
        rw [show r-1-1=r-2 by ring,Real.norm_eq_abs,abs_mul,abs_of_pos (by linarith : 0<r-1),abs_of_pos (Real.rpow_pos_of_pos ht0 _)]
        exact mul_le_mul_of_nonneg_left hpow (by linarith))
      (convex_Icc _ _) ⟨le_rfl,by linarith⟩ ⟨by linarith,le_rfl⟩
    rw [(hf x hx).deriv,Real.norm_eq_abs,abs_mul,abs_of_pos (by linarith : 0<r)]
    simp [Real.norm_eq_abs] at hM
    exact (mul_le_mul_of_nonneg_left hM (by linarith : 0≤r)).trans_eq (by ring)
  have h := Convex.norm_image_sub_le_of_norm_deriv_le (fun x hx=>(hf x hx).differentiableAt) hb (convex_Icc _ _) (show a∈Icc a (a+1) from ⟨le_rfl,by linarith⟩) (show a+1∈Icc a (a+1) from ⟨by linarith,le_rfl⟩)
  simp [Real.norm_eq_abs,f] at h
  convert h using 1 <;> ring_nf
theorem shifted_pow_diff2_zero (r γ : ℝ) (hr1 : 1<r) (hr2 : r<2) :
    Tendsto (diff2 (fun n : ℕ=>((n:ℝ)+γ)^r)) atTop (𝓝 0) := by
  have hpow : Tendsto (fun n : ℕ=>((n:ℝ)+γ)^(r-2)) atTop (𝓝 0) := by
    have hh := (tendsto_rpow_neg_atTop (by linarith : 0<2-r)).comp (cast_shift_tendsto γ)
    simpa [show -(2-r)=r-2 by ring] using hh
  have hb := hpow.const_mul (r*(r-1))
  rw [mul_zero] at hb
  apply squeeze_zero_norm' ?_ hb
  filter_upwards [(cast_shift_tendsto γ).eventually_gt_atTop 0] with n hn
  have hh := shifted_pow_second_bound r ((n:ℝ)+γ) hr1 hr2 hn
  unfold diff2 diff
  rw [Real.norm_eq_abs]
  push_cast
  convert hh using 1 <;> ring_nf
theorem expanded_u_tendsto {u : ℕ→ℝ} {L γ η : ℝ} (h : Expanded u L γ η) :
    Tendsto u atTop atTop := by
  have hh := (base_tendsto h.1 γ).atTop_add (expanded_error_zero h)
  apply hh.congr'
  filter_upwards with n
  ring

theorem expanded_power_approx {u : ℕ→ℝ} {L γ η : ℝ} (h : Expanded u L γ η)
    (r : ℝ) (hr1 : 1<r) (hr2 : r<2) :
    Tendsto (fun n : ℕ=>u n^r-(L*((n:ℝ)+γ))^r) atTop (𝓝 0) := by
  let base : ℕ→ℝ := fun n=>L*((n:ℝ)+γ)
  let C := L*(|η|+1)
  have hC : 0<C := mul_pos h.1 (by positivity)
  have hbase : Tendsto base atTop atTop := base_tendsto h.1 γ
  have hpow : Tendsto (fun n=>base n^(r-2)) atTop (𝓝 0) := by
    simpa [show -(2-r)=r-2 by ring] using (tendsto_rpow_neg_atTop (by linarith : 0<2-r)).comp hbase
  have hnorm : Tendsto (fun n : ℕ=>|((n:ℝ)+γ)*(u n-base n)|) atTop (𝓝 |η|) := h.2.abs
  have he := (expanded_error_zero h).abs
  simp only [abs_zero] at he
  have hbound := hpow.const_mul (r*2^(r-1)*C)
  rw [mul_zero] at hbound
  apply squeeze_zero_norm' ?_ hbound
  filter_upwards [hbase.eventually_gt_atTop 2,
    (tendsto_order.mp hnorm).2 (|η|+1) (by linarith),
    (tendsto_order.mp he).2 1 (by norm_num)] with n hb hn hE
  have hb0 : 0<base n := by linarith
  have hb1 : base n/2≤u n := by linarith [(abs_lt.mp hE).1]
  have hb2 : u n≤2*base n := by linarith [(abs_lt.mp hE).2]
  have hM := Convex.norm_image_sub_le_of_norm_deriv_le (f:=fun x : ℝ=>x^r)
    (s:=Icc (base n/2) (2*base n)) (x:=base n) (y:=u n) (C:=r*(2*base n)^(r-1))
    (fun x hx=>(Real.hasDerivAt_rpow_const (p:=r) (Or.inl (show x≠0 by linarith [hx.1]))).differentiableAt)
    (fun x hx=>by
      have hx0 : 0<x := by linarith [hx.1]
      rw [(Real.hasDerivAt_rpow_const (p:=r) (Or.inl hx0.ne')).deriv,Real.norm_eq_abs,abs_mul,
        abs_of_pos (by linarith : 0<r),abs_of_pos (Real.rpow_pos_of_pos hx0 _)]
      exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hx0.le hx.2 (by linarith)) (by linarith))
    (convex_Icc _ _) ⟨by linarith,by linarith⟩ ⟨hb1,hb2⟩
  have hEbound : |u n-base n| ≤ C/base n := by
    apply (le_div_iff₀ hb0).mpr
    change |((n:ℝ)+γ)*(u n-base n)| < |η|+1 at hn
    have hγ : 0<(n:ℝ)+γ := by
      by_contra! hcontra
      have hh : base n≤0 := mul_nonpos_of_nonneg_of_nonpos h.1.le hcontra
      linarith
    rw [abs_mul,abs_of_pos hγ] at hn
    have hmul := mul_le_mul_of_nonneg_left hn.le h.1.le
    unfold C base at *
    linarith
  change ‖u n^r-base n^r‖≤r*2^(r-1)*C*base n^(r-2)
  refine hM.trans ?_
  rw [Real.norm_eq_abs]
  have hP : 0≤r*(2*base n)^(r-1) := by positivity
  calc
    _ ≤ r*(2*base n)^(r-1)*(C/base n) := mul_le_mul_of_nonneg_left hEbound hP
    _ = _ := by
      have hpoweq : base n^(r-2)=base n^(r-1)/base n := by
        rw [show r-2=(r-1)-1 by ring, Real.rpow_sub hb0 (r-1) 1, Real.rpow_one]
      rw [Real.mul_rpow (by norm_num : (0:ℝ)≤2) hb0.le,hpoweq]
      ring

theorem approx_shifted_power_impossible (j : ℕ→ℕ) (D γ δ r : ℝ) (hD : 0<D) (hr1 : 1<r) (hr2 : r<2)
    (h : Tendsto (fun n : ℕ=>(j n:ℝ)-(D*((n:ℝ)+γ)^r-δ)) atTop (𝓝 0)) : False := by
  have hpow := shifted_pow_diff2_zero r γ hr1 hr2
  have hdiff := (hpow.const_mul D).add (diff2_tendsto_zero h)
  simp only [mul_zero,zero_add] at hdiff
  have h2 : Tendsto (diff2 (fun n=>(j n:ℝ))) atTop (𝓝 0) := by
    apply hdiff.congr'
    filter_upwards with n
    unfold diff2 diff
    ring
  obtain ⟨a,b,N,hN⟩ := cast_diff2_eventually_affine j h2
  let base : ℕ→ℝ := fun n=>(n:ℝ)+γ
  have hb : Tendsto base atTop atTop := cast_shift_tendsto γ
  have hInv := hb.inv_tendsto_atTop
  have hAffine : Tendsto (fun n : ℕ=>(j n:ℝ)/base n) atTop (𝓝 (a:ℝ)) := by
    have hh := (tendsto_const_nhds (x:=(a:ℝ))).add ((tendsto_const_nhds (x:=(b:ℝ)-(a:ℝ)*γ)).mul hInv)
    simp only [mul_zero,add_zero] at hh
    apply hh.congr'
    filter_upwards [eventually_ge_atTop N,hb.eventually_gt_atTop 0] with n hn hb0
    have hcast : (j n:ℝ)=(a:ℝ)*(n:ℝ)+(b:ℝ) := by exact_mod_cast hN n hn
    rw [hcast]
    change (a:ℝ)+((b:ℝ)-(a:ℝ)*γ)*(base n)⁻¹=((a:ℝ)*(n:ℝ)+(b:ℝ))/base n
    unfold base at *
    field_simp [ne_of_gt hb0]
    ring
  have hSuper : Tendsto (fun n : ℕ=>(j n:ℝ)/base n) atTop atTop := by
    have hP := (tendsto_rpow_atTop (by linarith : 0<r-1)).comp hb
    have hmain := hP.const_mul_atTop hD
    have herr' : Tendsto (fun n : ℕ=>((j n:ℝ)-(D*base n^r-δ)-δ)*(base n)⁻¹) atTop (𝓝 0) := by
      simpa using (h.sub (tendsto_const_nhds (x:=δ))).mul hInv
    have hh := hmain.atTop_add herr'
    apply hh.congr'
    filter_upwards [hb.eventually_gt_atTop 0] with n hn
    change D*base n^(r-1)+((j n:ℝ)-(D*base n^r-δ)-δ)*(base n)⁻¹=(j n:ℝ)/base n
    rw [Real.rpow_sub hn,Real.rpow_one]
    field_simp [ne_of_gt hn]
    ring
  exact not_tendsto_atTop_of_tendsto_nhds hAffine hSuper
theorem expanded_of_senouf_bound {u : ℕ→ℝ} {L γ η C : ℝ} (hL : 0<L) (hC : 0≤C)
    (h : ∀ᶠ n : ℕ in atTop, |u n-L*((n:ℝ)+γ)-η/((n:ℝ)+γ)|≤C/((n:ℝ)+1)^2) :
    Expanded u L γ η := by
  refine ⟨hL,?_⟩
  have hb := cast_shift_tendsto 1
  have hInv := hb.inv_tendsto_atTop
  have hbound := hInv.const_mul (2*C)
  rw [mul_zero] at hbound
  have he : Tendsto (fun n : ℕ=>((n:ℝ)+γ)*(u n-L*((n:ℝ)+γ))-η) atTop (𝓝 0) := by
    apply squeeze_zero_norm' ?_ hbound
    filter_upwards [h,(cast_shift_tendsto γ).eventually_gt_atTop 0,
      (tendsto_natCast_atTop_atTop (R:=ℝ)).eventually_ge_atTop γ] with n hn hg hnγ
    have hnp : 0<(n:ℝ)+1 := by positivity
    have heq : ((n:ℝ)+γ)*(u n-L*((n:ℝ)+γ))-η =
      ((n:ℝ)+γ)*(u n-L*((n:ℝ)+γ)-η/((n:ℝ)+γ)) := by field_simp [hg.ne'] <;> ring
    rw [Real.norm_eq_abs,heq,abs_mul,abs_of_pos hg]
    calc
      _ ≤ ((n:ℝ)+γ)*(C/((n:ℝ)+1)^2) := mul_le_mul_of_nonneg_left hn hg.le
      _ ≤ (2*((n:ℝ)+1))*(C/((n:ℝ)+1)^2) := mul_le_mul_of_nonneg_right (by linarith) (by positivity)
      _ = 2*C*(((n:ℝ)+1)⁻¹) := by field_simp [hnp.ne'] <;> ring
  have hh := he.add (tendsto_const_nhds (x:=η))
  simpa using hh

theorem expanded_offdiagonal_no_index (u v : ℕ→ℝ) (j : ℕ→ℕ)
    (Lu γu ηu Lv γv ηv C r : ℝ) (hu : Expanded u Lu γu ηu) (hv : Expanded v Lv γv ηv)
    (hC : 0<C) (hr1 : 1<r) (hr2 : r<2) (hJ : Tendsto j atTop atTop)
    (hscale : ∀ᶠ n in atTop,v (j n)=C*u n^r) : False := by
  let D := C*Lu^r/Lv
  have hD : 0<D := div_pos (mul_pos hC (Real.rpow_pos_of_pos hu.1 r)) hv.1
  have hp := expanded_power_approx hu r hr1 hr2
  have hv' := (expanded_error_zero hv).comp hJ
  have hb := ((hp.const_mul C).sub hv').const_mul Lv⁻¹
  simp only [mul_zero,sub_zero] at hb
  apply approx_shifted_power_impossible j D γu γv r hD hr1 hr2
  apply hb.congr'
  filter_upwards [hscale,(cast_shift_tendsto γu).eventually_gt_atTop 0] with n hn hγ
  change Lv⁻¹*(C*(u n^r-(Lu*((n:ℝ)+γu))^r)-(v (j n)-Lv*((j n:ℝ)+γv))) =
    (j n:ℝ)-(D*((n:ℝ)+γu)^r-γv)
  rw [hn,Real.mul_rpow hu.1.le hγ.le]
  unfold D
  field_simp [hv.1.ne']
  ring

theorem approx_affine_exact (j : ℕ→ℕ) (lam γ : ℝ)
    (h : Tendsto (fun n : ℕ=>(j n:ℝ)-(lam*(n:ℝ)+γ)) atTop (𝓝 0)) :
    ∃ a : ℤ, (a:ℝ)=lam ∧ ∀ᶠ n : ℕ in atTop,(j n:ℝ)=lam*(n:ℝ)+γ := by
  have h2 : Tendsto (diff2 (fun n=>(j n:ℝ))) atTop (𝓝 0) := by
    apply (diff2_tendsto_zero h).congr'
    filter_upwards with n
    unfold diff2 diff
    push_cast
    ring
  obtain ⟨a,b,N,hN⟩ := cast_diff2_eventually_affine j h2
  have hAff : ∀ᶠ n : ℕ in atTop,(j n:ℝ)=(a:ℝ)*(n:ℝ)+(b:ℝ) := by
    filter_upwards [eventually_ge_atTop N] with n hn
    exact_mod_cast hN n hn
  have hDiff : Tendsto (diff (fun n : ℕ=>(j n:ℝ))) atTop (𝓝 lam) := by
    have hh := (diff_tendsto_zero h).add (tendsto_const_nhds (x:=lam))
    simp only [zero_add] at hh
    apply hh.congr'
    filter_upwards with n
    unfold diff
    push_cast
    ring
  have hDiffA : Tendsto (diff (fun n : ℕ=>(j n:ℝ))) atTop (𝓝 (a:ℝ)) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [hAff,(shift_nat_tendsto 1).eventually hAff] with n hn hn'
    change (j (n+1):ℝ)=(a:ℝ)*((n+1:ℕ):ℝ)+(b:ℝ) at hn'
    change (a:ℝ)=(j (n+1):ℝ)-(j n:ℝ)
    rw [hn,hn']
    push_cast
    ring
  have ha : (a:ℝ)=lam := tendsto_nhds_unique hDiffA hDiff
  have hC : Tendsto (fun n : ℕ=>(j n:ℝ)-(lam*(n:ℝ)+γ)) atTop (𝓝 ((b:ℝ)-γ)) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [hAff] with n hn
    rw [hn,ha]
    ring
  have hb : (b:ℝ)=γ := by linarith [tendsto_nhds_unique hC h]
  refine ⟨a,ha,?_⟩
  filter_upwards [hAff] with n hn
  simpa [ha,hb] using hn

theorem expanded_diagonal_no_index (u : ℕ→ℝ) (j : ℕ→ℕ) (L γ η lam : ℝ)
    (hu : Expanded u L γ η) (hη : 0<η) (hlam : 1<lam) (hJ : Tendsto j atTop atTop)
    (hscale : ∀ᶠ n in atTop,u (j n)=lam*u n) : False := by
  have hE := expanded_error_zero hu
  have hEJ := hE.comp hJ
  have hh := ((hE.const_mul lam).sub hEJ).const_mul L⁻¹
  simp only [mul_zero,sub_zero] at hh
  have ha : Tendsto (fun n : ℕ=>(j n:ℝ)-(lam*(n:ℝ)+(lam-1)*γ)) atTop (𝓝 0) := by
    apply hh.congr'
    filter_upwards [hscale] with n hn
    change L⁻¹*(lam*(u n-L*((n:ℝ)+γ))-(u (j n)-L*((j n:ℝ)+γ)))=
      (j n:ℝ)-(lam*(n:ℝ)+(lam-1)*γ)
    rw [hn]
    field_simp [hu.1.ne']
    ring
  obtain ⟨a,ha',haff⟩ := approx_affine_exact j lam ((lam-1)*γ) ha
  have hT := hu.2
  have hTJ := hT.comp hJ
  have h2 : Tendsto (fun n : ℕ=>((j n:ℝ)+γ)*(u (j n)-L*((j n:ℝ)+γ))) atTop (𝓝 (lam^2*η)) := by
    apply (hT.const_mul (lam^2)).congr'
    filter_upwards [hscale,haff] with n hn hja
    change lam^2*(((n:ℝ)+γ)*(u n-L*((n:ℝ)+γ)))=((j n:ℝ)+γ)*(u (j n)-L*((j n:ℝ)+γ))
    rw [hn,hja]
    ring
  have hcontra := tendsto_nhds_unique hTJ h2
  nlinarith [mul_pos hη (show 0<lam^2-1 by nlinarith)]

theorem strict_indices_offdiagonal (u v : ℕ→ℝ) (j : ℕ→ℕ) (C r : ℝ)
    (hu : StrictMono u) (hv : StrictMono v) (hpos : ∀ k,0<u k)
    (hC : 0<C) (hr : 0<r) (hscale : ∀ k,v (j k)=C*u k^r) : StrictMono j := by
  intro a b hab
  apply hv.lt_iff_lt.mp
  rw [hscale,hscale]
  exact mul_lt_mul_of_pos_left (Real.rpow_lt_rpow (hpos a).le (hu hab) hr) hC
theorem offdiagonal_no_scaled_zero_inclusion (u v : ℕ→ℝ) (Lu γu ηu Lv γv ηv C r : ℝ)
    (hu : Expanded u Lu γu ηu) (hv : Expanded v Lv γv ηv)
    (hmu : StrictMono u) (hmv : StrictMono v) (hpos : ∀ k,0<u k)
    (hC : 0<C) (hr1 : 1<r) (hr2 : r<2) :
    ¬ ∀ k, ∃ j : ℕ,v j=C*u k^r := by
  intro h
  choose j hj using h
  have hm := strict_indices_offdiagonal u v j C r hmu hmv hpos hC (by linarith) hj
  exact expanded_offdiagonal_no_index u v j Lu γu ηu Lv γv ηv C r hu hv hC hr1 hr2 hm.tendsto_atTop (Filter.Eventually.of_forall hj)
theorem diagonal_no_scaled_zero_inclusion (u : ℕ→ℝ) (L γ η lam : ℝ)
    (hu : Expanded u L γ η) (hmono : StrictMono u) (hη : 0<η) (hlam : 1<lam) :
    ¬ ∀ k, ∃ j : ℕ,u j=lam*u k := by
  intro h
  choose j hj using h
  have hm : StrictMono j := by
    intro a b hab
    apply hmono.lt_iff_lt.mp
    rw [hj,hj]
    exact mul_lt_mul_of_pos_left (hmono hab) (by linarith)
  exact expanded_diagonal_no_index u j L γ η lam hu hη hlam hm.tendsto_atTop (Filter.Eventually.of_forall hj)
noncomputable def rho (p : ℝ) : ℝ := p/(p-1)
noncomputable def transformed (p : ℝ) (t : ℕ→ℝ) (k : ℕ) : ℝ := (t k/p)^(rho p)
theorem rho_bounds {p : ℝ} (hp : 4≤p) : 1<rho p ∧ rho p≤4/3 := by
  unfold rho
  have hp1 : 0<p-1 := by linarith
  constructor
  · exact (lt_div_iff₀ hp1).mpr (by linarith)
  · exact (div_le_iff₀ hp1).mpr (by linarith)
theorem rho_ratio_bounds {p q : ℝ} (hq : 4≤q) (hpq : q<p) :
    1<rho q/rho p ∧ rho q/rho p<2 := by
  have hp : 4≤p := hq.trans hpq.le
  have hpb := rho_bounds hp
  have hqb := rho_bounds hq
  have hlt : rho p<rho q := by
    unfold rho
    apply (div_lt_div_iff₀ (show 0<p-1 by linarith) (show 0<q-1 by linarith)).mpr
    nlinarith
  exact ⟨(lt_div_iff₀ (by linarith [hpb.1] : 0<rho p)).mpr (by linarith),
    (div_lt_iff₀ (by linarith [hpb.1] : 0<rho p)).mpr (by linarith [hpb.1,hqb.2])⟩

theorem transformed_strictMono {p : ℝ} (hp : 4≤p) {t : ℕ→ℝ}
    (ht : StrictMono t) (hpos : ∀ k,0<t k) : StrictMono (transformed p t) := by
  intro a b hab
  unfold transformed
  exact Real.rpow_lt_rpow (div_nonneg (hpos a).le (by linarith)) ((div_lt_div_iff_of_pos_right (show 0<p by linarith)).mpr (ht hab)) (by linarith [(rho_bounds hp).1])
theorem transformed_pos {p : ℝ} (hp : 4≤p) {t : ℕ→ℝ} (hpos : ∀ k,0<t k) :
    ∀ k,0<transformed p t k := fun k=>Real.rpow_pos_of_pos (div_pos (hpos k) (by linarith)) _
theorem original_offdiagonal_no_scaled_inclusion (p q α : ℝ) (hq : 4≤q) (hpq : q<p) (hα : 0<α)
    (s t : ℕ→ℝ) (hs : StrictMono s) (ht : StrictMono t) (hps : ∀ k,0<s k) (hpt : ∀ k,0<t k)
    (L γ η L' γ' η' : ℝ)
    (he : Expanded (transformed p s) L γ η) (he' : Expanded (transformed q t) L' γ' η') :
    ¬ ∀ k, ∃ j : ℕ,t j=α*s k := by
  intro hincl
  have hp : 4≤p := hq.trans hpq.le
  let C := (α*p/q)^(rho q)
  let r := rho q/rho p
  have hC : 0<C := Real.rpow_pos_of_pos (div_pos (mul_pos hα (by linarith)) (by linarith)) _
  have hr := rho_ratio_bounds hq hpq
  apply offdiagonal_no_scaled_zero_inclusion (transformed p s) (transformed q t) L γ η L' γ' η' C r
    he he' (transformed_strictMono hp hs hps) (transformed_strictMono hq ht hpt) (transformed_pos hp hps) hC hr.1 hr.2
  intro k
  obtain ⟨j,hj⟩ := hincl k
  refine ⟨j,?_⟩
  unfold transformed C r
  rw [hj,←Real.rpow_mul (div_nonneg (hps k).le (by linarith : 0≤p))]
  have hrho : rho p*(rho q/rho p)=rho q := by field_simp [show rho p≠0 by linarith [(rho_bounds hp).1]]
  rw [hrho,←Real.mul_rpow (div_nonneg (mul_nonneg hα.le (by linarith : 0≤p)) (by linarith : 0≤q)) (div_nonneg (hps k).le (by linarith : 0≤p))]
  congr 1
  field_simp [show p≠0 by linarith,show q≠0 by linarith]

theorem original_diagonal_no_scaled_inclusion (p α : ℝ) (hp : 4≤p) (hα : 1<α)
    (t : ℕ→ℝ) (ht : StrictMono t) (hpt : ∀ k,0<t k)
    (L γ η : ℝ) (he : Expanded (transformed p t) L γ η) (hη : 0<η) :
    ¬ ∀ k, ∃ j : ℕ,t j=α*t k := by
  intro hincl
  have hlam : 1<α^(rho p) := Real.one_lt_rpow hα (by linarith [(rho_bounds hp).1])
  apply diagonal_no_scaled_zero_inclusion (transformed p t) L γ η (α^(rho p)) he (transformed_strictMono hp ht hpt) hη hlam
  intro k
  obtain ⟨j,hj⟩ := hincl k
  refine ⟨j,?_⟩
  unfold transformed
  rw [hj,show α*t k/p=α*(t k/p) by ring,Real.mul_rpow (by linarith : 0≤α) (div_nonneg (hpt k).le (by linarith))]
theorem original_no_positive_arithmetic_progression (p a T : ℝ) (hp : 4≤p) (ha : 0<a) (hT : 0<T)
    (t : ℕ→ℝ) (ht : StrictMono t) (L γ η : ℝ) (he : Expanded (transformed p t) L γ η) :
    ¬ ∀ k : ℕ,∃ j : ℕ,t j=a+(k:ℝ)*T := by
  intro hincl
  choose j hj using hincl
  have hm : StrictMono j := by
    intro k l hkl
    apply ht.lt_iff_lt.mp
    rw [hj,hj]
    have hkl' : (k:ℝ)<(l:ℝ) := by exact_mod_cast hkl
    linarith [mul_lt_mul_of_pos_right hkl' hT]
  let D := (T/p)^(rho p)/L
  have hD : 0<D := div_pos (Real.rpow_pos_of_pos (div_pos hT (by linarith)) _) he.1
  have hJ : Tendsto j atTop atTop := hm.tendsto_atTop
  have hErr := (expanded_error_zero he).comp hJ
  apply approx_shifted_power_impossible j D (a/T) γ (rho p) hD (rho_bounds hp).1 (by linarith [(rho_bounds hp).2])
  have hh := hErr.const_mul (-L⁻¹)
  rw [mul_zero] at hh
  apply hh.congr'
  filter_upwards with n
  have hn : 0≤(n:ℝ)+a/T := add_nonneg (Nat.cast_nonneg n) (div_nonneg ha.le hT.le)
  change -L⁻¹*(transformed p t (j n)-L*((j n:ℝ)+γ)) =
    (j n:ℝ)-(D*((n:ℝ)+a/T)^(rho p)-γ)
  unfold transformed D
  rw [hj,show (a+(n:ℝ)*T)/p=(T/p)*((n:ℝ)+a/T) by field_simp [hT.ne']; ring,
    Real.mul_rpow (div_nonneg hT.le (by linarith : 0≤p)) hn]
  field_simp [he.1.ne']
  ring
#print axioms original_no_positive_arithmetic_progression
#print axioms original_offdiagonal_no_scaled_inclusion
#print axioms original_diagonal_no_scaled_inclusion
#print axioms expanded_of_senouf_bound
#print axioms expanded_offdiagonal_no_index
#print axioms approx_affine_exact
#print axioms expanded_diagonal_no_index
#print axioms offdiagonal_no_scaled_zero_inclusion
#print axioms diagonal_no_scaled_zero_inclusion
#print axioms approx_shifted_power_impossible
#print axioms expanded_power_approx
#print axioms cast_diff2_eventually_affine
#print axioms shifted_pow_diff2_zero
end Dytso
