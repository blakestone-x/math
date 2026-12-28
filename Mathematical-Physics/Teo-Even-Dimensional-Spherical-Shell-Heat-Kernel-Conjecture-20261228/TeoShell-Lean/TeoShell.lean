import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Tactic

open Finset Polynomial
open scoped BigOperators
namespace TeoShell

noncomputable def squaredFactors (n : ℕ) : ℂ[X] :=
  ∏ i ∈ range n, (X-C (((i+1:ℕ):ℂ)^2))

noncomputable def scalar (n : ℕ) : ℂ[X] :=
  C (2/((2*n+2).factorial:ℂ)) * X * squaredFactors n

noncomputable def transverse : ℕ → ℂ[X]
  | 0 => C 2*(X-1)
  | n+1 => C (2/((2*n+3).factorial:ℂ)) * X *
      (X-C (((n+2:ℕ):ℂ)^2)) * squaredFactors n

theorem eval_factors (n : ℕ) (x : ℂ) :
    (squaredFactors n).eval x = ∏ i ∈ range n, (x-((i+1:ℕ):ℂ)^2) := by
  rw [squaredFactors,eval_prod]
  simp

theorem factor_root (n k : ℕ) (hk : 1≤k) (hkn : k≤n) :
    (squaredFactors n).eval ((k:ℂ)^2)=0 := by
  rw [eval_factors]
  apply prod_eq_zero (i:=k-1) (mem_range.mpr (by omega))
  rw [show k-1+1=k by omega,sub_self]

theorem endpoint_factors (n : ℕ) :
    ((n+1:ℕ):ℂ) * (squaredFactors n).eval (((n+1:ℕ):ℂ)^2) =
      ((2*n+1).factorial:ℂ) := by
  rw [eval_factors]
  have hsplit : (∏ i ∈ range n, ((((n+1:ℕ):ℂ)^2)-((i+1:ℕ):ℂ)^2)) =
      (∏ i ∈ range n, (((n+1:ℕ):ℂ)-((i+1:ℕ):ℂ))) *
      (∏ i ∈ range n, (((n+1:ℕ):ℂ)+((i+1:ℕ):ℂ))) := by
    rw [←prod_mul_distrib]
    apply prod_congr rfl
    intro i hi
    ring
  rw [hsplit]
  have hleft : (∏ i ∈ range n, (((n+1:ℕ):ℂ)-((i+1:ℕ):ℂ))) = (n.factorial:ℂ) := by
    rw [Nat.factorial_eq_prod_range_add_one]
    push_cast
    rw [←prod_range_reflect (fun i : ℕ => (i:ℂ)+1)]
    apply prod_congr rfl
    intro i hi
    have hi' := mem_range.mp hi
    push_cast [Nat.cast_sub (by omega : i≤n-1),Nat.cast_sub (by omega : 1≤n)]
    ring
  rw [hleft]
  have hright : (((n+1).factorial:ℕ):ℂ) *
      (∏ i ∈ range n, (((n+1:ℕ):ℂ)+((i+1:ℕ):ℂ))) = ((2*n+1).factorial:ℂ) := by
    rw [Nat.factorial_eq_prod_range_add_one (n+1),Nat.factorial_eq_prod_range_add_one (2*n+1)]
    push_cast
    rw [show 2*n+1=n+1+n by omega]
    conv_rhs => rw [prod_range_add]
    congr 1
    apply prod_congr rfl
    intro i hi
    push_cast
    ring
  rw [Nat.factorial_succ] at hright
  push_cast at hright
  simpa [mul_assoc] using hright

end TeoShell

namespace TeoShell

theorem scalar_zero (n : ℕ) : (scalar n).eval 0=0 := by simp [scalar]
theorem scalar_roots (n k : ℕ) (hk : 1≤k) (hkn : k≤n) :
    (scalar n).eval ((k:ℂ)^2)=0 := by simp [scalar,factor_root n k hk hkn]
