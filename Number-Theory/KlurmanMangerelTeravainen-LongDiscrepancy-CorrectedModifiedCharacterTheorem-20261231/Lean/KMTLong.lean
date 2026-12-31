import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
namespace KMTLong
open Polynomial
open scoped BigOperators
noncomputable section
def chi (a:ZMod 3) : ℤ := if a=0 then 0 else if a=1 then 1 else -1
theorem chi_mul : ∀ a b:ZMod 3,chi (a*b)=chi a*chi b := by decide
theorem chi_zero : chi 0=0 := by decide
theorem chi_one : chi 1=1 := by decide
theorem chi_two : chi 2= -1 := by decide
theorem chi_sign : ∀ a:ZMod 3,a≠0→chi a=1∨chi a= -1 := by decide
def f (p:(ZMod 3)[X]) : ℤ := chi p.trailingCoeff
theorem f_mul (p q:(ZMod 3)[X]) : f (p*q)=f p*f q := by unfold f; rw [trailingCoeff_mul,chi_mul]
theorem f_X : f (X:(ZMod 3)[X])=1 := by
  rw [f,trailingCoeff,natTrailingDegree_X,coeff_X]
  simp [chi_one]
theorem f_one : f (1:(ZMod 3)[X])=1 := by
  rw [f,trailingCoeff_eq_coeff_zero (by simp),coeff_one_zero,chi_one]
theorem f_monic_sign (p:(ZMod 3)[X]) (hp:p.Monic) : f p=1∨f p= -1 :=
  chi_sign _ (fun h=>hp.ne_zero (trailingCoeff_eq_zero.1 h))
