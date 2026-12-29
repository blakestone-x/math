import PathPolynomial
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
namespace Tutte
open Matrix Complex
open scoped BigOperators

abbrev M2 := Matrix (Fin 2) (Fin 2) ℂ

def S (x:ℂ):M2:=!![x,0;1,1]
def P (s y:ℂ):M2:=!![s,1;0,s+y-1]
def R (y:ℂ):M2:=!![y,0;1,1+y]
def U (a:ℂ):M2:=!![1,a;0,1]

def Lox (M:M2):Prop:=
  ∃ a b:ℂ,a+b=M.trace ∧ a*b=M.det ∧ a≠0 ∧ b≠0 ∧ normSq a≠normSq b

theorem spectral_exists (M:M2) (hd:M.det≠0):
    ∃ a b:ℂ,a+b=M.trace ∧ a*b=M.det ∧ a≠0 ∧ b≠0 := by
  obtain ⟨r,hr⟩:=IsAlgClosed.exists_pow_nat_eq (M.trace^2-4*M.det) (n:=2) (by decide)
  let a:ℂ:=(M.trace+r)/2
  let b:ℂ:=(M.trace-r)/2
  have he:a+b=M.trace:=by dsimp [a,b]; ring
  have hp:a*b=M.det:=by dsimp [a,b]; linear_combination -hr/4
  exact ⟨a,b,he,hp,by intro h; rw [h,zero_mul] at hp; exact hd hp.symm,
    by intro h; rw [h,mul_zero] at hp; exact hd hp.symm⟩

theorem equal_modulus_trace (a b:ℂ) (ha:a≠0) (hb:b≠0) (he:normSq a=normSq b) :
    ((a+b)^2/(a*b)).im=0 ∧ 0≤((a+b)^2/(a*b)).re ∧ ((a+b)^2/(a*b)).re≤4 := by
  let z:=a/b
  have hz:normSq z=1:=by dsimp [z]; rw [normSq_div,he,div_self (mt normSq_eq_zero.mp hb)]
  have hi:z⁻¹=star z:=by rw [Complex.inv_def,hz]; simp
  have hquot:(a+b)^2/(a*b)=2+z+z⁻¹:=by dsimp [z]; field_simp; ring
  have hz' : z.re*z.re+z.im*z.im=1:=by simpa [normSq] using hz
  have hbound : -1≤z.re ∧ z.re≤1 := by constructor <;> nlinarith [sq_nonneg z.im]
  rw [hquot,hi]
  simp
  constructor <;> linarith [hbound.1,hbound.2]

theorem lox_of_trace_ratio (M:M2) (hd:M.det≠0)
    (h: (M.trace^2/M.det).im≠0 ∨ (M.trace^2/M.det).re<0 ∨ 4<(M.trace^2/M.det).re):
    Lox M := by
  obtain ⟨a,b,ht,hp,ha,hb⟩:=spectral_exists M hd
  refine ⟨a,b,ht,hp,ha,hb,?_⟩
  intro he
  have hgood:=equal_modulus_trace a b ha hb he
  rw [ht,hp] at hgood
  rcases h with h|h|h
  · exact h hgood.1
  · linarith [hgood.2.1]
  · linarith [hgood.2.2]

theorem S_lox (x:ℂ) (hx:x≠0) (hn:normSq x≠1):Lox (S x) := by
  exact ⟨x,1,by simp [S,trace_fin_two_of],by simp [S,det_fin_two_of],hx,one_ne_zero,by simpa using hn⟩

theorem P_lox (s y:ℂ) (hs:s≠0) (ht:s+y-1≠0)
    (hn:normSq s≠normSq (s+y-1)):Lox (P s y) := by
  exact ⟨s,s+y-1,by simp [P,trace_fin_two_of],by simp [P,det_fin_two_of],hs,ht,hn⟩

theorem R_lox (y:ℂ) (hy:y≠0) (h1:1+y≠0)
    (hn:normSq y≠normSq (1+y)):Lox (R y) := by
  exact ⟨y,1+y,by simp [R,trace_fin_two_of],by simp [R,det_fin_two_of],hy,h1,hn⟩

theorem PS_trace (x s y:ℂ) : (P s y*S x).trace=s*x+s+y := by
  rw [trace_fin_two]
  simp [P,S,mul_apply,Fin.sum_univ_two]
  ring

