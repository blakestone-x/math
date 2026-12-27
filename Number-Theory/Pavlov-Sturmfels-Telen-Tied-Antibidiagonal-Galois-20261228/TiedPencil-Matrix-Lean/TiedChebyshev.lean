import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Tactic
open Polynomial
namespace TiedChebyshev
open Polynomial.Chebyshev
variable {K : Type*} [Field K]
noncomputable section

def F (n : ℤ) (t : K) : K[X] := U K n + Polynomial.C t * U K (n-1)
def B (n : ℤ) (t : K) : K[X] := Polynomial.C ((2*(n:K)+1)*t) * X + Polynomial.C ((n:K)+1+(n:K)*t^2)

theorem first_derivative (n : ℤ) :
    (1-X^2)*derivative (U K n) =
      -(n : K[X])*X*U K n + ((n:K[X])+1)*U K (n-1) := by
  have h1 := Chebyshev.add_one_mul_T_eq_poly_in_U (R:=K) n
  have h2 := Chebyshev.T_eq_U_sub_X_mul_U K (n+1)
  have h3 := Chebyshev.U_add_one K n
  rw [add_sub_cancel_right] at h2
  linear_combination (norm := ring_nf) h1 - ((n:K[X])+1)*h2 - ((n:K[X])+1)*h3

theorem second_derivative (n : ℤ) :
    (1-X^2)*derivative (U K (n-1)) =
      ((n:K[X])+1)*X*U K (n-1) - (n:K[X])*U K n := by
  have h1 := first_derivative (K:=K) (n-1)
  have h2 := Chebyshev.U_eq K n
  push_cast at h1
  linear_combination (norm := ring_nf) h1 + (n:K[X])*h2

theorem derivative_identity (n : ℤ) (t : K) :
    (1-X^2)*derivative (F n t) =
      -(n:K[X])*(X+Polynomial.C t)*(F n t)+(B n t)*U K (n-1) := by
  unfold F B
  rw [derivative_add, derivative_mul, derivative_C, zero_mul, zero_add]
  have h1 := first_derivative (K:=K) n
  have h2 := second_derivative (K:=K) n
  simp only [map_add, map_mul, map_pow, map_one, C_eq_intCast] 
  linear_combination (norm := ring_nf) h1 + Polynomial.C t * h2
  rw [show Polynomial.C (2 : K) = (2 : K[X]) by exact map_ofNat (Polynomial.C : K →+* K[X]) 2]
  ring

theorem cassini (n : ℕ) :
    (U K (n:ℤ))^2 - U K ((n:ℤ)+1)*U K ((n:ℤ)-1) = 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    push_cast
    rw [add_sub_cancel_right, show (n:ℤ)+1+1=(n:ℤ)+2 by omega, Chebyshev.U_add_two]
    have h := Chebyshev.U_add_one K (n:ℤ)
    linear_combination (norm := ring_nf) ih + U K ((n:ℤ)+1)*h

theorem cassini_eval (n : ℕ) (z : K) :
    ((U K (n:ℤ)).eval z)^2 -
    (U K ((n:ℤ)+1)).eval z*(U K ((n:ℤ)-1)).eval z = 1 := by
  simpa only [eval_sub,eval_pow,eval_mul,eval_one] using congrArg (Polynomial.eval z) (cassini (K:=K) n)

theorem predecessor_nonzero (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0) :
    (U K (n:ℤ)).eval z ≠ 0 := by
  have hc := cassini_eval n z
  intro hz
  simp only [F, eval_add, eval_mul, eval_C, add_sub_cancel_right, hz, mul_zero, add_zero] at hf
  rw [hf,hz] at hc
  simp at hc

variable [CharZero K]

theorem U_root_simple (n : ℕ) (z : K)
    (hf : (U K ((n:ℤ)+1)).eval z = 0) :
    (derivative (U K ((n:ℤ)+1))).eval z ≠ 0 := by
  intro hd
  have hh := congrArg (Polynomial.eval z) (first_derivative (K:=K) ((n:ℤ)+1))
  simp only [eval_sub,eval_one,eval_pow,eval_mul,eval_neg,eval_intCast,eval_X,eval_add,
    add_sub_cancel_right, hf, hd, mul_zero,zero_add] at hh
  have hne : (((n:ℤ)+1:ℤ):K)+1 ≠ 0 := by exact_mod_cast (show (n:ℤ)+1+1 ≠ 0 by omega)
  have hz : (U K (n:ℤ)).eval z = 0 := (mul_eq_zero.mp hh.symm).resolve_left hne
  have hc := cassini_eval n z
  rw [hf,hz] at hc
  simp at hc

