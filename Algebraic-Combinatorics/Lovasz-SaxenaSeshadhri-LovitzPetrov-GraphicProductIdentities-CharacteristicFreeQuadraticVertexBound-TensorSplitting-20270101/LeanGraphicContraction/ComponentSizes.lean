import ProjectedEdges
namespace GraphicRank
open Classical
variable {V K:Type*} [Field K]
noncomputable def componentSize [Fintype V] (G:SimpleGraph V) (B:G.ConnectedComponent) : ℕ :=
  (Finset.univ.filter fun v=>G.connectedComponentMk v=B).card
theorem componentSize_pos [Fintype V] (G:SimpleGraph V) (B:G.ConnectedComponent) :
    0<componentSize G B := by
  apply Finset.card_pos.mpr
  exact ⟨root G B,by simp [root_mem]⟩
theorem componentSize_sum [Fintype V] (G:SimpleGraph V) [Fintype G.ConnectedComponent] :
    ∑ B,componentSize G B=Fintype.card V := by
  unfold componentSize
  exact (Finset.card_eq_sum_card_fiberwise (f:=G.connectedComponentMk) (s:=Finset.univ) (t:=Finset.univ) (fun _ _=>Finset.mem_univ _)).symm
theorem nonsingleton_size_bound [Fintype V] (G:SimpleGraph V) [Fintype G.ConnectedComponent] :
    (∑ B,if 2≤componentSize G B then componentSize G B else 0)≤2*Module.finrank K (edgeSpan (K:=K) G) := by
  have hsum:=componentSize_sum G
  have hrank:=graphic_rank_add_components (K:=K) G
  have hterms: (∑ B,if 2≤componentSize G B then componentSize G B else 0)≤
      ∑ B,2*(componentSize G B-1):=by
    apply Finset.sum_le_sum
    intro B _
    split_ifs <;> omega
  have hsumdiff:(∑ B:G.ConnectedComponent, (componentSize G B-1))=Module.finrank K (edgeSpan (K:=K) G) := by
    have H:(∑ B:G.ConnectedComponent,((componentSize G B-1)+1))=∑ B:G.ConnectedComponent,componentSize G B := by
      apply Finset.sum_congr rfl
      intro B _
      have H:=componentSize_pos G B
      omega
    rw [Finset.sum_add_distrib,Finset.sum_const,hsum] at H
    simp at H
    omega
  rw [←Finset.mul_sum,hsumdiff] at hterms
  exact hterms
theorem all_vertices_nonisolated_rank_bound [Fintype V] (G:SimpleGraph V) [Fintype G.ConnectedComponent]
    (h:∀ v,∃ w,G.Adj v w) :
    Fintype.card V≤2*Module.finrank K (edgeSpan (K:=K) G) := by
  have hsize (B:G.ConnectedComponent):2≤componentSize G B:=by
    obtain ⟨w,hw⟩:=h (root G B)
    have h1:root G B∈Finset.univ.filter (fun v=>G.connectedComponentMk v=B):=by simp [root_mem]
    have h2:w∈Finset.univ.filter (fun v=>G.connectedComponentMk v=B):=by
      simp [←SimpleGraph.ConnectedComponent.connectedComponentMk_eq_of_adj hw,root_mem]
    have hsub:({root G B,w}:Finset V)⊆Finset.univ.filter (fun v=>G.connectedComponentMk v=B):=by
      simp [Finset.insert_subset_iff,h1,h2]
    have H:=Finset.card_le_card hsub
    simpa [componentSize,hw.ne] using H
  have H:=nonsingleton_size_bound (K:=K) G
  simp only [hsize,if_true,componentSize_sum] at H
  exact H
end GraphicRank

#print axioms GraphicRank.componentSize
#print axioms GraphicRank.componentSize_pos
#print axioms GraphicRank.componentSize_sum
#print axioms GraphicRank.nonsingleton_size_bound
#print axioms GraphicRank.all_vertices_nonisolated_rank_bound
