import Mathlib.Tactic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Convex.SpecificFunctions.Deriv
open Finset
namespace SpiralFilter
noncomputable def z (r theta : ℝ) : ℂ := (r:ℂ)*Complex.exp ((theta:ℂ)*Complex.I)
def wedge (u v : ℂ) : ℝ := u.re*v.im-u.im*v.re
theorem z_pow_re (r theta : ℝ) (n : ℕ) :
    (z r theta ^ n).re=r^n*Real.cos (n*theta) := by
  rw [z,mul_pow,← Complex.exp_nat_mul]
  have hre : ((r:ℂ)^n).re=r^n := by rw [← Complex.ofReal_pow]; rfl
  have him : ((r:ℂ)^n).im=0 := by rw [← Complex.ofReal_pow]; rfl
  simp [Complex.mul_re,Complex.exp_re,Complex.mul_im,hre,him]
theorem z_pow_im (r theta : ℝ) (n : ℕ) :
    (z r theta ^ n).im=r^n*Real.sin (n*theta) := by
  rw [z,mul_pow,← Complex.exp_nat_mul]
  have hre : ((r:ℂ)^n).re=r^n := by rw [← Complex.ofReal_pow]; rfl
  have him : ((r:ℂ)^n).im=0 := by rw [← Complex.ofReal_pow]; rfl
  simp [Complex.mul_im,Complex.exp_im,Complex.mul_re,hre,him]
theorem wedge_powers (r theta : ℝ) (i j : ℕ) :
    wedge (z r theta^i) (z r theta^j)=r^i*r^j*Real.sin ((j:ℝ)*theta-i*theta) := by
  unfold wedge
  rw [z_pow_re,z_pow_im,z_pow_im,z_pow_re,Real.sin_sub]
  ring
theorem wedge_mul (u v w : ℂ) :
    wedge (u*w) (v*w)=Complex.normSq w*wedge u v := by
  simp [wedge,Complex.normSq_apply,Complex.mul_re,Complex.mul_im]
  ring
theorem wedge_add_left (u v w : ℂ) : wedge (u+v) w=wedge u w+wedge v w := by
  simp [wedge]; ring
theorem wedge_add_right (u v w : ℂ) : wedge u (v+w)=wedge u v+wedge u w := by
  simp [wedge]; ring
theorem wedge_self (u : ℂ) : wedge u u=0 := by simp [wedge]; ring
theorem wedge_sum_left {I : Type*} (S : Finset I) (f : I → ℂ) (w : ℂ) :
    wedge (∑ i∈S,f i) w=∑ i∈S,wedge (f i) w := by
  classical
  induction S using Finset.induction_on with
  | empty => simp [wedge]
  | insert a S ha ih => rw [sum_insert ha,sum_insert ha,wedge_add_left,ih]
