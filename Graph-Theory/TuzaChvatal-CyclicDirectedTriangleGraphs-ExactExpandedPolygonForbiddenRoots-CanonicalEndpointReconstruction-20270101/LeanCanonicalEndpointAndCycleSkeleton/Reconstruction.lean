import CanonicalTriangles
namespace TuzaCyclic
open Finset
variable {S T V:Type*} [Fintype S] [DecidableEq S] [Fintype T] [DecidableEq T]
noncomputable def canonicalTriangleFamily (order:T→Fin 3→S) : Finset (Finset (Arc (CanonicalVertex order))) := by
  classical
  exact (univ:Finset T).image (prescribedTriangle order)
omit [DecidableEq T] in theorem canonical_family_exact [DecidableEq V] (order:T→Fin 3→S) (host:S→Arc V)
    (h:∀ v i,(host (order v i)).2=(host (order v (i+1))).1) (hi:Function.Injective host)
    (hn:∀ a,(host a).1≠(host a).2)
    (hcomplete:∀ Q:Finset (Arc V),cyclic Q→Q⊆(univ:Finset S).image host→∃ v,Q=(symbolTriple order v).image host)
    (Q:Finset (Arc (CanonicalVertex order))) :
    Q∈canonicalTriangleFamily order↔
      @cyclic (CanonicalVertex order) (Classical.decEq _) Q∧Q⊆canonicalHostArcs order := by
  classical
  constructor
  · intro hQ
    obtain ⟨v,_,rfl⟩:=mem_image.mp hQ
    exact ⟨prescribedTriangle_cyclic order v (canonical_arc_loopless order host h hn),prescribedTriangle_subset order v⟩
  · intro hQ
    obtain ⟨v,rfl⟩:=canonical_no_extra_cycles order host h hi hn hcomplete Q hQ.1 hQ.2
    exact mem_image_of_mem _ (mem_univ v)
omit [Fintype S] [Fintype T] [DecidableEq T] in theorem prescribedTriangle_injective (order:T→Fin 3→S)
    (hi:Function.Injective (canonicalArc order)) (hs:Function.Injective (symbolTriple order)) :
    Function.Injective (prescribedTriangle order) := by
  classical
  intro v w h
  apply hs
  exact Finset.image_injective hi h
omit [Fintype S] [Fintype T] [DecidableEq T] in theorem prescribedTriangle_intersection (order:T→Fin 3→S)
    (hi:Function.Injective (canonicalArc order)) (v w:T) :
    intersects (prescribedTriangle order v) (prescribedTriangle order w)↔
      ∃ a,a∈symbolTriple order v∧a∈symbolTriple order w := by
  classical
  constructor
  · rintro ⟨e,hv,hw⟩
    obtain ⟨a,ha,rfl⟩:=mem_image.mp hv
    obtain ⟨b,hb,he⟩:=mem_image.mp hw
    exact ⟨a,ha,(hi he)▸hb⟩
  · rintro ⟨a,hv,hw⟩
    exact ⟨canonicalArc order a,mem_image_of_mem _ hv,mem_image_of_mem _ hw⟩
noncomputable def canonicalVertexEquiv (order:T→Fin 3→S)
    (hi:Function.Injective (canonicalArc order)) (hs:Function.Injective (symbolTriple order)) :
    T≃↥(canonicalTriangleFamily order) := by
  classical
  apply Equiv.ofBijective (fun v=>⟨prescribedTriangle order v,mem_image_of_mem _ (mem_univ v)⟩)
  constructor
  · intro v w h
    exact prescribedTriangle_injective order hi hs (congrArg Subtype.val h)
  · intro Q
    obtain ⟨v,_,hv⟩:=mem_image.mp Q.prop
    exact ⟨v,Subtype.ext hv⟩
omit [Fintype S] [DecidableEq T] in theorem canonical_graph_reconstruction (H:SimpleGraph T) (order:T→Fin 3→S)
    (hi:Function.Injective (canonicalArc order)) (hs:Function.Injective (symbolTriple order))
    (hshare:∀ v w,v≠w→(H.Adj v w↔∃ a,a∈symbolTriple order v∧a∈symbolTriple order w)) :
    ∃ e:T≃↥(canonicalTriangleFamily order),
      (∀ v,(e v).val=prescribedTriangle order v) ∧
      ∀ v w,H.Adj v w↔(triangleGraph (canonicalTriangleFamily order)).Adj (e v) (e w) := by
  classical
  let e:=canonicalVertexEquiv order hi hs
  refine ⟨e,fun _=>rfl,?_⟩
  intro v w
  constructor
  · intro hh
    refine ⟨fun he=>hh.ne (e.injective he),?_⟩
    exact (prescribedTriangle_intersection order hi v w).mpr ((hshare v w hh.ne).mp hh)
  · intro hh
    have hn:v≠w:=fun he=>hh.1 (congrArg e he)
    exact (hshare v w hn).mpr ((prescribedTriangle_intersection order hi v w).mp hh.2)
end TuzaCyclic

#print axioms TuzaCyclic.canonicalTriangleFamily
#print axioms TuzaCyclic.canonical_family_exact
#print axioms TuzaCyclic.prescribedTriangle_injective
#print axioms TuzaCyclic.prescribedTriangle_intersection
#print axioms TuzaCyclic.canonicalVertexEquiv
#print axioms TuzaCyclic.canonical_graph_reconstruction
