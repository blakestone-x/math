import Mathlib.Analysis.Fourier.ZMod
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic
open Finset Complex
open scoped Real ComplexConjugate
namespace PolygonDFT
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096
variable {N : ℕ} [NeZero N]

def χ (k : ZMod N) : ℂ := ZMod.stdAddChar k

theorem char_zero : χ (0 : ZMod N)=1 := AddChar.map_zero_eq_one _
theorem char_add (k l : ZMod N) : χ (k+l)=χ k*χ l := AddChar.map_add_eq_mul _ _ _
theorem char_norm (k : ZMod N) : ‖χ k‖=1 := by
  rw [χ,ZMod.stdAddChar_apply]
  exact Circle.norm_coe _
theorem char_normSq (k : ZMod N) : normSq (χ k)=1 := by
  rw [normSq_eq_norm_sq,char_norm]
  norm_num

theorem char_conj (k : ZMod N) : conj (χ k)=χ (-k) := by
  have h : χ k*χ (-k)=1 := by rw [← char_add,add_neg_cancel,char_zero]
  have h' : χ k*conj (χ k)=1 := by rw [mul_conj,char_normSq]; norm_num
  exact mul_left_cancel₀ (by intro hz; rw [hz,zero_mul] at h; norm_num at h) (h'.trans h.symm)

theorem char_sum (k : ZMod N) : (∑ i : ZMod N, χ (k*i)) = if k=0 then (N:ℂ) else 0 := by
  unfold χ
  split_ifs with h
  · simp [h,ZMod.card]
  · exact AddChar.sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar N h)

def synth (b : ZMod N→ℂ) (i : ZMod N) : ℂ := ∑ k, b k*χ (k*i)

def coeff (z : ZMod N→ℂ) (k : ZMod N) : ℂ := (N:ℂ)⁻¹*ZMod.dft z k

theorem synth_coeff (z : ZMod N→ℂ) : synth (coeff z)=z := by
  funext i
  have h := congrFun ((ZMod.dft (N:=N) (E:=ℂ)).symm_apply_apply z) i
  rw [ZMod.invDFT_apply] at h
  unfold synth coeff
  simp only [smul_eq_mul,mul_sum] at h
  convert h using 1
  apply sum_congr rfl
  intro k hk
  unfold χ
  ring

theorem cross_point (b c : ZMod N→ℂ) (i s : ZMod N) :
    conj (synth b i)*synth c (i+s)=
      ∑ k, ∑ l, conj (b k)*c l*χ (l*s)*χ ((l-k)*i) := by
  unfold synth
  rw [map_sum,sum_mul]
  apply sum_congr rfl
  intro k hk
  rw [mul_sum]
  apply sum_congr rfl
  intro l hl
  rw [map_mul,char_conj,mul_add,char_add,sub_mul,sub_eq_add_neg,char_add]
  ring

