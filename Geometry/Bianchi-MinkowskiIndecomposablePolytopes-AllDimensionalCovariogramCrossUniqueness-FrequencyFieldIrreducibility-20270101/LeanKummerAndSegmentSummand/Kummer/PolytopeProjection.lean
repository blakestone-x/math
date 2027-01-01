import Kummer.FiniteFibers
import Mathlib.Analysis.Convex.Join
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.LocallyConvex.Separation
namespace SegmentSummand
noncomputable section
open Classical Set Pointwise Finset
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
/-- Remove redundant generating points without changing the convex hull. -/
theorem prune_hull (A : Finset V) : ∃ B⊆A,convexHull ℝ (B : Set V)=convexHull ℝ (A : Set V)∧
    ∀ x∈B,x∉convexHull ℝ (B.erase x : Set V) := by
  refine Finset.strongInduction (p:=fun A=>∃ B⊆A,convexHull ℝ (B : Set V)=convexHull ℝ (A : Set V)∧∀ x∈B,x∉convexHull ℝ (B.erase x : Set V)) ?_ A
  intro A ih
  by_cases h : ∃ x∈A,x∈convexHull ℝ (A.erase x : Set V)
  · obtain ⟨x,hx,hx'⟩ := h
    obtain ⟨B,hB,hBe,hBi⟩ := ih (A.erase x) (Finset.erase_ssubset hx)
    have he : convexHull ℝ (A.erase x : Set V)=convexHull ℝ (A : Set V) := by
      apply Set.Subset.antisymm (convexHull_mono (Finset.erase_subset _ _))
      apply convexHull_min _ (convex_convexHull _ _)
      intro y hy
      by_cases hh : y=x
      · rwa [hh]
      · exact subset_convexHull ℝ _ (Finset.mem_erase.mpr ⟨hh,hy⟩)
    exact ⟨B,hB.trans (Finset.erase_subset _ _),hBe.trans he,hBi⟩
  · exact ⟨A,Finset.Subset.refl A,rfl,fun x hx hx'=>h ⟨x,hx,hx'⟩⟩
/-- Every retained point of a finite irredundant generating set is uniquely exposed. -/
theorem retained_exposed (B : Finset V) {x : V} (hx : x∈B) (hirr : x∉convexHull ℝ (B.erase x : Set V)) :
    ∃ ℓ : V→ₗ[ℝ]ℝ,∀ w∈convexHull ℝ (B : Set V),w≠x→ℓ w<ℓ x := by
  by_cases hne : (B.erase x).Nonempty
  · have hclosed := ((B.erase x).finite_toSet.isCompact_convexHull ℝ).isClosed
    obtain ⟨ℓ,r,hr,hr'⟩ := geometric_hahn_banach_closed_point (convex_convexHull ℝ _) hclosed hirr
    refine ⟨ℓ.toLinearMap,?_⟩
    intro w hw hneq
    have hB : (B : Set V)=insert x (B.erase x : Set V) := by ext z; simp [hx]
    rw [hB,convexHull_insert (by exact_mod_cast hne),mem_convexJoin] at hw
    obtain ⟨a,ha,y,hy,hw'⟩ := hw
    have ha' : a=x := Set.mem_singleton_iff.mp ha
    subst a
    rw [segment_eq_image] at hw'
    obtain ⟨t,ht,rfl⟩ := hw'
    have ht' : 0<t := by
      by_contra hbad
      have h0 : t=0 := le_antisymm (le_of_not_gt hbad) ht.1
      simp [h0] at hneq
    change ℓ ((1-t)•x+t•y)<ℓ x
    rw [map_add,map_smul,map_smul,smul_eq_mul,smul_eq_mul]
    have hlt := (hr y hy).trans hr'
    nlinarith
  · have he : (B.erase x)=∅ := Finset.not_nonempty_iff_eq_empty.mp hne
    have hB : B={x} := by rw [←Finset.insert_erase hx,he]; rfl
    refine ⟨0,?_⟩
    intro w hw hneq
    rw [hB] at hw
    simp at hw
    exact False.elim (hneq hw)

variable {E : Type*} [AddCommGroup E] [Module ℝ E]
/-- Actual polytope-projection segment split from the absence of unique fiber-direction maximizers. -/
theorem polytope_projection_segment {P : Set E} (hP : Convex ℝ P) (hPn : P.Nonempty)
    (p : E→ₗ[ℝ] V) (f : E) (hker : LinearMap.ker p=ℝ∙f)
    (A : Finset V) (hproj : p '' P=convexHull ℝ (A : Set V))
    (hnotuniq : ∀ ℓ : V→ₗ[ℝ]ℝ,∃ x∈P,∃ y∈P,x≠y∧(∀ w∈P,ℓ (p w)≤ℓ (p x))∧(∀ w∈P,ℓ (p w)≤ℓ (p y))) :
    ∃ ε : ℝ,0<ε∧Convex ℝ (anchor P (ε•f)) ∧ P=anchor P (ε•f)+segment ℝ 0 (ε•f) := by
  obtain ⟨B,hB,hBe,hBi⟩ := prune_hull A
  have hproj' : p '' P=convexHull ℝ (B : Set V) := hproj.trans hBe.symm
  have hBn : B.Nonempty := by
    have hh : (convexHull ℝ (B : Set V)).Nonempty := by rw [←hproj']; exact hPn.image p
    exact_mod_cast convexHull_nonempty_iff.mp hh
  letI : Nonempty B := ⟨⟨hBn.choose,hBn.choose_spec⟩⟩
  apply exposed_projected_fibers hP f p hker (fun i : B=>i.val)
  · simpa using hproj'
  · intro i
    obtain ⟨ℓ,hℓ⟩ := retained_exposed B i.property (hBi i.val i.property)
    exact ⟨ℓ,by rwa [hproj']⟩
  · exact hnotuniq
end
end SegmentSummand

#print axioms SegmentSummand.prune_hull
#print axioms SegmentSummand.retained_exposed
#print axioms SegmentSummand.polytope_projection_segment
