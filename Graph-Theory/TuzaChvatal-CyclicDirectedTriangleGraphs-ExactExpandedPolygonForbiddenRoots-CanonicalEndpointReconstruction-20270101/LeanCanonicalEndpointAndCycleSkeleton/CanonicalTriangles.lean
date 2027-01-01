import EndpointQuotient
namespace TuzaCyclic
open Finset
variable {S T V W:Type*}
def symbolTriple [DecidableEq S] (order:T→Fin 3→S) (v:T) : Finset S :=
  (univ:Finset (Fin 3)).image (order v)
noncomputable def prescribedTriangle [DecidableEq S] (order:T→Fin 3→S) (v:T) :
    Finset (Arc (CanonicalVertex order)) := by
  classical
  exact (symbolTriple order v).image (canonicalArc order)
noncomputable def canonicalHostArcs [Fintype S] (order:T→Fin 3→S) : Finset (Arc (CanonicalVertex order)) := by
  classical
  exact (univ:Finset S).image (canonicalArc order)
theorem prescribedTriangle_cyclic [DecidableEq S] (order:T→Fin 3→S) (v:T)
    (hn:∀ a,(canonicalArc order a).1≠(canonicalArc order a).2) :
    @cyclic (CanonicalVertex order) (Classical.decEq _) (prescribedTriangle order v) := by
  classical
  let a:=(canonicalArc order (order v 0)).1
  let b:=(canonicalArc order (order v 1)).1
  let c:=(canonicalArc order (order v 2)).1
  have h0 : canonicalArc order (order v 0)=(a,b) := Prod.ext rfl (canonical_head_tail order v 0)
  have h1 : canonicalArc order (order v 1)=(b,c) := Prod.ext rfl (canonical_head_tail order v 1)
  have h2 : canonicalArc order (order v 2)=(c,a) := Prod.ext rfl (canonical_head_tail order v 2)
  refine ⟨a,b,c,?_,?_,?_,?_⟩
  · have h:=hn (order v 0); rw [h0] at h; exact h
  · have h:=hn (order v 1); rw [h1] at h; exact h
  · have h:=hn (order v 2); rw [h2] at h; exact h
  · unfold prescribedTriangle symbolTriple
    have hu:(univ:Finset (Fin 3))={0,1,2}:=by decide
    rw [image_image,hu]
    simp [tri,h0,h1,h2]
    ext e
    simp
theorem prescribedTriangle_subset [Fintype S] [DecidableEq S] (order:T→Fin 3→S) (v:T) :
    prescribedTriangle order v⊆canonicalHostArcs order := by
  classical
  unfold prescribedTriangle canonicalHostArcs
  exact image_mono (canonicalArc order) (subset_univ _)
theorem cyclic_image_of_loopless [DecidableEq V] [DecidableEq W] (f:V→W) (Q:Finset (Arc V))
    (hQ:cyclic Q) (hn:∀ e∈Q,f e.1≠f e.2) : cyclic (Q.image (mapArc f)) := by
  obtain ⟨a,b,c,hab,hbc,hca,rfl⟩:=hQ
  refine ⟨f a,f b,f c,hn (a,b) (by simp [tri]),hn (b,c) (by simp [tri]),hn (c,a) (by simp [tri]),?_⟩
  simp [tri,mapArc]
theorem canonicalArc_map_injOn [Fintype S] (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1) (hi:Function.Injective host) :
    Set.InjOn (mapArc (vertexMap order host h)) (↑(canonicalHostArcs order):Set (Arc (CanonicalVertex order))) := by
  classical
  intro x hx y hy he
  obtain ⟨a,_,rfl⟩:=mem_image.mp hx
  obtain ⟨b,_,rfl⟩:=mem_image.mp hy
  rw [map_canonical_arc, map_canonical_arc] at he
  rw [hi he]
theorem canonicalHostArcs_image [Fintype S] [DecidableEq V] (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1) :
    (canonicalHostArcs order).image (mapArc (vertexMap order host h))=(univ:Finset S).image host := by
  classical
  unfold canonicalHostArcs
  rw [image_image]
  congr 1
theorem prescribedTriangle_image [DecidableEq S] [DecidableEq V] (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1) (v:T) :
    (prescribedTriangle order v).image (mapArc (vertexMap order host h))=
      (symbolTriple order v).image host := by
  classical
  unfold prescribedTriangle
  rw [image_image]
  congr 1
theorem canonical_no_extra_cycles [Fintype S] [DecidableEq S] [DecidableEq V]
    (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1) (hi:Function.Injective host)
    (hn:∀ a,(host a).1≠(host a).2)
    (hcomplete:∀ Q:Finset (Arc V),cyclic Q→Q⊆(univ:Finset S).image host→∃ v,Q=(symbolTriple order v).image host)
    (Q:Finset (Arc (CanonicalVertex order)))
    (hQ:@cyclic (CanonicalVertex order) (Classical.decEq _) Q) (hsub:Q⊆canonicalHostArcs order) :
    ∃ v,Q=prescribedTriangle order v := by
  classical
  let f:=vertexMap order host h
  have hloop:∀ e∈Q,f e.1≠f e.2:=by
    intro e he
    obtain ⟨a,_,rfl⟩:=mem_image.mp (hsub he)
    exact hn a
  have hc:=@cyclic_image_of_loopless (CanonicalVertex order) V (Classical.decEq _) _ f Q hQ hloop
  have hsub':Q.image (mapArc f)⊆(univ:Finset S).image host:=by
    rw [←canonicalHostArcs_image order host h]
    exact image_mono (mapArc f) hsub
  obtain ⟨v,hv⟩:=hcomplete _ hc hsub'
  rw [←prescribedTriangle_image order host h v] at hv
  have hf:=canonicalArc_map_injOn order host h hi
  refine ⟨v,Subset.antisymm ?_ ?_⟩
  · intro e he
    have hem : mapArc f e∈(prescribedTriangle order v).image (mapArc f):=hv ▸ mem_image_of_mem _ he
    obtain ⟨e',he',heq⟩:=mem_image.mp hem
    have hEq:=hf (prescribedTriangle_subset order v he') (hsub he) heq
    exact hEq▸he'
  · intro e he
    have hem : mapArc f e∈Q.image (mapArc f):=hv.symm ▸ mem_image_of_mem _ he
    obtain ⟨e',he',heq⟩:=mem_image.mp hem
    have hEq:=hf (hsub he') (prescribedTriangle_subset order v he) heq
    exact hEq▸he'
end TuzaCyclic

#print axioms TuzaCyclic.symbolTriple
#print axioms TuzaCyclic.prescribedTriangle
#print axioms TuzaCyclic.canonicalHostArcs
#print axioms TuzaCyclic.prescribedTriangle_cyclic
#print axioms TuzaCyclic.prescribedTriangle_subset
#print axioms TuzaCyclic.cyclic_image_of_loopless
#print axioms TuzaCyclic.canonicalArc_map_injOn
#print axioms TuzaCyclic.canonicalHostArcs_image
#print axioms TuzaCyclic.prescribedTriangle_image
#print axioms TuzaCyclic.canonical_no_extra_cycles