theorem correlation (b c : ZMod N→ℂ) (s : ZMod N) :
    (∑ i, conj (synth b i)*synth c (i+s))=
      (N:ℂ)*∑ k, conj (b k)*c k*χ (k*s) := by
  simp_rw [cross_point]
  rw [sum_comm,mul_sum]
  apply sum_congr rfl
  intro k hk
  rw [sum_comm]
  simp only [← mul_sum,char_sum,sub_eq_zero]
  simp only [mul_ite,mul_zero,sum_ite_eq',mem_univ,ite_true]
  ring


def area (z : ZMod N→ℂ) : ℝ := (∑ i, (conj (z i)*z (i+1)).im)/2

def energy (z : ZMod N→ℂ) : ℝ := ∑ i, normSq (z (i+1)-z i)

theorem parseval (b : ZMod N→ℂ) :
    (∑ i, normSq (synth b i))=(N:ℝ)*∑ k,normSq (b k) := by
  have h := congrArg Complex.re (correlation b b 0)
  simp only [add_zero,← normSq_eq_conj_mul_self,mul_zero,char_zero,mul_one,
    Complex.re_sum,Complex.mul_re,Complex.natCast_re,Complex.natCast_im,
    Complex.ofReal_re,zero_mul,sub_zero] at h
  exact h

theorem area_synth (b : ZMod N→ℂ) :
    area (synth b)=(N:ℝ)/2 * ∑ k, normSq (b k)*(χ k).im := by
  have h := congrArg Complex.im (correlation b b 1)
  simp only [← normSq_eq_conj_mul_self,mul_one,Complex.im_sum,Complex.mul_im,
    Complex.natCast_re,Complex.natCast_im,Complex.ofReal_re,Complex.ofReal_im,
    zero_mul,add_zero] at h
  unfold area
  simp only [Complex.mul_im]
  rw [h]
  ring

theorem delta_synth (b : ZMod N→ℂ) (i : ZMod N) :
    synth b (i+1)-synth b i=synth (fun k=>b k*(χ k-1)) i := by
  unfold synth
  rw [← sum_sub_distrib]
  apply sum_congr rfl
  intro k hk
  rw [mul_add,char_add,mul_one]
  ring

theorem delta_normSq (k : ZMod N) : normSq (χ k-1)=2*(1-(χ k).re) := by
  rw [normSq_sub,char_normSq]
  simp
  ring

theorem energy_synth (b : ZMod N→ℂ) :
    energy (synth b)=2*(N:ℝ)*∑ k,normSq (b k)*(1-(χ k).re) := by
  unfold energy
  simp_rw [delta_synth]
  rw [parseval]
  simp_rw [normSq_mul,delta_normSq]
  have h : (∑ k : ZMod N, normSq (b k)*(2*(1-(χ k).re)))=
      2*∑ k : ZMod N,normSq (b k)*(1-(χ k).re) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro k hk
    ring
  rw [h]
  ring

def angle (k : ZMod N) : ℝ := Real.pi * k.val / N

theorem char_exp (k : ZMod N) :
    χ k = Complex.exp (2*(angle k:ℂ)*Complex.I) := by
  unfold χ angle
  rw [ZMod.stdAddChar_apply,ZMod.toCircle_apply]
  push_cast
  ring_nf

theorem char_re (k : ZMod N) : (χ k).re=Real.cos (2*angle k) := by
  rw [char_exp,Complex.exp_re]
  norm_num [Complex.mul_re,Complex.mul_im]

theorem char_im (k : ZMod N) : (χ k).im=Real.sin (2*angle k) := by
  rw [char_exp,Complex.exp_im]
  norm_num [Complex.mul_re,Complex.mul_im]

theorem sine_cos_bound (a t : ℝ) (ha : 0<a) (hat : a≤t)
    (ht : t≤Real.pi-a) :
    Real.sin a*|Real.cos t|≤Real.cos a*Real.sin t := by
  have ha' : a<Real.pi := by linarith [Real.pi_pos]
  have hsa : 0<Real.sin a := Real.sin_pos_of_pos_of_lt_pi ha ha'
  have h1 : 0≤Real.sin (t-a) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  rw [Real.sin_sub] at h1
  have h2 : 0≤Real.sin ((Real.pi-t)-a) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  rw [Real.sin_sub,Real.sin_pi_sub,Real.cos_pi_sub] at h2
  rcases le_total 0 (Real.cos t) with h|h
  · rw [abs_of_nonneg h]; linarith
  · rw [abs_of_nonpos h]; linarith

theorem coefficient_bound (hN : 3≤N) (k : ZMod N) :
    |(χ k).im|≤(Real.cos (Real.pi/N)/Real.sin (Real.pi/N))*(1-(χ k).re) := by
  by_cases hk : k=0
  · simp [hk,char_zero]
  have hNp : (0:ℝ)<N := by positivity
  have hN3 : (3:ℝ)≤N := by exact_mod_cast hN
  let a : ℝ := Real.pi/N
  let t : ℝ := angle k
  have ha : 0<a := by unfold a; positivity
  have h1 : 1≤k.val := by
    have hval : k.val≠0 := fun hh => hk ((ZMod.val_eq_zero k).mp hh)
    omega
  have h2 : k.val+1≤N := ZMod.val_lt k
  have he : t=a*(k.val:ℝ) := by unfold t a angle; ring
  have h1' : (1:ℝ)≤k.val := by exact_mod_cast h1
  have h2' : (k.val:ℝ)+1≤N := by exact_mod_cast h2
  have haN : a*(N:ℝ)=Real.pi := by unfold a; field_simp
  have hat : a≤t := by rw [he]; nlinarith [mul_nonneg ha.le (sub_nonneg.mpr h1')]
  have ht : t≤Real.pi-a := by
    have hm := mul_le_mul_of_nonneg_left h2' ha.le
    rw [haN] at hm
    rw [he]
    linarith
  have hsa : 0<Real.sin a := Real.sin_pos_of_pos_of_lt_pi ha (by linarith [Real.pi_pos])
  have hst : 0≤Real.sin t := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hb := sine_cos_bound a t ha hat ht
  rw [char_re,char_im]
  change |Real.sin (2*t)|≤(Real.cos a/Real.sin a)*(1-Real.cos (2*t))
  rw [Real.sin_two_mul,Real.cos_two_mul_eq_one_sub,abs_mul,abs_mul,abs_of_nonneg hst]
  norm_num
  rw [div_mul_eq_mul_div]
  apply (le_div_iff₀ hsa).2
  have hh := mul_nonneg hst (sub_nonneg.mpr hb)
  nlinarith


def cotFactor (n : ℕ) : ℝ := Real.cos (Real.pi/n)/Real.sin (Real.pi/n)

theorem polygon_bound (hN : 3≤N) (z : ZMod N→ℂ) :
    |area z|≤cotFactor N/4*energy z := by
  rw [← synth_coeff z,area_synth,energy_synth,abs_mul,abs_of_nonneg (by positivity : 0≤(N:ℝ)/2)]
  have hsum : |∑ k : ZMod N,normSq (coeff z k)*(χ k).im|≤
      ∑ k : ZMod N,normSq (coeff z k)* (cotFactor N*(1-(χ k).re)) := by
    calc
      _ ≤ ∑ k : ZMod N, |normSq (coeff z k)*(χ k).im| := abs_sum_le_sum_abs _ _
      _ ≤ _ := by
        apply sum_le_sum
        intro k hk
        rw [abs_mul,abs_of_nonneg (normSq_nonneg _)]
        exact mul_le_mul_of_nonneg_left (coefficient_bound hN k) (normSq_nonneg _)
  have h := mul_le_mul_of_nonneg_left hsum (by positivity : 0≤(N:ℝ)/2)
  have he : (∑ k : ZMod N,normSq (coeff z k)*(cotFactor N*(1-(χ k).re))) =
      cotFactor N * ∑ k : ZMod N,normSq (coeff z k)*(1-(χ k).re) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro k hk
    ring
  rw [he] at h
  linarith [h]

theorem energy_nonnegative (z : ZMod N→ℂ) : 0≤energy z :=
  sum_nonneg fun _ _ => normSq_nonneg _

theorem cot_nonnegative (n : ℕ) (hn : 3≤n) : 0≤cotFactor n := by
  have hn' : (3:ℝ)≤n := by exact_mod_cast hn
  have hnp : 0<(n:ℝ) := by linarith
  have ht : 0<Real.pi/n := div_pos Real.pi_pos hnp
  have ht' : Real.pi/n<Real.pi/2 := by
    apply (div_lt_iff₀ hnp).2
    have h := mul_pos Real.pi_pos (show 0<(n:ℝ)-2 by linarith)
    nlinarith
  exact div_nonneg (Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos],ht'⟩).le
    (Real.sin_pos_of_pos_of_lt_pi ht (by linarith [Real.pi_pos])).le

theorem cot_mono (n d : ℕ) (hn : 3≤n) (hnd : n≤d) :
    cotFactor n≤cotFactor d := by
  have hn' : (3:ℝ)≤n := by exact_mod_cast hn
  have hd' : (n:ℝ)≤d := by exact_mod_cast hnd
  have hnpos : (0:ℝ)<n := by linarith
  have hdpos : (0:ℝ)<d := by linarith
  let a := Real.pi/(d:ℝ)
  let t := Real.pi/(n:ℝ)
  have ha : 0<a := by unfold a; positivity
  have ht : 0<t := by unfold t; positivity
  have hat : a≤t := div_le_div_of_nonneg_left Real.pi_pos.le hnpos hd'
  have htt : t<Real.pi/2 := by
    unfold t
    apply (div_lt_iff₀ hnpos).2
    nlinarith [mul_pos Real.pi_pos (show 0<(n:ℝ)-2 by linarith)]
  have hta : t≤Real.pi-a := by linarith
  have hb := sine_cos_bound a t ha hat hta
  have hcos : 0≤Real.cos t := (Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos],htt⟩).le
  rw [abs_of_nonneg hcos] at hb
  unfold cotFactor
  change Real.cos t/Real.sin t≤Real.cos a/Real.sin a
  apply (div_le_div_iff₀ (Real.sin_pos_of_pos_of_lt_pi ht (by linarith [Real.pi_pos]))
    (Real.sin_pos_of_pos_of_lt_pi ha (by linarith [Real.pi_pos]))).2
  linarith

theorem polygon_bound_degree (hN : 3≤N) (d : ℕ) (hd : N≤d) (z : ZMod N→ℂ) :
    |area z|≤cotFactor d/4*energy z :=
  (polygon_bound hN z).trans (mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right (cot_mono N d hN hd) (by norm_num)) (energy_nonnegative z))


def firstMode (k : ZMod N) : ℂ := if k=1 then 1 else 0

theorem synth_firstMode : synth (firstMode (N:=N))=χ := by
  funext i
  unfold synth firstMode
  simp [ite_mul]

theorem first_area : area (χ : ZMod N→ℂ)=(N:ℝ)/2*(χ (1:ZMod N)).im := by
  conv_lhs => rw [← synth_firstMode,area_synth]
  simp [firstMode,apply_ite]

theorem first_energy : energy (χ : ZMod N→ℂ)=2*(N:ℝ)*(1-(χ (1:ZMod N)).re) := by
  conv_lhs => rw [← synth_firstMode,energy_synth]
  simp [firstMode,apply_ite]

theorem sharp_regular (hN : 3≤N) :
    |area (χ : ZMod N→ℂ)|=cotFactor N/4*energy (χ : ZMod N→ℂ) := by
  rw [first_area,first_energy,char_re,char_im]
  have hn : N≠1 := by omega
  have hn' : (3:ℝ)≤N := by exact_mod_cast hN
  have hp : 0<(N:ℝ) := by linarith
  have ha : 0<Real.pi/N := by positivity
  have ha2 : Real.pi/N<Real.pi/2 := by
    apply (div_lt_iff₀ hp).2
    nlinarith [mul_pos Real.pi_pos (show 0<(N:ℝ)-2 by linarith)]
  have hsin : 0<Real.sin (Real.pi/N) := Real.sin_pos_of_pos_of_lt_pi ha (by linarith [Real.pi_pos])
  have hsin2 : 0≤Real.sin (2*(Real.pi/N)) :=
    (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)).le
  unfold angle cotFactor
  rw [ZMod.val_one'' hn]
  push_cast
  rw [mul_one,abs_of_nonneg (mul_nonneg (by positivity) hsin2),
    Real.sin_two_mul,Real.cos_two_mul_eq_one_sub]
  field_simp
  ring

