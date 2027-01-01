import BPS.Minima
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Mul
open scoped BigOperators Matrix
open Matrix
namespace BPS
attribute [local simp] Matrix.cons_val_two Matrix.cons_val_three Matrix.vecHead Matrix.vecTail

noncomputable def dx (x y z : ℝ) := deriv (fun a=>distance a y z) x
noncomputable def dy (x y z : ℝ) := deriv (fun a=>distance x a z) y
noncomputable def dz (x y z : ℝ) := deriv (fun a=>distance x y a) z
theorem dx_eq (x y z : ℝ) : dx x y z=(x*q y*q z-(9/16)*(y+z))/4 := (derivative_x x y z).deriv
theorem dy_eq (x y z : ℝ) : dy x y z=(y*q x*q z-(9/16)*(x+z))/4 := (derivative_y x y z).deriv
theorem dz_eq (x y z : ℝ) : dz x y z=(z*q x*q y-(9/16)*(x+y))/4 := (derivative_z x y z).deriv

theorem second_xx (x y z : ℝ) : deriv (fun a=>dx a y z) x=q y*q z/4 := by
  have h : (fun a=>dx a y z)=fun a=>(a*q y*q z-(9/16)*(y+z))/4 := funext (fun _=>dx_eq _ _ _)
  rw [h]
  convert ((((hasDerivAt_id' x).mul_const (q y)).mul_const (q z)).sub_const ((9/16)*(y+z)) |>.div_const 4).deriv using 1
  ring

theorem second_xy (x y z : ℝ) : deriv (fun a=>dx x a z) y=(2*x*y*q z-9/16)/4 := by
  have h : (fun a=>dx x a z)=fun a=>(x*q a*q z-(9/16)*(a+z))/4 := funext (fun _=>dx_eq _ _ _)
  rw [h]
  unfold q
  convert (((((hasDerivAt_id' y).pow 2).const_add 1).const_mul x).mul_const (1+z^2) |>.sub
    (((hasDerivAt_id' y).add_const z).const_mul (9/16)) |>.div_const 4).deriv using 1 ; ring

theorem dx_sym (x y z : ℝ) : dx x y z=dx x z y := by rw [dx_eq,dx_eq]; ring
theorem dy_sym (x y z : ℝ) : dy x y z=dx y x z := by rw [dy_eq,dx_eq]
theorem dz_sym (x y z : ℝ) : dz x y z=dx z x y := by rw [dz_eq,dx_eq]

noncomputable def hessian (x y z : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![deriv (fun a=>dx a y z) x,deriv (fun a=>dx x a z) y,deriv (fun a=>dx x y a) z;
     deriv (fun a=>dy a y z) x,deriv (fun a=>dy x a z) y,deriv (fun a=>dy x y a) z;
     deriv (fun a=>dz a y z) x,deriv (fun a=>dz x a z) y,deriv (fun a=>dz x y a) z]

noncomputable def diagOff (d o : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![d,o,o;o,d,o;o,o,d]

theorem equal_coordinate_hessian (s : ℝ) :
    hessian s s s=diagOff (q s^2/4) ((2*s*s*q s-9/16)/4) := by
  have H : (fun a=>q a)=fun a=>1+a^2 := rfl
  have hs1 := second_xx s s s
  have hs2 := second_xy s s s
  have hs3 : deriv (fun a=>dx s s a) s=(2*s*s*q s-9/16)/4 := by
    have h : (fun a=>dx s s a)=fun a=>dx s a s := funext (fun a=>dx_sym s s a)
    rw [h]; exact hs2
  ext i j
  fin_cases i <;> fin_cases j <;> simp [hessian,diagOff,dy_sym,dz_sym,hs1,hs2,hs3,pow_two]

theorem hessian_quad (d o a b c : ℝ) :
    (![a,b,c] : Fin 3→ℝ)⬝ᵥ(diagOff d o*ᵥ![a,b,c]) =
      (d-o)/3*((a-b)^2+(a-c)^2+(b-c)^2)+(d+2*o)/3*(a+b+c)^2 := by
  simp [diagOff,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
  ring

theorem root_hessian_positive (s : ℝ) (hs : s=r ∨ s= -r) (a b c : ℝ) (hn : a≠0 ∨ b≠0 ∨ c≠0) :
    0<(![a,b,c] : Fin 3→ℝ)⬝ᵥ(hessian s s s*ᵥ![a,b,c]) := by
  have hr : s^2=Real.sqrt (2*(9/16:ℝ))-1 := by
    rcases hs with rfl|rfl
    · exact root_sq (t:=9/16) (by norm_num)
    · rw [neg_sq]; exact root_sq (t:=9/16) (by norm_num)
  have hq : q s=Real.sqrt (2*(9/16:ℝ)) := by unfold q; linarith
  have hq2 : q s^2=9/8 := by rw [hq]; rw [Real.sq_sqrt (by norm_num)]; norm_num
  have hq1 : 1<q s := by
    have hp := q_pos s
    nlinarith
  have hq4 : q s<4 := by nlinarith
  rw [equal_coordinate_hessian,hessian_quad]
  let d := q s^2/4
  let o := (2*s*s*q s-9/16)/4
  have h1 : d-o=q s*(4-q s)/8 := by
    have h : s*s=q s-1 := by unfold q; ring
    unfold d o
    have he : 2*s*s*q s=2*(q s-1)*q s := by calc
      _=2*(s*s)*q s := by ring
      _=_ := by rw [h]
    rw [he]
    nlinarith
  have h2 : d+2*o=q s*(q s-1) := by
    have h : s*s=q s-1 := by unfold q; ring
    unfold d o
    have he : 2*s*s*q s=2*(q s-1)*q s := by calc
      _=2*(s*s)*q s := by ring
      _=_ := by rw [h]
    rw [he]
    nlinarith
  change 0<(d-o)/3*((a-b)^2+(a-c)^2+(b-c)^2)+(d+2*o)/3*(a+b+c)^2
  rw [h1,h2]
  have hc1 : 0<q s*(4-q s)/8/3 := div_pos (div_pos (mul_pos (q_pos _) (sub_pos.mpr hq4)) (by norm_num)) (by norm_num)
  have hc2 : 0<q s*(q s-1)/3 := div_pos (mul_pos (q_pos _) (sub_pos.mpr hq1)) (by norm_num)
  have hc : 0<(a-b)^2+(a-c)^2+(b-c)^2+(a+b+c)^2 := by
    rcases hn with h|h|h <;>
      have hp := sq_pos_of_ne_zero h <;> nlinarith [sq_nonneg (a-b),sq_nonneg (a-c),sq_nonneg (b-c),sq_nonneg (a+b+c)]
  by_cases hzero : (a+b+c)^2=0
  · rw [hzero,mul_zero,add_zero]
    exact mul_pos hc1 (by linarith)
  · have hpos := lt_of_le_of_ne (sq_nonneg (a+b+c)) (Ne.symm hzero)
    have hn' : 0≤(a-b)^2+(a-c)^2+(b-c)^2 := by positivity
    exact add_pos_of_nonneg_of_pos (mul_nonneg hc1.le hn') (mul_pos hc2 hpos)

theorem origin_hessian_longitudinal :
    hessian 0 0 0*ᵥ(![1,1,1] : Fin 3→ℝ)=(-1/32:ℝ) • ![1,1,1] := by
  rw [equal_coordinate_hessian]
  funext i; fin_cases i <;> norm_num [q,diagOff,Matrix.mulVec,dotProduct,Fin.sum_univ_succ,Pi.smul_apply]

theorem origin_hessian_transverse (v : Fin 3→ℝ) (hv : v 0+v 1+v 2=0) :
    hessian 0 0 0*ᵥv=(25/64:ℝ) • v := by
  rw [equal_coordinate_hessian]
  funext i
  fin_cases i
  · change _ = (25/64:ℝ)*v 0; norm_num [q,diagOff,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]; linarith
  · change _ = (25/64:ℝ)*v 1; norm_num [q,diagOff,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]; linarith
  · change _ = (25/64:ℝ)*v 2; norm_num [q,diagOff,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]; linarith

end BPS

#print axioms BPS.dx_eq
#print axioms BPS.dy_eq
#print axioms BPS.dz_eq
#print axioms BPS.second_xx
#print axioms BPS.second_xy
#print axioms BPS.dx_sym
#print axioms BPS.dy_sym
#print axioms BPS.dz_sym
#print axioms BPS.equal_coordinate_hessian
#print axioms BPS.hessian_quad
#print axioms BPS.root_hessian_positive
#print axioms BPS.origin_hessian_longitudinal
#print axioms BPS.origin_hessian_transverse
