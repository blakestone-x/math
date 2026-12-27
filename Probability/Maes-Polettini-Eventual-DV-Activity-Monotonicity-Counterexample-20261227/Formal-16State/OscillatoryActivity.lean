import Mathlib.Analysis.Fourier.ZMod
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

open Finset Matrix
open scoped BigOperators
namespace OscillatoryActivity
noncomputable section

abbrev State := ZMod 16

def vRate (j k : State) : ℚ :=
  (if k=j+1 then 1 else 0)+(if k= -j then 1/10 else 0)+1/1600

def Q : Matrix State State ℚ := fun j k =>
  vRate j k - if k=j then 111/100 else 0

theorem offdiag_positive (j k : State) (hjk : j≠k) : (1/1600:ℚ)≤Q j k := by
  unfold Q vRate
  simp [Ne.symm hjk]
  split <;> split <;> norm_num

theorem Q_rows (j : State) : ∑ k : State, Q j k=0 := by
  unfold Q vRate
  simp [sum_sub_distrib,sum_add_distrib]
  norm_num

theorem Q_cols (k : State) : ∑ j : State, Q j k=0 := by
  have h₁ : (∑ j : State, if k=j+1 then (1:ℚ) else 0)=1 := by
    have he (j : State) : k=j+1 ↔ j=k-1 := by
      constructor <;> intro h <;> rw [h] <;> ring
    simp [he]
  have h₂ : (∑ j : State, if k= -j then (1/10:ℚ) else 0)=1/10 := by
    have he (j : State) : k= -j ↔ j= -k := by
      constructor <;> intro h <;> rw [h] <;> simp
    simp [he]
  unfold Q vRate
  rw [sum_sub_distrib,sum_add_distrib,sum_add_distrib,h₁,h₂]
  norm_num

def L : Matrix State State ℝ := Q.map Rat.cast
def Lstar : Matrix State State ℝ := Lᵀ
def symmetricPart : Matrix State State ℝ := (1/2:ℝ) • (L+Lstar)

theorem L_entry (j k : State) :
    L j k=(if k=j+1 then (1:ℝ) else 0)+(if k= -j then 1/10 else 0)+1/1600-
      (if k=j then 111/100 else 0) := by
  unfold L Q vRate
  simp only [Matrix.map_apply]
  split_ifs <;> norm_num

