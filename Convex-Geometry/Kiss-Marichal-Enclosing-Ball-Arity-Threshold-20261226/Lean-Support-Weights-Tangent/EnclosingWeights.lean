import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Tactic
open Finset Set Real
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedSectionVars false
open scoped RealInnerProductSpace
namespace EnclosingWeights
noncomputable section
variable {ι E : Type*} [Fintype ι] [DecidableEq ι]
variable [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem retained_weight (w : ι → ℝ) (h : ∑ j, w j=1) (i : ι) :
    ∑ j ∈ univ.erase i, w j=1-w i := by
  have H := sum_erase_add univ w (mem_univ i)
  linarith

theorem retained_vector (w : ι → ℝ) (x : ι → E)
    (h : ∑ j, w j • x j=0) (i : ι) :
    ∑ j ∈ univ.erase i, w j • x j=-(w i • x i) := by
  have H := sum_erase_add univ (fun j => w j • x j) (mem_univ i)
  rw [h] at H
  exact eq_neg_of_add_eq_zero_left H

theorem support_weight_le_half (w : ι → ℝ) (x : ι → E)
    (hw : ∀ j, 0 ≤ w j) (hx : ∀ j, ‖x j‖ ≤ 1)
    (hunit : ∀ j, w j>0 → ‖x j‖=1)
    (hs : ∑ j,w j=1) (hv : ∑ j,w j • x j=0) (i : ι) :
    w i ≤ 1/2 := by
  by_cases hi : w i=0
  · simp [hi]
  have hwi : 0 < w i := lt_of_le_of_ne (hw i) (Ne.symm hi)
  have h := norm_sum_le (univ.erase i) (fun j => w j • x j)
  rw [retained_vector w x hv i,norm_neg,norm_smul,Real.norm_eq_abs,abs_of_nonneg (hw i),hunit i hwi,mul_one] at h
  have h₂ : ∑ j ∈ univ.erase i, ‖w j • x j‖ ≤ ∑ j ∈ univ.erase i, w j := by
    apply sum_le_sum
    intro j hj
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (hw j)]
    nlinarith [mul_le_mul_of_nonneg_left (hx j) (hw j)]
  have hh := h.trans h₂
  rw [retained_weight w hs i] at hh
  linarith

