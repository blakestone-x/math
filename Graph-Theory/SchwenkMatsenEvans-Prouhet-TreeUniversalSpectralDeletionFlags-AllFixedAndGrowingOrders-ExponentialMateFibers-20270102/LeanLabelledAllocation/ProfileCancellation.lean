import Allocation
import GradedSeries
import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fintype.Sigma

universe uV

namespace TreeAllocation
noncomputable section
open Finset
attribute [local instance] Classical.propDecidable

def plusEncoded {L R : Type*} [CommRing R] (P : ℕ→MvPolynomial L R) (M:ℕ) :=
  ∏ s∈(range (M+1)).filter (fun s=>Even (M-s)), (P s)^(M.choose s)

def minusEncoded {L R : Type*} [CommRing R] (P : ℕ→MvPolynomial L R) (M:ℕ) :=
  ∏ s∈(range (M+1)).filter (fun s=>¬Even (M-s)), (P s)^(M.choose s)

theorem graded_profile_cancellation {L R : Type*} [Fintype L] [CommRing R] [Algebra ℚ R]
    (U : PowerSeries (Polynomial (MvPolynomial L R))) (h0:PowerSeries.constantCoeff U=1)
    (hdegree : ∀n,(PowerSeries.coeff n U).natDegree≤n)
    (P : ℕ→MvPolynomial L R)
    (heval:∀s:ℕ, PowerSeries.map (Polynomial.evalRingHom (s:MvPolynomial L R)) U = gradingHom (P s))
    (M:ℕ) (J:Finset L) (hJ:J.card<M) :
    MvPolynomial.coeff (mask J) (plusEncoded P M)=MvPolynomial.coeff (mask J) (minusEncoded P M) := by
  apply graded_recovers_squarefree _ _ M _ J hJ
  intro n hn
  have hp : (↑(TreeSeries.positiveProduct (TreeSeries.unitOfOne U h0) M):PowerSeries (MvPolynomial L R)) =
      gradingHom (plusEncoded P M) := by
    unfold TreeSeries.positiveProduct plusEncoded
    simp only [Units.coe_prod,Units.val_pow_eq_pow_val,map_prod,map_pow]
    apply Finset.prod_congr rfl
    intro s hs
    congr 1
    exact heval s
  have hm : (↑(TreeSeries.negativeProduct (TreeSeries.unitOfOne U h0) M):PowerSeries (MvPolynomial L R)) =
      gradingHom (minusEncoded P M) := by
    unfold TreeSeries.negativeProduct minusEncoded
    simp only [Units.coe_prod,Units.val_pow_eq_pow_val,map_prod,map_pow]
    apply Finset.prod_congr rfl
    intro s hs
    congr 1
    exact heval s
  rw [←hp,←hm]
  exact TreeSeries.graded_product_cancellation U h0 hdegree M n hn

#print axioms graded_profile_cancellation
def labelTerm {L R : Type*} [Finite L] [CommRing R] (J:Finset L) (p:Polynomial R) :
    Polynomial (MvPolynomial L R) :=
  Polynomial.C (MvPolynomial.monomial (mask J) 1) * p.map MvPolynomial.C

def parameterSeries {L R : Type*} [Fintype L] [CommRing R] (p : Finset L→Polynomial R) :
    PowerSeries (Polynomial (MvPolynomial L R)) :=
  PowerSeries.mk (fun n=>∑ J : Finset L, if J.card=n then labelTerm J (p J) else 0)

def parameterEncoding {L R : Type*} [Fintype L] [CommRing R] (p : Finset L→Polynomial R) (s:ℕ) :
    MvPolynomial L R :=
  ∑J:Finset L, MvPolynomial.monomial (mask J) ((p J).eval (s:R))

theorem parameterSeries_degree {L R : Type*} [Fintype L] [CommRing R] (p : Finset L→Polynomial R)
    (h:∀J,(p J).natDegree≤J.card) (n:ℕ) :
    (PowerSeries.coeff n (parameterSeries p)).natDegree≤n := by
  rw [parameterSeries,PowerSeries.coeff_mk]
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro J hJ
  by_cases he:J.card=n
  · rw [if_pos he]
    exact (Polynomial.natDegree_C_mul_le _ _).trans (Polynomial.natDegree_map_le.trans ((h J).trans_eq he))
  · simp [he]