theorem L_action (f : State→ℝ) (j : State) :
    L.mulVec f j = f (j+1)-f j+(1/10)*(f (-j)-f j)+
      (1/100)*((∑ k : State, f k)/16-f j) := by
  unfold Matrix.mulVec dotProduct
  simp_rw [L_entry,sub_mul,add_mul,sum_sub_distrib,sum_add_distrib,ite_mul,zero_mul]
  simp only [sum_ite_eq',mem_univ,if_true,one_mul,← mul_sum]
  ring

theorem Lstar_action (f : State→ℝ) (j : State) :
    Lstar.mulVec f j = f (j-1)-f j+(1/10)*(f (-j)-f j)+
      (1/100)*((∑ k : State, f k)/16-f j) := by
  have h₁ (k : State) : j=k+1 ↔ k=j-1 := by
    constructor <;> intro h <;> rw [h] <;> ring
  have h₂ (k : State) : j= -k ↔ k= -j := by
    constructor <;> intro h <;> rw [h] <;> simp
  unfold Lstar Matrix.mulVec dotProduct
  simp only [Matrix.transpose_apply,L_entry,h₁,h₂]
  simp_rw [sub_mul,add_mul,sum_sub_distrib,sum_add_distrib,ite_mul,zero_mul]
  simp only [sum_ite_eq',sum_ite_eq,mem_univ,if_true,one_mul,← mul_sum]
  ring

def χ (m j : State) : ℂ := ZMod.stdAddChar (m*j)

theorem χ_add (m j k : State) : χ m (j+k)=χ m j*χ m k := by
  simp [χ,mul_add,AddChar.map_add_eq_mul]

theorem χ_sum_zero (m : State) (hm : m≠0) : (∑ j : State, χ m j)=0 := by
  exact AddChar.sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar 16 hm)

theorem χ_angle (m : State) : χ m 1 = Complex.exp ((2*Real.pi*(m.val:ℝ)/16:ℝ)*Complex.I) := by
  unfold χ
  rw [mul_one,ZMod.stdAddChar_apply,ZMod.toCircle_apply]
  push_cast
  congr 1
  ring

theorem χ_neg (m j : State) : χ m (-j)=starRingEnd ℂ (χ m j) := by
  unfold χ
  rw [mul_neg]
  simp only [ZMod.stdAddChar_apply]
  have hh := (ZMod.toCircle (N:=16)).map_neg_eq_inv (m*j)
  rw [hh,Circle.coe_inv_eq_conj]

def co (m j : State) : ℝ := (χ m j).re
def si (m j : State) : ℝ := (χ m j).im
def cm (m : State) : ℝ := co m 1
def sm (m : State) : ℝ := si m 1

theorem cos_sin_angle (m : State) :
    cm m=Real.cos (2*Real.pi*m.val/16) ∧ sm m=Real.sin (2*Real.pi*m.val/16) := by
  unfold cm sm co si
  rw [χ_angle,Complex.exp_ofReal_mul_I_re,Complex.exp_ofReal_mul_I_im]
  exact ⟨rfl,rfl⟩

theorem co_shift (m j : State) :
    co m (j+1)=cm m*co m j-sm m*si m j := by
  unfold cm sm co si
  rw [χ_add,Complex.mul_re]
  ring

theorem si_shift (m j : State) :
    si m (j+1)=sm m*co m j+cm m*si m j := by
  unfold cm sm co si
  rw [χ_add,Complex.mul_im]
  ring

theorem co_reflect (m j : State) : co m (-j)=co m j := by
  simp [co,χ_neg]
theorem si_reflect (m j : State) : si m (-j)= -si m j := by
  simp [si,χ_neg]

theorem co_sum (m : State) (hm : m≠0) : ∑ j : State, co m j=0 := by
  have h := congrArg Complex.re (χ_sum_zero m hm)
  simpa [co,Complex.re_sum] using h
theorem si_sum (m : State) (hm : m≠0) : ∑ j : State, si m j=0 := by
  have h := congrArg Complex.im (χ_sum_zero m hm)
  simpa [si,Complex.im_sum] using h

theorem co_backward (m j : State) :
    co m (j-1)=cm m*co m j+sm m*si m j := by
  rw [← co_reflect m (j-1),show -(j-1)= -j+1 by ring,co_shift,co_reflect,si_reflect]
  ring

theorem si_backward (m j : State) :
    si m (j-1)= -sm m*co m j+cm m*si m j := by
  rw [← neg_neg (si m (j-1)),← si_reflect m (j-1),show -(j-1)= -j+1 by ring,si_shift,co_reflect,si_reflect]
  ring

def a0 (m : State) : ℝ := 1-cm m+1/100
def bb : ℝ := 1/10
def decay (m : State) : ℝ := a0 m+bb

def plane (m : State) (u v : ℝ) : State→ℝ := fun j => u*co m j+v*si m j

theorem plane_sum (m : State) (hm : m≠0) (u v : ℝ) : ∑ j : State, plane m u v j=0 := by
  unfold plane
  simp [sum_add_distrib,← mul_sum,co_sum m hm,si_sum m hm]

theorem actual_L_plane (m : State) (hm : m≠0) (u v : ℝ) :
    L.mulVec (plane m u v)=plane m (-a0 m*u+sm m*v) (-sm m*u-(a0 m+2*bb)*v) := by
  funext j
  rw [L_action,plane_sum m hm]
  unfold plane a0 bb
  rw [co_shift,si_shift,co_reflect,si_reflect]
  ring

theorem actual_Lstar_plane (m : State) (hm : m≠0) (u v : ℝ) :
    Lstar.mulVec (plane m u v)=plane m (-a0 m*u-sm m*v) (sm m*u-(a0 m+2*bb)*v) := by
  funext j
  rw [Lstar_action,plane_sum m hm]
  unfold plane a0 bb
  rw [co_backward,si_backward,co_reflect,si_reflect]
  ring

theorem actual_S_plane (m : State) (hm : m≠0) (u v : ℝ) :
    symmetricPart.mulVec (plane m u v)=plane m (-a0 m*u) (-(a0 m+2*bb)*v) := by
  rw [symmetricPart,smul_mulVec,add_mulVec,actual_L_plane m hm,actual_Lstar_plane m hm]
  funext j
  unfold plane
  simp [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  ring

theorem χ_sq (m j : State) : χ m j*χ m j=χ (m+m) j := by
  unfold χ
  rw [add_mul,AddChar.map_add_eq_mul]

theorem χ_norm (m j : State) : co m j^2+si m j^2=1 := by
  unfold co si χ
  rw [ZMod.stdAddChar_apply]
  have h := Circle.norm_coe (ZMod.toCircle (m*j))
  rw [pow_two,pow_two,← Complex.normSq_apply,← Complex.sq_norm,h]
  norm_num

theorem co_sq_sum (m : State) (hm : m+m≠0) :
    ∑ j : State, co m j^2=8 := by
  have hreal (j : State) : co m j^2-si m j^2=co (m+m) j := by
    unfold co si
    rw [← χ_sq,Complex.mul_re]
    ring
  have h : (∑ j : State, co m j^2)-(∑ j : State, si m j^2)=0 := by
    rw [← sum_sub_distrib]
    simp_rw [hreal]
    exact co_sum _ hm
  have hn : (∑ j : State, co m j^2)+(∑ j : State, si m j^2)=16 := by
    rw [← sum_add_distrib]
    simp_rw [χ_norm]
    norm_num
  linarith

theorem si_sq_sum (m : State) (hm : m+m≠0) :
    ∑ j : State, si m j^2=8 := by
  have hn : (∑ j : State, co m j^2)+(∑ j : State, si m j^2)=16 := by
    rw [← sum_add_distrib]
    simp_rw [χ_norm]
    norm_num
  rw [co_sq_sum m hm] at hn
  linarith

theorem co_si_sum (m : State) (hm : m+m≠0) :
    ∑ j : State, co m j*si m j=0 := by
  have him (j : State) : 2*(co m j*si m j)=si (m+m) j := by
    unfold co si
    rw [← χ_sq,Complex.mul_im]
    ring
  have hh : 2*(∑ j : State, co m j*si m j)=0 := by
    rw [mul_sum]
    simp_rw [him]
    exact si_sum _ hm
  linarith

def ip (f g : State→ℝ) : ℝ := (∑ j : State, f j*g j)/16

theorem plane_inner (m : State) (hm : m+m≠0) (u v u' v' : ℝ) :
    ip (plane m u v) (plane m u' v')=(u*u'+v*v')/2 := by
  have h (j : State) : plane m u v j*plane m u' v' j =
    u*u'*co m j^2+v*v'*si m j^2+(u*v'+v*u')*(co m j*si m j) := by
      unfold plane
      ring
  unfold ip
  simp_rw [h,sum_add_distrib,← mul_sum]
  rw [co_sq_sum m hm,si_sq_sum m hm,co_si_sum m hm]
  ring

theorem actual_plane_independent (m : State) (hm : m+m≠0) : Function.Injective (fun p : ℝ×ℝ=>plane m p.1 p.2) := by
  intro p q h
  have hp := congrArg (fun f => ip f (plane m 1 0)) h
  have hq := congrArg (fun f => ip f (plane m 0 1)) h
  simp only [plane_inner m hm,mul_one,mul_zero,add_zero,zero_add] at hp hq
  exact Prod.ext (by linarith) (by linarith)

theorem first_angle :
    cm 1=Real.cos (Real.pi/8) ∧ sm 1=Real.sin (Real.pi/8) := by
  obtain ⟨h₁,h₂⟩ := cos_sin_angle 1
  have he : (2*Real.pi*((1:State).val:ℝ)/16)=Real.pi/8 := by rw [show (1:State).val=1 by decide]; norm_num; ring
  rw [he] at h₁ h₂
  exact ⟨h₁,h₂⟩

theorem first_bounds : 0<a0 1 ∧ a0 1<1/10 ∧ 1/3<sm 1 := by
  obtain ⟨hc,hs⟩ := first_angle
  rw [Real.cos_pi_div_eight] at hc
  rw [Real.sin_pi_div_eight] at hs
  have h₂ : (7:ℝ)/5<Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num)]
    norm_num
  have h₃ : Real.sqrt 2<3/2 := by
    rw [Real.sqrt_lt (by norm_num) (by norm_num)]
    norm_num
  have hcos : 91/100<cm 1 := by
    have hsq : (Real.sqrt (2+Real.sqrt 2))^2=2+Real.sqrt 2 := Real.sq_sqrt (by positivity)
    have hp := Real.sqrt_nonneg (2+Real.sqrt 2)
    rw [hc]
    by_contra hn
    push Not at hn
    nlinarith [mul_nonneg (sub_nonneg.mpr (by linarith : Real.sqrt (2+Real.sqrt 2)≤91/50)) hp]
  have hsin : 1/3<sm 1 := by
    have hsq : (Real.sqrt (2-Real.sqrt 2))^2=2-Real.sqrt 2 := Real.sq_sqrt (by linarith)
    have hp := Real.sqrt_nonneg (2-Real.sqrt 2)
    rw [hs]
    by_contra hn
    push Not at hn
    nlinarith [mul_nonneg (sub_nonneg.mpr (by linarith : Real.sqrt (2-Real.sqrt 2)≤2/3)) hp]
  refine ⟨?_,?_,hsin⟩
  · unfold a0
    rw [first_angle.1]
    linarith [Real.cos_le_one (Real.pi/8)]
  · unfold a0
    linarith

