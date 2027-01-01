import K6Obstruction
namespace K6
open Set Metric Classical Topology
noncomputable section
variable {E : Type*} [NormedAddCommGroup E]

def graphOf {J : Set ℝ} (f : J → sphere (0:E) 1) : Set (E×ℝ) :=
    {z | ∃ j:J, z=((f j:E),(j:ℝ))}

theorem graphOf_lateral {J : Set ℝ} (f : J → sphere (0:E) 1) (hJ : J⊆Ioo 0 1) :
    graphOf f⊆lateralCylinder := by
  rintro z ⟨j,rfl⟩
  exact ⟨(f j).property,hJ j.property⟩

theorem graphOf_unique {J : Set ℝ} {f : J → sphere (0:E) 1} (hf : Function.Injective f) :
    ∀ x∈graphOf f, ∀ y∈graphOf f, x.1=y.1 → x=y := by
  rintro x ⟨i,rfl⟩ y ⟨j,rfl⟩ h
  have he : i=j := hf (Subtype.ext h)
  subst j
  rfl

theorem graphOf_domain {J : Set ℝ} (f : J → sphere (0:E) 1) : boundaryDomain (graphOf f) = range f := by
  ext u
  constructor
  · rintro ⟨s,j,hj⟩
    exact ⟨j,Subtype.ext (congrArg Prod.fst hj).symm⟩
  · rintro ⟨j,rfl⟩
    exact ⟨j,j,rfl⟩

theorem graphOf_gdelta {J : Set ℝ} {f : J → sphere (0:E) 1} (hJ : IsGδ J) (hf : Continuous f) :
    IsGδ (graphOf f) := by
  let e : E×J → E×ℝ := Prod.map id Subtype.val
  have he : IsEmbedding e := IsEmbedding.id.prodMap IsEmbedding.subtypeVal
  let S : Set (E×J) := {z | z.1=(f z.2:E)}
  have hS : IsClosed S := isClosed_eq continuous_fst ((continuous_subtype_val.comp hf).comp continuous_snd)
  obtain ⟨T,hT,hpre⟩ := he.isInducing.isClosed_iff.mp hS
  have hG : graphOf f = T∩{z : E×ℝ | z.2∈J} := by
    ext z
    constructor
    · rintro ⟨j,rfl⟩
      have hmem : ((f j:E),j)∈S := rfl
      have h' : ((f j:E),j)∈e ⁻¹' T := hpre.symm ▸ hmem
      exact ⟨h',j.property⟩
    · rintro ⟨ht,hj⟩
      let j : J := ⟨z.2,hj⟩
      have h' : (z.1,j)∈e ⁻¹' T := ht
      have hmem : (z.1,j)∈S := hpre ▸ h'
      exact ⟨j,Prod.ext hmem rfl⟩
  rw [hG]
  exact hT.isGδ.inter (isGδ_induced continuous_snd hJ)

variable [NormedSpace ℝ E] [StrictConvexSpace ℝ E] [Nontrivial E] [ProperSpace E]
theorem continuous_parameter_obstruction {J : Set ℝ} {f : J → sphere (0:E) 1} (hJ : IsGδ J)
    (hI : J⊆Ioo 0 1) (hf : Continuous f) (hinj : Function.Injective f)
    (hn : ∀ n, ¬DeltaClass n (range f)) :
    Convex ℝ (realized (graphOf f)) ∧ IsGδ (realized (graphOf f)) ∧
    closure (realized (graphOf f))=solidCylinder ∧ ∀ n, ¬ConvRank n (realized (graphOf f)) := by
  apply actual_Borel_rank_obstruction (graphOf_lateral f hI) (graphOf_unique hinj) (graphOf_gdelta hJ hf)
  intro n
  rw [graphOf_domain]
  exact hn n
end
end K6

#print axioms K6.graphOf
#print axioms K6.graphOf_lateral
#print axioms K6.graphOf_unique
#print axioms K6.graphOf_domain
#print axioms K6.graphOf_gdelta
#print axioms K6.continuous_parameter_obstruction
