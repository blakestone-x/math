import WedgeNorm
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic
open scoped BigOperators
namespace BapatFischer
open BapatWedge MvPolynomial
variable {I B : Type*} [Fintype I] [Fintype B]
section Generic
variable [DecidableEq B]
noncomputable def countExponent (f : I→B) : B→₀ℕ := ∑ i,Finsupp.single (f i) 1
omit [Fintype B] in
theorem countExponent_apply (f : I→B) (a : B) : countExponent f a=fiberCount f a := by
  classical
  unfold countExponent fiberCount
  simp only [Finsupp.finset_sum_apply,Finsupp.single_apply,Finset.sum_ite,Finset.sum_const_zero,add_zero]
  rw [Fintype.card_subtype]
  simp [eq_comm]
noncomputable def codeExponent {N : ℕ} (c : B→Fin (N+1)) : B→₀ℕ :=
  Finsupp.equivFunOnFinite.symm (fun a=>(c a).val)
theorem countExponent_eq_iff (N : ℕ) (hN : Fintype.card I≤N) (f : I→B) (c : B→Fin (N+1)) :
  countExponent f=codeExponent c ↔ countCode N hN f=c := by
  constructor
  · intro h
    funext a
    apply Fin.ext
    exact (countExponent_apply f a).symm.trans (congrArg (fun e : B→₀ℕ=>e a) h)
  · intro h
    ext a
    rw [countExponent_apply]
    exact congrArg (fun c : B→Fin (N+1)=>(c a).val) h