theorem area_monogon (z : ZMod 1→ℂ) : area z=0 := by
  unfold area
  have h : (1:ZMod 1)=0 := by decide
  simp [h,← normSq_eq_conj_mul_self]

theorem area_digon (z : ZMod 2→ℂ) : area z=0 := by
  unfold area
  rw [show (univ : Finset (ZMod 2))={0,1} by decide]
  rw [sum_pair (by decide : (0:ZMod 2)≠1)]
  rw [zero_add,show (1:ZMod 2)+1=0 by decide]
  simp [Complex.mul_im]
  ring


theorem all_polygon_bound (d : ℕ) (hd : 3≤d) (hNd : N≤d) (z : ZMod N→ℂ) :
    |area z|≤cotFactor d/4*energy z := by
  by_cases h : 3≤N
  · exact polygon_bound_degree h d hNd z
  · have hn : N≠0 := NeZero.ne N
    have hN : N=1 ∨ N=2 := by omega
    rcases hN with rfl|rfl
    · rw [area_monogon,abs_zero]
      exact mul_nonneg (div_nonneg (cot_nonnegative d hd) (by norm_num)) (energy_nonnegative z)
    · rw [area_digon,abs_zero]
      exact mul_nonneg (div_nonneg (cot_nonnegative d hd) (by norm_num)) (energy_nonnegative z)

