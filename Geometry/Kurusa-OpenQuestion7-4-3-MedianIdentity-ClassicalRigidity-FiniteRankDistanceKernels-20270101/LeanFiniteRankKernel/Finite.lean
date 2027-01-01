import FullCore
namespace MedianKernel
open Classical Set
variable {E F:Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
  [AddCommGroup F] [Module ℝ F] [TopologicalSpace F] [T2Space F] [IsTopologicalAddGroup F] [ContinuousSMul ℝ F]
theorem triangle_span_finiteDimensional (K:E→F) (a b c:E) (hK:ContinuousOn K (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,∃ r:ℝ,K m=r • (K x+K y)) :
    FiniteDimensional ℝ (Submodule.span ℝ (K '' triangle a b c)) := by
  rw [triangle_span_eq K a b c hK hmid]
  exact FiniteDimensional.span_of_finite ℝ (by exact Set.toFinite _)
theorem triangle_flat_span_finiteDimensional (K:E→F) (a b c O:E) (hO:O∈triangle a b c) (hKO:K O=0)
    (hK:ContinuousOn K (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,K m=(1/2:ℝ) • (K x+K y)) :
    FiniteDimensional ℝ (Submodule.span ℝ (K '' triangle a b c)) := by
  let W:=Submodule.span ℝ ({K b-K a,K c-K a}:Set F)
  letI : FiniteDimensional ℝ W:=FiniteDimensional.span_of_finite ℝ (by exact Set.toFinite _)
  exact Submodule.finiteDimensional_of_le (triangle_flat_span_le K a b c O hO hKO hK hmid)
end MedianKernel
namespace MedianKernel
open Classical Set Real
variable {E:Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
omit [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem flatKernel_range_eq_centered_image (D:E→E→ℝ) (O:E) (T:Set E) (hO:O∈T) :
    range (flatDistanceKernel (fun x y:T=>D x y) ⟨O,hO⟩)=centeredKernel D O T '' T := by
  ext f
  constructor
  · rintro ⟨x,rfl⟩
    exact ⟨x.val,x.prop,rfl⟩
  · rintro ⟨x,hx,rfl⟩
    exact ⟨⟨x,hx⟩,rfl⟩
theorem flat_median_triangle_actual_rank (D:E→E→ℝ) (a b c O:E) (hO:O∈triangle a b c)
    (hdiag:D O O=0) (hs:∀ y∈triangle a b c,D O y=D y O)
    (hD:∀ y∈triangle a b c,ContinuousOn (fun x=>D x y) (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→∃ m∈openSegment ℝ x y,
      ∀ z∈triangle a b c,2*(D m z/2)^2-(D x z/2)^2-(D y z/2)^2=-2*(D x y/4)^2) :
    Module.finrank ℝ (kernelSpan (flatDistanceKernel (fun x y:triangle a b c=>D x y) ⟨O,hO⟩))≤2 := by
  rw [kernelSpan,flatKernel_range_eq_centered_image]
  exact flat_median_triangle_rank D a b c O hO hdiag hs hD hmid
end MedianKernel

#print axioms MedianKernel.triangle_span_finiteDimensional
#print axioms MedianKernel.triangle_flat_span_finiteDimensional
#print axioms MedianKernel.flatKernel_range_eq_centered_image
#print axioms MedianKernel.flat_median_triangle_actual_rank
