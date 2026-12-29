import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.Algebra.MvPolynomial.Nilpotent
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.RingTheory.UniqueFactorizationDomain.NormalizedFactors
import Mathlib.Tactic
namespace Orthotope
open scoped BigOperators
open MvPolynomial
variable {J : Type*} [Fintype J]

noncomputable def lin (v : J→ℚ) : MvPolynomial J ℚ := ∑ j,C (v j)*X j

theorem lin_coeff (v : J→ℚ) (j : J) :
    coeff (Finsupp.single j 1) (lin v)=v j := by
  classical
  simp only [lin,coeff_sum,coeff_C_mul,coeff_X',Finsupp.single_eq_single_iff]
  simp

theorem lin_nonzero {v : J→ℚ} (hv : ∃ j,v j≠0) : lin v≠0 := by
  rintro h
  obtain ⟨j,hj⟩:=hv
  apply hj
  rw [←lin_coeff v j,h,coeff_zero]

theorem lin_degree_le (v : J→ℚ) : (lin v).totalDegree≤1 := by
  unfold lin
  apply (totalDegree_finset_sum _ _).trans
  apply Finset.sup_le
  intro j _
  have h:=totalDegree_mul (C (v j):MvPolynomial J ℚ) (X j)
  simpa using h

theorem lin_degree {v : J→ℚ} (hv : ∃ j,v j≠0) : (lin v).totalDegree=1 := by
  classical
  have hle:=lin_degree_le v
  by_contra! h
  have h0 : (lin v).totalDegree=0 := by omega
  have he:=totalDegree_eq_zero_iff_eq_C.mp h0
  obtain ⟨j,hj⟩:=hv
  apply hj
  rw [←lin_coeff v j,he,coeff_C]
  simp [Ne.symm (Finsupp.single_ne_zero.mpr (show (1:ℕ)≠0 by decide))]

theorem lin_irreducible {v : J→ℚ} (hv : ∃ j,v j≠0) : Irreducible (lin v) := by
  refine ⟨?_,?_⟩
  · intro hu
    have h:= (isUnit_iff_totalDegree_of_isReduced.mp hu).2
    rw [lin_degree hv] at h
    omega
  · intro p q he
    have hp : p≠0 := fun h=>lin_nonzero hv (by rw [he,h,zero_mul])
    have hq : q≠0 := fun h=>lin_nonzero hv (by rw [he,h,mul_zero])
    have hd : p.totalDegree+q.totalDegree=1 := by
      rw [←totalDegree_mul_of_isDomain hp hq,←he,lin_degree hv]
    have h0 : p.totalDegree=0 ∨ q.totalDegree=0 := by omega
    rcases h0 with h0|h0
    · left
      have he':=totalDegree_eq_zero_iff_eq_C.mp h0
      have hn : coeff 0 p≠0 := by intro h; exact hp (by rw [he',h,C_0])
      rw [he']
      exact (isUnit_iff_ne_zero.mpr hn).map C
    · right
      have he':=totalDegree_eq_zero_iff_eq_C.mp h0
      have hn : coeff 0 q≠0 := by intro h; exact hq (by rw [he',h,C_0])
      rw [he']
      exact (isUnit_iff_ne_zero.mpr hn).map C

theorem lin_eval (v z : J→ℚ) : eval z (lin v)=∑ j,v j*z j := by
  simp [lin]

theorem lin_associated_iff (v w : J→ℚ) :
    Associated (lin v) (lin w) ↔ ∃ q : ℚ,q≠0 ∧ ∀ j,w j=q*v j := by
  constructor
  · rintro ⟨u,hu⟩
    obtain ⟨q,hq,he⟩:=isUnit_iff_eq_C_of_isReduced.mp u.isUnit
    refine ⟨q,isUnit_iff_ne_zero.mp hq,?_⟩
    intro j
    have hh:=congrArg (coeff (Finsupp.single j 1)) hu
    rw [he,mul_comm,coeff_C_mul,lin_coeff,lin_coeff] at hh
    exact hh.symm
  · rintro ⟨q,hq,he⟩
    have hqU : IsUnit (C q : MvPolynomial J ℚ) := (isUnit_iff_ne_zero.mpr hq).map C
    obtain ⟨u,hu⟩:=hqU
    refine ⟨u,?_⟩
    rw [hu]
    apply MvPolynomial.funext
    intro z
    rw [map_mul,lin_eval,eval_C,lin_eval]
    simp_rw [he]
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    ring

noncomputable local instance : NormalizationMonoid (MvPolynomial J ℚ) :=
  UniqueFactorizationMonoid.normalizationMonoid

noncomputable def factorClass (v : J→ℚ) : MvPolynomial J ℚ := normalize (lin v)

theorem same_factorClass (v w : J→ℚ) :
    factorClass v=factorClass w ↔ ∃ q : ℚ,q≠0 ∧ ∀ j,w j=q*v j := by
  rw [factorClass,factorClass,normalize_eq_normalize_iff,dvd_dvd_iff_associated,lin_associated_iff]

theorem factors_lin_multiset (M : Multiset (J→ℚ)) (hM : ∀ v∈M,∃ j,v j≠0) :
    UniqueFactorizationMonoid.normalizedFactors (M.map lin).prod=M.map factorClass := by
  rw [UniqueFactorizationMonoid.normalizedFactors_prod_eq]
  · rw [Multiset.map_map]
    rfl
  · intro p hp
    obtain ⟨v,hv,rfl⟩:=Multiset.mem_map.mp hp
    exact lin_irreducible (hM v hv)

theorem product_lin_nonzero (M : Multiset (J→ℚ)) (hM : ∀ v∈M,∃ j,v j≠0) :
    (M.map lin).prod≠0 := by
  apply Multiset.prod_ne_zero
  intro hp
  obtain ⟨v,hv,he⟩:=Multiset.mem_map.mp hp
  exact lin_nonzero (hM v hv) he

theorem evaluated_product_factorClasses (M N : Multiset (J→ℚ))
    (hM : ∀ v∈M,∃ j,v j≠0) (hN : ∀ v∈N,∃ j,v j≠0) (k : ℚ) (hk : k≠0)
    (H : ∀ z : J→ℚ, (M.map (fun v=>∑ j,v j*z j)).prod =
      k*(N.map (fun v=>∑ j,v j*z j)).prod) :
    M.map factorClass=N.map factorClass := by
  have he : (M.map lin).prod=C k*(N.map lin).prod := by
    apply MvPolynomial.funext
    intro z
    rw [map_mul,eval_C,map_multiset_prod,map_multiset_prod,Multiset.map_map,Multiset.map_map]
    change (M.map (fun v=>eval z (lin v))).prod=k*(N.map (fun v=>eval z (lin v))).prod
    simp_rw [lin_eval]
    exact H z
  have hC : IsUnit (C k:MvPolynomial J ℚ) := (isUnit_iff_ne_zero.mpr hk).map C
  have hcn : (C k:MvPolynomial J ℚ)≠0 := hC.ne_zero
  have hh := congrArg UniqueFactorizationMonoid.normalizedFactors he
  rw [UniqueFactorizationMonoid.normalizedFactors_mul hcn (product_lin_nonzero N hN),
    UniqueFactorizationMonoid.normalizedFactors_of_isUnit hC,zero_add,
    factors_lin_multiset M hM,factors_lin_multiset N hN] at hh
  exact hh

end Orthotope
#print axioms Orthotope.lin
#print axioms Orthotope.lin_coeff
#print axioms Orthotope.lin_nonzero
#print axioms Orthotope.lin_degree_le
#print axioms Orthotope.lin_degree
#print axioms Orthotope.lin_irreducible
#print axioms Orthotope.lin_eval
#print axioms Orthotope.lin_associated_iff
#print axioms Orthotope.factorClass
#print axioms Orthotope.same_factorClass
#print axioms Orthotope.factors_lin_multiset
#print axioms Orthotope.product_lin_nonzero
#print axioms Orthotope.evaluated_product_factorClasses
