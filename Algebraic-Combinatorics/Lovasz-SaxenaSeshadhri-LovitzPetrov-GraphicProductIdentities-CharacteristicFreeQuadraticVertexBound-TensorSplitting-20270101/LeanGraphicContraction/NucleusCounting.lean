import ReducedMatching
namespace GraphicRank
open Classical
variable {V K:Type*} [Field K] [Fintype V]
noncomputable def singletonComponents (G:SimpleGraph V) [Fintype G.ConnectedComponent] : Finset G.ConnectedComponent :=
  Finset.univ.filter (fun B=>componentSize G B=1)
theorem card_split_components (G:SimpleGraph V) [Fintype G.ConnectedComponent] :
    Fintype.card V=(∑ B,if 2≤componentSize G B then componentSize G B else 0)+(singletonComponents G).card := by
  rw [←componentSize_sum G,singletonComponents,Finset.card_filter,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro B _
  have H:=componentSize_pos G B
  split_ifs <;> omega
theorem singleton_component_vertex (G:SimpleGraph V) (B:G.ConnectedComponent) (h:componentSize G B=1) :
    singletonVertex G (root G B) := by
  intro t ht
  have ht':G.connectedComponentMk t=B:=ht.trans (root_mem G B)
  have h1:root G B∈Finset.univ.filter (fun v=>G.connectedComponentMk v=B):=by simp [root_mem]
  have h2:t∈Finset.univ.filter (fun v=>G.connectedComponentMk v=B):=by simp [ht']
  exact Finset.card_le_one.mp h.le _ h2 _ h1
theorem bounded_vertex_from_nucleus (G:SimpleGraph V) [Fintype G.ConnectedComponent] (k:ℕ)
    (hRank:Module.finrank K (edgeSpan (K:=K) G)≤(k-1)*(k-2))
    (hSingleton:(singletonComponents G).card≤k-2) :
    Fintype.card V≤(k-2)*(2*k-1) := by
  have H:=nonsingleton_size_bound (K:=K) G
  rw [card_split_components G]
  calc
    _≤2*Module.finrank K (edgeSpan (K:=K) G)+(k-2):=Nat.add_le_add H hSingleton
    _≤2*((k-1)*(k-2))+(k-2):=Nat.add_le_add_right (Nat.mul_le_mul_left 2 hRank) _
    _=(k-2)*(2*k-1):=by
      by_cases h:k=0
      · subst k; norm_num
      · have H:2*k-1=2*(k-1)+1:=by omega
        rw [H]
        ring
end GraphicRank

#print axioms GraphicRank.singletonComponents
#print axioms GraphicRank.card_split_components
#print axioms GraphicRank.singleton_component_vertex
#print axioms GraphicRank.bounded_vertex_from_nucleus
