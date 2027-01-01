import NucleusCounting
namespace GraphicRank
open Classical
variable {V K E I:Type*} [Field K] [Fintype V] [Fintype E]
noncomputable def singletonRoots (G:SimpleGraph V) [Fintype G.ConnectedComponent] : Finset V :=
  (singletonComponents G).image (root G)
omit [Fintype V] in theorem root_injective (G:SimpleGraph V) : Function.Injective (root G) := by
  intro B C h
  have H:=congrArg G.connectedComponentMk h
  simpa [root_mem] using H
theorem singletonRoots_card (G:SimpleGraph V) [Fintype G.ConnectedComponent] :
    (singletonRoots G).card=(singletonComponents G).card :=
  Finset.card_image_of_injective _ (root_injective G)
theorem singletonRoots_singleton (G:SimpleGraph V) [Fintype G.ConnectedComponent] {v:V}
    (h:v∈singletonRoots G) : singletonVertex G v := by
  obtain ⟨B,hB,rfl⟩:=Finset.mem_image.mp h
  exact singleton_component_vertex G B (by simpa [singletonComponents] using hB)
theorem matching_nucleus_vertex_bound (G:SimpleGraph V) [Fintype G.ConnectedComponent] (ends:E→V×V) (m:I→E→ℕ) (k:ℕ)
    (hinj:Function.Injective (fun e=>({(ends e).1,(ends e).2}:Finset V)))
    (hred:∀ e,∃ j,m j e=0)
    (hmatching:∀ (e:E) (j l:I), (ends e).1≠(ends e).2→
       G.connectedComponentMk (ends e).1≠G.connectedComponentMk (ends e).2→
       classMultiplicity G ends m j e=classMultiplicity G ends m l e)
    (hRank:Module.finrank K (edgeSpan (K:=K) G)≤(k-1)*(k-2))
    (hAlpha:∀ S:Finset V,
      (∀ e:E,(ends e).1∈S→(ends e).2∈S→(ends e).1≠(ends e).2→∀ j,m j e=0)→S.card≤k-2) :
    Fintype.card V≤(k-2)*(2*k-1) := by
  apply bounded_vertex_from_nucleus (K:=K) G k hRank
  rw [←singletonRoots_card]
  apply hAlpha
  intro e he1 he2 hn
  exact reduced_matching_no_singleton_edge G ends m hinj hred hmatching hn
    (singletonRoots_singleton G he1) (singletonRoots_singleton G he2)
end GraphicRank

#print axioms GraphicRank.singletonRoots
#print axioms GraphicRank.root_injective
#print axioms GraphicRank.singletonRoots_card
#print axioms GraphicRank.singletonRoots_singleton
#print axioms GraphicRank.matching_nucleus_vertex_bound
