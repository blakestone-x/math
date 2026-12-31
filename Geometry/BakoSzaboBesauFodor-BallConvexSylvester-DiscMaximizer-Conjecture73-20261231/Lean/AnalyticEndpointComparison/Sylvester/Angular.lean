import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FunProp
open Set Real
namespace Sylvester
noncomputable section
def V (x : ℝ) : ℝ := 2*(x - sin x*cos x)
def H (x : ℝ) : ℝ := 72*sin x*cos x*x-84*sin x^2+20*sin x^4+12*x^2
def Psi (A x : ℝ) : ℝ := 6*A*V x+H x
def B (x : ℝ) : ℝ := (8/3:ℝ)*sin x*cos x-2*cos x^2/sin x^2*V x

theorem V_deriv (x : ℝ) : HasDerivAt V (4*sin x^2) x := by
  unfold V
  convert ((hasDerivAt_id x).sub ((hasDerivAt_sin x).mul (hasDerivAt_cos x))).const_mul 2 using 1
  nlinarith [sin_sq_add_cos_sq x]

theorem V_cont : Continuous V := by unfold V; fun_prop

theorem V_zero : V 0=0 := by simp [V]

theorem V_pos {x : ℝ} (hx : 0<x) (h : x≤π/2) : 0<V x := by
  rw [←V_zero]
  apply (strictMonoOn_of_deriv_pos (convex_Icc (0:ℝ) (π/2)) V_cont.continuousOn ?_) (by constructor; linarith; positivity) ⟨hx.le,h⟩ hx
  intro z hz
  rw [interior_Icc] at hz
  rw [(V_deriv z).deriv]
  exact mul_pos (by norm_num) (sq_pos_of_pos (sin_pos_of_pos_of_lt_pi hz.1 (by linarith [hz.2,pi_pos])))

def W (x : ℝ) : ℝ := (4/3:ℝ)*sin x^3-cos x*V x

theorem W_deriv (x : ℝ) : HasDerivAt W (sin x*V x) x := by
  unfold W
  convert ((((hasDerivAt_sin x).pow 3).const_mul (4/3:ℝ)).sub ((hasDerivAt_cos x).mul (V_deriv x))) using 1
  ring

theorem W_pos {x : ℝ} (hx : 0<x) (h : x≤π/2) : 0<W x := by
  have hzero : W 0=0 := by simp [W,V]
  rw [←hzero]
  apply (strictMonoOn_of_deriv_pos (convex_Icc (0:ℝ) (π/2)) ?_ ?_) (by constructor; linarith; positivity) ⟨hx.le,h⟩ hx
  · unfold W V; fun_prop
  · intro z hz
    rw [interior_Icc] at hz
    rw [(W_deriv z).deriv]
    exact mul_pos (sin_pos_of_pos_of_lt_pi hz.1 (by linarith [hz.2,pi_pos])) (V_pos hz.1 hz.2.le)

theorem V_upper {x : ℝ} (hx : 0<x) (h : x<π/2) : V x < 4*sin x^3/(3*cos x) := by
  have hw := W_pos hx h.le
  have hc : 0<cos x := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos],h⟩
  unfold W at hw
  apply (lt_div_iff₀ (mul_pos (by norm_num) hc)).2
  nlinarith

def F (x : ℝ) : ℝ := (1-(4/5:ℝ)*sin x^2)*V x-(4/3:ℝ)*sin x^3*cos x

theorem F_deriv (x : ℝ) : HasDerivAt F ((8/5:ℝ)*sin x*W x) x := by
  unfold F W
  convert ((((hasDerivAt_const x (1:ℝ)).sub (((hasDerivAt_sin x).pow 2).const_mul (4/5:ℝ))).mul (V_deriv x)).sub ((((hasDerivAt_sin x).pow 3).mul (hasDerivAt_cos x)).const_mul (4/3:ℝ))) using 1
  · funext y
    simp only [Pi.sub_apply, Pi.mul_apply, Pi.pow_apply]
    ring
  · simp only [Pi.sub_apply, Pi.pow_apply, Nat.cast_ofNat]
    norm_num
    linear_combination (4*sin x^2)*sin_sq_add_cos_sq x

