import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Roots
noncomputable section
namespace DujellaRegular
open Polynomial
variable {R:Type*} [CommRing R] [IsDomain R] [CharZero R]
def IsDQuad (z:R) (q:Fin 4→R) : Prop :=
    Function.Injective q ∧ (∀ i,q i≠0) ∧ ∀ i j,i≠j→IsSquare (q i*q j+z)
def regular (u v r:R) : Fin 4→R := ![u,v,u+v+2*r,u+4*v+4*r]
theorem six_squares (z e f u v r s:R)
    (huv:u*v+z=r^2) (hef:e*f=3*z)
    (hsum:e+f=2*u+4*r) (hdiff:f-e=2*s) :
    u*v+z=r^2 ∧
    u*(u+v+2*r)+z=(u+r)^2 ∧
    v*(u+v+2*r)+z=(v+r)^2 ∧
    v*(u+4*v+4*r)+z=(2*v+r)^2 ∧
    (u+v+2*r)*(u+4*v+4*r)+z=(u+2*v+3*r)^2 ∧
    u*(u+4*v+4*r)+z=s^2 := by
  have h1 : (e+f)^2=4*(u+2*r)^2 := by rw [hsum];ring
  have h2 : (f-e)^2=4*s^2 := by rw [hdiff];ring
  have h3 : 4*((u+2*r)^2-3*z-s^2)=0 := by linear_combination -h1+h2+4*hef
  have h4 : (u+2*r)^2-3*z-s^2=0 := (mul_eq_zero.1 h3).resolve_left (by norm_num)
  refine ⟨huv,?_,?_,?_,?_,?_⟩ <;> first | linear_combination huv | linear_combination 9*huv | linear_combination h4+4*huv
theorem regular_quad (z e f u v r s:R)
    (huv:u*v+z=r^2) (hef:e*f=3*z)
    (hsum:e+f=2*u+4*r) (hdiff:f-e=2*s)
    (hinj:Function.Injective (regular u v r)) (hn:∀ i,regular u v r i≠0) :
    IsDQuad z (regular u v r) := by
  refine ⟨hinj,hn,?_⟩
  rcases six_squares z e f u v r s huv hef hsum hdiff with ⟨h1,h2,h3,h4,h5,h6⟩
  intro i j hij
  wlog hlt:i<j generalizing i j
  · rw [mul_comm]
    exact this j i hij.symm (lt_of_le_of_ne (le_of_not_gt hlt) hij.symm)
  fin_cases i <;> fin_cases j <;> norm_num at hlt <;>
    first
    | exact ⟨r,by simpa [regular,pow_two] using h1⟩
    | exact ⟨u+r,by simpa [regular,pow_two] using h2⟩
    | exact ⟨v+r,by simpa [regular,pow_two] using h3⟩
    | exact ⟨2*v+r,by simpa [regular,pow_two] using h4⟩
    | exact ⟨u+2*v+3*r,by simpa [regular,pow_two] using h5⟩
    | exact ⟨s,by simpa [regular,pow_two] using h6⟩
omit [CharZero R] in
theorem quad_scale (z c:R) (q:Fin 4→R) (hc:c≠0) (h:IsDQuad z q) :
    IsDQuad (c^2*z) (fun i=>c*q i) := by
  refine ⟨fun i j he=>h.1 (mul_left_cancel₀ hc he),fun i=>mul_ne_zero hc (h.2.1 i),?_⟩
  intro i j hij
  obtain ⟨s,hs⟩:=h.2.2 i j hij
  refine ⟨c*s,?_⟩
  calc c*q i*(c*q j)+c^2*z=c^2*(q i*q j+z) := by ring
    _=c^2*(s*s) := by rw [hs]
    _=(c*s)*(c*s) := by ring
