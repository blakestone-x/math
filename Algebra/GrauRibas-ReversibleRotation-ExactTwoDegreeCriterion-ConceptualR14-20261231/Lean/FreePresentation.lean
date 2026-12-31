import QuotientBridge
noncomputable section
namespace GrauR14
abbrev FreeWords := FreeAlgebra F Bool

def freeWord : List Bool → FreeWords
  | [] => 1
  | a::w => FreeAlgebra.ι F a*freeWord w
lemma freeAlgEquiv_letter (a:Bool) : freeAlgEquiv (FreeAlgebra.ι F a)=wordAlg [a] := by
  unfold freeAlgEquiv FreeAlgebra.equivMonoidAlgebraFreeMonoid wordAlg
  simp
lemma wordAlg_cons (a:Bool) (w:List Bool) : wordAlg (a::w)=wordAlg [a]*wordAlg w := by
  unfold wordAlg
  rw [←map_mul]
  rfl
lemma freeAlgEquiv_word (w:List Bool) : freeAlgEquiv (freeWord w)=wordAlg w := by
  induction w with
  | nil => change freeAlgEquiv 1=wordAlg []; rw [map_one]; rfl
  | cons a w ih =>
    rw [freeWord,map_mul,freeAlgEquiv_letter,ih]; exact (wordAlg_cons a w).symm
#print axioms freeAlgEquiv_word

/-- The exact source relations, transported along the canonical word algebra equivalence. -/
def freeSourceRelations : Set FreeWords := freeAlgEquiv ⁻¹' sourceRelations

def freeSourceI : TwoSidedIdeal FreeWords := TwoSidedIdeal.span freeSourceRelations
abbrev FreeSourceR14 := freeSourceI.ringCon.Quotient

def freeEval : FreeWords →ₐ[F] R14 := evalAlg.comp freeAlgEquiv.toAlgHom
lemma freeEval_apply (a:FreeWords) : freeEval a=evalAlg (freeAlgEquiv a) := rfl
lemma freeEval_surjective : Function.Surjective freeEval := evalAlg_surjective.comp freeAlgEquiv.surjective

theorem freeSourceI_eq_ker : freeSourceI=TwoSidedIdeal.ker freeEval := by
  apply le_antisymm
  · apply TwoSidedIdeal.span_le.mpr
    intro x hx
    exact (TwoSidedIdeal.mem_ker (f:=freeEval)).mpr (eval_relation _ hx)
  · intro x hx
    have he:evalAlg (freeAlgEquiv x)=0 := (TwoSidedIdeal.mem_ker (f:=freeEval)).mp hx
    have hI:freeAlgEquiv x∈I:=by rw [I_eq_ker]; exact (TwoSidedIdeal.mem_ker (f:=evalAlg)).mpr he
    let J:TwoSidedIdeal WordAlg:=freeSourceI.comap freeAlgEquiv.symm.toRingHom
    have hIJ:I≤J := by
      apply TwoSidedIdeal.span_le.mpr
      intro y hy
      change freeAlgEquiv.symm y∈freeSourceI
      apply TwoSidedIdeal.subset_span
      change freeAlgEquiv (freeAlgEquiv.symm y)∈sourceRelations
      simpa using hy
    have hJ:=hIJ hI
    change freeAlgEquiv.symm (freeAlgEquiv x)∈freeSourceI at hJ
    simpa using hJ
#print axioms freeSourceI_eq_ker
lemma freeSourceI_ringCon_eq : freeSourceI.ringCon=RingCon.ker freeEval.toRingHom := by
  rw [freeSourceI_eq_ker]
  ext x y; rw [TwoSidedIdeal.ker_ringCon]; rfl

def freeSourceRingEquiv : FreeSourceR14 ≃+* R14 := by
  unfold FreeSourceR14
  rw [freeSourceI_ringCon_eq]
  exact RingCon.quotientKerEquivOfSurjective freeEval.toRingHom freeEval_surjective
#print axioms freeSourceRingEquiv
end GrauR14