variable {F E : Type*} [Fintype F] [Fintype E] [DecidableEq F] [DecidableEq E]

omit [DecidableEq F] in
theorem face_energy_count (n : F→ℕ) [∀ f, NeZero (n f)] (z : ∀ f, ZMod (n f)→ℂ)
    (edge : (Σ f : F, ZMod (n f))→E) (j : E→ℂ)
    (hsides : ∀ e : E, (univ.filter fun p => edge p=e).card=2)
    (hedge : ∀ f i, normSq (z f (i+1)-z f i)=normSq (j (edge ⟨f,i⟩))) :
    (∑ f, energy (z f))=2*∑ e,normSq (j e) := by
  unfold energy
  simp_rw [hedge]
  rw [← Fintype.sum_sigma']
  rw [← Finset.sum_fiberwise' univ edge (fun e => normSq (j e)),mul_sum]
  apply sum_congr rfl
  intro e he
  rw [sum_const,hsides,nsmul_eq_mul]
  norm_num

omit [DecidableEq F] in
theorem total_area_bound (d : ℕ) (hd : 3≤d) (n : F→ℕ) [∀ f, NeZero (n f)]
    (hn : ∀ f, n f≤d) (z : ∀ f, ZMod (n f)→ℂ)
    (edge : (Σ f : F, ZMod (n f))→E) (j : E→ℂ)
    (c : E→ℝ) (cmax : ℝ) (hc : ∀ e, 0<c e) (hcm : ∀ e, c e≤cmax)
    (_hcmax : 0≤cmax)
    (hsides : ∀ e : E, (univ.filter fun p => edge p=e).card=2)
    (hedge : ∀ f i, normSq (z f (i+1)-z f i)=normSq (j (edge ⟨f,i⟩)))
    (henergy : (∑ e, normSq (j e)/c e)=2) :
    |∑ f, area (z f)|≤cmax*cotFactor d := by
  have hj : ∑ e,normSq (j e) ≤ cmax*∑ e,normSq (j e)/c e := by
    rw [mul_sum]
    apply sum_le_sum
    intro e he
    have h := mul_le_mul_of_nonneg_right (hcm e) (div_nonneg (normSq_nonneg (j e)) (hc e).le)
    calc
      normSq (j e)=c e*(normSq (j e)/c e) := by field_simp [(hc e).ne']
      _ ≤ _ := h
  calc
    _ ≤ ∑ f, |area (z f)| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ f, cotFactor d/4*energy (z f) := sum_le_sum fun f _ => all_polygon_bound d hd (hn f) _
    _ = cotFactor d/4*(2*∑ e,normSq (j e)) := by
      rw [← mul_sum,face_energy_count n z edge j hsides hedge]
    _ ≤ cotFactor d/4*(2*(cmax*∑ e,normSq (j e)/c e)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hj (by norm_num))
        (div_nonneg (cot_nonnegative d hd) (by norm_num))
    _ = _ := by rw [henergy]; ring


theorem cot_three : cotFactor 3=1/Real.sqrt 3 := by
  unfold cotFactor
  norm_num [Real.cos_pi_div_three,Real.sin_pi_div_three]
  field_simp [Real.sqrt_ne_zero'.mpr (by norm_num : (0:ℝ)<3)]

theorem cot_four : cotFactor 4=1 := by
  unfold cotFactor
  norm_num [Real.cos_pi_div_four,Real.sin_pi_div_four]

theorem cot_six : cotFactor 6=Real.sqrt 3 := by
  unfold cotFactor
  norm_num [Real.cos_pi_div_six,Real.sin_pi_div_six]
  ring

def honeyEnergy (x y u : ℝ) := u^2+(x+u)^2+(y+u)^2
def honeyMin (x y : ℝ) := x^2+y^2-(x+y)^2/3

theorem honey_complete_square (x y u : ℝ) :
    honeyEnergy x y u=honeyMin x y+3*(u+(x+y)/3)^2 := by
  unfold honeyEnergy honeyMin
  ring

theorem honey_minimum (x y : ℝ) :
    (∀ u,honeyMin x y≤honeyEnergy x y u) ∧
    honeyEnergy x y (-(x+y)/3)=honeyMin x y := by
  constructor
  · intro u
    rw [honey_complete_square]
    nlinarith [sq_nonneg (u+(x+y)/3)]
  · rw [honey_complete_square]
    ring

def degreeFiveEnergy (x y u : ℝ) := u^2+(x-u)^2+2*y^2+(y+u)^2
def degreeFiveMin (x y : ℝ) := 2/3*x^2+2/3*x*y+8/3*y^2

theorem degreeFive_complete_square (x y u : ℝ) :
    degreeFiveEnergy x y u=degreeFiveMin x y+3*(u-(x-y)/3)^2 := by
  unfold degreeFiveEnergy degreeFiveMin
  ring

theorem degreeFive_minimum (x y : ℝ) :
    (∀ u,degreeFiveMin x y≤degreeFiveEnergy x y u) ∧
    degreeFiveEnergy x y ((x-y)/3)=degreeFiveMin x y := by
  constructor
  · intro u
    rw [degreeFive_complete_square]
    nlinarith [sq_nonneg (u-(x-y)/3)]
  · rw [degreeFive_complete_square]
    ring

theorem named_determinants :
    Real.sqrt ((2/3:ℝ)*(2/3)-(1/3)^2)=cotFactor 3 ∧
    Real.sqrt (1:ℝ)=cotFactor 4 ∧
    Real.sqrt ((2:ℝ)*2-1^2)=cotFactor 6 ∧
    (2/3:ℝ)*(8/3)-(1/3)^2=5/3 := by
  rw [cot_three,cot_four,cot_six]
  norm_num


def quarterTurn : Matrix (Fin 2) (Fin 2) ℝ := !![0,-1;1,0]

theorem quarterTurn_det : quarterTurn.det=1 := by
  rw [quarterTurn,Matrix.det_fin_two]
  norm_num

theorem normalized_period_det (K T : Matrix (Fin 2) (Fin 2) ℝ)
    (h : T.transpose*K*T=1) :
    |((quarterTurn*K*T).transpose).det|=Real.sqrt K.det := by
  have hh := congrArg Matrix.det h
  simp only [Matrix.det_mul,Matrix.det_transpose,Matrix.det_one] at hh
  have hpos : 0<K.det := by
    by_contra hn
    have hnon : K.det≤0 := le_of_not_gt hn
    have hprod := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg T.det) hnon
    nlinarith
  have hs : |((quarterTurn*K*T).transpose).det|^2=K.det := by
    rw [sq_abs,Matrix.det_transpose,Matrix.det_mul,Matrix.det_mul,quarterTurn_det,one_mul]
    have hh' := congrArg (fun z : ℝ => K.det*z) hh
    dsimp at hh'
    nlinarith [hh']
  apply (sq_eq_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mp
  rw [hs,Real.sq_sqrt hpos.le]


omit [DecidableEq F] in
theorem determinant_bound_from_dual_data (d : ℕ) (hd : 3≤d) (n : F→ℕ)
    [∀ f, NeZero (n f)] (hn : ∀ f,n f≤d) (z : ∀ f,ZMod (n f)→ℂ)
    (edge : (Σ f : F,ZMod (n f))→E) (j : E→ℂ) (c : E→ℝ) (cmax : ℝ)
    (hc : ∀ e,0<c e) (hcm : ∀ e,c e≤cmax) (hcmax : 0≤cmax)
    (hsides : ∀ e : E,(univ.filter fun p => edge p=e).card=2)
    (hedge : ∀ f i,normSq (z f (i+1)-z f i)=normSq (j (edge ⟨f,i⟩)))
    (henergy : (∑ e,normSq (j e)/c e)=2)
    (K T : Matrix (Fin 2) (Fin 2) ℝ) (hnormal : T.transpose*K*T=1)
    (harea : (∑ f,area (z f))=((quarterTurn*K*T).transpose).det) :
    Real.sqrt K.det≤cmax*cotFactor d := by
  rw [← normalized_period_det K T hnormal,← harea]
  exact total_area_bound d hd n hn z edge j c cmax hc hcm hcmax hsides hedge henergy

end
end PolygonDFT

#print axioms PolygonDFT.char_zero
#print axioms PolygonDFT.char_add
#print axioms PolygonDFT.char_norm
#print axioms PolygonDFT.char_normSq
#print axioms PolygonDFT.char_conj
#print axioms PolygonDFT.char_sum
#print axioms PolygonDFT.synth_coeff
#print axioms PolygonDFT.cross_point
#print axioms PolygonDFT.correlation
#print axioms PolygonDFT.parseval
#print axioms PolygonDFT.area_synth
#print axioms PolygonDFT.delta_synth
#print axioms PolygonDFT.delta_normSq
#print axioms PolygonDFT.energy_synth
#print axioms PolygonDFT.char_exp
#print axioms PolygonDFT.char_re
#print axioms PolygonDFT.char_im
#print axioms PolygonDFT.sine_cos_bound
#print axioms PolygonDFT.coefficient_bound
#print axioms PolygonDFT.polygon_bound
#print axioms PolygonDFT.energy_nonnegative
#print axioms PolygonDFT.cot_nonnegative
#print axioms PolygonDFT.cot_mono
#print axioms PolygonDFT.polygon_bound_degree
#print axioms PolygonDFT.synth_firstMode
#print axioms PolygonDFT.first_area
#print axioms PolygonDFT.first_energy
#print axioms PolygonDFT.sharp_regular
#print axioms PolygonDFT.area_monogon
#print axioms PolygonDFT.area_digon
#print axioms PolygonDFT.all_polygon_bound
#print axioms PolygonDFT.face_energy_count
#print axioms PolygonDFT.total_area_bound
#print axioms PolygonDFT.cot_three
#print axioms PolygonDFT.cot_four
#print axioms PolygonDFT.cot_six
#print axioms PolygonDFT.honey_complete_square
#print axioms PolygonDFT.honey_minimum
#print axioms PolygonDFT.degreeFive_complete_square
#print axioms PolygonDFT.degreeFive_minimum
#print axioms PolygonDFT.named_determinants
#print axioms PolygonDFT.quarterTurn_det
#print axioms PolygonDFT.normalized_period_det
#print axioms PolygonDFT.determinant_bound_from_dual_data
