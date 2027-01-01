import Channels
namespace Polyharmonic
open Classical Complex Real Polynomial
noncomputable section
def outsidePhaseTest (m:ℕ) (Ds:List ℤ) (c:ℝ) : Prop :=
  ∃ y:ℝ,0<y∧‖(originalFactors m Ds y).prod‖=c∧phase (originalFactors m Ds y)≤π
def outsidePolynomialTest (m:ℕ) (Ds:List ℤ) (c:ℝ) : Prop :=
  ∃ X:ℝ,0<X∧evalIntPoly (modulusPolynomial m Ds) X=(4:ℝ)^(2*Ds.length)*c^2∧
    (∀ j:ℕ,0<j→j<Ds.length→0<evalIntPoly (polyRec m (Ds.take j)).2 X)∧
    0≤evalIntPoly (polyRec m Ds).2 X
theorem outside_tests_equivalent {m:ℕ} (hm:0<m) {Ds:List ℤ} (hne:Ds≠[]) (hD:offsetBound m Ds)
    {c:ℝ} (hc:zeroRadius Ds<c) : outsidePhaseTest m Ds c ↔ outsidePolynomialTest m Ds c := by
  have htarget : (4:ℝ)^(2*Ds.length)*c^2=((4:ℝ)^Ds.length*c)^2 := by rw [Nat.mul_comm,pow_mul,mul_pow]
  constructor
  · rintro ⟨y,hy,hn,hp⟩
    obtain ⟨hs,hf⟩:=(scaled_positive_phase_iff hm hne hy).mp hp
    refine ⟨4*y^2,by positivity,?_,hs,hf⟩
    rw [modulusPolynomial_eval,modulus_scaled_original m Ds hy.le,hn,htarget]
  · rintro ⟨X,hX,hroot,hs,hf⟩
    obtain ⟨y,⟨hy,hn⟩,hunique⟩:=unique_positive_height hm hne hD hc
    obtain ⟨W,hW,hu⟩:=(outside_scalar_algorithm hm hne hD hc).1
    have hY:evalIntPoly (modulusPolynomial m Ds) (4*y^2)=(4:ℝ)^(2*Ds.length)*c^2 := by
      rw [modulusPolynomial_eval,modulus_scaled_original m Ds hy.le,hn,htarget]
    have hXY:4*y^2=X := (hu _ ⟨by positivity,hY⟩).trans (hu _ ⟨hX,hroot⟩).symm
    refine ⟨y,hy,hn,(scaled_positive_phase_iff hm hne hy).mpr ?_⟩
    rw [hXY]
    exact ⟨hs,hf⟩

def negativeOffsetCount (Ds:List ℤ) : ℕ := (Ds.filter (fun D=>D<0)).length
def offsetProduct (Ds:List ℤ) : ℝ := (Ds.map (fun D:ℤ=>(D:ℝ)/4)).prod
def reciprocalSum (Ds:List ℤ) : ℝ := (Ds.map (fun D:ℤ=>((D:ℝ)/4)⁻¹)).sum
def lowCouplingCases (Ds:List ℤ) (c:ℝ) : Prop :=
  (c≤0 ∧ (∀ D∈Ds,0≤D) ∧ |c|≤offsetProduct Ds) ∨
  (0<c ∧ c<zeroRadius Ds ∧ negativeOffsetCount Ds=0) ∨
  (0<c ∧ c=zeroRadius Ds ∧ (negativeOffsetCount Ds=0 ∨ (negativeOffsetCount Ds=1 ∧ reciprocalSum Ds≤0)))
def scalarPhaseCriterion (m:ℕ) (Ds:List ℤ) (c:ℝ) : Prop :=
  lowCouplingCases Ds c ∨ (zeroRadius Ds<c ∧ outsidePhaseTest m Ds c)
def scalarPolynomialCriterion (m:ℕ) (Ds:List ℤ) (c:ℝ) : Prop :=
  lowCouplingCases Ds c ∨ (zeroRadius Ds<c ∧ outsidePolynomialTest m Ds c)
theorem scalar_criteria_equivalent {m:ℕ} (hm:0<m) {Ds:List ℤ} (hne:Ds≠[]) (hD:offsetBound m Ds)
    (c:ℝ) : scalarPhaseCriterion m Ds c ↔ scalarPolynomialCriterion m Ds c := by
  constructor
  · rintro (h|⟨hc,h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨hc,(outside_tests_equivalent hm hne hD hc).mp h⟩
  · rintro (h|⟨hc,h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨hc,(outside_tests_equivalent hm hne hD hc).mpr h⟩
theorem all_channel_scalar_criteria {m:ℕ} (hm:0<m) (n:ℕ) (c:ℝ) :
    (∀ ell,scalarPhaseCriterion m (integerOffsets m n ell) c) ↔
    (∀ ell,scalarPolynomialCriterion m (integerOffsets m n ell) c) :=
  forall_congr' (fun ell=>scalar_criteria_equivalent hm (integerOffsets_nonempty hm n ell) (integerOffsets_bound m n ell) c)
end
end Polyharmonic

#print axioms Polyharmonic.outsidePhaseTest
#print axioms Polyharmonic.outsidePolynomialTest
#print axioms Polyharmonic.outside_tests_equivalent
#print axioms Polyharmonic.negativeOffsetCount
#print axioms Polyharmonic.offsetProduct
#print axioms Polyharmonic.reciprocalSum
#print axioms Polyharmonic.lowCouplingCases
#print axioms Polyharmonic.scalarPhaseCriterion
#print axioms Polyharmonic.scalarPolynomialCriterion
#print axioms Polyharmonic.scalar_criteria_equivalent
#print axioms Polyharmonic.all_channel_scalar_criteria
