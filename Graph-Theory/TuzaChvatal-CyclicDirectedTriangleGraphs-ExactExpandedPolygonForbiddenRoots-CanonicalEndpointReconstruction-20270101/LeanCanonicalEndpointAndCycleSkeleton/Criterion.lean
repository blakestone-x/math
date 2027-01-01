import Reconstruction
namespace TuzaCyclic
open Finset
universe u
variable {S T:Type u} [Fintype S] [DecidableEq S] [Fintype T]
def HostConditions {V:Type u} [DecidableEq V] (order:T→Fin 3→S) (host:S→Arc V) : Prop :=
    Function.Injective host ∧ (∀ a,(host a).1≠(host a).2) ∧
    (∀ v i,(host (order v i)).2=(host (order v (i+1))).1) ∧
    (∀ Q:Finset (Arc V),cyclic Q→Q⊆(univ:Finset S).image host→∃ v,Q=(symbolTriple order v).image host)
def CanonicalConditions (order:T→Fin 3→S) : Prop :=
    Function.Injective (canonicalArc order) ∧
    (∀ a,(canonicalArc order a).1≠(canonicalArc order a).2) ∧
    (∀ Q:Finset (Arc (CanonicalVertex order)),
      Q∈canonicalTriangleFamily order↔@cyclic (CanonicalVertex order) (Classical.decEq _) Q∧Q⊆canonicalHostArcs order)
theorem host_implies_canonical {V:Type u} [DecidableEq V] (order:T→Fin 3→S) (host:S→Arc V)
    (hh:HostConditions order host) : CanonicalConditions order := by
  obtain ⟨hi,hn,h,hcomplete⟩:=hh
  exact ⟨canonical_arc_injective order host h hi,canonical_arc_loopless order host h hn,
    canonical_family_exact order host h hi hn hcomplete⟩
theorem canonical_implies_host (order:T→Fin 3→S) (hc:CanonicalConditions order) :
    @HostConditions S T _ _ (CanonicalVertex order) (Classical.decEq _) order (canonicalArc order) := by
  classical
  obtain ⟨hi,hn,hc⟩:=hc
  refine ⟨hi,hn,canonical_head_tail order,?_⟩
  intro Q hQ hsub
  have hsub':Q⊆canonicalHostArcs order:=by
    intro e he
    have hh:=hsub he
    simp only [canonicalHostArcs,mem_image] at hh ⊢
    exact hh
  have hQ':Q∈canonicalTriangleFamily order:=(hc Q).mpr ⟨hQ,hsub'⟩
  obtain ⟨v,_,hv⟩:=mem_image.mp hQ'
  refine ⟨v,?_⟩
  rw [←hv]
  ext e
  simp only [prescribedTriangle,mem_image]
theorem canonical_endpoint_criterion (order:T→Fin 3→S) :
    (∃ V:Type u,∃ d:DecidableEq V,∃ host:S→Arc V,@HostConditions S T _ _ V d order host)↔CanonicalConditions order := by
  constructor
  · rintro ⟨V,d,host,h⟩
    letI:=d
    exact host_implies_canonical order host h
  · intro h
    exact ⟨CanonicalVertex order,Classical.decEq _,canonicalArc order,canonical_implies_host order h⟩
end TuzaCyclic

#print axioms TuzaCyclic.HostConditions
#print axioms TuzaCyclic.CanonicalConditions
#print axioms TuzaCyclic.host_implies_canonical
#print axioms TuzaCyclic.canonical_implies_host
#print axioms TuzaCyclic.canonical_endpoint_criterion