theorem scalar_endpoint (n : ℕ) :
    (scalar n).eval (((n+1:ℕ):ℂ)^2)=1 := by
  simp only [scalar,eval_mul,eval_C,eval_X]
  have h := endpoint_factors n
  have hfac : (2*n+2).factorial=(2*n+2)*(2*n+1).factorial :=
    Nat.factorial_succ (2*n+1)
  rw [hfac]
  push_cast
  have hpos : ((2*n+1).factorial:ℂ)≠0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  have hx : ((n:ℂ)+1)≠0 := by
    exact_mod_cast (show n+1≠0 by omega)
  have hden : ((2:ℂ)*n+2)*((2*n+1).factorial:ℂ)≠0 := by
    apply mul_ne_zero _ hpos
    exact_mod_cast (show 2*n+2≠0 by omega)
  push_cast at h
  field_simp
  rw [←h]

theorem transverse_zero (n : ℕ) : (transverse (n+1)).eval 0=0 := by simp [transverse]
theorem transverse_roots (n k : ℕ) (hk : 1≤k) (hkn : k≤n) :
    (transverse (n+1)).eval ((k:ℂ)^2)=0 := by simp [transverse,factor_root n k hk hkn]
theorem transverse_last_root (n : ℕ) :
    (transverse (n+1)).eval (((n+2:ℕ):ℂ)^2)=0 := by simp [transverse]
theorem transverse_missing (n : ℕ) :
    (transverse (n+1)).eval (((n+1:ℕ):ℂ)^2)= -1 := by
  simp only [transverse,eval_mul,eval_C,eval_X,eval_sub]
  have h := endpoint_factors n
  have hfac : (2*n+3).factorial=(2*n+3)*((2*n+2)*(2*n+1).factorial) := by
    rw [Nat.factorial_succ (2*n+2),Nat.factorial_succ (2*n+1)]
  rw [hfac]
  push_cast
  push_cast at h
  have hpos : ((2*n+1).factorial:ℂ)≠0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  have h2 : (2*(n:ℂ)+2)≠0 := by exact_mod_cast (show 2*n+2≠0 by omega)
  have h3 : (2*(n:ℂ)+3)≠0 := by exact_mod_cast (show 2*n+3≠0 by omega)
  field_simp
  rw [←h]
  ring

/-- Integer-shift Hurwitz continuation, by subtracting finitely many terms from the Riemann zeta.
Shift index q means conventional Hurwitz parameter M=q+1. -/
noncomputable def shiftedZeta (q : ℕ) (s : ℂ) : ℂ :=
  riemannZeta s - ∑ j ∈ range q, ((j+1:ℕ):ℂ)^(-s)

theorem zeta_even (i : ℕ) :
    riemannZeta (-2*(i:ℂ))= if i=0 then -1/2 else 0 := by
  cases i with
  | zero => simpa using riemannZeta_zero
  | succ n => simpa using riemannZeta_neg_two_mul_nat_add_one n

/-- P is the polynomial in ν², thus its monomials have even angular degrees. -/
noncomputable def zetaPolynomial (P : ℂ[X]) (q : ℕ) : ℂ :=
  ∑ i ∈ range (P.natDegree+1), P.coeff i * shiftedZeta q (-2*(i:ℂ))