theorem PS_det (x s y:ℂ) : (P s y*S x).det=s*(s+y-1)*x := by
  simp [P,S,det_fin_two_of]
  ring

theorem PR_trace (s y:ℂ) : (P s y*R y).trace=s*y+1+(s+y-1)*(1+y) := by
  rw [trace_fin_two]
  simp [P,R,mul_apply,Fin.sum_univ_two]

theorem PR_det (s y:ℂ) : (P s y*R y).det=s*(s+y-1)*y*(1+y) := by
  simp [P,R,det_fin_two_of]
  ring

theorem US_trace (a x:ℂ) : (U a*S x).trace=x+a+1 := by
  rw [trace_fin_two]
  simp [U,S,mul_apply,Fin.sum_univ_two]

theorem US_det (a x:ℂ) : (U a*S x).det=x := by simp [U,S,det_fin_two_of]

theorem mixed_minus_one (y:ℂ) (hy:y≠0) (hn:y.im≠0): Lox (P 1 y*S (-1)) := by
  apply lox_of_trace_ratio
  · rw [PS_det]; simpa using hy
  · left
    rw [PS_trace,PS_det]
    have he:((1:ℂ)*(-1)+1+y)^2/(1*(1+y-1)*(-1))=-y:=by field_simp [hy]; ring
    rw [he]
    simpa using hn

theorem cubic_singular_first (x:ℂ) (hc:x^2+x+1=0) (hx:x≠0) (hi:x.im≠0):
    Lox (P (1+x) 0*S x) := by
  have ht:(P (1+x) 0*S x).trace=x:=by rw [PS_trace]; linear_combination hc
  have hd:(P (1+x) 0*S x).det= -x:=by rw [PS_det]; linear_combination x*hc
  apply lox_of_trace_ratio
  · rw [hd]; simpa using hx
  · left; rw [ht,hd]
    have he:x^2/(-x)=-x:=by field_simp
    rw [he]; simpa using hi

theorem cubic_singular_second (x:ℂ) (hc:x^2+x+1=0) (hx:x≠0) (hi:x.im≠0):
    Lox (P 1 (-x)*S x) := by
  have ht:(P 1 (-x)*S x).trace=1:=by rw [PS_trace]; ring
  have hd:(P 1 (-x)*S x).det= -(x^2):=by rw [PS_det]; ring
  have h3:x^3=1:=by linear_combination (x-1)*hc
  apply lox_of_trace_ratio
  · rw [hd]; exact neg_ne_zero.mpr (pow_ne_zero _ hx)
  · left; rw [ht,hd]
    have he:(1:ℂ)^2/(-(x^2))=-x:=by field_simp; linear_combination h3
    rw [he]; simpa using hi

theorem cubic_zero_x (y:ℂ) (hc:y^2+y+1=0) (hy:y≠0) (hi:y.im≠0):
    Lox (P 1 y*R y) := by
  have ht:(P 1 y*R y).trace=y:=by rw [PR_trace]; linear_combination hc
  have hd:(P 1 y*R y).det= -y:=by rw [PR_det]; linear_combination y*hc
  apply lox_of_trace_ratio
  · rw [hd]; simpa using hy
  · left; rw [ht,hd]
    have he:y^2/(-y)=-y:=by field_simp
    rw [he]; simpa using hi

theorem one_one : Lox (P 3 1*S 1) := by
  apply lox_of_trace_ratio
  · rw [PS_det]; norm_num
  · right; right
    rw [PS_trace,PS_det]
    norm_num [Complex.div_re,Complex.normSq]

end Tutte

#print axioms Tutte.M2
#print axioms Tutte.S
#print axioms Tutte.P
#print axioms Tutte.R
#print axioms Tutte.U
#print axioms Tutte.Lox
#print axioms Tutte.spectral_exists
#print axioms Tutte.equal_modulus_trace
#print axioms Tutte.lox_of_trace_ratio
#print axioms Tutte.S_lox
#print axioms Tutte.P_lox
#print axioms Tutte.R_lox
#print axioms Tutte.PS_trace
#print axioms Tutte.PS_det
#print axioms Tutte.PR_trace
#print axioms Tutte.PR_det
#print axioms Tutte.US_trace
#print axioms Tutte.US_det
#print axioms Tutte.mixed_minus_one
#print axioms Tutte.cubic_singular_first
#print axioms Tutte.cubic_singular_second
#print axioms Tutte.cubic_zero_x
#print axioms Tutte.one_one