theorem first_complex : 0<sm 1^2-bb^2 := by
  have h := first_bounds.2.2
  unfold bb
  nlinarith

theorem first_indefinite : a0 1*(a0 1+2*bb)<bb*sm 1 := by
  obtain ⟨hp,ha,hc⟩ := first_bounds
  unfold bb
  have hprod := mul_lt_mul ha (show a0 1+2*(1/10:ℝ)≤3/10 by linarith)
    (by linarith : 0<a0 1+2*(1/10:ℝ)) (by norm_num : 0≤(1:ℝ)/10)
  linarith

def formPlus (m : State) (u v : ℝ) : ℝ :=
  (a0 m)^2*u^2 + (a0 m+2*bb)^2*v^2+2*bb*sm m*u*v
def formMinus (m : State) (u v : ℝ) : ℝ :=
  (a0 m)^2*u^2 + (a0 m+2*bb)^2*v^2-2*bb*sm m*u*v

theorem actual_form_L (m : State) (hm : m≠0) (hm2 : m+m≠0) (u v : ℝ) :
    ip (symmetricPart.mulVec (plane m u v)) (L.mulVec (plane m u v))=formPlus m u v / 2 := by
  rw [actual_S_plane m hm,actual_L_plane m hm,plane_inner m hm2]
  unfold formPlus
  -- signs: S diag(-a0,-a0-2b), L offdiag c,-c gives cross +2bc
  ring