theorem zeta_polynomial_formula (P : ℂ[X]) (q : ℕ) :
    zetaPolynomial P q = -P.eval 0/2 - ∑ j ∈ range q, P.eval (((j+1:ℕ):ℂ)^2) := by
  rw [zetaPolynomial]
  simp only [shiftedZeta,mul_sub,sum_sub_distrib,mul_sum]
  rw [sum_comm]
  have hz : (∑ i ∈ range (P.natDegree+1), P.coeff i*riemannZeta (-2*(i:ℂ))) =
      -P.eval 0/2 := by
    simp_rw [zeta_even,mul_ite,mul_zero]
    rw [sum_ite_eq' (range (P.natDegree+1)) 0]
    simp [Polynomial.coeff_zero_eq_eval_zero]
    ring
  rw [hz]
  congr 1
  apply sum_congr rfl
  intro j hj
  rw [Polynomial.eval_eq_sum,Polynomial.sum_over_range _ (fun _ => by simp)]
  apply sum_congr rfl
  intro i hi
  congr 1
  rw [show -(-2*(i:ℂ))=(2*i:ℕ) by push_cast; ring,Complex.cpow_natCast,pow_mul]

end TeoShell

namespace TeoShell

theorem scalar_missing_sum (n : ℕ) :
    (∑ j ∈ range n, (scalar n).eval (((j+1:ℕ):ℂ)^2))=0 :=
  sum_eq_zero (fun j hj => scalar_roots n (j+1) (by omega) (by have := mem_range.mp hj; omega))

theorem transverse_missing_sum (n : ℕ) :
    (∑ j ∈ range n, (transverse (n+1)).eval (((j+1:ℕ):ℂ)^2))=0 :=
  sum_eq_zero (fun j hj => transverse_roots n (j+1) (by omega) (by have := mem_range.mp hj; omega))

theorem scalar_zeta_dirichlet (n : ℕ) : zetaPolynomial (scalar n) n=0 := by
  rw [zeta_polynomial_formula,scalar_zero,scalar_missing_sum]
  ring

theorem scalar_zeta_neumann (n : ℕ) : zetaPolynomial (scalar n) (n+1)= -1 := by
  rw [zeta_polynomial_formula,scalar_zero,sum_range_succ,scalar_missing_sum,scalar_endpoint]
  ring

theorem transverse_zeta (n : ℕ) : zetaPolynomial (transverse n) (n+1)=1 := by
  cases n with
  | zero =>
    rw [zeta_polynomial_formula]
    norm_num [transverse]
  | succ n =>
    rw [zeta_polynomial_formula,transverse_zero,sum_range_succ,sum_range_succ,
      transverse_missing_sum,transverse_missing,transverse_last_root]
    ring

/-- The source's four c-hat_D expressions once the odd-index Debye sums vanish.
n corresponds to D=2n+4, and n+1 to the integer Hurwitz shift D/2 minus one. -/
noncomputable def constants (n : ℕ) : ℂ × ℂ × ℂ × ℂ :=
  (-zetaPolynomial (scalar n) n/2,
   zetaPolynomial (scalar n) (n+1)/2-1/2,
   -(zetaPolynomial (transverse n) (n+1)-zetaPolynomial (scalar n) (n+1))/2,
   (zetaPolynomial (transverse n) (n+1)-zetaPolynomial (scalar n) (n+1))/2)

theorem all_even_constants (n : ℕ) : constants n = (0,-1,-1,1) := by
  rw [constants,scalar_zeta_dirichlet,scalar_zeta_neumann,transverse_zeta]
  norm_num

end TeoShell

namespace TeoShell
/-- Actual angular polynomial has only even exponents; the source's Debye terms use odd ones. -/
theorem angular_odd_coeff (P : ℂ[X]) (k : ℕ) :
    (P.comp (X^2)).coeff (2*k+1)=0 := by
  rw [comp_eq_sum_left,Polynomial.sum_over_range _ (fun _ => by simp),finset_sum_coeff]
  apply sum_eq_zero
  intro i hi
  rw [←pow_mul,C_mul_X_pow_eq_monomial,coeff_monomial]
  have hn : 2*i≠2*k+1 := by omega
  simp [hn]

theorem angular_even_coeff (P : ℂ[X]) (k : ℕ) :
    (P.comp (X^2)).coeff (2*k)=P.coeff k := by
  rw [comp_eq_sum_left,Polynomial.sum_over_range _ (fun _ => by simp),finset_sum_coeff]
  simp_rw [←pow_mul,C_mul_X_pow_eq_monomial,coeff_monomial]
  have hterm : ∀ i : ℕ, (if 2*i=2*k then P.coeff i else 0) =
      if i=k then P.coeff i else 0 := by
    intro i
    simp
  simp_rw [hterm]
  by_cases hk : k∈range (P.natDegree+1)
  · rw [sum_ite_eq']
    simp [hk]
  · rw [sum_ite_eq']
    have hdeg : P.natDegree < k := by
      by_contra! h
      exact hk (mem_range.mpr (by omega))
    simp [hk,coeff_eq_zero_of_natDegree_lt hdeg]

end TeoShell

namespace TeoShell

theorem shiftedZeta_series (q : ℕ) (s : ℂ) (hs : 1<s.re) :
    shiftedZeta q s = ∑' j : ℕ, 1 / ((j+q+1:ℕ):ℂ)^s := by
  have hsum : Summable (fun j : ℕ => 1 / ((j+1:ℕ):ℂ)^s) :=
    (summable_nat_add_iff 1).mpr (Complex.summable_one_div_nat_cpow.mpr hs)
  have h := hsum.sum_add_tsum_nat_add q
  push_cast at h
  rw [←zeta_eq_tsum_one_div_nat_add_one_cpow hs] at h
  rw [shiftedZeta]
  have he : (∑ j ∈ range q, ((j+1:ℕ):ℂ)^(-s)) =
      ∑ j ∈ range q, 1 / ((j+1:ℕ):ℂ)^s := by
    apply sum_congr rfl
    intro j hj
    rw [Complex.cpow_neg,one_div]
  rw [he]
  push_cast
  linear_combination -h

end TeoShell

namespace TeoShell

/-- Symmetric factorial digit split, now at every nonnegative angular mode. -/
theorem paired_factorial_product (n l : ℕ) :
    ((l+n+1:ℕ):ℂ) * (squaredFactors n).eval (((l+n+1:ℕ):ℂ)^2) =
      ∏ i ∈ range (2*n+1), ((l+i+1:ℕ):ℂ) := by
  rw [eval_factors]
  have hsplit : (∏ i ∈ range n, ((((l+n+1:ℕ):ℂ)^2)-((i+1:ℕ):ℂ)^2)) =
      (∏ i ∈ range n, (((l+n+1:ℕ):ℂ)-((i+1:ℕ):ℂ))) *
      (∏ i ∈ range n, (((l+n+1:ℕ):ℂ)+((i+1:ℕ):ℂ))) := by
    rw [←prod_mul_distrib]
    apply prod_congr rfl
    intro i hi
    ring
  rw [hsplit]
  have hleft : (∏ i ∈ range n, (((l+n+1:ℕ):ℂ)-((i+1:ℕ):ℂ))) =
      ∏ i ∈ range n, ((l+i+1:ℕ):ℂ) := by
    rw [←prod_range_reflect (fun i : ℕ => ((l+i+1:ℕ):ℂ))]
    apply prod_congr rfl
    intro i hi
    have hi' := mem_range.mp hi
    push_cast [Nat.cast_sub (by omega : i≤n-1),Nat.cast_sub (by omega : 1≤n)]
    ring
  rw [hleft]
  rw [show 2*n+1=(n+1)+n by omega]
  conv_rhs => rw [prod_range_add,prod_range_succ]
  rw [←mul_assoc, mul_comm (((l+n+1:ℕ):ℂ)) (∏ i ∈ range n, ((l+i+1:ℕ):ℂ))]
  congr 1
  apply prod_congr rfl
  intro i hi
  push_cast
  ring

theorem factorial_product (l k : ℕ) :
    (l.factorial:ℂ) * (∏ i ∈ range k, ((l+i+1:ℕ):ℂ)) = ((l+k).factorial:ℂ) := by
  rw [Nat.factorial_eq_prod_range_add_one l,Nat.factorial_eq_prod_range_add_one (l+k)]
  push_cast
  conv_rhs => rw [prod_range_add]
  simp [Nat.cast_add]

theorem scalar_multiplicity (n l : ℕ) :
    (scalar n).eval (((l+n+1:ℕ):ℂ)^2) =
    ((2*l+2*n+2:ℕ):ℂ)*((l+2*n+1).factorial:ℂ)/
      (((2*n+2).factorial:ℂ)*(l.factorial:ℂ)) := by
  simp only [scalar,eval_mul,eval_C,eval_X]
  have h := paired_factorial_product n l
  have hf := factorial_product l (2*n+1)
  rw [←h] at hf
  have hn : ((2*n+2).factorial:ℂ)≠0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  have hl : (l.factorial:ℂ)≠0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  rw [show l+2*n+1=l+(2*n+1) by omega,←hf]
  push_cast
  field_simp

theorem transverse_multiplicity_large (n l : ℕ) :
    (transverse (n+1)).eval (((l+n+2:ℕ):ℂ)^2) =
    ((l:ℂ)*(l+2*n+4)*(2*l+2*n+4))*((l+2*n+2).factorial:ℂ)/
      (((2*n+3).factorial:ℂ)*((l+1).factorial:ℂ)) := by
  simp only [transverse,eval_mul,eval_C,eval_X,eval_sub]
  have h := paired_factorial_product n (l+1)
  rw [show l+1+n+1=l+n+2 by omega] at h
  have hf := factorial_product (l+1) (2*n+1)
  rw [←h,show l+1+(2*n+1)=l+2*n+2 by omega] at hf
  rw [←hf]
  have hn : ((2*n+3).factorial:ℂ)≠0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  have hl : ((l+1).factorial:ℂ)≠0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  push_cast
  field_simp
  ring

theorem transverse_multiplicity_four (l : ℕ) :
    (transverse 0).eval (((l+1:ℕ):ℂ)^2) =
    ((l:ℂ)*(l+2)*(2*l+2))*(l.factorial:ℂ)/((l+1).factorial:ℂ) := by
  simp only [transverse,eval_mul,eval_C,eval_sub,eval_X,eval_one]
  rw [Nat.factorial_succ]
  push_cast
  have hl : (l.factorial:ℂ)≠0 := by exact_mod_cast (Nat.factorial_ne_zero _)
  have hl' : (l:ℂ)+1≠0 := by exact_mod_cast (show l+1≠0 by omega)
  field_simp
  ring

end TeoShell

namespace TeoShell

theorem zeta_sub (P Q : ℂ[X]) (q : ℕ) :
    zetaPolynomial (P-Q) q = zetaPolynomial P q-zetaPolynomial Q q := by
  simp only [zeta_polynomial_formula,eval_sub,sum_sub_distrib]
  ring

/-- Finite sum in the actual angular index j of Section IV. -/
noncomputable def angularZeta (P : ℂ[X]) (q d : ℕ) : ℂ :=
  ∑ j ∈ range (2*d+1), (P.comp (X^2)).coeff j * shiftedZeta q (-(j:ℂ))

theorem angular_zeta_split (P : ℂ[X]) (q d : ℕ) :
    angularZeta P q d = ∑ i ∈ range (d+1), P.coeff i * shiftedZeta q (-2*(i:ℂ)) := by
  induction d with
  | zero => simp [angularZeta,angular_even_coeff P 0]
  | succ d ih =>
    rw [angularZeta,show 2*(d+1)+1=2*d+1+1+1 by omega,sum_range_succ,sum_range_succ]
    rw [angular_odd_coeff,show 2*d+1+1=2*(d+1) by omega,angular_even_coeff]
    rw [←angularZeta,ih]
    conv_rhs => rw [sum_range_succ]
    rw [zero_mul,add_zero]
    congr 2
    push_cast
    ring_nf

theorem angular_zeta_exact (P : ℂ[X]) (q d : ℕ) (hd : P.natDegree≤d) :
    angularZeta P q d = zetaPolynomial P q := by
  rw [angular_zeta_split,zetaPolynomial]
  rw [←Polynomial.sum_over_range' P (f:=fun i a=>a*shiftedZeta q (-2*(i:ℂ))) (fun i => by simp) (d+1) (by omega),
      ←Polynomial.sum_over_range P (f:=fun i a=>a*shiftedZeta q (-2*(i:ℂ))) (fun i => by simp)]

end TeoShell

namespace TeoShell

theorem factors_degree (n : ℕ) : (squaredFactors n).natDegree≤n := by
  rw [squaredFactors]
  apply (natDegree_prod_le _ _).trans
  simp only [natDegree_X_sub_C,sum_const,card_range,nsmul_one]
  exact le_rfl

theorem scalar_degree (n : ℕ) : (scalar n).natDegree≤n+1 := by
  let q : ℂ[X] := C (2/((2*n+2).factorial:ℂ))
  change (q*X*squaredFactors n).natDegree≤n+1
  have h : (q*X*squaredFactors n).natDegree≤(q*X).natDegree+(squaredFactors n).natDegree := natDegree_mul_le
  have h' : (q*X).natDegree≤q.natDegree+X.natDegree := natDegree_mul_le
  have hq : q.natDegree=0 := natDegree_C _
  rw [hq,natDegree_X] at h'
  have hf := factors_degree n
  omega

theorem transverse_degree (n : ℕ) : (transverse n).natDegree≤n+1 := by
  cases n with
  | zero =>
    rw [transverse]
    apply natDegree_mul_le.trans
    have h : (X-(1:ℂ[X])).natDegree=1 := by
      rw [←C_1,natDegree_X_sub_C]
    simp [h]
  | succ n =>
    let q : ℂ[X] := C (2/((2*n+3).factorial:ℂ))
    let p : ℂ[X] := X-C (((n+2:ℕ):ℂ)^2)
    change (q*X*p*squaredFactors n).natDegree≤n+1+1
    have h : (q*X*p*squaredFactors n).natDegree≤(q*X*p).natDegree+(squaredFactors n).natDegree := natDegree_mul_le
    have h' : (q*X*p).natDegree≤(q*X).natDegree+p.natDegree := natDegree_mul_le
    have h'' : (q*X).natDegree≤q.natDegree+X.natDegree := natDegree_mul_le
    have hq : q.natDegree=0 := natDegree_C _
    have hp : p.natDegree=1 := natDegree_X_sub_C _
    rw [hq,natDegree_X] at h''
    rw [hp] at h'
    have hf := factors_degree n
    omega

/-- Literal source angular-index truncated zeta sums (through D−2=2n+2)
give the four stated coefficients. The separate −1/2 is the source's exceptional N channel. -/
theorem literal_source_constants (n : ℕ) :
    (-angularZeta (scalar n) n (n+1)/2,
      angularZeta (scalar n) (n+1) (n+1)/2-1/2,
      -angularZeta (transverse n-scalar n) (n+1) (n+1)/2,
      angularZeta (transverse n-scalar n) (n+1) (n+1)/2) =
    ((0:ℂ),-1,-1,1) := by
  have hd : (transverse n-scalar n).natDegree≤n+1 :=
    (natDegree_sub_le _ _).trans (max_le (transverse_degree n) (scalar_degree n))
  rw [angular_zeta_exact _ _ _ (scalar_degree n),angular_zeta_exact _ _ _ (scalar_degree n),
     angular_zeta_exact _ _ _ hd,zeta_sub,scalar_zeta_dirichlet,scalar_zeta_neumann,transverse_zeta]
  norm_num

end TeoShell

#print axioms TeoShell.eval_factors
#print axioms TeoShell.factor_root
#print axioms TeoShell.endpoint_factors
#print axioms TeoShell.scalar_zero
#print axioms TeoShell.scalar_roots
#print axioms TeoShell.scalar_endpoint
#print axioms TeoShell.transverse_zero
#print axioms TeoShell.transverse_roots
#print axioms TeoShell.transverse_last_root
#print axioms TeoShell.transverse_missing
#print axioms TeoShell.zeta_even
#print axioms TeoShell.zeta_polynomial_formula
#print axioms TeoShell.scalar_missing_sum
#print axioms TeoShell.transverse_missing_sum
#print axioms TeoShell.scalar_zeta_dirichlet
#print axioms TeoShell.scalar_zeta_neumann
#print axioms TeoShell.transverse_zeta
#print axioms TeoShell.all_even_constants
#print axioms TeoShell.angular_odd_coeff
#print axioms TeoShell.angular_even_coeff
#print axioms TeoShell.shiftedZeta_series
#print axioms TeoShell.paired_factorial_product
#print axioms TeoShell.factorial_product
#print axioms TeoShell.scalar_multiplicity
#print axioms TeoShell.transverse_multiplicity_large
#print axioms TeoShell.transverse_multiplicity_four
#print axioms TeoShell.zeta_sub
#print axioms TeoShell.angular_zeta_split
#print axioms TeoShell.angular_zeta_exact
#print axioms TeoShell.factors_degree
#print axioms TeoShell.scalar_degree
#print axioms TeoShell.transverse_degree
#print axioms TeoShell.literal_source_constants
