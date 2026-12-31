import Pak.Block
namespace Pak
open MvPolynomial

noncomputable def pairExp (n M : ℕ) (t : Fin M) (k : ℕ) : ℤ →₀ ℕ :=
  Finsupp.single (C n M-(t.val+1:ℤ)) k +
  Finsupp.single (C n M+(t.val+1:ℤ)) k

noncomputable def encode (n M : ℕ) (a : Fin M →₀ ℕ) : ℤ →₀ ℕ :=
  ∑ t : Fin M, pairExp n M t (a t)

theorem encode_apply_plus {n M : ℕ} (a : Fin M →₀ ℕ) (t : Fin M) :
    encode n M a (C n M+(t.val+1:ℤ)) = a t := by
  classical
  unfold encode
  rw [Finsupp.coe_finset_sum, Finset.sum_apply]
  simp only [pairExp, Finsupp.add_apply, Finsupp.single_apply]
  have hminus (s : Fin M) : C n M-(s.val+1:ℤ) ≠ C n M+(t.val+1:ℤ) := by omega
  have hplus (s : Fin M) : (C n M+(s.val+1:ℤ) = C n M+(t.val+1:ℤ)) ↔ s=t := by
    constructor
    · intro h; apply Fin.ext; omega
    · rintro rfl; rfl
  simp only [hminus, if_false, zero_add,hplus]
  simp

theorem encode_injective (n M : ℕ) : Function.Injective (encode n M) := by
  intro a b h
  ext t
  have he := congrArg (fun f : ℤ →₀ ℕ => f (C n M+(t.val+1:ℤ))) h
  simpa only [encode_apply_plus] using he

noncomputable def substitute (n M : ℕ) : MvPolynomial (Fin M) ℤ →+* H :=
  eval₂Hom MvPolynomial.C (fun t => Layout.Xtag (n:=n) (M:=M) (t.val+1))

theorem Xtag_pow (n M : ℕ) (t : Fin M) (k : ℕ) :
    Layout.Xtag (n:=n) (M:=M) (t.val+1)^k = monomial (pairExp n M t k) (1:ℤ) := by
  unfold Layout.Xtag pairExp
  push_cast
  rw [mul_pow, X, X,
    monomial_pow, monomial_pow, monomial_mul]
  simp only [Finsupp.smul_single, nsmul_eq_mul, Nat.cast_id, mul_one, one_pow]

theorem prod_mono {I : Type*} [DecidableEq I] (s : Finset I) (f : I → ℤ →₀ ℕ) :
    (∏ i ∈ s, (monomial (f i) 1 : H)) = monomial (∑ i ∈ s, f i) 1 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    rw [Finset.prod_insert hi, Finset.sum_insert hi, ih, monomial_mul, one_mul]

theorem substitute_monomial {n M : ℕ} (a : Fin M →₀ ℕ) (r : ℤ) :
    substitute n M (monomial a r) = monomial (encode n M a) r := by
  classical
  rw [substitute, eval₂Hom_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _)]
  simp_rw [Xtag_pow]
  rw [prod_mono, ← encode, C_mul_monomial, mul_one]

theorem substitute_coeff {n M : ℕ} (a : Fin M →₀ ℕ) (P : MvPolynomial (Fin M) ℤ) :
    coeff (encode n M a) (substitute n M P) = coeff a P := by
  classical
  conv_lhs => rw [P.as_sum]
  rw [map_sum, coeff_sum]
  simp_rw [substitute_monomial, coeff_monomial, (encode_injective n M).eq_iff]
  by_cases h : a ∈ P.support
  · simp [h]
  · have hz : coeff a P = 0 := by simpa [mem_support_iff] using h
    simp [h,hz]

namespace Layout
variable {d e n M : ℕ} (L : Layout d e n M)
def firstTag (j : Fin e) : Fin M :=
  ⟨L.u j-1, by have := L.uv j; omega⟩
def secondTag (j : Fin e) : Fin M :=
  ⟨L.v j-1, by have := L.uv j; omega⟩
noncomputable def graphPoly : MvPolynomial (Fin M) ℤ :=
  ∏ j, (X (L.firstTag j) - X (L.secondTag j))

theorem graphPoly_substitute :
    substitute n M L.graphPoly =
      ∏ j, (Xtag (n:=n) (M:=M) (L.u j) - Xtag (n:=n) (M:=M) (L.v j)) := by
  unfold graphPoly
  rw [map_prod]
  apply Finset.prod_congr rfl
  intro j _
  rw [map_sub, substitute, eval₂Hom_X', eval₂Hom_X']
  have h := L.uv j
  have h₁ : (L.firstTag j).val + 1 = L.u j := by change L.u j - 1 + 1 = L.u j; omega
  have h₂ : (L.secondTag j).val + 1 = L.v j := by change L.v j - 1 + 1 = L.v j; have := L.uv j; omega
  rw [h₁,h₂]

theorem target_encode (a : Fin M →₀ ℕ) :
    L.target a = counts L.targetDummy + encode n M a := rfl

theorem actual_graph_coefficient (a : Fin M →₀ ℕ) :
    coeff (L.target a) (Matrix.det (fun i j => X (L.index i j) : Matrix (Idx d e) (Idx d e) H)) =
    coeff a L.graphPoly := by
  classical
  rw [L.exact_block_coefficient, ← L.graphPoly_substitute, L.target_encode, prod_X_eq]
  change coeff (counts L.targetDummy + encode n M a)
    (monomial (counts L.targetDummy) 1 * substitute n M L.graphPoly) = _
  rw [coeff_monomial_mul, one_mul, substitute_coeff]
end Layout
end Pak

#print axioms Pak.pairExp
#print axioms Pak.encode
#print axioms Pak.encode_apply_plus
#print axioms Pak.encode_injective
#print axioms Pak.substitute
#print axioms Pak.Xtag_pow
#print axioms Pak.prod_mono
#print axioms Pak.substitute_monomial
#print axioms Pak.substitute_coeff
#print axioms Pak.Layout.firstTag
#print axioms Pak.Layout.secondTag
#print axioms Pak.Layout.graphPoly
#print axioms Pak.Layout.graphPoly_substitute
#print axioms Pak.Layout.target_encode
#print axioms Pak.Layout.actual_graph_coefficient