theorem actual_form_Lstar (m : State) (hm : m≠0) (hm2 : m+m≠0) (u v : ℝ) :
    ip (symmetricPart.mulVec (plane m u v)) (Lstar.mulVec (plane m u v))=formMinus m u v / 2 := by
  rw [actual_S_plane m hm,actual_Lstar_plane m hm,plane_inner m hm2]
  unfold formMinus
  ring

def determinant (m : State) : ℝ :=
  (a0 m*(a0 m+2*bb))^2-(bb*sm m)^2

theorem first_det_negative : determinant 1<0 := by
  have h := first_indefinite
  have h₀ := first_bounds.1
  have h₁ := first_bounds.2.2
  have hp : 0<a0 1*(a0 1+2*bb) := by unfold bb; positivity
  have hp' : 0<bb*sm 1 := by unfold bb; positivity
  unfold determinant
  nlinarith [mul_pos (sub_pos.mpr h) (by linarith : 0<bb*sm 1+a0 1*(a0 1+2*bb))]

theorem formPlus_negative : formPlus 1 ((a0 1+2*bb)^2) (-bb*sm 1) <0 := by
  have h := first_det_negative
  have hp : 0<(a0 1+2*bb)^2 := by
    have h₀ := first_bounds.1
    unfold bb; positivity
  have he : formPlus 1 ((a0 1+2*bb)^2) (-bb*sm 1)=(a0 1+2*bb)^2*determinant 1 := by
    unfold formPlus determinant; ring
  rw [he]
  exact mul_neg_of_pos_of_neg hp h

theorem formMinus_negative : formMinus 1 ((a0 1+2*bb)^2) (bb*sm 1) <0 := by
  have h := formPlus_negative
  unfold formPlus formMinus at *
  convert h using 1
  ring

theorem actual_forms_indefinite :
    (∃ x : State→ℝ, ip (symmetricPart.mulVec x) (L.mulVec x)<0) ∧
    (∃ x : State→ℝ, 0 < ip (symmetricPart.mulVec x) (L.mulVec x)) ∧
    (∃ x : State→ℝ, ip (symmetricPart.mulVec x) (Lstar.mulVec x)<0) ∧
    (∃ x : State→ℝ, 0 < ip (symmetricPart.mulVec x) (Lstar.mulVec x)) := by
  have h₁ : (1:State)≠0 := by decide
  have h₂ : (1:State)+1≠0 := by decide
  have hp := first_bounds.1
  refine ⟨⟨plane 1 ((a0 1+2*bb)^2) (-bb*sm 1),?_⟩,⟨plane 1 1 0,?_⟩,
    ⟨plane 1 ((a0 1+2*bb)^2) (bb*sm 1),?_⟩,⟨plane 1 1 0,?_⟩⟩
  · rw [actual_form_L 1 h₁ h₂]
    exact div_neg_of_neg_of_pos formPlus_negative (by norm_num)
  · rw [actual_form_L 1 h₁ h₂]
    simp [formPlus]
    positivity
  · rw [actual_form_Lstar 1 h₁ h₂]
    exact div_neg_of_neg_of_pos formMinus_negative (by norm_num)
  · rw [actual_form_Lstar 1 h₁ h₂]
    simp [formMinus]
    positivity

