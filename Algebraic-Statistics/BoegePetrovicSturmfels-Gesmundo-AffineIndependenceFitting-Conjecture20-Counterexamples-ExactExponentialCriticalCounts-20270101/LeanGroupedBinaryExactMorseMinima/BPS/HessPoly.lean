import BPS.GroupedTensor
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Algebra.Polynomial.BigOperators
open scoped BigOperators
open Polynomial
namespace BPS
 
@[local simp] theorem one_coeff_one : (1:ℝ[X]).coeff 1=0 := by norm_num [Polynomial.coeff_one]
@[local simp] theorem one_coeff_two : (1:ℝ[X]).coeff 2=0 := by norm_num [Polynomial.coeff_one]

theorem coeff_mul_one_real (a b : ℝ[X]) :
    (a*b).coeff 1=a.coeff 0*b.coeff 1+a.coeff 1*b.coeff 0 := by
  rw [Polynomial.coeff_mul]
  norm_num [Finset.Nat.antidiagonal_succ]

theorem coeff_mul_two_real (a b : ℝ[X]) :
    (a*b).coeff 2=a.coeff 0*b.coeff 2+a.coeff 1*b.coeff 1+a.coeff 2*b.coeff 0 := by
  rw [Polynomial.coeff_mul]
  norm_num [Finset.Nat.antidiagonal_succ]
  ring

theorem normalized_prod_coeffs {ι : Type*} (s : Finset ι) (p : ι→ℝ[X])
    (h0 : ∀i∈s,(p i).coeff 0=1) :
    (∏ i∈s,p i).coeff 0=1 ∧
    (∏ i∈s,p i).coeff 1=∑ i∈s,(p i).coeff 1 ∧
    (∏ i∈s,p i).coeff 2=(∑ i∈s,(p i).coeff 2)+
      (((∑ i∈s,(p i).coeff 1)^2)-(∑ i∈s,((p i).coeff 1)^2))/2 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    have hs : ∀j∈s,(p j).coeff 0=1 := fun j hj=>h0 j (Finset.mem_insert_of_mem hj)
    have H := ih hs
    have h := h0 i (Finset.mem_insert_self _ _)
    rw [Finset.prod_insert hi,Polynomial.mul_coeff_zero,h,H.1,mul_one]
    rw [coeff_mul_one_real,coeff_mul_two_real,h,H.1,H.2.1,H.2.2]
    simp only [Finset.sum_insert hi,one_mul,mul_one]
    refine ⟨trivial,by ring,?_⟩
    ring

noncomputable def normalizePoly (p : ℝ[X]) := C ((p.coeff 0)⁻¹)*p

theorem normalizePoly_coeff (p : ℝ[X]) (n : ℕ) :
    (normalizePoly p).coeff n=p.coeff n/p.coeff 0 := by
  unfold normalizePoly
  rw [Polynomial.coeff_C_mul,div_eq_mul_inv,mul_comm]

theorem general_prod_coeff_two {ι : Type*} (s : Finset ι) (p : ι→ℝ[X])
    (h0 : ∀i∈s,(p i).coeff 0≠0) :
    (∏ i∈s,p i).coeff 2=(∏ i∈s,(p i).coeff 0)*
      ((∑ i∈s,(p i).coeff 2/(p i).coeff 0)+
       (((∑ i∈s,(p i).coeff 1/(p i).coeff 0)^2)-
        (∑ i∈s,((p i).coeff 1/(p i).coeff 0)^2))/2) := by
  have hn (i : ι) (hi : i∈s) : (normalizePoly (p i)).coeff 0=1 := by
    rw [normalizePoly_coeff,div_self (h0 i hi)]
  have he : (∏ i∈s,p i) = C (∏ i∈s,(p i).coeff 0)*(∏ i∈s,normalizePoly (p i)) := by
    rw [map_prod,←Finset.prod_mul_distrib]
    apply Finset.prod_congr rfl
    intro i hi
    unfold normalizePoly
    rw [←mul_assoc,←C_mul,mul_inv_cancel₀ (h0 i hi),map_one,one_mul]
  rw [he,Polynomial.coeff_C_mul,(normalized_prod_coeffs _ _ hn).2.2]
  simp only [normalizePoly_coeff]

noncomputable def lineP (x v : ℝ) : ℝ[X] := C x+C v*X
noncomputable def qP (x v : ℝ) : ℝ[X] := 1+(lineP x v)^2
noncomputable def NP (s a b c : ℝ) : ℝ[X] := qP s a*qP s b*qP s c
noncomputable def HP (t s a b c : ℝ) : ℝ[X] :=
    1+C t*(lineP s a*lineP s b+lineP s a*lineP s c+lineP s b*lineP s c)

def S (a b c : ℝ) := a+b+c
def T (a b c : ℝ) := a^2+b^2+c^2
def U (a b c : ℝ) := a*b+a*c+b*c

theorem line_coeff_zero (x v : ℝ) : (lineP x v).coeff 0=x := by simp [lineP]
theorem line_coeff_one (x v : ℝ) : (lineP x v).coeff 1=v := by simp [lineP]
theorem line_coeff_two (x v : ℝ) : (lineP x v).coeff 2=0 := by simp [lineP]

