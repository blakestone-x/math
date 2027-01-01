import Kummer.PolytopeProjection
import Kummer.Compact
import Mathlib.Analysis.Convex.Extreme
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Dual.Lemmas
namespace SegmentSummand
noncomputable section
open Classical Set Pointwise Finset
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
/-- The ordinary closed normal cone at a point of a convex set, in its finite-dimensional dual. -/
def normalCone (P : Set E) (v : E) : Set (E→L[ℝ]ℝ) := {ℓ | ∀ y∈P,ℓ y≤ℓ v}

omit [FiniteDimensional ℝ E] in theorem unique_max_extreme {P : Set E} {v : E} (hv : v∈P) (ℓ : E→L[ℝ]ℝ)
    (hmax : ∀ y∈P,ℓ y≤ℓ v) (huniq : ∀ y∈P,y≠v→ℓ y<ℓ v) : v∈P.extremePoints ℝ := by
  rw [mem_extremePoints_iff_left]
  refine ⟨hv,?_⟩
  intro x hx y hy hvseg
  by_contra hne
  rw [openSegment_eq_image] at hvseg
  obtain ⟨t,ht,he⟩ := hvseg
  have hh := congrArg ℓ he
  rw [map_add,map_smul,map_smul,smul_eq_mul,smul_eq_mul] at hh
  have hx' := huniq x hx hne
  have hy' := hmax y hy
  nlinarith [ht.1,ht.2]

omit [FiniteDimensional ℝ E] in theorem unique_max_interior (A : Finset E) {v : E} (ℓ : E→L[ℝ]ℝ)
    (huniq : ∀ y∈convexHull ℝ (A : Set E),y≠v→ℓ y<ℓ v) :
    ℓ∈interior (normalCone (convexHull ℝ (A : Set E)) v) := by
  let U : Set (E→L[ℝ]ℝ) := ⋂ y∈A.erase v,{g | g y<g v}
  have hU : IsOpen U := by
    unfold U
    apply isOpen_biInter_finset
    intro y _
    exact isOpen_lt (ContinuousLinearMap.apply ℝ ℝ y).continuous (ContinuousLinearMap.apply ℝ ℝ v).continuous
  have hℓU : ℓ∈U := by
    simp only [U,Set.mem_iInter,Set.mem_setOf_eq]
    intro y hy
    obtain ⟨hne,hyA⟩ := Finset.mem_erase.mp hy
    exact huniq y (subset_convexHull ℝ _ hyA) hne
  have hsub : U⊆normalCone (convexHull ℝ (A : Set E)) v := by
    intro g hg
    have hall : ∀ y∈A,g y≤g v := by
      intro y hy
      by_cases he : y=v
      · rw [he]
      · have hh := Set.mem_iInter.mp (Set.mem_iInter.mp hg y) (Finset.mem_erase.mpr ⟨he,hy⟩)
        exact hh.le
    have hconv : Convex ℝ {y : E | g y≤g v} := convex_halfSpace_le g.toLinearMap.isLinear (g v)
    exact convexHull_min hall hconv
  exact mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset (hU.mem_nhds hℓU) hsub)
/-- A literal finite-dimensional projection whose kernel is the prescribed line. -/
theorem exists_line_projection {f : E} (hf : f≠0) : ∃ p : E→ₗ[ℝ]E,LinearMap.ker p=ℝ∙f := by
  obtain ⟨g,hg⟩ := Module.Projective.exists_dual_eq_one ℝ hf
  let p : E→ₗ[ℝ]E := LinearMap.id-g.smulRight f
  refine ⟨p,?_⟩
  ext x
  rw [LinearMap.mem_ker,Submodule.mem_span_singleton]
  change x-(g x)•f=0 ↔ ∃ a : ℝ,a•f=x
  constructor
  · intro hx; exact ⟨g x,(sub_eq_zero.mp hx).symm⟩
  · rintro ⟨a,rfl⟩; simp [hg]
/-- Exact source Lemma6, with every polytope given literally as the hull of a finite set. -/
theorem normal_cone_segment (A : Finset E) (hA : A.Nonempty) {f : E} (hf : f≠0)
    (hno : ∀ v∈(convexHull ℝ (A : Set E)).extremePoints ℝ,∀ ℓ : E→L[ℝ]ℝ,
      ℓ f=0→ℓ∉interior (normalCone (convexHull ℝ (A : Set E)) v)) :
    ∃ (δ : ℝ) (B : Set E),0<δ∧Convex ℝ B∧IsCompact B∧
      convexHull ℝ (A : Set E)=B+segment ℝ ((-δ)•f) (δ•f) := by
  let P := convexHull ℝ (A : Set E)
  have hP : Convex ℝ P := convex_convexHull _ _
  have hPn : P.Nonempty := (Finset.coe_nonempty.mpr hA).convexHull
  have hc : IsCompact P := A.finite_toSet.isCompact_convexHull ℝ
  obtain ⟨p,hker⟩ := exists_line_projection hf
  have hp : p f=0 := LinearMap.mem_ker.mp (by rw [hker]; exact Submodule.mem_span_singleton_self f)
  let C := A.image p
  have hproj : p '' P=convexHull ℝ (C : Set E) := by rw [LinearMap.image_convexHull,Finset.coe_image]
  have hnotuniq : ∀ ℓ : E→ₗ[ℝ]ℝ,∃ x∈P,∃ y∈P,x≠y∧(∀ w∈P,ℓ (p w)≤ℓ (p x))∧(∀ w∈P,ℓ (p w)≤ℓ (p y)) := by
    intro g
    let ℓ : E→L[ℝ]ℝ := (g.comp p).toContinuousLinearMap
    obtain ⟨x,hx,hmax⟩ := hc.exists_isMaxOn hPn ℓ.continuous.continuousOn
    have hmax' : ∀ y∈P,ℓ y≤ℓ x := hmax
    have hℓ : ℓ f=0 := by change g (p f)=0; rw [hp,map_zero]
    by_cases hu : ∀ y∈P,y≠x→ℓ y<ℓ x
    · exact False.elim (hno x (unique_max_extreme hx ℓ hmax' hu) ℓ hℓ (unique_max_interior A ℓ hu))
    · push Not at hu
      obtain ⟨y,hy,hne,hle⟩ := hu
      refine ⟨x,hx,y,hy,hne.symm,?_,?_⟩
      · exact hmax'
      · intro w hw; exact (hmax' w hw).trans hle
  obtain ⟨ε,hε,ha,he⟩ := polytope_projection_segment hP hPn p f hker C hproj hnotuniq
  obtain ⟨B,hBc,hBcomp,hBe⟩ := symmetric_segment_summand hP hc f ε he
  exact ⟨ε/2,B,by positivity,hBc,hBcomp,hBe⟩
end
end SegmentSummand

#print axioms SegmentSummand.normalCone
#print axioms SegmentSummand.unique_max_extreme
#print axioms SegmentSummand.unique_max_interior
#print axioms SegmentSummand.exists_line_projection
#print axioms SegmentSummand.normal_cone_segment
