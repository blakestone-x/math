import Interval
namespace MedianKernel
open Set
variable {E F:Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
  [AddCommGroup F] [Module ℝ F] [TopologicalSpace F] [T2Space F] [IsTopologicalAddGroup F] [ContinuousSMul ℝ F]
def triangle (a b c:E) : Set E := convexHull ℝ ({a,b,c}:Set E)
omit [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem triangle_vertex_a (a b c:E) : a∈triangle a b c := subset_convexHull ℝ _ (by simp)
omit [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem triangle_vertex_b (a b c:E) : b∈triangle a b c := subset_convexHull ℝ _ (by simp)
omit [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem triangle_vertex_c (a b c:E) : c∈triangle a b c := subset_convexHull ℝ _ (by simp)
omit [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem triangle_segment_cover {a b c x:E} (hx:x∈triangle a b c) :
    ∃ y∈segment ℝ b c,x∈segment ℝ a y := by
  unfold triangle at hx
  rw [convexHull_insert (insert_nonempty b {c}),convexHull_pair,mem_convexJoin] at hx
  obtain ⟨a',ha,y,hy,hxy⟩:=hx
  rw [mem_singleton_iff.mp ha] at hxy
  exact ⟨y,hy,hxy⟩
noncomputable def tripleSpan (K:E→F) (a b c:E) : Submodule ℝ F :=
  Submodule.span ℝ ({K a,K b,K c}:Set F)
omit [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in theorem tripleSpan_closed (K:E→F) (a b c:E) : IsClosed (tripleSpan K a b c:Set F) := by
  letI : FiniteDimensional ℝ (tripleSpan K a b c):=FiniteDimensional.span_of_finite ℝ (by exact Set.toFinite _)
  exact Submodule.closed_of_finiteDimensional _
omit [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [TopologicalSpace F] [T2Space F] [IsTopologicalAddGroup F] [ContinuousSMul ℝ F] in theorem tripleSpan_rank (K:E→F) (a b c:E) :
    Module.finrank ℝ (tripleSpan K a b c)≤3 := by
  classical
  have H:=finrank_span_finset_le_card (R:=ℝ) ({K a,K b,K c}:Finset F)
  have Hset:(↑({K a,K b,K c}:Finset F):Set F)={K a,K b,K c}:=by simp
  rw [Hset] at H
  exact H.trans Finset.card_le_three
theorem triangle_span_propagation (K:E→F) (a b c:E) (hK:ContinuousOn K (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,∃ r:ℝ,K m=r • (K x+K y)) :
    ∀ x∈triangle a b c,K x∈tripleSpan K a b c := by
  let T:=triangle a b c
  let W:=tripleSpan K a b c
  have hT:Convex ℝ T:=convex_convexHull ℝ _
  have ha:=triangle_vertex_a a b c
  have hb:=triangle_vertex_b a b c
  have hc:=triangle_vertex_c a b c
  have hKa:K a∈W:=Submodule.subset_span (by simp)
  have hKb:K b∈W:=Submodule.subset_span (by simp)
  have hKc:K c∈W:=Submodule.subset_span (by simp)
  have Hbet:∀ x∈T,∀ y∈T,x≠y→K x∈W→K y∈W→∃ m∈openSegment ℝ x y,K m∈W:=by
    intro x hx y hy hne hxW hyW
    obtain ⟨m,hm,r,hr⟩:=hmid x hx y hy hne
    exact ⟨m,hm,by rw [hr]; exact Submodule.smul_mem _ _ (Submodule.add_mem _ hxW hyW)⟩
  intro x hx
  obtain ⟨y,hy,hxy⟩:=triangle_segment_cover hx
  have hyT:=hT.segment_subset hb hc hy
  have hyW:=closed_segment_propagation hT K hK (W:Set F) (tripleSpan_closed K a b c) Hbet hb hc hKb hKc y hy
  exact closed_segment_propagation hT K hK (W:Set F) (tripleSpan_closed K a b c) Hbet ha hyT hKa hyW x hxy
theorem triangle_span_eq (K:E→F) (a b c:E) (hK:ContinuousOn K (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,∃ r:ℝ,K m=r • (K x+K y)) :
    Submodule.span ℝ (K '' triangle a b c)=tripleSpan K a b c := by
  apply le_antisymm
  · exact Submodule.span_le.mpr (by rintro _ ⟨x,hx,rfl⟩; exact triangle_span_propagation K a b c hK hmid x hx)
  · unfold tripleSpan
    apply Submodule.span_le.mpr
    intro z hz
    simp only [mem_insert_iff,mem_singleton_iff] at hz
    rcases hz with rfl|rfl|rfl
    · exact Submodule.subset_span ⟨a,triangle_vertex_a a b c,rfl⟩
    · exact Submodule.subset_span ⟨b,triangle_vertex_b a b c,rfl⟩
    · exact Submodule.subset_span ⟨c,triangle_vertex_c a b c,rfl⟩
theorem triangle_rank_three (K:E→F) (a b c:E) (hK:ContinuousOn K (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,∃ r:ℝ,K m=r • (K x+K y)) :
    Module.finrank ℝ (Submodule.span ℝ (K '' triangle a b c))≤3 := by
  rw [triangle_span_eq K a b c hK hmid]
  exact tripleSpan_rank K a b c
theorem triangle_flat_span_le (K:E→F) (a b c O:E) (hO:O∈triangle a b c) (hKO:K O=0)
    (hK:ContinuousOn K (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,K m=(1/2:ℝ) • (K x+K y)) :
    Submodule.span ℝ (K '' triangle a b c)≤Submodule.span ℝ ({K b-K a,K c-K a}:Set F) := by
  let K':=fun x=>K x-K a
  have hK':ContinuousOn K' (triangle a b c):=hK.sub continuousOn_const
  have hmid':∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
    ∃ m∈openSegment ℝ x y,∃ r:ℝ,K' m=r • (K' x+K' y):=by
      intro x hx y hy hxy
      obtain ⟨m,hm,hKm⟩:=hmid x hx y hy hxy
      refine ⟨m,hm,1/2,?_⟩
      dsimp [K']
      rw [hKm]
      module
  have H:=triangle_span_propagation K' a b c hK' hmid'
  let W:=Submodule.span ℝ ({K b-K a,K c-K a}:Set F)
  have HW:tripleSpan K' a b c=W:=by
    unfold tripleSpan K'
    rw [sub_self]
    change Submodule.span ℝ (insert 0 {K b-K a,K c-K a})=_
    rw [Submodule.span_insert_zero]
  have H0:K a∈W:=by
    have HO:=H O hO
    rw [HW] at HO
    dsimp [K'] at HO
    rw [hKO,zero_sub] at HO
    simpa using W.neg_mem HO
  apply Submodule.span_le.mpr
  rintro _ ⟨x,hx,rfl⟩
  have Hx:=H x hx
  rw [HW] at Hx
  have hsum:=W.add_mem Hx H0
  simpa [K'] using hsum
theorem triangle_rank_two_flat (K:E→F) (a b c O:E) (hO:O∈triangle a b c) (hKO:K O=0)
    (hK:ContinuousOn K (triangle a b c))
    (hmid:∀ x∈triangle a b c,∀ y∈triangle a b c,x≠y→
      ∃ m∈openSegment ℝ x y,K m=(1/2:ℝ) • (K x+K y)) :
    Module.finrank ℝ (Submodule.span ℝ (K '' triangle a b c))≤2 := by
  classical
  let W:=Submodule.span ℝ ({K b-K a,K c-K a}:Set F)
  haveI : FiniteDimensional ℝ W:=FiniteDimensional.span_of_finite ℝ (by exact Set.toFinite _)
  have H:=Submodule.finrank_mono (triangle_flat_span_le K a b c O hO hKO hK hmid)
  refine H.trans ?_
  have H2:=finrank_span_finset_le_card (R:=ℝ) ({K b-K a,K c-K a}:Finset F)
  have Hset:(↑({K b-K a,K c-K a}:Finset F):Set F)={K b-K a,K c-K a}:=by simp
  rw [Hset] at H2
  exact H2.trans Finset.card_le_two
end MedianKernel

#print axioms MedianKernel.triangle
#print axioms MedianKernel.triangle_vertex_a
#print axioms MedianKernel.triangle_vertex_b
#print axioms MedianKernel.triangle_vertex_c
#print axioms MedianKernel.triangle_segment_cover
#print axioms MedianKernel.tripleSpan
#print axioms MedianKernel.tripleSpan_closed
#print axioms MedianKernel.tripleSpan_rank
#print axioms MedianKernel.triangle_span_propagation
#print axioms MedianKernel.triangle_span_eq
#print axioms MedianKernel.triangle_rank_three
#print axioms MedianKernel.triangle_flat_span_le
#print axioms MedianKernel.triangle_rank_two_flat