section Nondegenerate
variable {K:Type*} [Field K] [CharZero K]
def coefficients (a b u:K) : Fin 10→K×K×K :=
  let c:=a^2/u
  let d:=(2*a*b-1)/u
  let e:=b^2/u
  ![(0,0,u),(c,d,e),(c,d+2*a,e+u+2*b),(4*c,4*d+4*a,4*e+u+4*b),
    (-c,-d,u-e),(-c,-d-2*a,-e-2*b),(-4*c,-4*d-4*a,-4*e-4*b),
    (0,-2*a,-u-2*b),(-3*c,-3*d-4*a,-3*e-u-4*b),(-3*c,-3*d-2*a,-3*e-2*b)]
def quadratic (a b c:K) : K[X] := C a*X^2+C b*X^1+C c
def obstructions (a b u:K) (i:Fin 10) : K[X] :=
    quadratic (coefficients a b u i).1 (coefficients a b u i).2.1 (coefficients a b u i).2.2
omit [CharZero K] in
theorem quad_coeff0 (a b c:K) : (quadratic a b c).coeff 0=c := by
  simp only [quadratic,coeff_add,coeff_C_mul_X_pow,coeff_C];norm_num
omit [CharZero K] in
theorem quad_coeff1 (a b c:K) : (quadratic a b c).coeff 1=b := by
  simp only [quadratic,coeff_add,coeff_C_mul_X_pow,coeff_C];norm_num
omit [CharZero K] in
theorem quad_coeff2 (a b c:K) : (quadratic a b c).coeff 2=a := by
  simp only [quadratic,coeff_add,coeff_C_mul_X_pow,coeff_C];norm_num
omit [CharZero K] in
theorem quadratic_degree (a b c:K) : (quadratic a b c).natDegree≤2 := by
  apply natDegree_le_iff_coeff_eq_zero.2
  intro n hn
  simp only [quadratic,coeff_add,coeff_C_mul_X_pow,coeff_C]
  simp [show n≠2 by omega,show n≠1 by omega,show n≠0 by omega]
omit [CharZero K] in
theorem obs_degree (a b u:K) (i:Fin 10) : (obstructions a b u i).natDegree≤2 :=
    quadratic_degree _ _ _
theorem obs_nonzero (a b u:K) (ha:a≠0) (hu:u≠0) (i:Fin 10) : obstructions a b u i≠0 := by
  have h2 : (2:K)≠0 := by norm_num
  have h3 : (3:K)≠0 := by norm_num
  have h4 : (4:K)≠0 := by norm_num
  by_cases h0:i=0
  · subst i
    intro h
    have hh:=congrArg (fun p:K[X]=>p.coeff 0) h
    change (obstructions a b u 0).coeff 0=(0:K[X]).coeff 0 at hh
    rw [obstructions,quad_coeff0,coeff_zero] at hh
    exact hu hh
  by_cases h7:i=7
  · subst i
    intro h
    have hh:=congrArg (fun p:K[X]=>p.coeff 1) h
    change (obstructions a b u 7).coeff 1=(0:K[X]).coeff 1 at hh
    rw [obstructions,quad_coeff1,coeff_zero] at hh
    exact (mul_ne_zero (neg_ne_zero.2 h2) ha) hh
  intro h
  have hh:=congrArg (fun p:K[X]=>p.coeff 2) h
  change (obstructions a b u i).coeff 2=(0:K[X]).coeff 2 at hh
  rw [obstructions,quad_coeff2,coeff_zero] at hh
  fin_cases i <;> simp [coefficients,ha,hu,h3,h4] at hh h0 h7