theorem higher_decay (m : State) (hm : 2≤m.val) (hm' : m.val≤8) : 1/4<a0 m := by
  have hp := Real.pi_pos
  have ha : Real.pi/4≤2*Real.pi*(m.val:ℝ)/16 := by
    have h : (2:ℝ)≤m.val := by exact_mod_cast hm
    nlinarith [mul_nonneg hp.le (sub_nonneg.mpr h)]
  have hb : 2*Real.pi*(m.val:ℝ)/16≤Real.pi := by
    have h : (m.val:ℝ)≤8 := by exact_mod_cast hm'
    nlinarith [mul_nonneg hp.le (sub_nonneg.mpr h)]
  have hcos := Real.strictAntiOn_cos.antitoneOn (show Real.pi/4∈Set.Icc 0 Real.pi from ⟨by positivity,by linarith⟩)
    (show 2*Real.pi*(m.val:ℝ)/16∈Set.Icc 0 Real.pi from ⟨by linarith, hb⟩) ha
  rw [Real.cos_pi_div_four] at hcos
  have hroot : Real.sqrt 2<3/2 := by rw [Real.sqrt_lt (by norm_num) (by norm_num)]; norm_num
  unfold a0
  rw [(cos_sin_angle m).1]
  linarith

theorem first_decay_small : decay 1<1/5 := by
  unfold decay bb
  linarith [first_bounds.2.1]

def CLstar : Matrix State State ℂ := Lstar.map Complex.ofReal

theorem CLstar_entry (j k : State) :
    CLstar j k=(if j=k+1 then (1:ℂ) else 0)+(if j= -k then 1/10 else 0)+1/1600-
      (if j=k then 111/100 else 0) := by
  unfold CLstar Lstar
  simp only [Matrix.map_apply,Matrix.transpose_apply,L_entry]
  split_ifs <;> norm_num

theorem CLstar_action (f : State→ℂ) (j : State) :
    CLstar.mulVec f j = f (j-1)-(111/100)*f j+(1/10)*f (-j)+
      (1/1600)*(∑ k : State, f k) := by
  have h₁ (k : State) : j=k+1 ↔ k=j-1 := by
    constructor <;> intro h <;> rw [h] <;> ring
  have h₂ (k : State) : j= -k ↔ k= -j := by
    constructor <;> intro h <;> rw [h] <;> simp
  unfold Matrix.mulVec dotProduct
  simp only [CLstar_entry,h₁,h₂]
  simp_rw [sub_mul,add_mul,sum_sub_distrib,sum_add_distrib,ite_mul,zero_mul]
  simp only [sum_ite_eq',sum_ite_eq,mem_univ,if_true,one_mul,← mul_sum]
  ring

def freq (f : State→ℂ) (m : State) : ℂ := ∑ j : State, χ m j*f j

theorem freq_zero (f : State→ℂ) : freq f 0=∑ j : State, f j := by
  simp [freq,χ,AddChar.map_zero_eq_one]

theorem freq_injective : Function.Injective freq := by
  intro f g h
  apply (ZMod.dft : (State→ℂ) ≃ₗ[ℂ] (State→ℂ)).injective
  funext j
  have hj := congrFun h (-j)
  unfold freq χ at hj
  simpa [ZMod.dft_apply,neg_mul,mul_comm,smul_eq_mul] using hj

theorem freq_shift (f : State→ℂ) (m : State) :
    freq (fun j=>f (j-1)) m = χ m 1*freq f m := by
  unfold freq
  rw [mul_sum]
  let e : State ≃ State := ⟨fun j=>j-1,fun j=>j+1,by intro j; ring,by intro j; ring⟩
  apply Fintype.sum_equiv e
  intro j
  change χ m j*f (j-1)=χ m 1*(χ m (j-1)*f (j-1))
  rw [show j=(j-1)+1 by ring,χ_add]
  ring

theorem freq_reflect (f : State→ℂ) (m : State) :
    freq (fun j=>f (-j)) m=freq f (-m) := by
  unfold freq
  apply Fintype.sum_equiv (Equiv.neg State)
  intro j
  simp [χ]

theorem freq_action (f : State→ℂ) (m : State) (hm : m≠0) :
    freq (CLstar.mulVec f) m=(χ m 1-111/100)*freq f m+(1/10)*freq f (-m) := by
  unfold freq
  simp_rw [CLstar_action,mul_add,mul_sub,sum_add_distrib,sum_sub_distrib]
  have hshift := freq_shift f m
  have href := freq_reflect f m
  unfold freq at hshift href
  rw [hshift]
  have he1 (j : State) : χ m j*(111/100*f j)=111/100*(χ m j*f j) := by ring
  have he2 (j : State) : χ m j*(1/10*f (-j))=1/10*(χ m j*f (-j)) := by ring
  have he3 (j : State) : χ m j*(1/1600*∑ k : State,f k)=(1/1600*∑ k : State,f k)*χ m j := by ring
  simp_rw [he1,he2,he3,← mul_sum,href,χ_sum_zero m hm]
  ring

theorem χ_mode_neg (m : State) : χ (-m) 1=starRingEnd ℂ (χ m 1) := by
  rw [show χ (-m) 1=χ m (-1) by simp [χ]]
  exact χ_neg m 1

theorem eigenblock_equation (lam : ℂ) (f : State→ℂ) (h : CLstar.mulVec f=fun j=>lam*f j)
    (m : State) (hm : m≠0) (hn : freq f m≠0) :
    (lam+(decay m:ℂ))^2=(bb^2-sm m^2:ℝ) := by
  have h1 := freq_action f m hm
  have h2 := freq_action f (-m) (neg_ne_zero.mpr hm)
  rw [h] at h1 h2
  have he (m : State) : freq (fun j=>lam*f j) m=lam*freq f m := by
    unfold freq
    rw [mul_sum]
    apply sum_congr rfl
    intro j hj
    ring
  rw [he] at h1 h2
  rw [neg_neg,χ_mode_neg] at h2
  have hχ : χ m 1=(cm m:ℂ)+(sm m:ℂ)*Complex.I := by
    unfold cm sm co si
    exact (Complex.re_add_im _).symm
  rw [hχ] at h1 h2
  simp only [map_add,map_mul,Complex.conj_ofReal,Complex.conj_I] at h2
  have hA : (lam+(((decay m):ℝ):ℂ)-(sm m:ℂ)*Complex.I)*freq f m=(bb:ℂ)*freq f (-m) := by
    unfold decay a0 bb
    push_cast
    linear_combination h1
  have hB : (lam+(((decay m):ℝ):ℂ)+(sm m:ℂ)*Complex.I)*freq f (-m)=(bb:ℂ)*freq f m := by
    unfold decay a0 bb
    push_cast
    linear_combination h2
  have hp :
      ((lam+(decay m:ℂ))^2-(bb^2-sm m^2:ℝ))*freq f m=0 := by
    push_cast
    linear_combination (lam+(decay m:ℂ)+(sm m:ℂ)*Complex.I)*hA+(bb:ℂ)*hB +
      (sm m:ℂ)^2*freq f m*Complex.I_sq
  exact sub_eq_zero.mp ((mul_eq_zero.mp hp).resolve_right hn)

theorem mode_neg_values (m : State) : cm (-m)=cm m ∧ sm (-m)= -sm m := by
  unfold cm sm co si
  rw [χ_mode_neg]
  simp

theorem decay_neg (m : State) : decay (-m)=decay m := by
  simp [decay,a0,(mode_neg_values m).1]

theorem block_neg_equation (m : State) (z : ℂ) :
    (z+(decay (-m):ℂ))^2=(bb^2-sm (-m)^2:ℝ) ↔
      (z+(decay m:ℂ))^2=(bb^2-sm m^2:ℝ) := by
  rw [decay_neg,(mode_neg_values m).2,neg_sq]

theorem block_real_imag (z : ℂ) (m : State)
    (h : (z+(decay m:ℂ))^2=(bb^2-sm m^2:ℝ)) :
    (z.re+decay m)^2-z.im^2=bb^2-sm m^2 ∧
      2*(z.re+decay m)*z.im=0 := by
  have hr := congrArg Complex.re h
  have hi := congrArg Complex.im h
  simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
    Complex.ofReal_re,Complex.ofReal_im,add_zero] at hr hi
  constructor <;> linarith

theorem block_realpart_bound (z : ℂ) (m : State)
    (h : (z+(decay m:ℂ))^2=(bb^2-sm m^2:ℝ)) :
    z.re≤ -a0 m := by
  obtain ⟨hr,hi⟩ := block_real_imag z m h
  by_cases him : z.im=0
  · rw [him] at hr
    unfold decay at hr
    have hb : 0<bb := by norm_num [bb]
    by_contra hn
    push Not at hn
    have hh : bb < z.re+(a0 m+bb) := by linarith
    have hh' : 0<z.re+(a0 m+bb)+bb := by linarith
    nlinarith [mul_pos (sub_pos.mpr hh) hh',sq_nonneg (sm m)]
  · have he := (mul_eq_zero.mp hi).resolve_right him
    have hh : z.re+decay m=0 := by nlinarith
    unfold decay bb at hh
    linarith

def omega1 := Real.sqrt (sm 1^2-bb^2)
def eigenPlus : ℂ := -(decay 1:ℂ)+(omega1:ℂ)*Complex.I
def eigenMinus : ℂ := -(decay 1:ℂ)-(omega1:ℂ)*Complex.I

theorem omega_pos : 0<omega1 := Real.sqrt_pos.mpr first_complex

theorem first_block_roots (z : ℂ)
    (h : (z+(decay 1:ℂ))^2=(bb^2-sm 1^2:ℝ)) :
    z=eigenPlus ∨ z=eigenMinus := by
  obtain ⟨hr,hi⟩ := block_real_imag z 1 h
  have hpos := first_complex
  have hω : omega1^2=sm 1^2-bb^2 := Real.sq_sqrt hpos.le
  have him : z.im≠0 := by
    intro hz
    rw [hz] at hr
    nlinarith [sq_nonneg (z.re+decay 1)]
  have he := (mul_eq_zero.mp hi).resolve_right him
  have hRe : z.re= -decay 1 := by linarith
  have hIm : z.im=omega1 ∨ z.im= -omega1 := by
    rw [hRe,neg_add_cancel] at hr
    have hsq : (z.im-omega1)*(z.im+omega1)=0 := by nlinarith
    rcases mul_eq_zero.mp hsq with hh|hh
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  rcases hIm with hI|hI
  · left
    apply Complex.ext <;> simp [eigenPlus,hRe,hI]
  · right
    apply Complex.ext <;> simp [eigenMinus,hRe,hI]

theorem first_pair_re :
    eigenPlus.re= -decay 1 ∧ eigenMinus.re= -decay 1 ∧
      eigenPlus.im=omega1 ∧ eigenMinus.im= -omega1 := by
  simp [eigenPlus,eigenMinus,Complex.mul_re,Complex.mul_im]

theorem mode_partition (m : State) (hm : m≠0) : m=1 ∨ m= -1 ∨
    (2≤m.val ∧ m.val≤8) ∨ (2≤(-m).val ∧ (-m).val≤8) := by
  -- finite actual residue check
  have h : ∀ m : State, m≠0 → m=1 ∨ m= -1 ∨
    (2≤m.val ∧ m.val≤8) ∨ (2≤(-m).val ∧ (-m).val≤8) := by decide +kernel
  exact h m hm

theorem actual_spectral_gap (z : ℂ) (f : State→ℂ) (hf : f≠0)
    (hcenter : ∑ j : State, f j=0)
    (h : CLstar.mulVec f=fun j=>z*f j) :
    z=eigenPlus ∨ z=eigenMinus ∨ z.re< -1/4 := by
  have hex : ∃ m, freq f m≠0 := by
    by_contra hn
    push Not at hn
    apply hf
    apply freq_injective
    funext m
    simpa [freq] using hn m
  obtain ⟨m,hm⟩ := hex
  have hm0 : m≠0 := by
    intro h
    subst m
    rw [freq_zero,hcenter] at hm
    exact hm rfl
  have he := eigenblock_equation z f h m hm0 hm
  rcases mode_partition m hm0 with rfl|rfl|hm'|hm'
  · rcases first_block_roots z he with hh|hh
    · exact Or.inl hh
    · exact Or.inr (Or.inl hh)
  · have he' := (block_neg_equation 1 z).mp he
    rcases first_block_roots z he' with hh|hh
    · exact Or.inl hh
    · exact Or.inr (Or.inl hh)
  · have hle := block_realpart_bound z m he
    have hgt := higher_decay m hm'.1 hm'.2
    exact Or.inr (Or.inr (by linarith))
  · have he' := (block_neg_equation m z).mpr he
    have hle := block_realpart_bound z (-m) he'
    have hgt := higher_decay (-m) hm'.1 hm'.2
    exact Or.inr (Or.inr (by linarith))

theorem first_eigen_formula (z : ℂ) (hz : z=eigenPlus ∨ z=eigenMinus) :
    (z+(decay 1:ℂ))^2=(bb^2-sm 1^2:ℝ) := by
  have hω : omega1^2=sm 1^2-bb^2 := Real.sq_sqrt first_complex.le
  have hc : ((omega1:ℂ)^2)=((sm 1^2-bb^2:ℝ):ℂ) := by exact_mod_cast hω
  rcases hz with rfl|rfl
  · unfold eigenPlus
    rw [show -(decay 1:ℂ)+(omega1:ℂ)*Complex.I+(decay 1:ℂ)=(omega1:ℂ)*Complex.I by ring,mul_pow,Complex.I_sq,hc]
    push_cast
    ring
  · unfold eigenMinus
    rw [show -(decay 1:ℂ)-(omega1:ℂ)*Complex.I+(decay 1:ℂ)= -(omega1:ℂ)*Complex.I by ring,mul_pow,Complex.I_sq,neg_sq,hc]
    push_cast
    ring

def cplane (m : State) (u v : ℂ) : State→ℂ := fun j=>u*(co m j:ℂ)+v*(si m j:ℂ)

theorem cplane_sum (m : State) (hm : m≠0) (u v : ℂ) : ∑ j : State, cplane m u v j=0 := by
  unfold cplane
  rw [sum_add_distrib,← mul_sum,← mul_sum]
  have h1 : (∑ j : State, (co m j:ℂ))=0 := by exact_mod_cast co_sum m hm
  have h2 : (∑ j : State, (si m j:ℂ))=0 := by exact_mod_cast si_sum m hm
  rw [h1,h2,mul_zero,mul_zero,add_zero]

theorem cplane_zero (m : State) (u v : ℂ) : cplane m u v 0=u := by
  simp [cplane,co,si,χ,AddChar.map_zero_eq_one]

theorem actual_CLstar_plane (m : State) (hm : m≠0) (u v : ℂ) :
    CLstar.mulVec (cplane m u v)=
      cplane m (-(a0 m:ℂ)*u-(sm m:ℂ)*v) ((sm m:ℂ)*u-((a0 m+2*bb:ℝ):ℂ)*v) := by
  funext j
  rw [CLstar_action,cplane_sum m hm]
  unfold cplane a0 bb
  rw [co_backward,si_backward,co_reflect,si_reflect]
  push_cast
  ring

theorem actual_first_eigenvectors (z : ℂ) (hz : z=eigenPlus ∨ z=eigenMinus) :
    ∃ f : State→ℂ, f≠0 ∧ (∑ j : State, f j)=0 ∧
      CLstar.mulVec f=fun j=>z*f j := by
  let u : ℂ := sm 1
  let v : ℂ := -(z+(a0 1:ℂ))
  have hm : (1:State)≠0 := by decide
  have hroot := first_eigen_formula z hz
  have hu : u≠0 := by
    dsimp [u]
    exact_mod_cast (ne_of_gt (by linarith [first_bounds.2.2] : 0<sm 1))
  let f := cplane 1 u v
  refine ⟨f,?_,cplane_sum 1 hm u v,?_⟩
  · intro hf
    have he := congrFun hf 0
    change cplane 1 u v 0=0 at he
    rw [cplane_zero] at he
    exact hu he
  · change CLstar.mulVec (cplane 1 u v)=_
    rw [actual_CLstar_plane 1 hm u v]
    have h₁ : -(a0 1:ℂ)*u-(sm 1:ℂ)*v=z*u := by dsimp [u,v]; ring
    have h₂ : (sm 1:ℂ)*u-((a0 1+2*bb:ℝ):ℂ)*v=z*v := by
      dsimp [u,v]
      unfold decay at hroot
      push_cast at hroot ⊢
      linear_combination hroot
    rw [h₁,h₂]
    funext j
    unfold f cplane
    ring

theorem first_pair_dominant :
    (∀ z : ℂ, z=eigenPlus ∨ z=eigenMinus → ∃ f : State→ℂ,
      f≠0 ∧ (∑ j : State, f j)=0 ∧ CLstar.mulVec f=fun j=>z*f j) ∧
    eigenPlus.re= -decay 1 ∧ eigenMinus.re= -decay 1 ∧
    eigenPlus.im>0 ∧ eigenMinus.im<0 ∧
    -1/5<eigenPlus.re ∧
    (∀ z : ℂ, ∀ f : State→ℂ, f≠0 → (∑ j : State,f j)=0 →
      CLstar.mulVec f=(fun j=>z*f j) →
      z≠eigenPlus → z≠eigenMinus → z.re< -1/4) := by
  obtain ⟨hp,hm,hpi,hmi⟩ := first_pair_re
  refine ⟨actual_first_eigenvectors,hp,hm,?_,?_,?_,?_⟩
  · rw [hpi]; exact omega_pos
  · rw [hmi]; exact neg_neg_of_pos omega_pos
  · rw [hp]
    linarith [first_decay_small]
  · intro z f hf hc he hnp hnm
    rcases actual_spectral_gap z f hf hc he with h|h|h
    · exact False.elim (hnp h)
    · exact False.elim (hnm h)
    · exact h

end
end OscillatoryActivity

#print axioms OscillatoryActivity.offdiag_positive
#print axioms OscillatoryActivity.Q_rows
#print axioms OscillatoryActivity.Q_cols
#print axioms OscillatoryActivity.L_entry
#print axioms OscillatoryActivity.L_action
#print axioms OscillatoryActivity.Lstar_action
#print axioms OscillatoryActivity.χ_add
#print axioms OscillatoryActivity.χ_sum_zero
#print axioms OscillatoryActivity.χ_angle
#print axioms OscillatoryActivity.χ_neg
#print axioms OscillatoryActivity.cos_sin_angle
#print axioms OscillatoryActivity.co_shift
#print axioms OscillatoryActivity.si_shift
#print axioms OscillatoryActivity.co_reflect
#print axioms OscillatoryActivity.si_reflect
#print axioms OscillatoryActivity.co_sum
#print axioms OscillatoryActivity.si_sum
#print axioms OscillatoryActivity.co_backward
#print axioms OscillatoryActivity.si_backward
#print axioms OscillatoryActivity.plane_sum
#print axioms OscillatoryActivity.actual_L_plane
#print axioms OscillatoryActivity.actual_Lstar_plane
#print axioms OscillatoryActivity.actual_S_plane
#print axioms OscillatoryActivity.χ_sq
#print axioms OscillatoryActivity.χ_norm
#print axioms OscillatoryActivity.co_sq_sum
#print axioms OscillatoryActivity.si_sq_sum
#print axioms OscillatoryActivity.co_si_sum
#print axioms OscillatoryActivity.plane_inner
#print axioms OscillatoryActivity.actual_plane_independent
#print axioms OscillatoryActivity.first_angle
#print axioms OscillatoryActivity.first_bounds
#print axioms OscillatoryActivity.first_complex
#print axioms OscillatoryActivity.first_indefinite
#print axioms OscillatoryActivity.actual_form_L
#print axioms OscillatoryActivity.actual_form_Lstar
#print axioms OscillatoryActivity.first_det_negative
#print axioms OscillatoryActivity.formPlus_negative
#print axioms OscillatoryActivity.formMinus_negative
#print axioms OscillatoryActivity.actual_forms_indefinite
#print axioms OscillatoryActivity.higher_decay
#print axioms OscillatoryActivity.first_decay_small
#print axioms OscillatoryActivity.CLstar_entry
#print axioms OscillatoryActivity.CLstar_action
#print axioms OscillatoryActivity.freq_zero
#print axioms OscillatoryActivity.freq_injective
#print axioms OscillatoryActivity.freq_shift
#print axioms OscillatoryActivity.freq_reflect
#print axioms OscillatoryActivity.freq_action
#print axioms OscillatoryActivity.χ_mode_neg
#print axioms OscillatoryActivity.eigenblock_equation
#print axioms OscillatoryActivity.mode_neg_values
#print axioms OscillatoryActivity.decay_neg
#print axioms OscillatoryActivity.block_neg_equation
#print axioms OscillatoryActivity.block_real_imag
#print axioms OscillatoryActivity.block_realpart_bound
#print axioms OscillatoryActivity.omega_pos
#print axioms OscillatoryActivity.first_block_roots
#print axioms OscillatoryActivity.first_pair_re
#print axioms OscillatoryActivity.mode_partition
#print axioms OscillatoryActivity.actual_spectral_gap
#print axioms OscillatoryActivity.first_eigen_formula
#print axioms OscillatoryActivity.cplane_sum
#print axioms OscillatoryActivity.cplane_zero
#print axioms OscillatoryActivity.actual_CLstar_plane
#print axioms OscillatoryActivity.actual_first_eigenvectors
#print axioms OscillatoryActivity.first_pair_dominant
