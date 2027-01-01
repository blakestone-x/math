import Kummer.Segment
namespace SegmentSummand
noncomputable section
open Classical Set Pointwise Finset
variable {E V : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup V] [Module ℝ V]
/-- Uniform positive segment summand from finitely many projected generating points with two distinct lifts. -/
theorem finite_projected_fibers {ι : Type*} [Fintype ι] [Nonempty ι] {P : Set E} (hP : Convex ℝ P)
    (f : E) (p : E→ₗ[ℝ]V) (hker : LinearMap.ker p=ℝ∙f)
    (z : ι→V) (hproj : p '' P=convexHull ℝ (Set.range z))
    (hlifts : ∀ i,∃ x∈P,∃ y∈P,x≠y∧p x=z i∧p y=z i) :
    ∃ ε : ℝ,0<ε ∧ Convex ℝ (anchor P (ε•f)) ∧ P=anchor P (ε•f)+segment ℝ 0 (ε•f) := by
  have hseg : ∀ i,∃ y∈P,∃ t : ℝ,0<t∧y+t•f∈P∧p y=z i := by
    intro i
    obtain ⟨x,hx,y,hy,hne,hpx,hpy⟩ := hlifts i
    have hmem : y-x∈LinearMap.ker p := by rw [LinearMap.mem_ker,map_sub,hpx,hpy,sub_self]
    rw [hker,Submodule.mem_span_singleton] at hmem
    obtain ⟨t,ht⟩ := hmem
    have htne : t≠0 := by intro hz; rw [hz,zero_smul] at ht; exact hne (sub_eq_zero.mp ht.symm).symm
    rcases lt_or_gt_of_ne htne with ht0|ht0
    · refine ⟨y,hy,-t,neg_pos.mpr ht0,?_,hpy⟩
      have he : y+(-t)•f=x := by rw [neg_smul,ht]; abel
      rwa [he]
    · refine ⟨x,hx,t,ht0,?_,hpx⟩
      have he : x+t•f=y := by rw [ht]; abel
      rwa [he]
  choose y hy t ht using hseg
  let S : Finset ℝ := Finset.univ.image t
  have hS : S.Nonempty := Finset.univ_nonempty.image t
  let ε := S.min' hS
  have hεs := Finset.min'_mem S hS
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp hεs
  have hε : 0<ε := by change 0<S.min' hS; rw [←hi]; exact (ht i).1
  have hmin : ∀ i,ε≤t i := fun i=>Finset.min'_le _ _ (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩)
  have hker' : LinearMap.ker p=ℝ∙(ε•f) := by rw [Submodule.span_singleton_smul_eq (isUnit_iff_ne_zero.mpr hε.ne'),hker]
  refine ⟨ε,hε,segment_from_projected_hull hP _ p hker' _ hproj ?_⟩
  rintro _ ⟨i,rfl⟩
  refine ⟨y i,hy i,?_,(ht i).2.2⟩
  let u : ℝ := ε/t i
  have hu : 0≤u := div_nonneg hε.le (ht i).1.le
  have hu1 : u≤1 := (div_le_iff₀ (ht i).1).2 (by simpa using hmin i)
  have hh := hP (hy i) (ht i).2.1 (sub_nonneg.mpr hu1) hu (by ring : 1-u+u=1)
  have hcoef : u*t i=ε := by dsimp [u]; field_simp [(ht i).1.ne']
  rw [smul_add,smul_smul,←add_assoc,←add_smul,sub_add_cancel,one_smul,hcoef] at hh
  exact hh
/-- Fiber lifts follow from exposed projected generators and nonunique lift maximizers. -/
theorem exposed_projected_fibers {ι : Type*} [Fintype ι] [Nonempty ι] {P : Set E} (hP : Convex ℝ P)
    (f : E) (p : E→ₗ[ℝ]V) (hker : LinearMap.ker p=ℝ∙f)
    (z : ι→V) (hproj : p '' P=convexHull ℝ (Set.range z))
    (hexp : ∀ i,∃ ℓ : V→ₗ[ℝ]ℝ,∀ w∈p '' P,w≠z i→ℓ w<ℓ (z i))
    (hnotuniq : ∀ ℓ : V→ₗ[ℝ]ℝ,∃ x∈P,∃ y∈P,x≠y∧(∀ w∈P,ℓ (p w)≤ℓ (p x))∧(∀ w∈P,ℓ (p w)≤ℓ (p y))) :
    ∃ ε : ℝ,0<ε ∧ Convex ℝ (anchor P (ε•f)) ∧ P=anchor P (ε•f)+segment ℝ 0 (ε•f) := by
  apply finite_projected_fibers hP f p hker z hproj
  intro i
  obtain ⟨ℓ,hℓ⟩ := hexp i
  obtain ⟨x,hx,y,hy,hne,hmaxx,hmaxy⟩ := hnotuniq ℓ
  have hz : z i∈p '' P := by rw [hproj]; exact subset_convexHull ℝ _ ⟨i,rfl⟩
  obtain ⟨w,hw,he⟩ := hz
  refine ⟨x,hx,y,hy,hne,?_,?_⟩
  · by_contra hbad
    exact (not_lt_of_ge (he ▸ hmaxx w hw)) (hℓ _ ⟨x,hx,rfl⟩ hbad)
  · by_contra hbad
    exact (not_lt_of_ge (he ▸ hmaxy w hw)) (hℓ _ ⟨y,hy,rfl⟩ hbad)
end
end SegmentSummand

#print axioms SegmentSummand.finite_projected_fibers
#print axioms SegmentSummand.exposed_projected_fibers
