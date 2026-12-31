import Hamilton.Collision
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic
namespace Hamilton
noncomputable section
set_option maxRecDepth 10000
set_option maxHeartbeats 0
open Polynomial
variable {K : Type*} [Field K]

def Normal (z : K) (P : K[X]) : K[X] := 1+C z*X+X^2*P

def Canon (w : ℕ) (z : K) (P : K[X]) : K[X] := X^w*Normal z P

theorem normal_zero (z : K) (P : K[X]) : (Normal z P).coeff 0=1 := by
  simp [Normal,coeff_X]

theorem normal_one (z : K) (P : K[X]) : (Normal z P).coeff 1=z := by
  simp [Normal,coeff_X_pow_mul',coeff_one]

theorem product_zero (P Q : K[X]) : (P*Q).coeff 0=P.coeff 0*Q.coeff 0 := by
  simp [coeff_mul]

theorem product_one (P Q : K[X]) : (P*Q).coeff 1=P.coeff 0*Q.coeff 1+P.coeff 1*Q.coeff 0 := by
  simp [coeff_mul,show Finset.antidiagonal 1={(0,1),(1,0)} by decide]

theorem normal_power_zero (z : K) (P : K[X]) (n : ℕ) : (Normal z P ^ n).coeff 0=1 := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ,product_zero,ih,normal_zero,mul_one]

theorem normal_power_one (z : K) (P : K[X]) (n : ℕ) :
    (Normal z P ^ n).coeff 1=(n:K)*z := by
  induction n with
  | zero => simp [coeff_one]
  | succ n ih =>
    rw [pow_succ,product_one,normal_power_zero,normal_one,ih,normal_zero]
    push_cast
    ring

theorem canon_power (w n : ℕ) (z : K) (P : K[X]) :
    Canon w z P^n=X^(w*n)*Normal z P^n := by
  simp [Canon,mul_pow,pow_mul]

def Exp3 := ℕ×ℕ×ℕ

instance : DecidableEq Exp3 := inferInstanceAs (DecidableEq (ℕ×ℕ×ℕ))

def W (i : Exp3) : ℕ := Weight i.1 i.2.1 i.2.2 0

def Monomial (a b z : K) (P Q R : K[X]) (i : Exp3) : K[X] :=
    Canon 18 a P^i.1*Canon 22 b Q^i.2.1*Canon 99 z R^i.2.2

def Core (a b z : K) (P Q R : K[X]) (i : Exp3) : K[X] :=
    Normal a P^i.1*Normal b Q^i.2.1*Normal z R^i.2.2

theorem monomial_factor (a b z : K) (P Q R : K[X]) (i : Exp3) :
    Monomial a b z P Q R i = X^(W i)*Core a b z P Q R i := by
  simp only [Monomial,Core,W,Weight,canon_power,Nat.mul_zero,add_zero,pow_add]
  ring

theorem core_zero (a b z : K) (P Q R : K[X]) (i : Exp3) :
    (Core a b z P Q R i).coeff 0=1 := by
  simp only [Core,product_zero,normal_power_zero,mul_one]

theorem core_one (a b z : K) (P Q R : K[X]) (i : Exp3) :
    (Core a b z P Q R i).coeff 1=(i.1:K)*a+(i.2.1:K)*b+(i.2.2:K)*z := by
  simp only [Core,product_one,product_zero,normal_power_zero,normal_power_one,one_mul,mul_one]
  ring

theorem monomial_below (a b z : K) (P Q R : K[X]) (i : Exp3) (k : ℕ) (hk : k<W i) :
    (Monomial a b z P Q R i).coeff k=0 := by
  rw [monomial_factor,coeff_X_pow_mul',if_neg (by omega : ¬ W i≤k)]

theorem monomial_leading (a b z : K) (P Q R : K[X]) (i : Exp3) :
    (Monomial a b z P Q R i).coeff (W i)=1 := by
  rw [monomial_factor,coeff_X_pow_mul',if_pos (le_refl _),Nat.sub_self,core_zero]

theorem monomial_next (a b z : K) (P Q R : K[X]) (i : Exp3) :
    (Monomial a b z P Q R i).coeff (W i+1)=(i.1:K)*a+(i.2.1:K)*b+(i.2.2:K)*z := by
  rw [monomial_factor,coeff_X_pow_mul',if_pos (by omega : W i≤W i+1),show W i+1-W i=1 by omega,core_one]

def L1 (a z : K) := 11*a-2*z
def L2 (b z : K) := 9*b-2*z

def D1 (a z : K) (P R : K[X]) := Canon 18 a P^11-Canon 99 z R^2
def D2 (b z : K) (Q R : K[X]) := Canon 22 b Q^9-Canon 99 z R^2

theorem D1_coeff (a z : K) (P R : K[X]) :
    (D1 a z P R).coeff 199=L1 a z := by
  simp only [D1,L1,canon_power,coeff_sub]
  norm_num [coeff_X_pow_mul',normal_power_one]

theorem D2_coeff (b z : K) (Q R : K[X]) :
    (D2 b z Q R).coeff 199=L2 b z := by
  simp only [D2,L2,canon_power,coeff_sub]
  norm_num [coeff_X_pow_mul',normal_power_one]

theorem D1_below (a z : K) (P R : K[X]) (k : ℕ) (h : k<199) :
    (D1 a z P R).coeff k=0 := by
  simp only [D1,canon_power,coeff_sub]
  norm_num
  rw [coeff_X_pow_mul',coeff_X_pow_mul']
  by_cases hk : 198≤k
  · have : k=198 := by omega
    subst k
    simp [normal_power_zero]
  · simp [hk]

theorem D2_below (b z : K) (Q R : K[X]) (k : ℕ) (h : k<199) :
    (D2 b z Q R).coeff k=0 := by
  simp only [D2,canon_power,coeff_sub]
  norm_num
  rw [coeff_X_pow_mul',coeff_X_pow_mul']
  by_cases hk : 198≤k
  · have : k=198 := by omega
    subst k
    simp [normal_power_zero]
  · simp [hk]

end
end Hamilton

#print axioms Hamilton.normal_zero
#print axioms Hamilton.normal_one
#print axioms Hamilton.product_zero
#print axioms Hamilton.product_one
#print axioms Hamilton.normal_power_zero
#print axioms Hamilton.normal_power_one
#print axioms Hamilton.canon_power
#print axioms Hamilton.monomial_factor
#print axioms Hamilton.core_zero
#print axioms Hamilton.core_one
#print axioms Hamilton.monomial_below
#print axioms Hamilton.monomial_leading
#print axioms Hamilton.monomial_next
#print axioms Hamilton.D1_coeff
#print axioms Hamilton.D2_coeff
#print axioms Hamilton.D1_below
#print axioms Hamilton.D2_below