theorem parameterSeries_const {L R : Type*} [Fintype L] [CommRing R] (p : Finset L→Polynomial R)
    (h:p ∅=1) : PowerSeries.constantCoeff (parameterSeries p)=1 := by
  rw [←PowerSeries.coeff_zero_eq_constantCoeff,parameterSeries,PowerSeries.coeff_mk]
  simp only [Finset.card_eq_zero]
  rw [Finset.sum_ite_eq']
  have hm:mask (∅:Finset L)=0 := by ext i; simp [mask_apply]
  simp [labelTerm,h,hm,MvPolynomial.monomial_zero']

theorem labelTerm_eval {L R : Type*} [Finite L] [CommRing R] (J:Finset L) (p:Polynomial R) (s:ℕ) :
    (labelTerm J p).eval (s:MvPolynomial L R) = MvPolynomial.monomial (mask J) (p.eval (s:R)) := by
  unfold labelTerm
  rw [Polynomial.eval_mul,Polynomial.eval_C]
  have hcast : (s:MvPolynomial L R)=MvPolynomial.C (s:R) := by simp
  rw [hcast,Polynomial.eval_map_apply,mul_comm,MvPolynomial.C_mul_monomial,mul_one]

theorem parameterSeries_eval {L R : Type*} [Fintype L] [CommRing R] (p : Finset L→Polynomial R) (s:ℕ) :
    PowerSeries.map (Polynomial.evalRingHom (s:MvPolynomial L R)) (parameterSeries p) =
      gradingHom (parameterEncoding p s) := by
  ext n d
  change MvPolynomial.coeff d (PowerSeries.coeff n
    (PowerSeries.map (Polynomial.evalRingHom (s:MvPolynomial L R)) (parameterSeries p))) = _
  rw [PowerSeries.coeff_map,parameterSeries,PowerSeries.coeff_mk]
  simp only [map_sum,apply_ite,Polynomial.coe_evalRingHom,map_zero,labelTerm_eval,
    MvPolynomial.coeff_sum]
  rw [grading_coeff,parameterEncoding,MvPolynomial.coeff_sum]
  split
  · rename_i hd
    apply Finset.sum_congr rfl
    intro J hJ
    by_cases he:mask J=d
    · have hh:J.card=n := by rw [←mask_degree,he,hd]
      simp [hh,he]
    · simp [he]
  · rename_i hd
    apply Finset.sum_eq_zero
    intro J hJ
    by_cases he:mask J=d
    · have hh:J.card≠n := by simpa [←mask_degree,he] using hd
      simp [hh]
    · simp [he]

theorem polynomial_profile_cancellation {L R : Type*} [Fintype L] [CommRing R] [Algebra ℚ R]
    (p : Finset L→Polynomial R) (h0:p ∅=1) (hd:∀J,(p J).natDegree≤J.card)
    (M:ℕ) (J:Finset L) (hJ:J.card<M) :
    MvPolynomial.coeff (mask J) (plusEncoded (parameterEncoding p) M)=
      MvPolynomial.coeff (mask J) (minusEncoded (parameterEncoding p) M) :=
  graded_profile_cancellation (parameterSeries p) (parameterSeries_const p h0)
    (parameterSeries_degree p hd) (parameterEncoding p) (parameterSeries_eval p) M J hJ

#print axioms parameterSeries_degree
#print axioms parameterSeries_const
#print axioms labelTerm_eval
#print axioms parameterSeries_eval
#print axioms polynomial_profile_cancellation

theorem squarefreeEq_pow {L R : Type*} [Finite L] [CommSemiring R] {p q : MvPolynomial L R}
    (h:SquarefreeEq p q) (n:ℕ) : SquarefreeEq (p^n) (q^n) := by
  induction n with
  | zero=>intro J; simp
  | succ n ih=>rw [pow_succ,pow_succ]; exact squarefreeEq_mul ih h

theorem squarefreeEq_prod {L R I : Type*} [Finite L] [CommSemiring R] (S:Finset I)
    (p q:I→MvPolynomial L R) (h:∀ i∈S,SquarefreeEq (p i) (q i)) :
    SquarefreeEq (∏i∈S,p i) (∏i∈S,q i) := by
  induction S using Finset.induction_on with
  | empty=>intro J; simp
  | @insert a S ha ih=>
    rw [prod_insert ha,prod_insert ha]
    apply squarefreeEq_mul (h a (mem_insert_self _ _))
    exact ih (fun i hi=>h i (mem_insert_of_mem hi))

theorem parameterEncoding_coeff {L R : Type*} [Fintype L] [CommRing R]
    (p:Finset L→Polynomial R) (s:ℕ) (J:Finset L) :
    MvPolynomial.coeff (mask J) (parameterEncoding p s)=(p J).eval (s:R) := by
  unfold parameterEncoding
  simp only [MvPolynomial.coeff_sum,MvPolynomial.coeff_monomial,mask_injective.eq_iff]
  simp

theorem actual_encoding_cancellation {L G : Type*} [Fintype L] [CommMonoid G]
    {V:ℕ→Type*} [∀s,Fintype (V s)]
    (g:∀s,Partial L (V s)→G)
    (p:Finset L→Polynomial (MonoidAlgebra ℚ G))
    (h0:p ∅=1) (hd:∀J,(p J).natDegree≤J.card)
    (M:ℕ) (he:∀ (s:ℕ), s≤M → ∀ J, (p J).eval (s:MonoidAlgebra ℚ G) =
       ∑e:J↪V s, groupBasis (g s ((markedEquiv J).symm e).1)) (J:Finset L) (hJ:J.card<M) :
    MvPolynomial.coeff (mask J) (plusEncoded (fun s=>encoding (fun f=>groupBasis (g s f))) M)=
      MvPolynomial.coeff (mask J) (minusEncoded (fun s=>encoding (fun f=>groupBasis (g s f))) M) := by
  have ht:∀s:ℕ, s≤M → SquarefreeEq (encoding (fun f=>groupBasis (g s f))) (parameterEncoding p s) := by
    intro s hs J
    rw [parameterEncoding_coeff,injection_encoding,he s hs]
  have hplus : SquarefreeEq (plusEncoded (fun s=>encoding (fun f=>groupBasis (g s f))) M)
    (plusEncoded (parameterEncoding p) M) := by
    unfold plusEncoded
    apply squarefreeEq_prod
    intro s hs
    exact squarefreeEq_pow (ht s (Nat.lt_succ_iff.mp (mem_range.mp (mem_filter.mp hs).1))) _
  have hminus : SquarefreeEq (minusEncoded (fun s=>encoding (fun f=>groupBasis (g s f))) M)
    (minusEncoded (parameterEncoding p) M) := by
    unfold minusEncoded
    apply squarefreeEq_prod
    intro s hs
    exact squarefreeEq_pow (ht s (Nat.lt_succ_iff.mp (mem_range.mp (mem_filter.mp hs).1))) _
  rw [hplus J,hminus J]
  exact polynomial_profile_cancellation p h0 hd M J hJ

#print axioms squarefreeEq_pow
#print axioms squarefreeEq_prod
#print axioms parameterEncoding_coeff
#print axioms actual_encoding_cancellation


def enumeratedIndex {I : Type*} [Fintype I] (f:I→ℕ) (i:ℕ) : ℕ :=
  if hi:i<Fintype.card I then f ((Fintype.equivFin I).symm ⟨i,hi⟩) else 0

theorem enum_product {I R : Type*} [Fintype I] [CommMonoid R] (f:I→ℕ) (P:ℕ→R) :
    (∏i∈range (Fintype.card I), P (enumeratedIndex f i)) = ∏j:I,P (f j) := by
  rw [←Fin.prod_univ_eq_prod_range]
  apply Fintype.prod_equiv (Fintype.equivFin I).symm
  intro i
  simp [enumeratedIndex,i.isLt]

def Copies (S:Finset ℕ) (M:ℕ) := Σs:S,Fin (M.choose s.1)

instance (S:Finset ℕ) (M:ℕ) : Fintype (Copies S M) := by unfold Copies; infer_instance

def copyType (S:Finset ℕ) (M:ℕ) (i:ℕ) :=
  enumeratedIndex (fun a:Copies S M=>a.1.1) i

theorem copy_product {R : Type*} [CommMonoid R] (S:Finset ℕ) (M:ℕ) (P:ℕ→R) :
    (∏i∈range (Fintype.card (Copies S M)),P (copyType S M i))=
      ∏s∈S,(P s)^(M.choose s) := by
  unfold copyType
  rw [enum_product]
  change (∏j:Σ s:S, Fin (M.choose s.1), P j.1.1)=_
  rw [Fintype.prod_sigma]
  simp only [Fin.prod_const]
  exact (Finset.prod_subtype S (fun _=>Iff.rfl) (fun s=>P s^(M.choose s))).symm

def paritySet (M:ℕ) (ε:Bool) : Finset ℕ :=
  (range (M+1)).filter (fun s=>if ε then Even (M-s) else ¬Even (M-s))

def parityVertexTypes (V:ℕ→Type uV) (M:ℕ) (ε:Bool) : ℕ→Type uV :=
  fun i=>V (copyType (paritySet M ε) M i)

instance parityVertexFintype (V:ℕ→Type*) [∀s,Fintype (V s)] (M:ℕ) (ε:Bool) (i:ℕ) :
    Fintype (parityVertexTypes V M ε i) := by unfold parityVertexTypes; infer_instance

def paritySize (M:ℕ) (ε:Bool) := Fintype.card (Copies (paritySet M ε) M)

def parityProfile {L G : Type*} [CommMonoid G] {V : ℕ→Type*}
    (g:∀s,Partial L (V s)→G) (M:ℕ) (ε:Bool) :
    Partial L (vertexUnion (parityVertexTypes V M ε) (paritySize M ε))→G :=
  profileProduct (fun i f=>g (copyType (paritySet M ε) M i) f) (paritySize M ε)

def parityCount {L G : Type*} [Fintype L] [CommMonoid G]
    {V:ℕ→Type*} [∀s,Fintype (V s)] (g:∀s,Partial L (V s)→G)
    (M:ℕ) (ε:Bool) (J:Finset L) (z:G) : ℕ :=
  ((univ:Finset (Partial L (vertexUnion (parityVertexTypes V M ε) (paritySize M ε)))).filter
    (fun f=>support f=J ∧ parityProfile g M ε f=z)).card

theorem parity_count_formula {L G : Type*} [Fintype L] [CommMonoid G]
    {V:ℕ→Type*} [∀s,Fintype (V s)] (g:∀s,Partial L (V s)→G)
    (M:ℕ) (ε:Bool) (J:Finset L) (z:G) :
    ((MvPolynomial.coeff (mask J)
      (∏s∈paritySet M ε,(encoding (fun f=>groupBasis (g s f)))^(M.choose s))) z) =
      (parityCount g M ε J z:ℚ) := by
  have h:=many_group_profile_counts
      (V:=parityVertexTypes V M ε) (fun i f=>g (copyType (paritySet M ε) M i) f)
      (paritySize M ε) J z
  unfold paritySize at h
  let P : ℕ→MvPolynomial L (MonoidAlgebra ℚ G) := fun s=>encoding (fun f=>groupBasis (g s f))
  change ((MvPolynomial.coeff (mask J) (∏i∈range (Fintype.card (Copies (paritySet M ε) M)),P (copyType (paritySet M ε) M i))) z) = (parityCount g M ε J z:ℚ) at h
  rw [copy_product] at h
  exact h

theorem parity_forest_same_histogram {L G : Type*} [Fintype L] [CommMonoid G]
    {V:ℕ→Type*} [∀s,Fintype (V s)]
    (g:∀s,Partial L (V s)→G)
    (p:Finset L→Polynomial (MonoidAlgebra ℚ G))
    (h0:p ∅=1) (hd:∀J,(p J).natDegree≤J.card)
    (M:ℕ) (he:∀ (s:ℕ), s≤M → ∀ J, (p J).eval (s:MonoidAlgebra ℚ G) =
       ∑e:J↪V s, groupBasis (g s ((markedEquiv J).symm e).1)) (J:Finset L) (hJ:J.card<M) (z:G) :
    parityCount g M true J z = parityCount g M false J z := by
  have h := congrArg (fun a:MonoidAlgebra ℚ G=>a z)
    (actual_encoding_cancellation g p h0 hd M he J hJ)
  change ((MvPolynomial.coeff (mask J)
      (∏s∈paritySet M true,(encoding (fun f=>groupBasis (g s f)))^(M.choose s))) z) =
    ((MvPolynomial.coeff (mask J)
      (∏s∈paritySet M false,(encoding (fun f=>groupBasis (g s f)))^(M.choose s))) z) at h
  rw [parity_count_formula,parity_count_formula] at h
  exact_mod_cast h

#print axioms enum_product
#print axioms copy_product
#print axioms parity_count_formula
#print axioms parity_forest_same_histogram

end
end TreeAllocation