theorem wedge_sum_right {I : Type*} (S : Finset I) (f : I → ℂ) (w : ℂ) :
    wedge w (∑ i∈S,f i)=∑ i∈S,wedge w (f i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp [wedge]
  | insert a S ha ih => rw [sum_insert ha,sum_insert ha,wedge_add_right,ih]
theorem wedge_chord_nonpos (r theta : ℝ) (k j : ℕ) (hr : 0<r) (ht : 0≤theta)
    (hj : j≤k) (hk : (k:ℝ)*theta<Real.pi) :
    wedge (z r theta^k-1) (z r theta^j-1)≤0 := by
  let w := z r theta
  change wedge (w^k-1) (w^j-1)≤0
  rw [← geom_sum_mul,← geom_sum_mul,wedge_mul]
  apply mul_nonpos_of_nonneg_of_nonpos (Complex.normSq_nonneg _)
  rw [← Nat.add_sub_of_le hj,sum_range_add,wedge_add_left,wedge_self,zero_add]
  rw [wedge_sum_left]
  apply sum_nonpos
  intro i hi
  rw [wedge_sum_right]
  apply sum_nonpos
  intro l hl
  change wedge (z r theta^(j+i)) (z r theta^l)≤0
  rw [wedge_powers]
  refine mul_nonpos_of_nonneg_of_nonpos (by positivity) ?_
  have hli : l<j+i := by have := mem_range.mp hl; omega
  have hik : j+i<k := by have := mem_range.mp hi; omega
  have hli' : (l:ℝ)≤j+i := by exact_mod_cast hli.le
  have hik' : (j+i:ℝ)≤k := by exact_mod_cast hik.le
  have hpos : 0≤(j+i:ℝ)*theta-l*theta := by nlinarith
  have hpi : (j+i:ℝ)*theta-l*theta<Real.pi := by
    nlinarith [mul_nonneg (show (0:ℝ)≤l by positivity) ht,
      mul_nonneg (sub_nonneg.mpr hik') ht]
  rw [show (l:ℝ)*theta-(↑(j+i):ℝ)*theta= -((j+i:ℝ)*theta-l*theta) by push_cast; ring,Real.sin_neg]
  exact neg_nonpos.mpr (Real.sin_nonneg_of_nonneg_of_le_pi hpos hpi.le)
theorem wedge_scale (u v : ℂ) (a : ℝ) : wedge u ((a:ℂ)*v)=a*wedge u v := by
  simp [wedge,Complex.mul_re,Complex.mul_im]
  ring
theorem wedge_sub_right (u v w : ℂ) : wedge u (v-w)=wedge u v-wedge u w := by
  simp [wedge]; ring
theorem weighted_chord {k : ℕ} (r theta : ℝ) (a : Fin (k+1) → ℝ)
    (ha : ∀ i,0≤a i) (hs : ∑ i,a i=1) (hr : 0<r) (ht : 0≤theta)
    (hk : (k:ℝ)*theta<Real.pi) :
    wedge (z r theta^k-1) ((∑ i,(a i:ℂ)*z r theta^i.val)-1)≤0 := by
  let u := z r theta^k-1
  have h : ∀ i : Fin (k+1), wedge u (z r theta^i.val)≤wedge u 1 := by
    intro i
    have hh := wedge_chord_nonpos r theta k i.val hr ht (by have := i.isLt; omega) hk
    change wedge u _≤0 at hh
    rw [wedge_sub_right] at hh
    linarith
  rw [wedge_sub_right,wedge_sum_right]
  simp_rw [wedge_scale]
  have hh : ∑ i,a i*wedge u (z r theta^i.val)≤∑ i,a i*wedge u 1 :=
    sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (h i) (ha i))
  rw [← sum_mul,hs,one_mul] at hh
  exact sub_nonpos.mpr hh
theorem chord_distance_lower (x y X Y : ℝ) (hy : 0≤y) (hside : (x-1)*Y-y*X≤ -y) :
    y^2≤((x-1)^2+y^2)*(X^2+Y^2) := by
  have h1 : y^2≤(y*X-(x-1)*Y)^2 := by
    apply (sq_le_sq₀ hy (by linarith)).2
    linarith
  nlinarith [sq_nonneg ((x-1)*X+y*Y)]
theorem chord_projection_optimum (x y : ℝ) (hD : 0<(x-1)^2+y^2)
    (hα : 0≤x^2+y^2-x) (hα1 : x≤1) :
    let a := (x^2+y^2-x)/((x-1)^2+y^2)
    0≤a ∧ a≤1 ∧
      ((a+(1-a)*x)^2+((1-a)*y)^2)=y^2/((x-1)^2+y^2) := by
  dsimp
  constructor
  · exact div_nonneg hα hD.le
  constructor
  · apply (div_le_one hD).2
    nlinarith
  · field_simp
    ring
theorem spiral_chord_lower {k : ℕ} (r theta : ℝ) (a : Fin (k+1) → ℝ)
    (ha : ∀ i,0≤a i) (hs : ∑ i,a i=1) (hr : 0<r) (ht : 0≤theta)
    (hk : (k:ℝ)*theta<Real.pi) :
    (r^k*Real.sin (k*theta))^2 ≤
      ((r^k*Real.cos (k*theta)-1)^2+(r^k*Real.sin (k*theta))^2)*
        Complex.normSq (∑ i,(a i:ℂ)*z r theta^i.val) := by
  let P : ℂ := ∑ i,(a i:ℂ)*z r theta^i.val
  have h := weighted_chord r theta a ha hs hr ht hk
  change wedge (z r theta^k-1) (P-1)≤0 at h
  unfold wedge at h
  simp only [Complex.sub_re,Complex.sub_im,Complex.one_re,Complex.one_im,sub_zero,z_pow_re,z_pow_im] at h
  have hy : 0≤r^k*Real.sin (k*theta) := by
    exact mul_nonneg (by positivity) (Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) hk.le)
  have hh := chord_distance_lower _ _ P.re P.im hy (by linarith : (r^k*Real.cos (k*theta)-1)*P.im-r^k*Real.sin (k*theta)*P.re≤ -(r^k*Real.sin (k*theta)))
  simpa [Complex.normSq_apply,pow_two,P] using hh
theorem cos_power_support (r theta : ℝ) (k l : ℕ) (hk0 : 0<k) (hl : l≤k)
    (hr : 0<r) (ht : 0≤theta) (hk : (k:ℝ)*theta<Real.pi)
    (hcos : r^k≤Real.cos (k*theta)) :
    r^l≤Real.cos (l*theta) := by
  have hk' : 0<(k:ℝ) := by exact_mod_cast hk0
  have hl' : (l:ℝ)≤k := by exact_mod_cast hl
  have hpi : (k:ℝ)*theta<Real.pi/2 := by
    by_contra! h
    have hn := Real.cos_nonpos_of_pi_div_two_le_of_le h (by linarith)
    have hp : 0<r^k := by positivity
    linarith
  let a : ℝ := (l:ℝ)/k
  have ha : 0≤a := by positivity
  have ha' : a≤1 := (div_le_one hk').2 hl'
  have hb : 0≤1-a := by linarith
  have h0 : (0:ℝ)∈Set.Icc (-(Real.pi/2)) (Real.pi/2) := by constructor <;> linarith [Real.pi_pos]
  have h1 : (k:ℝ)*theta∈Set.Icc (-(Real.pi/2)) (Real.pi/2) := by
    constructor
    · have hh : 0≤(k:ℝ)*theta := by positivity
      linarith [Real.pi_pos]
    · exact hpi.le
  have hc := strictConcaveOn_cos_Icc.concaveOn.2 h0 h1 hb ha (by ring : 1-a+a=1)
  have he : (1-a)*0+a*((k:ℝ)*theta)=(l:ℝ)*theta := by
    unfold a
    field_simp
    ring
  simp only [smul_eq_mul,Real.cos_zero, mul_one] at hc
  rw [he] at hc
  have hcp : 0<Real.cos (k*theta) := lt_of_lt_of_le (pow_pos hr _) hcos
  have hcl : 0<Real.cos (l*theta) := by
    have hmix : 0<(1-a)+a*Real.cos (k*theta) := by
      by_cases h : a=0
      · simp [h]
      · exact add_pos_of_nonneg_of_pos hb (mul_pos (lt_of_le_of_ne ha (Ne.symm h)) hcp)
    linarith
  have hlc := strictConcaveOn_log_Ioi.concaveOn.2 (show (1:ℝ)∈Set.Ioi 0 by norm_num)
      (show Real.cos (k*theta)∈Set.Ioi 0 from hcp) hb ha (by ring : 1-a+a=1)
  simp only [smul_eq_mul,Real.log_one,mul_zero,zero_add,mul_one] at hlc
  have hmixpos : 0<(1-a)+a*Real.cos (k*theta) := by
    by_cases h : a=0
    · simp [h]
    · exact add_pos_of_nonneg_of_pos hb (mul_pos (lt_of_le_of_ne ha (Ne.symm h)) hcp)
  have hlog := Real.strictMonoOn_log.monotoneOn hmixpos hcl hc
  have hlog2 := Real.strictMonoOn_log.monotoneOn (pow_pos hr k) hcp hcos
  rw [Real.log_pow] at hlog2
  have hmul := mul_le_mul_of_nonneg_left hlog2 ha
  have hform : a*((k:ℝ)*Real.log r)=(l:ℝ)*Real.log r := by unfold a; field_simp
  rw [hform] at hmul
  have hh : Real.log (r^l)≤Real.log (Real.cos (l*theta)) := by
    rw [Real.log_pow]; linarith
  exact (Real.strictMonoOn_log.le_iff_le (pow_pos hr l) hcl).mp hh