theorem critical_t_nonzero (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0)
    (hd : (derivative (F ((n:ℤ)+1) t)).eval z = 0) : t ≠ 0 := by
  rintro rfl
  simp [F] at hf hd
  exact U_root_simple n z hf hd

omit [CharZero K] in
theorem critical_B_zero (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0)
    (hd : (derivative (F ((n:ℤ)+1) t)).eval z = 0) :
    (B ((n:ℤ)+1) t).eval z = 0 := by
  have hh := congrArg (Polynomial.eval z) (derivative_identity (K:=K) ((n:ℤ)+1) t)
  simp only [eval_mul,eval_sub,eval_one,eval_pow,eval_neg,eval_intCast,eval_add,eval_X,eval_C,
    add_sub_cancel_right, hf,hd,mul_zero,zero_add] at hh
  exact (mul_eq_zero.mp hh.symm).resolve_right (predecessor_nonzero n z t hf)

omit [CharZero K] in
theorem critical_second_identity (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0)
    (hd : (derivative (F ((n:ℤ)+1) t)).eval z = 0) :
    (1-z^2)*(derivative (derivative (F ((n:ℤ)+1) t))).eval z =
      ((2*((n:K)+1)+1)*t)*(U K (n:ℤ)).eval z := by
  have hb := critical_B_zero n z t hf hd
  have hh := congrArg derivative (derivative_identity (K:=K) ((n:ℤ)+1) t)
  simp only [derivative_add,derivative_sub,derivative_mul,derivative_one,derivative_X_pow,
    derivative_neg,derivative_intCast,derivative_C,derivative_X,zero_mul,zero_add,add_zero,
    neg_zero,zero_sub,mul_one] at hh
  have he := congrArg (Polynomial.eval z) hh
  simp only [eval_add,eval_sub,eval_mul,eval_one,eval_pow,eval_intCast,eval_neg,
    eval_X,eval_C,add_sub_cancel_right,hf,hd,hb,mul_zero,zero_add,add_zero,
    ] at he
  simp only [B, derivative_add, derivative_mul, derivative_C, derivative_X, zero_mul, mul_one,
    zero_add, add_zero, eval_C, Int.cast_add, Int.cast_natCast, Int.cast_one] at he
  simpa using he

theorem critical_simple (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0)
    (hd : (derivative (F ((n:ℤ)+1) t)).eval z = 0) :
    z ≠ 1 ∧ z ≠ -1 ∧ (derivative (derivative (F ((n:ℤ)+1) t))).eval z ≠ 0 := by
  have hs := critical_second_identity n z t hf hd
  have hn : 2*((n:K)+1)+1 ≠ 0 := by exact_mod_cast (show 2*(n+1)+1 ≠ 0 by omega)
  have hne : ((2*((n:K)+1)+1)*t)*(U K (n:ℤ)).eval z ≠ 0 :=
    mul_ne_zero (mul_ne_zero hn (critical_t_nonzero n z t hf hd)) (predecessor_nonzero n z t hf)
  have hprod : (1-z^2)*(derivative (derivative (F ((n:ℤ)+1) t))).eval z ≠ 0 := hs ▸ hne
  refine ⟨?_,?_,(mul_ne_zero_iff.mp hprod).2⟩
  · rintro rfl; simp at hprod
  · rintro rfl; simp at hprod


theorem critical_location (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0)
    (hd : (derivative (F ((n:ℤ)+1) t)).eval z = 0) :
    z = -((n:K)+2+((n:K)+1)*t^2)/((2*((n:K)+1)+1)*t) := by
  have hb := critical_B_zero n z t hf hd
  simp [B] at hb
  have hn : 2*((n:K)+1)+1 ≠ 0 := by exact_mod_cast (show 2*(n+1)+1 ≠ 0 by omega)
  apply (eq_div_iff (mul_ne_zero hn (critical_t_nonzero n z t hf hd))).mpr
  linear_combination (norm := ring_nf) hb