theorem retained_variance (w : ι → ℝ) (x : ι → E)
    (hw : ∀ j, 0 ≤ w j) (hx : ∀ j, ‖x j‖ ≤ 1)
    (hunit : ∀ j, w j>0 → ‖x j‖=1)
    (hs : ∑ j,w j=1) (hv : ∑ j,w j • x j=0)
    (i : ι) (c : E) (R : ℝ) (hR : 0 ≤ R)
    (hball : ∀ j, j≠i → ‖x j-c‖ ≤ R) :
    1-(w i/(1-w i))^2 ≤ R^2 := by
  let a := w i
  have ha : 0 ≤ a := hw i
  have hab : a ≤ 1/2 := support_weight_le_half w x hw hx hunit hs hv i
  have ha1 : 0 < 1-a := by linarith
  let s := univ.erase i
  have hweight : ∑ j ∈ s, w j=1-a := retained_weight w hs i
  have hvec : ∑ j ∈ s, w j • x j=-(a • x i) := retained_vector w x hv i
  have hnorm (j : ι) : w j*‖x j‖^2=w j := by
    by_cases h : w j=0
    · simp [h]
    · rw [hunit j (lt_of_le_of_ne (hw j) (Ne.symm h))]
      ring
  have hsum : ∑ j ∈ s, w j*‖x j-c‖^2 =
      (1-a)+2*a*⟪x i,c⟫ + (1-a)*‖c‖^2 := by
    have hinner : ∑ j ∈ s, w j*⟪x j,c⟫ = -a*⟪x i,c⟫ := by
      have H := congrArg (fun z : E => ⟪z,c⟫) hvec
      dsimp only at H
      simp only [sum_inner,real_inner_smul_left,inner_neg_left] at H
      simpa using H
    simp_rw [norm_sub_sq_real,mul_add,mul_sub,hnorm,sum_add_distrib,sum_sub_distrib,←mul_assoc]
    have htw : ∑ j ∈ s, w j*2*⟪x j,c⟫ = 2*(∑ j ∈ s, w j*⟪x j,c⟫) := by
      rw [Finset.mul_sum]
      apply sum_congr rfl
      intro j hj
      ring
    rw [htw,←sum_mul,hweight,hinner]
    ring
  have hle : ∑ j ∈ s, w j*‖x j-c‖^2 ≤ (1-a)*R^2 := by
    calc
      _ ≤ ∑ j ∈ s, w j*R^2 := sum_le_sum (fun j hj =>
        mul_le_mul_of_nonneg_left (by nlinarith [norm_nonneg (x j-c),hball j (mem_erase.mp hj).1]) (hw j))
      _ = _ := by rw [←sum_mul,hweight]
  have hcomp : 0 ≤ (1-a)*‖c+(a/(1-a)) • x i‖^2 :=
    mul_nonneg ha1.le (sq_nonneg _)
  have hc : 0 ≤ a/(1-a) := div_nonneg ha ha1.le
  rw [norm_add_sq_real,real_inner_smul_right,norm_smul,Real.norm_eq_abs,abs_of_nonneg hc,real_inner_comm (x i) c] at hcomp
  have hpos : 0 ≤ a^2/(1-a)*(1-‖x i‖^2) := by
    apply mul_nonneg
    · positivity
    · nlinarith [norm_nonneg (x i),hx i]
  have hcomp' : 0 ≤ (1-a)*‖c‖^2+2*a*⟪x i,c⟫ + (a^2/(1-a))*‖x i‖^2 := by
    convert hcomp using 1
    field_simp [ha1.ne'] <;> ring
  have hfinal : (1-a)-(a^2/(1-a)) ≤ (1-a)*R^2 := by
    rw [hsum] at hle
    nlinarith only [hcomp',hle,hpos]
  change 1-(a/(1-a))^2 ≤ R^2
  apply (le_of_mul_le_mul_left ?_ ha1)
  convert hfinal using 1 <;> field_simp [ha1.ne'] <;> ring

def B (w : ℝ) : ℝ := (1-2*w)/(1-w)^2
def B1 (w : ℝ) : ℝ := -2*w/(1-w)^3
def B2 (w : ℝ) : ℝ := -2*(1+2*w)/(1-w)^4
def F (r w : ℝ) : ℝ := (B w)^r
def F1 (r w : ℝ) : ℝ := r*(B w)^(r-1)*B1 w
def F2 (r w : ℝ) : ℝ := 2*r*(B w)^(r-2)*((2*r+2)*w^2-1)/(1-w)^6

theorem B_pos (w : ℝ) (hw : w<1/2) : 0<B w := by
  unfold B
  exact div_pos (by linarith) (sq_pos_of_pos (by linarith))

theorem B_deriv (w : ℝ) (hw : w≠1) : HasDerivAt B (B1 w) w := by
  have h : 1-w≠0 := sub_ne_zero.mpr hw.symm
  unfold B B1
  have h1 := (hasDerivAt_const w (1:ℝ)).sub ((hasDerivAt_id w).const_mul 2)
  have h2 := ((hasDerivAt_const w (1:ℝ)).sub (hasDerivAt_id w)).pow 2
  convert h1.div h2 (pow_ne_zero 2 h) using 1
  dsimp
  field_simp [h]
  <;> ring

theorem B1_deriv (w : ℝ) (hw : w≠1) : HasDerivAt B1 (B2 w) w := by
  have h : 1-w≠0 := sub_ne_zero.mpr hw.symm
  unfold B1 B2
  have h1 := (hasDerivAt_id w).const_mul (-2:ℝ)
  have h2 := ((hasDerivAt_const w (1:ℝ)).sub (hasDerivAt_id w)).pow 3
  convert h1.div h2 (pow_ne_zero 3 h) using 1
  dsimp
  field_simp [h]
  <;> ring

theorem F_deriv (r w : ℝ) (hw : w<1/2) : HasDerivAt (F r) (F1 r w) w := by
  unfold F F1
  convert (B_deriv w (by linarith)).rpow_const (p:=r) (Or.inl (B_pos w hw).ne') using 1 <;> ring

theorem F1_deriv (r w : ℝ) (hw : w<1/2) : HasDerivAt (F1 r) (F2 r w) w := by
  have h : 1-w≠0 := by linarith
  have hp := B_pos w hw
  have hd := ((B_deriv w (by linarith)).rpow_const (p:=r-1) (Or.inl hp.ne')).const_mul r
  have hD := hd.mul (B1_deriv w (by linarith))
  change HasDerivAt (fun x => r*(B x)^(r-1)*B1 x) _ w
  convert hD using 1
  have e : B w ^ (r-1)=B w ^ (r-2)*B w := by
    calc
      _ = B w ^ (r-2+1) := by congr 1; ring
      _ = B w ^ (r-2)*B w ^ (1:ℝ) := Real.rpow_add hp _ _
      _ = _ := by rw [Real.rpow_one]
  have e' : r-1-1=r-2 := by ring
  rw [e',e]
  unfold F2 B1 B2
  unfold B
  field_simp [h]
  <;> ring

theorem F_continuous (r : ℝ) (hr : 0 ≤ r) :
    ContinuousOn (F r) (Icc 0 (1/2)) := by
  intro w hw
  have hw1 : w≠1 := by linarith [hw.2]
  unfold F
  exact ((Real.continuousAt_rpow_const _ _ (Or.inr hr)).comp (B_deriv w hw1).continuousAt).continuousWithinAt

theorem F_concave (r s : ℝ) (hr : 1<r) (hs : 0<s) (hs1 : s<1/2)
    (he : (2*r+2)*s^2=1) : ConcaveOn ℝ (Icc 0 s) (F r) := by
  apply concaveOn_of_hasDerivWithinAt2_nonpos (f':=F1 r) (f'':=F2 r) (convex_Icc _ _)
  · exact (F_continuous r (by linarith)).mono (fun x hx => ⟨hx.1,hx.2.trans hs1.le⟩)
  · rw [interior_Icc]
    intro x hx
    exact (F_deriv r x (hx.2.trans hs1)).hasDerivWithinAt
  · rw [interior_Icc]
    intro x hx
    exact (F1_deriv r x (hx.2.trans hs1)).hasDerivWithinAt
  · rw [interior_Icc]
    intro x hx
    have h : (2*r+2)*x^2 ≤ 1 := by
      rw [←he]
      apply mul_le_mul_of_nonneg_left
      · nlinarith [hx.1,hx.2]
      · linarith
    have hp := B_pos x (hx.2.trans hs1)
    unfold F2
    apply div_nonpos_of_nonpos_of_nonneg
    · apply mul_nonpos_of_nonneg_of_nonpos
      · positivity
      · linarith
    · positivity

theorem F_convex (r s : ℝ) (hr : 1<r) (hs : 0<s) (hs1 : s<1/2)
    (he : (2*r+2)*s^2=1) : ConvexOn ℝ (Icc s (1/2)) (F r) := by
  apply convexOn_of_hasDerivWithinAt2_nonneg (f':=F1 r) (f'':=F2 r) (convex_Icc _ _)
  · exact (F_continuous r (by linarith)).mono (fun x hx => ⟨hs.le.trans hx.1,hx.2⟩)
  · rw [interior_Icc]
    intro x hx
    exact (F_deriv r x hx.2).hasDerivWithinAt
  · rw [interior_Icc]
    intro x hx
    exact (F1_deriv r x hx.2).hasDerivWithinAt
  · rw [interior_Icc]
    intro x hx
    have h : 1 ≤ (2*r+2)*x^2 := by
      rw [←he]
      apply mul_le_mul_of_nonneg_left
      · nlinarith [hs,hx.1]
      · linarith
    have hp := B_pos x hx.2
    unfold F2
    apply div_nonneg
    · apply mul_nonneg
      · positivity
      · linarith
    · positivity

def extendF (r w : ℝ) : ℝ := if w≤1/2 then F r w else 0

theorem F_zero (r : ℝ) : F r 0=1 := by simp [F,B]
theorem F_half (r : ℝ) (hr : 0<r) : F r (1/2)=0 := by
  unfold F B
  norm_num [Real.zero_rpow hr.ne']

theorem F1_nonpos (r t : ℝ) (hr : 0<r) (ht : 0≤t) (ht1 : t<1/2) :
    F1 r t≤0 := by
  have hp := B_pos t ht1
  have ht' : 0<1-t := by linarith
  unfold F1 B1
  apply mul_nonpos_of_nonneg_of_nonpos
  · positivity
  · apply div_nonpos_of_nonpos_of_nonneg
    · linarith
    · positivity

theorem tangent_right (r s t : ℝ) (hr : 1<r) (hs : 0<s) (hs1 : s<1/2)
    (he : (2*r+2)*s^2=1) (hst : s≤t) (ht1 : t<1/2) (w : ℝ)
    (hsw : s≤w) (hw1 : w≤1/2) :
    F r t+F1 r t*(w-t)≤F r w := by
  have hc := F_convex r s hr hs hs1 he
  have hd := F_deriv r t ht1
  rcases lt_trichotomy w t with h | h | h
  · have hD := hc.slope_le_of_hasDerivAt ⟨hsw,hw1⟩ ⟨hst,ht1.le⟩ h hd
    rw [slope_def_field] at hD
    have H := (div_le_iff₀ (sub_pos.mpr h)).mp hD
    linarith
  · simp [h]
  · have hD := hc.le_slope_of_hasDerivAt ⟨hst,ht1.le⟩ ⟨hsw,hw1⟩ h hd
    rw [slope_def_field] at hD
    have H := (le_div_iff₀ (sub_pos.mpr h)).mp hD
    linarith

theorem global_tangent (r s t : ℝ) (hr : 1<r) (hs : 0<s) (hs1 : s<1/2)
    (he : (2*r+2)*s^2=1) (hst : s≤t) (ht1 : t<1/2)
    (hintercept : F r t+F1 r t*(0-t)≤1)
    (w : ℝ) (hw : 0≤w) :
    F r t+F1 r t*(w-t)≤extendF r w := by
  by_cases hw1 : w≤1/2
  · rw [extendF,if_pos hw1]
    by_cases hsw : s≤w
    · exact tangent_right r s t hr hs hs1 he hst ht1 w hsw hw1
    · have hwS := le_of_not_ge hsw
      have h := (F_concave r s hr hs hs1 he).2
        (show 0∈Icc 0 s from ⟨le_rfl,hs.le⟩)
        (show s∈Icc 0 s from ⟨hs.le,le_rfl⟩)
        (show 0≤1-w/s from sub_nonneg.mpr ((div_le_one hs).mpr hwS))
        (div_nonneg hw hs.le) (show 1-w/s+w/s=1 by ring)
      simp only [smul_eq_mul,mul_zero,zero_add,F_zero] at h
      rw [div_mul_cancel₀ _ hs.ne'] at h
      have H := tangent_right r s t hr hs hs1 he hst ht1 s le_rfl hs1.le
      have hA := mul_le_mul_of_nonneg_left hintercept (sub_nonneg.mpr ((div_le_one hs).mpr hwS))
      have hB := mul_le_mul_of_nonneg_left H (div_nonneg hw hs.le)
      calc
        _ = (1-w/s)*(F r t+F1 r t*(0-t))+(w/s)*(F r t+F1 r t*(s-t)) := by
          field_simp [hs.ne']; ring
        _ ≤ (1-w/s)*1+(w/s)*F r s := add_le_add hA hB
        _ ≤ _ := h
  · rw [extendF,if_neg hw1]
    have H := tangent_right r s t hr hs hs1 he hst ht1 (1/2) hs1.le le_rfl
    rw [F_half r (by linarith)] at H
    have hh := mul_le_mul_of_nonpos_left (sub_le_sub_right (le_of_not_ge hw1) t)
      (F1_nonpos r t (by linarith) (hs.le.trans hst) ht1)
    linarith

theorem B_eq (w : ℝ) (hw : w≤1/2) : B w=1-(w/(1-w))^2 := by
  have h : 1-w≠0 := by linarith
  unfold B
  field_simp [h] <;> ring

theorem radius_power_bound (r : ℝ) (hr : 0≤r) (w : ι → ℝ) (x : ι → E)
    (hw : ∀ j, 0≤w j) (hx : ∀ j, ‖x j‖≤1)
    (hunit : ∀ j, w j>0 → ‖x j‖=1)
    (hs : ∑ j,w j=1) (hv : ∑ j,w j • x j=0)
    (i : ι) (c : E) (R : ℝ) (hR : 0≤R)
    (hball : ∀ j,j≠i → ‖x j-c‖≤R) :
    extendF r (w i) ≤ R^(2*r) := by
  have hwi := support_weight_le_half w x hw hx hunit hs hv i
  have hm := retained_variance w x hw hx hunit hs hv i c R hR hball
  have hb : 0≤B (w i) := by unfold B; apply div_nonneg <;> linarith [sq_nonneg (1-w i)]
  rw [extendF,if_pos hwi]
  unfold F
  calc
    _ ≤ (R^2)^r := Real.rpow_le_rpow hb (by rwa [B_eq _ hwi]) hr
    _ = _ := by rw [←Real.rpow_natCast,←Real.rpow_mul hR]; norm_num

theorem sum_tangent_bound (r s t : ℝ) (hr : 1<r) (hs : 0<s) (hs1 : s<1/2)
    (he : (2*r+2)*s^2=1) (hst : s≤t) (ht1 : t<1/2)
    (hintercept : F r t+F1 r t*(0-t)≤1) (w : ι → ℝ)
    (hw : ∀ i, 0≤w i) (hwS : ∑ i,w i=1) :
    (Fintype.card ι:ℝ)*F r t+F1 r t*(1-(Fintype.card ι:ℝ)*t) ≤ ∑ i,extendF r (w i) := by
  calc
    _ = ∑ i, (F r t+F1 r t*(w i-t)) := by
      rw [sum_add_distrib,←mul_sum,sum_sub_distrib,hwS]
      simp [nsmul_eq_mul]
    _ ≤ _ := sum_le_sum (fun i _ => global_tangent r s t hr hs hs1 he hst ht1 hintercept _ (hw i))

theorem all_arity_bound (r s t : ℝ) (hr : 1<r) (hs : 0<s) (hs1 : s<1/2)
    (he : (2*r+2)*s^2=1) (hst : s≤t) (ht1 : t<1/2)
    (hintercept : F r t+F1 r t*(0-t)≤1)
    (N : ℕ) (hN : (N:ℝ)*t=1) (hn : N≤Fintype.card ι)
    (w : ι → ℝ) (x c : ι → E) (R : ι → ℝ)
    (hw : ∀ j,0≤w j) (hx : ∀ j,‖x j‖≤1)
    (hunit : ∀ j,w j>0 → ‖x j‖=1)
    (hwS : ∑ j,w j=1) (hv : ∑ j,w j • x j=0)
    (hR : ∀ j,0≤R j) (hball : ∀ i j,j≠i → ‖x j-c i‖≤R i) :
    (N:ℝ)*F r t ≤ ∑ i,(R i)^(2*r) := by
  have h := sum_tangent_bound r s t hr hs hs1 he hst ht1 hintercept w hw hwS
  have hF : 0≤F r t := (Real.rpow_pos_of_pos (B_pos t ht1) r).le
  have hF1 := F1_nonpos r t (by linarith) (hs.le.trans hst) ht1
  have hN' : (N:ℝ)≤(Fintype.card ι:ℝ) := by exact_mod_cast hn
  have h0 : 0≤F r t-t*F1 r t := by
    have h := mul_nonpos_of_nonneg_of_nonpos (hs.le.trans hst) hF1
    linarith
  have hA := mul_nonneg (sub_nonneg.mpr hN') h0
  have e : (Fintype.card ι:ℝ)*F r t+F1 r t*(1-(Fintype.card ι:ℝ)*t) =
      (N:ℝ)*F r t+((Fintype.card ι:ℝ)-N)*(F r t-t*F1 r t) := by
    rw [←hN] <;> ring
  rw [e] at h
  calc
    _ ≤ ∑ i,extendF r (w i) := by linarith only [h,hA]
    _ ≤ _ := sum_le_sum (fun i _ => radius_power_bound r (by linarith) w x hw hx hunit hwS hv i (c i) (R i) (hR i) (hball i))

theorem regular_simplex_replacement (n : ℝ) (hn : 3≤n) (x : ι → E)
    (hx : ∀ i,‖x i‖=1)
    (hinner : ∀ i j,i≠j → ⟪x i,x j⟫= -1/(n-1)) (i : ι) :
    let c := (-1/(n-1)) • x i
    let R := Real.sqrt (1-(1/(n-1))^2)
    (∀ j,j≠i → ‖x j-c‖=R) ∧ ‖(0:E)-c‖≤R := by
  dsimp only
  let u : ℝ := 1/(n-1)
  have hn' : 0<n-1 := by linarith
  have hu : 0<u := div_pos one_pos hn'
  have hu1 : u≤1/2 := by
    dsimp [u]
    apply (div_le_iff₀ hn').mpr
    linarith
  have hU : 0≤1-u^2 := by nlinarith
  have hR : 0≤Real.sqrt (1-u^2) := Real.sqrt_nonneg _
  have hRs := Real.sq_sqrt hU
  have huneg : -1/(n-1) = -u := by dsimp [u]; ring
  rw [huneg]
  change (∀ j,j≠i → ‖x j-(-u) • x i‖=Real.sqrt (1-u^2)) ∧ ‖(0:E)-(-u) • x i‖≤Real.sqrt (1-u^2)
  constructor
  · intro j hj
    have H : ‖x j-(-u) • x i‖^2=1-u^2 := by
      rw [norm_sub_sq_real,hx j,real_inner_smul_right,norm_smul,hx i,Real.norm_eq_abs,abs_neg,abs_of_nonneg hu.le,hinner j i hj]
      rw [huneg]
      ring
    nlinarith [norm_nonneg (x j-(-u) • x i),hRs]
  · rw [zero_sub,norm_neg,norm_smul,Real.norm_eq_abs,abs_neg,abs_of_nonneg hu.le,hx i,mul_one]
    nlinarith [hRs]

theorem regular_replacement_volume (r n : ℝ) (hn : 3≤n) :
    let R := Real.sqrt (1-(1/(n-1))^2)
    R^(2*r)=F r (1/n) := by
  dsimp only
  have hn' : 0<n-1 := by linarith
  have hn0 : 0<n := by linarith
  have hu : 0<1/(n-1) := div_pos one_pos hn'
  have hu1 : 1/(n-1)≤1/2 := by
    apply (div_le_iff₀ hn').mpr
    linarith
  have hb : 0≤1-(1/(n-1))^2 := by nlinarith
  have hB : B (1/n)=1-(1/(n-1))^2 := by
    unfold B
    field_simp [hn'.ne',hn0.ne']
    ring
  unfold F
  rw [hB,Real.rpow_mul (Real.sqrt_nonneg _),Real.rpow_two,Real.sq_sqrt hb]

#print axioms regular_replacement_volume
#print axioms regular_simplex_replacement
#print axioms all_arity_bound
#print axioms radius_power_bound
#print axioms global_tangent
#print axioms F_deriv
#print axioms F1_deriv
#print axioms support_weight_le_half
#print axioms retained_variance
end
end EnclosingWeights