def dot (u v : ℂ) : ℝ := u.re*v.re+u.im*v.im
theorem dot_powers (r theta : ℝ) (k j : ℕ) :
    dot (z r theta^k) (z r theta^j)=r^k*r^j*Real.cos ((k:ℝ)*theta-j*theta) := by
  unfold dot
  rw [z_pow_re,z_pow_re,z_pow_im,z_pow_im,Real.cos_sub]
  ring
theorem dot_sum_right {I : Type*} (S : Finset I) (f : I → ℂ) (w : ℂ) :
    dot w (∑ i∈S,f i)=∑ i∈S,dot w (f i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp [dot]
  | insert a S ha ih =>
    rw [sum_insert ha,sum_insert ha,← ih]
    simp [dot]
    ring
theorem dot_scale (u v : ℂ) (a : ℝ) : dot u ((a:ℂ)*v)=a*dot u v := by
  simp [dot,Complex.mul_re,Complex.mul_im]
  ring
theorem normSq_pow (r theta : ℝ) (k : ℕ) :
    Complex.normSq (z r theta^k)=(r^k)^2 := by
  rw [Complex.normSq_apply,z_pow_re,z_pow_im]
  nlinarith [congrArg (fun x : ℝ => x*(r^k)^2) (Real.sin_sq_add_cos_sq ((k:ℝ)*theta))]
theorem no_gain_optimum {k : ℕ} (r theta : ℝ) (a : Fin (k+1) → ℝ)
    (hk0 : 0<k) (ha : ∀ i,0≤a i) (hs : ∑ i,a i=1)
    (hr : 0<r) (ht : 0≤theta) (hk : (k:ℝ)*theta<Real.pi)
    (hcos : r^k≤Real.cos (k*theta)) :
    (r^k)^2≤Complex.normSq (∑ i,(a i:ℂ)*z r theta^i.val) := by
  let P : ℂ := ∑ i,(a i:ℂ)*z r theta^i.val
  let u := z r theta^k
  have h : ∀ i : Fin (k+1), (r^k)^2≤dot u (z r theta^i.val) := by
    intro i
    have hi : i.val≤k := by have := i.isLt; omega
    have hsup := cos_power_support r theta k (k-i.val) hk0 (Nat.sub_le _ _) hr ht hk hcos
    unfold u
    rw [dot_powers]
    have he : (k:ℝ)*theta-(i.val:ℝ)*theta=((k-i.val:ℕ):ℝ)*theta := by push_cast [hi]; ring
    rw [he]
    have hprod := mul_le_mul_of_nonneg_left hsup (show 0≤r^k*r^i.val by positivity)
    have he' : r^k*r^i.val*r^(k-i.val)=(r^k)^2 := by
      rw [mul_assoc,← pow_add,Nat.add_sub_of_le hi]
      ring
    rwa [he'] at hprod
  have hd : (r^k)^2≤dot u P := by
    unfold P
    rw [dot_sum_right]
    simp_rw [dot_scale]
    have hh := sum_le_sum (fun i (_ : i∈univ) => mul_le_mul_of_nonneg_left (h i) (ha i))
    rw [← sum_mul,hs,one_mul] at hh
    exact hh
  change (r^k)^2≤Complex.normSq P
  have hu : Complex.normSq u=(r^k)^2 := normSq_pow r theta k
  unfold dot at hd
  simp only [Complex.normSq_apply] at hu ⊢
  nlinarith [sq_nonneg (P.re-u.re),sq_nonneg (P.im-u.im)]
theorem interior_optimum {k : ℕ} (r theta : ℝ) (a : Fin (k+1) → ℝ)
    (hk0 : 0<k) (ha : ∀ i,0≤a i) (hs : ∑ i,a i=1)
    (hr : 0<r) (hr1 : r<1) (ht : 0≤theta) (hk : (k:ℝ)*theta<Real.pi)
    (hcos : Real.cos (k*theta)<r^k) :
    let R := r^k
    let x := R*Real.cos (k*theta)
    let y := R*Real.sin (k*theta)
    let b : ℝ := (x^2+y^2-x)/((x-1)^2+y^2)
    0≤b ∧ b≤1 ∧ Complex.normSq ((↑b:ℂ)+((1-b:ℝ):ℂ)*z r theta^k)=y^2/((x-1)^2+y^2) ∧
      y^2/((x-1)^2+y^2)≤Complex.normSq (∑ i,(a i:ℂ)*z r theta^i.val) := by
  dsimp
  let R := r^k
  let x := R*Real.cos (k*theta)
  let y := R*Real.sin (k*theta)
  let b : ℝ := (x^2+y^2-x)/((x-1)^2+y^2)
  change 0≤b ∧ b≤1 ∧ Complex.normSq ((↑b:ℂ)+((1-b:ℝ):ℂ)*z r theta^k)=y^2/((x-1)^2+y^2) ∧ _
  have hR : 0<R := pow_pos hr _
  have hR1 : R<1 := pow_lt_one₀ hr.le hr1 hk0.ne'
  have hx : x<1 := by
    unfold x
    nlinarith [mul_le_mul_of_nonneg_left (Real.cos_le_one ((k:ℝ)*theta)) hR.le]
  have hD : 0<(x-1)^2+y^2 := by
    have h1 : 0<(x-1)^2 := sq_pos_of_ne_zero (by linarith)
    positivity
  have hxy : x^2+y^2=R^2 := by
    unfold x y
    nlinarith [congrArg (fun t : ℝ => t*R^2) (Real.sin_sq_add_cos_sq ((k:ℝ)*theta))]
  have hα : 0≤x^2+y^2-x := by
    rw [hxy]
    unfold x
    nlinarith [mul_pos hR (sub_pos.mpr (show Real.cos (k*theta)<R from hcos))]
  have hh := chord_projection_optimum x y hD hα hx.le
  change 0≤b ∧ b≤1 ∧ _ at hh
  refine ⟨hh.1,hh.2.1,?_,?_⟩
  · have hh' : (b+(1-b)*x)^2+((1-b)*y)^2=y^2/((x-1)^2+y^2) := hh.2.2
    simp only [Complex.normSq_apply,Complex.add_re,Complex.add_im,Complex.ofReal_re,
      Complex.ofReal_im,Complex.mul_re,Complex.mul_im,z_pow_re,z_pow_im]
    change (b+((1-b)*x-0*y))*(b+((1-b)*x-0*y))+(0+((1-b)*y+0*x))*(0+((1-b)*y+0*x))=_
    simpa only [pow_two,zero_mul,sub_zero,add_zero,zero_add] using hh'
  · change y^2/((x-1)^2+y^2)≤Complex.normSq (∑ i,(a i:ℂ)*z r theta^i.val)
    apply (div_le_iff₀ hD).2
    have h := spiral_chord_lower r theta a ha hs hr ht hk
    change y^2≤((x-1)^2+y^2)*_ at h
    exact h.trans_eq (mul_comm _ _)
end SpiralFilter
#print axioms SpiralFilter.z_pow_re
#print axioms SpiralFilter.z_pow_im
#print axioms SpiralFilter.wedge_powers
#print axioms SpiralFilter.wedge_mul
#print axioms SpiralFilter.wedge_add_left
#print axioms SpiralFilter.wedge_add_right
#print axioms SpiralFilter.wedge_self
#print axioms SpiralFilter.wedge_sum_left
#print axioms SpiralFilter.wedge_sum_right
#print axioms SpiralFilter.wedge_chord_nonpos
#print axioms SpiralFilter.wedge_scale
#print axioms SpiralFilter.wedge_sub_right
#print axioms SpiralFilter.weighted_chord
#print axioms SpiralFilter.chord_distance_lower
#print axioms SpiralFilter.chord_projection_optimum
#print axioms SpiralFilter.spiral_chord_lower
#print axioms SpiralFilter.cos_power_support
#print axioms SpiralFilter.dot_powers
#print axioms SpiralFilter.dot_sum_right
#print axioms SpiralFilter.dot_scale
#print axioms SpiralFilter.normSq_pow
#print axioms SpiralFilter.no_gain_optimum
#print axioms SpiralFilter.interior_optimum
