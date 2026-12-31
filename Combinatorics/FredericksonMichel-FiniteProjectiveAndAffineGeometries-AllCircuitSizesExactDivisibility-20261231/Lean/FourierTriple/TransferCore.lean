import HomPartition
open Polynomial ProjectiveTiling
namespace CircuitCertificate
noncomputable section
set_option linter.unusedSectionVars false
variable {p:ℕ} [Fact p.Prime]
variable {K F:Type*} [Field K] [Field F] [Algebra K F] [Fintype K] [Fintype F]
variable [Module (ZMod p) K] [Module (ZMod p) F]
variable [IsScalarTower (ZMod p) K K] [IsScalarTower (ZMod p) K F]
@[reducible] def primeAlgebraK (K:Type*) [Field K] [Module (ZMod p) K] [IsScalarTower (ZMod p) K K] :
    Algebra (ZMod p) K :=
  Algebra.ofModule' (fun r x=>by rw [smul_mul_assoc,one_mul]) (fun r x=>by rw [mul_comm,smul_mul_assoc,one_mul])

@[reducible] def primeAlgebraF (K F:Type*) [Field K] [Field F] [Algebra K F]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K F] :
    Algebra (ZMod p) F :=
  Algebra.ofModule' (fun r x=>by
    have h : ∀ y:F,r•y=((r•(1:K)):K)•y := fun y=>by rw [smul_assoc,one_smul]
    rw [h 1,h x,Algebra.smul_def,Algebra.smul_def,mul_one])
    (fun r x=>by
      have h : ∀ y:F,r•y=((r•(1:K)):K)•y := fun y=>by rw [smul_assoc,one_smul]
      rw [h 1,h x,Algebra.smul_def,Algebra.smul_def,mul_one,mul_comm])

-- useful for transferring witness roots to the actual input finite field
theorem exists_adjoinRoot_equiv (P:(ZMod p)[X]) (hP:Irreducible P)
    (hcard:Fintype.card F=p^P.natDegree) :
    letI := primeAlgebraF (p:=p) K F
    Nonempty (AdjoinRoot P ≃ₐ[ZMod p] F) := by
  classical
  letI := primeAlgebraF (p:=p) K F
  letI : Fact (Irreducible P) := ⟨hP⟩
  letI : NeZero P.natDegree := ⟨hP.natDegree_pos.ne'⟩
  have hdimF : Module.finrank (ZMod p) F=P.natDegree := by
    have h := Module.card_eq_pow_finrank (K:=ZMod p) (V:=F)
    rw [ZMod.card p,hcard] at h
    exact (Nat.pow_right_injective (Fact.out : p.Prime).one_lt h).symm
  have hdimA : Module.finrank (ZMod p) (AdjoinRoot P)=P.natDegree :=
    finrank_quotient_span_eq_natDegree
  letI : Module.Finite (ZMod p) (AdjoinRoot P) := Module.Finite.of_basis (AdjoinRoot.powerBasis hP.ne_zero).basis
  letI : Finite (AdjoinRoot P) := Module.finite_of_finite (ZMod p)
  letI : Fintype (AdjoinRoot P) := Fintype.ofFinite _
  have hca : Fintype.card (AdjoinRoot P)=p^P.natDegree := by
    rw [Module.card_eq_pow_finrank (K:=ZMod p),ZMod.card p,hdimA]
  let pol : (ZMod p)[X] := X^(p^P.natDegree)-X
  letI : IsSplittingField (ZMod p) (AdjoinRoot P) pol := by
    change IsSplittingField (ZMod p) (AdjoinRoot P) (X^(p^P.natDegree)-X)
    rw [←hca]
    exact FiniteField.isSplittingField_sub _ _
  letI : IsSplittingField (ZMod p) F pol := by
    change IsSplittingField (ZMod p) F (X^(p^P.natDegree)-X)
    rw [←hcard]
    exact FiniteField.isSplittingField_sub _ _
  exact ⟨(IsSplittingField.algEquiv (AdjoinRoot P) pol).trans
    (IsSplittingField.algEquiv F pol).symm⟩
#print axioms exists_adjoinRoot_equiv
end
end CircuitCertificate
