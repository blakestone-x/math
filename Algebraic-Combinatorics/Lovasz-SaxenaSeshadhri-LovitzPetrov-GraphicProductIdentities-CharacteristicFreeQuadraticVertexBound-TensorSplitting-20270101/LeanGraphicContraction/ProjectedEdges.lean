import GraphicSpan
namespace GraphicRank
open Classical
variable {V K:Type*} [Field K]
theorem diff_support {u v:V} (h:u≠v) :
    (diff (K:=K) u v).support={u,v} := by
  classical
  ext i
  by_cases h1:i=u
  · subst i
    simp [diff,Finsupp.mem_support_iff,h]
  · by_cases h2:i=v
    · subst i
      simp [diff,Finsupp.mem_support_iff,Ne.symm h]
    · simp [diff,Finsupp.mem_support_iff,h1,h2]
theorem diff_eq_zero_iff {u v:V} : diff (K:=K) u v=0↔u=v := by
  constructor
  · intro h
    by_contra hn
    have H:=diff_support (K:=K) hn
    rw [h,Finsupp.support_zero] at H
    have hu:u∈({u,v}:Finset V):=by simp
    rw [←H] at hu
    simp at hu
  · rintro rfl
    simp [diff]
theorem collapse_diff (G:SimpleGraph V) (u v:V) :
    collapse G (diff (K:=K) u v)=diff (G.connectedComponentMk u) (G.connectedComponentMk v) := by
  unfold diff
  rw [map_sub,collapse_single,collapse_single]
theorem collapse_diff_zero_iff (G:SimpleGraph V) (u v:V) :
    collapse G (diff (K:=K) u v)=0↔G.Reachable u v := by
  rw [collapse_diff,diff_eq_zero_iff,SimpleGraph.ConnectedComponent.eq]
theorem projected_pairs_proportional (G:SimpleGraph V) {u v w z:V}
    (huv:G.connectedComponentMk u≠G.connectedComponentMk v)
    (hwz:G.connectedComponentMk w≠G.connectedComponentMk z) {a:K} (ha:a≠0)
    (h:collapse G (diff (K:=K) u v)=a • collapse G (diff w z)) :
    ({G.connectedComponentMk u,G.connectedComponentMk v}:Finset G.ConnectedComponent)=
      {G.connectedComponentMk w,G.connectedComponentMk z} := by
  rw [collapse_diff,collapse_diff] at h
  have H:=congrArg Finsupp.support h
  rw [diff_support huv,Finsupp.support_smul_eq ha,diff_support hwz] at H
  exact H
theorem singleton_projected_edge_unique (G:SimpleGraph V) {u v w z:V}
    (huv:u≠v)
    (hu:∀ t,G.connectedComponentMk t=G.connectedComponentMk u→t=u)
    (hv:∀ t,G.connectedComponentMk t=G.connectedComponentMk v→t=v)
    {a:K} (ha:a≠0)
    (h:collapse G (diff (K:=K) u v)=a • collapse G (diff w z)) :
    (w=u∧z=v)∨(w=v∧z=u) := by
  have hn:G.connectedComponentMk u≠G.connectedComponentMk v:=fun H=>huv (hu v H.symm).symm
  have hn':G.connectedComponentMk w≠G.connectedComponentMk z:=by
    intro H
    rw [collapse_diff,collapse_diff,H,(diff_eq_zero_iff (K:=K)).mpr rfl,smul_zero] at h
    exact hn (diff_eq_zero_iff.mp h)
  have H:=projected_pairs_proportional G hn hn' ha h
  have hw:G.connectedComponentMk w∈({G.connectedComponentMk u,G.connectedComponentMk v}:Finset G.ConnectedComponent):=by rw [H]; simp
  have hz:G.connectedComponentMk z∈({G.connectedComponentMk u,G.connectedComponentMk v}:Finset G.ConnectedComponent):=by rw [H]; simp
  simp only [Finset.mem_insert,Finset.mem_singleton] at hw hz
  rcases hw with hw|hw <;> rcases hz with hz|hz
  · exact False.elim (hn' (hw.trans hz.symm))
  · exact Or.inl ⟨hu w hw,hv z hz⟩
  · exact Or.inr ⟨hv w hw,hu z hz⟩
  · exact False.elim (hn' (hw.trans hz.symm))
end GraphicRank

#print axioms GraphicRank.diff_support
#print axioms GraphicRank.diff_eq_zero_iff
#print axioms GraphicRank.collapse_diff
#print axioms GraphicRank.collapse_diff_zero_iff
#print axioms GraphicRank.projected_pairs_proportional
#print axioms GraphicRank.singleton_projected_edge_unique