theorem qP_coeff_zero (x v : ℝ) : (qP x v).coeff 0=q x := by simp [qP,lineP,pow_two,Polynomial.mul_coeff_zero,q]
theorem qP_coeff_one (x v : ℝ) : (qP x v).coeff 1=2*x*v := by
  simp [qP,pow_two,coeff_mul_one_real,line_coeff_zero,line_coeff_one]; ring
theorem qP_coeff_two (x v : ℝ) : (qP x v).coeff 2=v^2 := by
  simp [qP,pow_two,coeff_mul_two_real,line_coeff_zero,line_coeff_one,line_coeff_two]

theorem NP_coeff_zero (s a b c : ℝ) : (NP s a b c).coeff 0=q s^3 := by simp [NP,Polynomial.mul_coeff_zero,qP_coeff_zero,pow_succ]
theorem NP_coeff_one (s a b c : ℝ) : (NP s a b c).coeff 1=2*s*(q s)^2*S a b c := by
  simp [NP,coeff_mul_one_real,Polynomial.mul_coeff_zero,qP_coeff_zero,qP_coeff_one,S]
  ring
theorem NP_coeff_two (s a b c : ℝ) : (NP s a b c).coeff 2=(q s)^2*T a b c+4*s^2*q s*U a b c := by
  simp [NP,coeff_mul_two_real,coeff_mul_one_real,Polynomial.mul_coeff_zero,qP_coeff_zero,qP_coeff_one,qP_coeff_two,T,U]
  ring

theorem HP_coeff_zero (t s a b c : ℝ) : (HP t s a b c).coeff 0=Hq t (q s) := by
  simp [HP,Polynomial.mul_coeff_zero,Polynomial.coeff_add,line_coeff_zero,Hq,q]
  ring
theorem HP_coeff_one (t s a b c : ℝ) : (HP t s a b c).coeff 1=2*t*s*S a b c := by
  simp [HP,Polynomial.coeff_C_mul,Polynomial.coeff_add,coeff_mul_one_real,line_coeff_zero,line_coeff_one,S]
  ring
theorem HP_coeff_two (t s a b c : ℝ) : (HP t s a b c).coeff 2=t*U a b c := by
  simp [HP,Polynomial.coeff_C_mul,Polynomial.coeff_add,coeff_mul_two_real,line_coeff_zero,line_coeff_one,line_coeff_two,U]

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
noncomputable def directionP (t : ℝ) (s a b c : ι→ℝ) : ℝ[X] :=
  (∏ i,NP (s i) (a i) (b i) (c i))-C 2*(∏ i,HP t (s i) (a i) (b i) (c i))

omit [DecidableEq ι] in
theorem directionP_eval (t : ℝ) (s a b c : ι→ℝ) (u : ℝ) :
    (directionP t s a b c).eval u=
      groupObjective t (fun i=>s i+u*a i) (fun i=>s i+u*b i) (fun i=>s i+u*c i) := by
  unfold directionP groupObjective
  simp only [Polynomial.eval_sub,Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_prod]
  congr 1
  · apply Finset.prod_congr rfl
    intro i _
    simp [NP,qP,lineP,Polynomial.eval_mul,Polynomial.eval_add,Polynomial.eval_pow,N,q]; ring
  · congr 1
    apply Finset.prod_congr rfl
    intro i _
    simp only [HP,lineP,Polynomial.eval_mul,Polynomial.eval_add,Polynomial.eval_C,Polynomial.eval_X,Polynomial.eval_one,H]; ring

noncomputable def directionalHessian (t : ℝ) (s a b c : ι→ℝ) : ℝ :=
  deriv (fun u=>deriv (fun v=>groupObjective t (fun i=>s i+v*a i) (fun i=>s i+v*b i) (fun i=>s i+v*c i)) u) 0

omit [DecidableEq ι] in
theorem directional_Hessian_coeff (t : ℝ) (s a b c : ι→ℝ) :
    directionalHessian t s a b c=2*(directionP t s a b c).coeff 2 := by
  unfold directionalHessian
  simp_rw [←directionP_eval]
  have he : (fun u=>deriv (fun v=>(directionP t s a b c).eval v) u)=
    fun u=>(directionP t s a b c).derivative.eval u := funext (fun u=>((directionP t s a b c).hasDerivAt u).deriv)
  rw [he,((directionP t s a b c).derivative.hasDerivAt 0).deriv,←Polynomial.coeff_zero_eq_eval_zero,Polynomial.coeff_derivative,Polynomial.coeff_derivative]
  norm_num; ring

end BPS

#print axioms BPS.one_coeff_one
#print axioms BPS.one_coeff_two
#print axioms BPS.coeff_mul_one_real
#print axioms BPS.coeff_mul_two_real
#print axioms BPS.normalized_prod_coeffs
#print axioms BPS.normalizePoly_coeff
#print axioms BPS.general_prod_coeff_two
#print axioms BPS.line_coeff_zero
#print axioms BPS.line_coeff_one
#print axioms BPS.line_coeff_two
#print axioms BPS.qP_coeff_zero
#print axioms BPS.qP_coeff_one
#print axioms BPS.qP_coeff_two
#print axioms BPS.NP_coeff_zero
#print axioms BPS.NP_coeff_one
#print axioms BPS.NP_coeff_two
#print axioms BPS.HP_coeff_zero
#print axioms BPS.HP_coeff_one
#print axioms BPS.HP_coeff_two
#print axioms BPS.directionP_eval
#print axioms BPS.directional_Hessian_coeff