theorem critical_unique (n : ℕ) (z₁ z₂ t : K)
    (hf₁ : (F ((n:ℤ)+1) t).eval z₁ = 0)
    (hd₁ : (derivative (F ((n:ℤ)+1) t)).eval z₁ = 0)
    (hf₂ : (F ((n:ℤ)+1) t).eval z₂ = 0)
    (hd₂ : (derivative (F ((n:ℤ)+1) t)).eval z₂ = 0) : z₁ = z₂ := by
  rw [critical_location n z₁ t hf₁ hd₁, critical_location n z₂ t hf₂ hd₂]

omit [CharZero K] in
theorem root_lambda_product (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0) :
    ((U K (n:ℤ)).eval z + t*(U K ((n:ℤ)-1)).eval z) * (U K (n:ℤ)).eval z = 1 := by
  have hc := cassini_eval n z
  simp only [F, eval_add, eval_mul, eval_C,add_sub_cancel_right] at hf
  linear_combination (norm := ring_nf) hc + (U K ((n:ℤ)-1)).eval z * hf

omit [CharZero K] in
theorem root_lambda_inverse (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0) :
    (U K (n:ℤ)).eval z + t*(U K ((n:ℤ)-1)).eval z = 1/(U K (n:ℤ)).eval z :=
  (eq_div_iff (predecessor_nonzero n z t hf)).mpr (root_lambda_product n z t hf)

omit [CharZero K] in
theorem root_square (n : ℕ) (z t : K)
    (hf : (F ((n:ℤ)+1) t).eval z = 0) :
    ((U K (n:ℤ)).eval z + t*(U K ((n:ℤ)-1)).eval z)^2 = 1+t^2+2*t*z := by
  let u := (U K (n:ℤ)).eval z
  let v := (U K ((n:ℤ)-1)).eval z
  let lam := u+t*v
  have hp : lam*u = 1 := root_lambda_product n z t hf
  have hu : u ≠ 0 := predecessor_nonzero n z t hf
  have hr := congrArg (Polynomial.eval z) (Chebyshev.U_add_one K (n:ℤ))
  simp only [eval_sub,eval_mul,eval_ofNat,eval_X] at hr
  simp only [F, eval_add, eval_mul, eval_C,add_sub_cancel_right] at hf
  have hv : v = (t+2*z)*u := by
    change _ = (t+2*z)*(U K (n:ℤ)).eval z
    dsimp [v]
    linear_combination (norm := ring_nf) hr - hf
  have hq : lam*v = t+2*z := by rw [hv,mul_left_comm, hp,mul_one]
  change lam^2 = _
  calc
    lam^2 = lam*u + t*(lam*v) := by dsimp [lam]; ring
    _ = 1+t^2+2*t*z := by rw [hp,hq]; ring

omit [CharZero K] in
theorem root_z_inverse (n : ℕ) (z t : K)
    (ht : 2*t ≠ 0) (hf : (F ((n:ℤ)+1) t).eval z = 0) :
    z = (((U K (n:ℤ)).eval z+t*(U K ((n:ℤ)-1)).eval z)^2-1-t^2)/(2*t) := by
  apply (eq_div_iff ht).mpr
  rw [root_square n z t hf]
  ring

end
end TiedChebyshev
#print axioms TiedChebyshev.F
#print axioms TiedChebyshev.B
#print axioms TiedChebyshev.first_derivative
#print axioms TiedChebyshev.second_derivative
#print axioms TiedChebyshev.derivative_identity
#print axioms TiedChebyshev.cassini
#print axioms TiedChebyshev.cassini_eval
#print axioms TiedChebyshev.predecessor_nonzero
#print axioms TiedChebyshev.U_root_simple
#print axioms TiedChebyshev.critical_t_nonzero
#print axioms TiedChebyshev.critical_B_zero
#print axioms TiedChebyshev.critical_second_identity
#print axioms TiedChebyshev.critical_simple
#print axioms TiedChebyshev.critical_location
#print axioms TiedChebyshev.critical_unique
#print axioms TiedChebyshev.root_lambda_product
#print axioms TiedChebyshev.root_lambda_inverse
#print axioms TiedChebyshev.root_square
#print axioms TiedChebyshev.root_z_inverse