theorem F_pos {x : ℝ} (hx : 0<x) (h : x≤π/2) : 0<F x := by
  have hzero : F 0=0 := by simp [F,V]
  rw [←hzero]
  apply (strictMonoOn_of_deriv_pos (convex_Icc (0:ℝ) (π/2)) ?_ ?_) (by constructor; linarith; positivity) ⟨hx.le,h⟩ hx
  · unfold F V; fun_prop
  · intro z hz
    rw [interior_Icc] at hz
    rw [(F_deriv z).deriv]
    exact mul_pos (mul_pos (by norm_num) (sin_pos_of_pos_of_lt_pi hz.1 (by linarith [hz.2,pi_pos]))) (W_pos hz.1 hz.2.le)

theorem B_small {x : ℝ} (hx : 0<x) (h : x≤π/2) : B x < (2/5:ℝ)*V x := by
  have hs := sin_pos_of_pos_of_lt_pi hx (by linarith [pi_pos])
  have hf := F_pos hx h
  unfold F at hf
  unfold B
  apply (sub_lt_iff_lt_add).2
  have hp := sin_sq_add_cos_sq x
  have hsq : 0<sin x^2 := sq_pos_of_pos hs
  field_simp [hs.ne']
  nlinarith [show 0 < 2*((1-(4/5:ℝ)*sin x^2)*V x-(4/3:ℝ)*sin x^3*cos x) by linarith, congrArg (fun y : ℝ => y*V x) hp]
theorem V_pi_half : V (π/2)=π := by simp [V]; ring
theorem V_pi_four : V (π/4)=π/2-1 := by
  rw [V,sin_pi_div_four,cos_pi_div_four]
  nlinarith [sq_sqrt (show (0:ℝ)≤2 by norm_num)]
theorem pi_bound : π < 10/3 := by
  have h := V_upper (show 0<π/4 by positivity) (show π/4<π/2 by linarith [pi_pos])
  rw [V_pi_four,sin_pi_div_four,cos_pi_div_four] at h
  have hs : 0<√(2:ℝ) := by positivity
  have hp := sq_sqrt (show (0:ℝ)≤2 by norm_num)
  have he : 4*(√(2:ℝ)/2)^3/(3*(√2/2))=2/3 := by
    field_simp [hs.ne']
    nlinarith [congrArg (fun y : ℝ => y*√2) hp]
  rw [he] at h
  linarith

theorem B_large {x : ℝ} (hx : 0<x) (h : x≤π/2) : B x ≤ (2/3:ℝ)*(π-V x) := by
  have hc : 0≤cos x := cos_nonneg_of_mem_Icc ⟨by linarith [pi_pos],h⟩
  have hv := V_pos hx h
  have hcomp : 0≤V (π/2-x) := by
    rcases eq_or_lt_of_le h with he|he
    · simp [←he,V]
    · exact (V_pos (by linarith) (by linarith)).le
  rw [V,sin_pi_div_two_sub,cos_pi_div_two_sub] at hcomp
  have hterm : 0≤2*cos x^2/sin x^2*V x := by positivity
  unfold B V at *
  linarith

theorem H_deriv (x : ℝ) : HasDerivAt H (24*(2-3*sin x^2)*V x-64*sin x^3*cos x) x := by
  unfold H
  have h1 := (((hasDerivAt_sin x).mul (hasDerivAt_cos x)).mul (hasDerivAt_id x)).const_mul 72
  have h2 := ((hasDerivAt_sin x).pow 2).const_mul 84
  have h3 := ((hasDerivAt_sin x).pow 4).const_mul 20
  have h4 := ((hasDerivAt_id x).pow 2).const_mul 12
  convert ((h1.sub h2).add h3).add h4 using 1
  · funext y; simp [id]; ring
  · unfold V
    simp [id]
    linear_combination -72*x*sin_sq_add_cos_sq x

theorem Psi_deriv (A x : ℝ) (hs : sin x≠0) : HasDerivAt (Psi A) (24*sin x^2*(A-V x-B x)) x := by
  unfold Psi B
  convert ((V_deriv x).const_mul (6*A)).add (H_deriv x) using 1
  field_simp [hs]
  linear_combination (144*V x)*sin_sq_add_cos_sq x

def Psmall (A x : ℝ) : ℝ := 6*A*V x-(21/5:ℝ)*V x^2
def Plarge (A x : ℝ) : ℝ := 6*(A-2*π/3)*V x-V x^2

theorem Psmall_deriv (A x : ℝ) : HasDerivAt (Psmall A) (24*sin x^2*(A-(7/5:ℝ)*V x)) x := by
  unfold Psmall
  convert ((V_deriv x).const_mul (6*A)).sub (((V_deriv x).pow 2).const_mul (21/5:ℝ)) using 1
  ring

theorem Plarge_deriv (A x : ℝ) : HasDerivAt (Plarge A) (24*sin x^2*(A-2*π/3-V x/3)) x := by
  unfold Plarge
  convert ((V_deriv x).const_mul (6*(A-2*π/3))).sub ((V_deriv x).pow 2) using 1
  ring

theorem small_comparison (A a b : ℝ) (ha : 0<a) (hab : a≤b) (hb : b≤π/2) :
    Psmall A b-Psmall A a ≤ Psi A b-Psi A a := by
  have hm : MonotoneOn (fun x=>Psi A x-Psmall A x) (Icc a b) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) ?_ ?_ ?_
    · simp only [Psi,H,Psmall,V]; fun_prop
    · intro x hx
      rw [interior_Icc] at hx
      have hs := sin_pos_of_pos_of_lt_pi (show 0<x by linarith [hx.1]) (show x<π by linarith [hx.2,pi_pos])
      exact ((Psi_deriv A x hs.ne').sub (Psmall_deriv A x)).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Icc] at hx
      have hx0 : 0<x := by linarith [hx.1]
      have hxp : x<π/2 := by linarith [hx.2]
      have hs := sin_pos_of_pos_of_lt_pi hx0 (by linarith [pi_pos])
      change 0 ≤ deriv (Psi A - Psmall A) x
      rw [((Psi_deriv A x hs.ne').sub (Psmall_deriv A x)).deriv]
      have hB := B_small hx0 hxp.le
      nlinarith [mul_nonneg (sq_nonneg (sin x)) (sub_nonneg.mpr hB.le)]
  linarith [hm ⟨le_rfl,hab⟩ ⟨hab,le_rfl⟩ hab]

theorem large_comparison (A a b : ℝ) (ha : 0<a) (hab : a≤b) (hb : b≤π/2) :
    Plarge A b-Plarge A a ≤ Psi A b-Psi A a := by
  have hm : MonotoneOn (fun x=>Psi A x-Plarge A x) (Icc a b) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) ?_ ?_ ?_
    · simp only [Psi,H,Plarge,V]; fun_prop
    · intro x hx
      rw [interior_Icc] at hx
      have hs := sin_pos_of_pos_of_lt_pi (show 0<x by linarith [hx.1]) (show x<π by linarith [hx.2,pi_pos])
      exact ((Psi_deriv A x hs.ne').sub (Plarge_deriv A x)).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Icc] at hx
      have hx0 : 0<x := by linarith [hx.1]
      have hxp : x<π/2 := by linarith [hx.2]
      have hs := sin_pos_of_pos_of_lt_pi hx0 (by linarith [pi_pos])
      change 0 ≤ deriv (Psi A - Plarge A) x
      rw [((Psi_deriv A x hs.ne').sub (Plarge_deriv A x)).deriv]
      have hB := B_large hx0 hxp.le
      nlinarith [mul_nonneg (sq_nonneg (sin x)) (sub_nonneg.mpr hB)]
  linarith [hm ⟨le_rfl,hab⟩ ⟨hab,le_rfl⟩ hab]
end
end Sylvester

#print axioms Sylvester.V
#print axioms Sylvester.H
#print axioms Sylvester.Psi
#print axioms Sylvester.B
#print axioms Sylvester.V_deriv
#print axioms Sylvester.V_cont
#print axioms Sylvester.V_zero
#print axioms Sylvester.V_pos
#print axioms Sylvester.W
#print axioms Sylvester.W_deriv
#print axioms Sylvester.W_pos
#print axioms Sylvester.V_upper
#print axioms Sylvester.F
#print axioms Sylvester.F_deriv
#print axioms Sylvester.F_pos
#print axioms Sylvester.B_small
#print axioms Sylvester.V_pi_half
#print axioms Sylvester.V_pi_four
#print axioms Sylvester.pi_bound
#print axioms Sylvester.B_large
#print axioms Sylvester.H_deriv
#print axioms Sylvester.Psi_deriv
#print axioms Sylvester.Psmall
#print axioms Sylvester.Plarge
#print axioms Sylvester.Psmall_deriv
#print axioms Sylvester.Plarge_deriv
#print axioms Sylvester.small_comparison
#print axioms Sylvester.large_comparison