noncomputable def productPoly (v : I→B→ℝ) : MvPolynomial B ℝ := ∏ i,∑ a,C (v i a)*X a
omit [Fintype B] [DecidableEq B] in
theorem prod_monomial_formula {K : Type*} (s : Finset K) (a : K→B→₀ℕ) (r : K→ℝ) :
  (∏ i∈s,monomial (a i) (r i))=monomial (∑ i∈s,a i) (∏ i∈s,r i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [MvPolynomial.monomial_zero']
  | insert i s hi ih => simp [Finset.prod_insert,Finset.sum_insert,hi,ih,MvPolynomial.monomial_mul]
variable [DecidableEq I]
omit [DecidableEq B] in
theorem productPoly_expand (v : I→B→ℝ) :
  productPoly v=∑ f : I→B,monomial (countExponent f) (assignWeight v f) := by
  classical
  unfold productPoly
  rw [Finset.prod_univ_sum (fun _ : I => (Finset.univ : Finset B))]
  simp only [Fintype.piFinset_univ,C_mul_X_eq_monomial]
  apply Finset.sum_congr rfl
  intro f hf
  exact prod_monomial_formula Finset.univ (fun i=>Finsupp.single (f i) 1) (fun i=>v i (f i))
theorem actual_coefficient (N : ℕ) (hN : Fintype.card I≤N) (v : I→B→ℝ) (c : B→Fin (N+1)) :
  coeff (codeExponent c) (productPoly v)=coefficient N hN v c := by
  classical
  rw [productPoly_expand]
  simp [coeff_sum,coeff_monomial,countExponent_eq_iff N hN,coefficient]
theorem productPoly_exponent_bound (N : ℕ) (hN : Fintype.card I≤N) (v : I→B→ℝ)
    (m : B→₀ℕ) (hm : coeff m (productPoly v) ≠ 0) (a : B) : m a≤N := by
  classical
  by_contra! h
  apply hm
  rw [productPoly_expand,coeff_sum]
  apply Finset.sum_eq_zero
  intro f hf
  have hdiff : countExponent f ≠ m := by
    intro he
    have hb : fiberCount f a ≤ N := (Fintype.card_le_of_injective Subtype.val Subtype.val_injective).trans hN
    rw [←countExponent_apply,he] at hb
    omega
  simp [coeff_monomial,hdiff]
end Generic
variable [LinearOrder I] [LinearOrder B]
noncomputable def wedgePoly (v : I→B→ℝ) (ab : B×B) : MvPolynomial B ℝ :=
  ∑ p∈(orderedPairs : Finset (I×I)),C (wedgeComp (v p.1) (v p.2) ab.1 ab.2)*
    productPoly (fun i : Rest p=>v i.1)
theorem wedge_coefficient_matches (v : I→B→ℝ) (ab : B×B) (c : B→Fin (Fintype.card I+1)) :
  coeff (codeExponent c) (wedgePoly v ab)=wedgeCoefficient v ab c := by
  classical
  unfold wedgePoly wedgeCoefficient restCoefficient
  rw [coeff_sum]
  apply Finset.sum_congr rfl
  intro p hp
  rw [coeff_C_mul,actual_coefficient (Fintype.card I) (rest_card_le p)]
noncomputable def polyFischerSquare (N : ℕ) (P : MvPolynomial B ℝ) : ℝ :=
  ∑ c : B→Fin (N+1),(factorialCode c:ℝ)*(coeff (codeExponent c) P)^2
theorem full_endpoint_actual_polynomials (v : I→B→ℝ) :
  2*deriv (qPermanent (gram v)) 1=((Fintype.card I).choose 2:ℝ)*
    polyFischerSquare (Fintype.card I) (productPoly v)-
    ∑ ab∈(orderedPairs : Finset (B×B)),polyFischerSquare (Fintype.card I) (wedgePoly v ab) := by
  rw [full_endpoint_fischer_identity]
  unfold fischerNorm fischerWedgeNorm fullCoefficient polyFischerSquare
  simp_rw [actual_coefficient _ le_rfl,wedge_coefficient_matches]
theorem wedgePoly_exponent_bound (v : I→B→ℝ) (ab : B×B) (m : B→₀ℕ)
    (hm : coeff m (wedgePoly v ab) ≠ 0) (a : B) : m a≤Fintype.card I := by
  classical
  by_contra! h
  apply hm
  unfold wedgePoly
  rw [coeff_sum]
  apply Finset.sum_eq_zero
  intro p hp
  rw [coeff_C_mul]
  have hz : coeff m (productPoly (fun i : Rest p=>v i.1))=0 := by
    by_contra hn
    have hb := productPoly_exponent_bound (Fintype.card I) (rest_card_le p) _ m hn a
    omega
  rw [hz,mul_zero]
omit [LinearOrder B] in
theorem codeExponent_injective (N : ℕ) : Function.Injective (@codeExponent B _ N) := by
  intro c d h
  funext a
  apply Fin.ext
  exact congrArg (fun e : B→₀ℕ=>e a) h
noncomputable def actualFischerSquare (P : MvPolynomial B ℝ) : ℝ :=
  ∑ m∈P.support,((∏ a : B,(m a).factorial):ℝ)*(coeff m P)^2
theorem polyFischerSquare_eq_support (N : ℕ) (P : MvPolynomial B ℝ)
    (hbound : ∀ m : B→₀ℕ,coeff m P≠0→∀ a,m a≤N) :
  polyFischerSquare N P=actualFischerSquare P := by
  classical
  let e : (B→Fin (N+1)) ↪ (B→₀ℕ) := ⟨codeExponent,codeExponent_injective N⟩
  let s := (Finset.univ : Finset (B→Fin (N+1))).map e
  let w (m : B→₀ℕ) : ℝ := ((∏ a : B,(m a).factorial):ℝ)*(coeff m P)^2
  have hsubset : P.support ⊆ s := by
    intro m hm
    have hh := hbound m (mem_support_iff.mp hm)
    let c : B→Fin (N+1) := fun a=>⟨m a,Nat.lt_succ_of_le (hh a)⟩
    apply Finset.mem_map.mpr
    refine ⟨c,Finset.mem_univ _,?_⟩
    ext a
    rfl
  calc
    _ = ∑ m∈s,w m := by
      unfold polyFischerSquare
      rw [Finset.sum_map]
      apply Finset.sum_congr rfl
      intro c hc
      simp [w,e,factorialCode,codeExponent]
    _ = ∑ m∈P.support,w m := by
      symm
      apply Finset.sum_subset hsubset
      intro m hm hnot
      have hzero : coeff m P=0 := by simpa [mem_support_iff] using hnot
      simp [w,hzero]
    _ = _ := rfl
theorem full_endpoint_support_fischer_identity (v : I→B→ℝ) :
  2*deriv (qPermanent (gram v)) 1=((Fintype.card I).choose 2:ℝ)*
    actualFischerSquare (productPoly v)-
    ∑ ab∈(orderedPairs : Finset (B×B)),actualFischerSquare (wedgePoly v ab) := by
  rw [full_endpoint_actual_polynomials,polyFischerSquare_eq_support _ _ (productPoly_exponent_bound _ le_rfl v)]
  congr 1
  apply Finset.sum_congr rfl
  intro ab hab
  exact polyFischerSquare_eq_support _ _ (wedgePoly_exponent_bound v ab)
end BapatFischer

#print axioms BapatFischer.countExponent
#print axioms BapatFischer.countExponent_apply
#print axioms BapatFischer.codeExponent
#print axioms BapatFischer.countExponent_eq_iff
#print axioms BapatFischer.productPoly
#print axioms BapatFischer.prod_monomial_formula
#print axioms BapatFischer.productPoly_expand
#print axioms BapatFischer.actual_coefficient
#print axioms BapatFischer.productPoly_exponent_bound
#print axioms BapatFischer.wedgePoly
#print axioms BapatFischer.wedge_coefficient_matches
#print axioms BapatFischer.polyFischerSquare
#print axioms BapatFischer.full_endpoint_actual_polynomials
#print axioms BapatFischer.wedgePoly_exponent_bound
#print axioms BapatFischer.codeExponent_injective
#print axioms BapatFischer.actualFischerSquare
#print axioms BapatFischer.polyFischerSquare_eq_support
#print axioms BapatFischer.full_endpoint_support_fischer_identity