theorem f_constant_nonzero (p:(ZMod 3)[X]) (h:p.coeff 0≠0) : f p=chi (p.coeff 0) := by rw [f,trailingCoeff_eq_coeff_zero h]
abbrev MD (n:ℕ) := {p:(ZMod 3)[X] // p.Monic ∧ p.natDegree=n}
def basePoly : MD 0 := ⟨1,monic_one,natDegree_one⟩
def extend (n:ℕ) (a:ZMod 3) (q:MD n) : MD (n+1) := by
  have hm : (X*q.val).Monic := monic_X.mul q.property.1
  have hD : (X*q.val).natDegree=n+1 := by rw [natDegree_mul X_ne_zero q.property.1.ne_zero,natDegree_X,q.property.2];omega
  have hdeg : (C a).degree<(X*q.val).degree := by
    rw [degree_eq_natDegree hm.ne_zero,hD]
    exact degree_C_le.trans_lt (by exact_mod_cast Nat.zero_lt_succ n)
  exact ⟨X*q.val+C a,hm.add_of_left hdeg,natDegree_add_eq_left_of_natDegree_lt (by rw [natDegree_C,hD];omega) |>.trans hD⟩
def drop (n:ℕ) (p:MD (n+1)) : MD n := by
  have hn : p.val.divX.natDegree=n := by rw [natDegree_divX_eq_natDegree_tsub_one,p.property.2];omega
  have hm : p.val.divX.Monic := by
    unfold Monic leadingCoeff
    rw [hn,coeff_divX]
    simpa only [p.property.2] using p.property.1.coeff_natDegree
  exact ⟨p.val.divX,hm,hn⟩
def degreeEquiv (n:ℕ) : (ZMod 3×MD n)≃MD (n+1) where
  toFun p:=extend n p.1 p.2
  invFun p:=(p.val.coeff 0,drop n p)
  left_inv p:=by
    rcases p with ⟨a,q⟩
    apply Prod.ext
    · change (X*q.val+C a).coeff 0=a
      rw [coeff_add,coeff_X_mul_zero,coeff_C_zero,zero_add]
    · apply Subtype.ext
      change (X*q.val+C a).divX=q.val
      ext j
      rw [coeff_divX,coeff_add,coeff_X_mul,coeff_C_succ,add_zero]
  right_inv p:=Subtype.ext (X_mul_divX_add p.val)
def degreeZeroEquiv : MD 0≃Unit where
  toFun _:=()
  invFun _:=basePoly
  left_inv p:=Subtype.ext ((p.property.1.natDegree_eq_zero.1 p.property.2).symm)
  right_inv _:=rfl
@[implicit_reducible] def mdFintype : ∀ n:ℕ,Fintype (MD n)
  | 0=>Fintype.ofEquiv Unit degreeZeroEquiv.symm
  | n+1=>letI := mdFintype n; Fintype.ofEquiv (ZMod 3×MD n) (degreeEquiv n)
local instance (n:ℕ) : Fintype (MD n) := mdFintype n
theorem degree_card (n:ℕ) : Fintype.card (MD n)=3^n := by
  induction n with
  | zero => simpa using Fintype.card_congr degreeZeroEquiv
  | succ n ih =>
    rw [←Fintype.card_congr (degreeEquiv n),Fintype.card_prod,ZMod.card,ih,pow_succ,mul_comm]
theorem f_extend_zero (n:ℕ) (q:MD n) : f (extend n 0 q).val=f q.val := by
  change f (X*q.val+C 0)=f q.val
  rw [map_zero,add_zero,f_mul,f_X,one_mul]
theorem f_extend_nonzero (n:ℕ) (q:MD n) (a:ZMod 3) (ha:a≠0) :
    f (extend n a q).val=chi a := by
  have hh : (extend n a q).val.coeff 0=a := by change (X*q.val+C a).coeff 0=a; simp
  rw [f_constant_nonzero _ (by rwa [hh]),hh]
theorem f_extend_sum (n:ℕ) (q:MD n) :
    (∑ a:ZMod 3,f (extend n a q).val)=f q.val := by
  have h : (Finset.univ:Finset (ZMod 3))={0,1,2} := by decide
  rw [h,Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_singleton,f_extend_zero,f_extend_nonzero _ _ 1 (by decide),f_extend_nonzero _ _ 2 (by decide),chi_one,chi_two]
  ring
theorem degree_sum (n:ℕ) : (∑ p:MD n,f p.val)=1 := by
  induction n with
  | zero =>
    rw [Fintype.sum_equiv degreeZeroEquiv (fun p=>f p.val) (fun _=>1)]
    · simp
    · intro p
      have hp := p.property.1.natDegree_eq_zero.1 p.property.2
      rw [hp,f_one]
  | succ n ih =>
    rw [←Fintype.sum_equiv (degreeEquiv n) (fun p=>f (extend n p.1 p.2).val) (fun p=>f p.val) (fun _=>rfl),Fintype.sum_prod_type,Finset.sum_comm]
    simp_rw [f_extend_sum]
    exact ih
theorem cumulative_sum (N:ℕ) : (∑ n∈Finset.range (N+1),∑ p:MD n,f p.val)=(N+1:ℤ) := by
  simp_rw [degree_sum]
  simp
theorem f_agrees_off_X (p:(ZMod 3)[X]) (hp:¬X∣p) : f p=chi (p.coeff 0) := f_constant_nonzero p (fun h=>hp (X_dvd_iff.2 h))
theorem conductor_prime : Irreducible (X:(ZMod 3)[X]) := irreducible_X
theorem simple_denominator {K:Type*} [CommRing K] [Nontrivial K] [DecidableEq K] (z:K) : rootMultiplicity z (X-C (1:K))≤1 := by rw [rootMultiplicity_X_sub_C];split_ifs <;> omega
theorem long_unbounded (B:ℤ) : ∃ N:ℕ, B<(∑ n∈Finset.range (N+1),∑ p:MD n,f p.val) := by
  refine ⟨B.toNat+1,?_⟩
  rw [cumulative_sum]
  omega
theorem actual_counterexample :
    Irreducible (X:(ZMod 3)[X]) ∧ f (X:(ZMod 3)[X])=1 ∧
    (∀ p q:(ZMod 3)[X],f (p*q)=f p*f q) ∧
    (∀ p:(ZMod 3)[X],p.Monic→f p=1∨f p= -1) ∧
    (∀ p:(ZMod 3)[X],¬X∣p→f p=chi (p.coeff 0)) ∧
    (∀ z:ℂ,rootMultiplicity z (X-C (1:ℂ))≤1) ∧
    (∀ N:ℕ,(∑ n∈Finset.range (N+1),∑ p:MD n,f p.val)=(N+1:ℤ)) ∧
    (∀ B:ℤ,∃ N:ℕ,B<(∑ n∈Finset.range (N+1),∑ p:MD n,f p.val)) :=
  ⟨conductor_prime,f_X,f_mul,f_monic_sign,f_agrees_off_X,simple_denominator,cumulative_sum,long_unbounded⟩
end
end KMTLong

#print axioms KMTLong.chi_mul
#print axioms KMTLong.chi_zero
#print axioms KMTLong.chi_one
#print axioms KMTLong.chi_two
#print axioms KMTLong.chi_sign
#print axioms KMTLong.f_mul
#print axioms KMTLong.f_X
#print axioms KMTLong.f_one
#print axioms KMTLong.f_monic_sign
#print axioms KMTLong.f_constant_nonzero
#print axioms KMTLong.degree_card
#print axioms KMTLong.f_extend_zero
#print axioms KMTLong.f_extend_nonzero
#print axioms KMTLong.f_extend_sum
#print axioms KMTLong.degree_sum
#print axioms KMTLong.cumulative_sum
#print axioms KMTLong.f_agrees_off_X
#print axioms KMTLong.conductor_prime
#print axioms KMTLong.simple_denominator
#print axioms KMTLong.long_unbounded
#print axioms KMTLong.actual_counterexample
