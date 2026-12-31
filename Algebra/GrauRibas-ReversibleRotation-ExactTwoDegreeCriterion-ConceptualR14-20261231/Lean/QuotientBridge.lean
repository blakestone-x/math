import Presentation
noncomputable section
namespace GrauR14
open scoped BigOperators

def normalAlgMap : R14 →ₗ[F] WordAlg where
  toFun a:=∑ i:Fin 14,a.val i • wordAlg (basisWord i)
  map_add' a b:=by simp [ring_add,Pi.add_apply,add_smul,Finset.sum_add_distrib]
  map_smul' r a:=by simp [ring_smul,Pi.smul_apply,smul_eq_mul,←smul_smul,Finset.smul_sum]

lemma normalAlgMap_basis (i:Fin 14) : normalAlgMap (basisR i)=wordAlg (basisWord i) := by
  change (∑ j:Fin 14,basis i j•wordAlg (basisWord j))=_
  simp [basis,ite_smul]
lemma normalAlgMap_terms (L:List (Fin 14)) : normalAlgMap ⟨termsEval L⟩=normalAlgTerms L := by
  induction L with
  | nil => change normalAlgMap 0=0; exact map_zero _
  | cons i L ih =>
    change normalAlgMap (basisR i+⟨termsEval L⟩)=wordAlg (basisWord i)+normalAlgTerms L
    rw [map_add,normalAlgMap_basis,ih]

lemma eval_normalAlgMap (a:R14) : evalAlg (normalAlgMap a)=a := by
  change evalAlg (∑ i:Fin 14,a.val i•wordAlg (basisWord i))=a
  rw [map_sum]
  simp_rw [map_smul,eval_word,wordEval_basis_ring]
  apply ring_val_injective
  have h : ∀ s:Finset (Fin 14),(∑ i∈s,a.val i•basisR i).val=∑ i∈s,a.val i•basis i := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | @insert i s hi ih => simp [Finset.sum_insert hi,ih]
  rw [h,basis_expansion]
#print axioms eval_normalAlgMap

lemma evalAlg_surjective : Function.Surjective evalAlg := fun a=>⟨normalAlgMap a,eval_normalAlgMap a⟩

lemma polynomial_normal_mem (p:WordAlg) : p-normalAlgMap (evalAlg p)∈I := by
  induction p using MonoidAlgebra.induction_on with
  | hM w =>
    rw [←FreeMonoid.ofList_toList w]
    change wordAlg (FreeMonoid.toList w)-normalAlgMap (evalAlg (wordAlg (FreeMonoid.toList w)))∈I
    rw [eval_word]
    change wordAlg (FreeMonoid.toList w)-normalAlgMap ⟨termsEval (normalTerms (FreeMonoid.toList w))⟩∈I
    rw [normalAlgMap_terms]
    exact word_normal_mem _
  | hadd p q hp hq =>
    rw [map_add,map_add]
    have he:p+q-(normalAlgMap (evalAlg p)+normalAlgMap (evalAlg q))=(p-normalAlgMap (evalAlg p))+(q-normalAlgMap (evalAlg q)) := by abel
    rw [he]; exact I.add_mem hp hq
  | hsmul r p hp =>
    rw [map_smul,map_smul,←smul_sub,Algebra.smul_def]
    exact I.mul_mem_left _ _ hp
#print axioms polynomial_normal_mem

theorem I_eq_ker : I=TwoSidedIdeal.ker evalAlg := by
  apply le_antisymm I_le_ker
  intro p hp
  have hz := (TwoSidedIdeal.mem_ker (f:=evalAlg)).mp hp
  have hn:=polynomial_normal_mem p
  rw [hz,map_zero,sub_zero] at hn
  exact hn
#print axioms I_eq_ker

lemma I_ringCon_eq : I.ringCon=RingCon.ker evalAlg.toRingHom := by
  rw [I_eq_ker]
  ext x y
  rw [TwoSidedIdeal.ker_ringCon]
  rfl

/-- Exact ring presentation equivalence: the source two-sided relation ideal equals the kernel,
not merely a set of relations that holds in the finite model. -/
def sourceRingEquiv : SourceR14 ≃+* R14 := by
  unfold SourceR14
  rw [I_ringCon_eq]
  exact RingCon.quotientKerEquivOfSurjective evalAlg.toRingHom evalAlg_surjective
#print axioms sourceRingEquiv

-- FreeMonoid monoid algebra is the free associative algebra on the two generators.
def freeAlgEquiv : FreeAlgebra F Bool ≃ₐ[F] WordAlg := FreeAlgebra.equivMonoidAlgebraFreeMonoid
#print axioms freeAlgEquiv
end GrauR14