def badSet (a b u:K) : Finset K := by classical exact (∏ i:Fin 10,obstructions a b u i).roots.toFinset
theorem badSet_card (a b u:K) (ha:a≠0) (hu:u≠0) : (badSet a b u).card≤20 := by
  classical
  have hp : (∏ i:Fin 10,obstructions a b u i)≠0 := Finset.prod_ne_zero_iff.2 fun i _=>obs_nonzero a b u ha hu i
  have hd : (∏ i:Fin 10,obstructions a b u i).natDegree≤20 :=
    (natDegree_prod_le _ _).trans (by
      calc (∑ i:Fin 10,(obstructions a b u i).natDegree)≤∑ _i:Fin 10,2 := Finset.sum_le_sum (fun i _=>obs_degree a b u i)
        _=20 := by decide)
  have hc := card_roots hp
  rw [degree_eq_natDegree hp] at hc
  have hc' : (∏ i:Fin 10,obstructions a b u i).roots.card≤(∏ i:Fin 10,obstructions a b u i).natDegree := by exact_mod_cast hc
  exact (Multiset.toFinset_card_le _).trans (hc'.trans hd)
def badValues (q:Fin 4→K) : Fin 10→K :=
  ![q 0,q 1,q 2,q 3,q 0-q 1,q 0-q 2,q 0-q 3,q 1-q 2,q 1-q 3,q 2-q 3]
omit [CharZero K] in
theorem obs_eval (a b u x:K) (hu:u≠0) (i:Fin 10) :
    (obstructions a b u i).eval x=badValues (regular u (((a*x+b)^2-x)/u) (a*x+b)) i := by
  fin_cases i <;> simp [obstructions,quadratic,coefficients,badValues,regular] <;> field_simp <;> ring
omit [CharZero K] in
theorem badValues_nondegenerate (q:Fin 4→K) (h:∀ i,badValues q i≠0) :
    Function.Injective q ∧ ∀ i,q i≠0 := by
  have h0 : q 0≠0 := h 0
  have h1 : q 1≠0 := h 1
  have h2 : q 2≠0 := h 2
  have h3 : q 3≠0 := h 3
  have h01 : q 0≠q 1 := sub_ne_zero.1 (h 4)
  have h02 : q 0≠q 2 := sub_ne_zero.1 (h 5)
  have h03 : q 0≠q 3 := sub_ne_zero.1 (h 6)
  have h12 : q 1≠q 2 := sub_ne_zero.1 (h 7)
  have h13 : q 1≠q 3 := sub_ne_zero.1 (h 8)
  have h23 : q 2≠q 3 := sub_ne_zero.1 (h 9)
  refine ⟨?_,?_⟩
  · intro i j he
    fin_cases i <;> fin_cases j <;> first | rfl | exfalso; exact h01 he | exfalso; exact h02 he | exfalso; exact h03 he | exfalso; exact h12 he | exfalso; exact h13 he | exfalso; exact h23 he | exfalso; exact h01 he.symm | exfalso; exact h02 he.symm | exfalso; exact h03 he.symm | exfalso; exact h12 he.symm | exfalso; exact h13 he.symm | exfalso; exact h23 he.symm
  · intro i
    fin_cases i <;> assumption
theorem regular_nondegenerate_away (a b u x:K) (ha:a≠0) (hu:u≠0)
    (hx:x∉badSet a b u) :
    Function.Injective (regular u (((a*x+b)^2-x)/u) (a*x+b)) ∧
      ∀ i,regular u (((a*x+b)^2-x)/u) (a*x+b) i≠0 := by
  classical
  have hp : (∏ i:Fin 10,obstructions a b u i)≠0 := Finset.prod_ne_zero_iff.2 fun i _=>obs_nonzero a b u ha hu i
  apply badValues_nondegenerate
  intro i hi
  rw [←obs_eval a b u x hu i] at hi
  apply hx
  unfold badSet
  apply Multiset.mem_toFinset.2
  apply (mem_roots hp).2
  unfold IsRoot
  rw [eval_prod]
  exact Finset.prod_eq_zero (Finset.mem_univ _) hi
end Nondegenerate
end DujellaRegular

#print axioms DujellaRegular.six_squares
#print axioms DujellaRegular.regular_quad
#print axioms DujellaRegular.quad_scale
#print axioms DujellaRegular.quad_coeff0
#print axioms DujellaRegular.quad_coeff1
#print axioms DujellaRegular.quad_coeff2
#print axioms DujellaRegular.quadratic_degree
#print axioms DujellaRegular.obs_degree
#print axioms DujellaRegular.obs_nonzero
#print axioms DujellaRegular.badSet_card
#print axioms DujellaRegular.obs_eval
#print axioms DujellaRegular.badValues_nondegenerate
#print axioms DujellaRegular.regular_nondegenerate_away
