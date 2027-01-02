import Top
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.OrzechProperty
import Mathlib.Combinatorics.SimpleGraph.Acyclic
namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
local instance extCommRingInc : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq

def topAlt (k : ℕ) : V I [⋀^Fin k]→ₗ[ZMod 2] ZMod 2 :=
  topCoeff.compAlternatingMap (ExteriorAlgebra.ιMulti (ZMod 2) k)

omit [DecidableEq I] in
theorem topAlt_product (k : ℕ) (v : Fin k→V I) :
    topAlt k v=topCoeff (∏ i,wedge (v i)) := by
  change topCoeff (ExteriorAlgebra.ιMulti (ZMod 2) k v)=_
  rw [ExteriorAlgebra.ιMulti_apply,List.prod_ofFn]

theorem topAlt_basis_eval (k : ℕ) (f : Fin k→I) (hf : Function.Injective f) :
    topAlt k (fun i=>unitVec (f i)) = if k=Fintype.card I then 1 else 0 := by
  rw [topAlt_product]
  have heq : (∏ i : Fin k,wedge (unitVec (f i)))=∏ i ∈ (Finset.univ : Finset (Fin k)).image f,wedge (unitVec i) :=
    (Finset.prod_image (f:=fun i=>wedge (unitVec i)) hf.injOn).symm
  rw [heq,←basis_monomial,topCoeff_basis]
  have he : (Finset.univ.image f : Finset I)=Finset.univ ↔ k=Fintype.card I := by
    rw [←Finset.card_eq_iff_eq_univ,Finset.card_image_of_injective _ hf,Finset.card_univ,Fintype.card_fin]
  simp [he]

theorem topAlt_ne_card (k : ℕ) (hk : k≠Fintype.card I) : (topAlt k : V I [⋀^Fin k]→ₗ[ZMod 2] ZMod 2)=0 := by
  apply Module.Basis.ext_alternating (Pi.basisFun (ZMod 2) I)
  intro f hf
  simp only [Pi.basisFun_apply,AlternatingMap.zero_apply]
  exact (topAlt_basis_eval k f hf).trans (if_neg hk)

theorem topAlt_nonzero : (topAlt (Fintype.card I) : V I [⋀^Fin (Fintype.card I)]→ₗ[ZMod 2] ZMod 2)≠0 := by
  intro h
  have he := topAlt_basis_eval (Fintype.card I) (Fintype.equivFin I).symm (Fintype.equivFin I).symm.injective
  rw [h,AlternatingMap.zero_apply,if_pos rfl] at he
  exact zero_ne_one he

theorem topAlt_basis_full (b : Module.Basis (Fin (Fintype.card I)) (ZMod 2) (V I)) :
    topAlt (Fintype.card I) b=1 := by
  by_contra hn
  have hz : topAlt (Fintype.card I) b=0 := by
    rcases (show ∀x : ZMod 2,x=0 ∨ x=1 by decide) _ with h|h
    · exact h
    · exact False.elim (hn h)
  apply topAlt_nonzero (I:=I)
  apply Module.Basis.ext_alternating b
  intro f hf
  let p := Equiv.ofBijective f ⟨hf,Finite.surjective_of_injective hf⟩
  change topAlt (Fintype.card I) (b ∘ p)=0
  rw [AlternatingMap.map_perm,hz,smul_zero]

theorem topAlt_nonzero_iff_span (k : ℕ) (hk : k=Fintype.card I) (v : Fin k→V I) :
    topAlt k v=1 ↔ Submodule.span (ZMod 2) (Set.range v)=⊤ := by
  subst k
  constructor
  · intro h
    have hi : LinearIndependent (ZMod 2) v := by
      by_contra hd
      have hz := (topAlt (Fintype.card I)).map_linearDependent v hd
      rw [h] at hz
      exact one_ne_zero hz
    exact hi.span_eq_top_of_card_eq_finrank' (by simp)
  · intro h
    have hi : LinearIndependent (ZMod 2) v := by
      exact linearIndependent_of_top_le_span_of_card_eq_finrank h.ge (by simp)
    let b : Module.Basis (Fin (Fintype.card I)) (ZMod 2) (V I) := Module.Basis.mk hi h.ge
    simpa [b] using topAlt_basis_full b

theorem topCoeff_family (J : Type*) [Fintype J] (v : J→V I) :
    topCoeff (∏ j,wedge (v j)) =
      if Fintype.card J=Fintype.card I ∧ Submodule.span (ZMod 2) (Set.range v)=⊤ then 1 else 0 := by
  let e := (Fintype.equivFin J).symm
  rw [←Equiv.prod_comp e,←topAlt_product]
  by_cases h : Fintype.card J=Fintype.card I
  · have hr : Set.range (v ∘ e)=Set.range v := by
      ext x
      constructor
      · rintro ⟨i,rfl⟩; exact ⟨e i,rfl⟩
      · rintro ⟨j,rfl⟩; exact ⟨e.symm j,by simp⟩
    have hr' : Set.range (fun i=>v (e i))=Set.range v := hr
    have hh : topAlt (Fintype.card J) (fun i=>v (e i))=1 ↔ Submodule.span (ZMod 2) (Set.range v)=⊤ := by
      rw [←hr']
      exact topAlt_nonzero_iff_span _ h _
    by_cases hs : Submodule.span (ZMod 2) (Set.range v)=⊤
    · rw [if_pos ⟨h,hs⟩]
      exact hh.mpr hs
    · rw [if_neg (fun hh=>hs hh.2)]
      rcases (show ∀x : ZMod 2,x=0 ∨ x=1 by decide) _ with hz|hz
      · exact hz
      · exact False.elim (hs (hh.mp hz))
  · rw [topAlt_ne_card _ h,AlternatingMap.zero_apply,if_neg (fun hh=>h hh.1)]
end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {W : Type*} [Fintype W] [DecidableEq W]
abbrev RootCoord (r : W) := {w : W // w≠r}
def vertexVec (r v : W) : V (RootCoord r) :=
  if h : v≠r then unitVec ⟨v,h⟩ else 0

omit [Fintype W] in
theorem vertexVec_root (r : W) : vertexVec r r=0 := by simp [vertexVec]
omit [Fintype W] in
theorem vertexVec_nonroot (r : W) (i : RootCoord r) : vertexVec r i.val=unitVec i := by
  simp [vertexVec,i.property]

def edgeVec (r : W) : Sym2 W→V (RootCoord r) :=
  Sym2.lift ⟨fun u v=>vertexVec r u+vertexVec r v,fun _ _=>add_comm _ _⟩

omit [Fintype W] in
theorem edgeVec_pair (r u v : W) : edgeVec r s(u,v)=vertexVec r u+vertexVec r v := rfl

def incidenceSpan (G : SimpleGraph W) (r : W) : Submodule (ZMod 2) (V (RootCoord r)) :=
  Submodule.span (ZMod 2) (Set.range (fun e : G.edgeSet=>edgeVec r e.val))

omit [Fintype W] in
theorem edge_in_span (G : SimpleGraph W) (r : W) {u v : W} (h : G.Adj u v) :
    vertexVec r u+vertexVec r v∈incidenceSpan G r := by
  rw [←edgeVec_pair]
  exact Submodule.subset_span ⟨⟨s(u,v),(SimpleGraph.mem_edgeSet _).mpr h⟩,rfl⟩

omit [Fintype W] in
theorem walk_in_span (G : SimpleGraph W) (r : W) {u v : W} (p : G.Walk u v) :
    vertexVec r u+vertexVec r v∈incidenceSpan G r := by
  induction p with
  | @nil u =>
    have hz : vertexVec r u+vertexVec r u=0 := by ext i; exact CharTwo.add_self_eq_zero _
    rw [hz]; exact Submodule.zero_mem _
  | @cons u v w h p ih =>
    have hh := edge_in_span G r h
    have he := Submodule.add_mem _ hh ih
    have hz : (vertexVec r u+vertexVec r v)+(vertexVec r v+vertexVec r w)=vertexVec r u+vertexVec r w := by
      ext i
      simp only [Pi.add_apply]
      rw [add_assoc,←add_assoc (vertexVec r v i),CharTwo.add_self_eq_zero,zero_add]
    rwa [hz] at he

theorem connected_span_top (G : SimpleGraph W) (r : W) (h : G.Connected) : incidenceSpan G r=⊤ := by
  apply top_unique
  rw [←(Pi.basisFun (ZMod 2) (RootCoord r)).span_eq]
  apply Submodule.span_le.mpr
  rintro _ ⟨i,rfl⟩
  obtain ⟨p⟩ := h.preconnected r i.val
  have hh := walk_in_span G r p
  rw [vertexVec_root,zero_add,vertexVec_nonroot] at hh
  simpa [Pi.basisFun_apply,unitVec] using hh

def cutFunctional (G : SimpleGraph W) (r : W) : V (RootCoord r) →ₗ[ZMod 2] ZMod 2 :=
  ∑ i : RootCoord r, if G.Reachable r i.val then 0 else LinearMap.proj i

theorem cutFunctional_basis (G : SimpleGraph W) (r : W) (i : RootCoord r) :
    cutFunctional G r (unitVec i)=if G.Reachable r i.val then 0 else 1 := by
  unfold cutFunctional
  rw [LinearMap.sum_apply,Finset.sum_eq_single i]
  · by_cases h : G.Reachable r i.val <;> simp [h,unitVec]
  · intro j hj hn
    by_cases h : G.Reachable r j.val <;> simp [h,unitVec,Ne.symm hn]
  · simp

theorem cutFunctional_vertex (G : SimpleGraph W) (r v : W) :
    cutFunctional G r (vertexVec r v)=if G.Reachable r v then 0 else 1 := by
  by_cases hr : v=r
  · subst v
    simp [vertexVec]
  · rw [vertexVec,dif_pos hr,cutFunctional_basis]

theorem cutFunctional_edge (G : SimpleGraph W) (r : W) (e : G.edgeSet) :
    cutFunctional G r (edgeVec r e.val)=0 := by
  obtain ⟨t,ht⟩ := e
  refine Sym2.inductionOn t ?_ ht
  intro u v huv
  have h := (SimpleGraph.mem_edgeSet _).mp huv
  have he : G.Reachable r u ↔ G.Reachable r v :=
    ⟨fun h' => h'.trans h.reachable,fun h' => h'.trans h.reachable.symm⟩
  rw [edgeVec_pair,map_add,cutFunctional_vertex,cutFunctional_vertex]
  simp [he,CharTwo.add_self_eq_zero]

theorem span_top_connected (G : SimpleGraph W) (r : W) (h : incidenceSpan G r=⊤) : G.Connected := by
  rw [SimpleGraph.connected_iff]
  refine ⟨?_,⟨r⟩⟩
  have he : incidenceSpan G r≤LinearMap.ker (cutFunctional G r) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨e,rfl⟩
    exact LinearMap.mem_ker.mpr (cutFunctional_edge G r e)
  have hr : ∀v,G.Reachable r v := by
    intro v
    by_contra hv
    have hh : vertexVec r v∈incidenceSpan G r := by rw [h]; trivial
    have hz := LinearMap.mem_ker.mp (he hh)
    rw [cutFunctional_vertex,if_neg hv] at hz
    exact one_ne_zero hz
  exact fun u v=>(hr u).symm.trans (hr v)

theorem incidence_span_iff_connected (G : SimpleGraph W) (r : W) : incidenceSpan G r=⊤ ↔ G.Connected :=
  ⟨span_top_connected G r,connected_span_top G r⟩

end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {W : Type*} [Fintype W] [LinearOrder W] [DecidableEq W]
local instance extCommRingGraph (r : W) : CommRing (E (V (RootCoord r))) where
  __ := (inferInstance : Ring (E (V (RootCoord r))))
  mul_comm := fun x y => (all_commute x y).eq

theorem graph_wedge_tree (G : SimpleGraph W) (r : W) :
    letI : Fintype G.edgeSet := Fintype.ofFinite _
    topCoeff (∏ e : G.edgeSet,wedge (edgeVec r e.val)) =
      if G.IsTree then 1 else 0 := by
  letI : Fintype G.edgeSet := Fintype.ofFinite _
  rw [topCoeff_family]
  change (if Fintype.card G.edgeSet=Fintype.card (RootCoord r) ∧ incidenceSpan G r=⊤ then 1 else 0)=_
  have hcard : Fintype.card (RootCoord r)=Fintype.card W-1 := by
    rw [Fintype.card_subtype_compl (fun w : W=>w=r),Fintype.card_subtype_eq]
  have hp : 0<Fintype.card W := Fintype.card_pos_iff.mpr ⟨r⟩
  have he : (Fintype.card G.edgeSet=Fintype.card (RootCoord r) ∧ incidenceSpan G r=⊤) ↔ G.IsTree := by
    rw [incidence_span_iff_connected,SimpleGraph.isTree_iff_connected_and_card,Nat.card_eq_fintype_card,Nat.card_eq_fintype_card,hcard]
    constructor <;> rintro ⟨h1,h2⟩
    · exact ⟨h2,by omega⟩
    · exact ⟨by omega,h1⟩
  by_cases h : G.IsTree
  · rw [if_pos (he.mpr h),if_pos h]
  · rw [if_neg (he.not.mpr h),if_neg h]

end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {W : Type*} [Fintype W] [LinearOrder W] [DecidableEq W]
local instance extCommRingGraph2 (r : W) : CommRing (E (V (RootCoord r))) where
  __ := (inferInstance : Ring (E (V (RootCoord r))))
  mul_comm := fun x y => (all_commute x y).eq

omit [LinearOrder W] [DecidableEq W] in
theorem subset_edgeSet_eq (G : SimpleGraph W) (F : Finset (Sym2 W)) (hF : F⊆G.edgeFinset) :
    (SimpleGraph.fromEdgeSet (F : Set (Sym2 W))).edgeSet=(F : Set (Sym2 W)) := by
  rw [SimpleGraph.edgeSet_fromEdgeSet]
  ext e
  constructor
  · exact fun h=>h.1
  · intro he
    exact ⟨he,G.not_isDiag_of_mem_edgeFinset (hF he)⟩

theorem graph_edge_wedge_finset (G : SimpleGraph W) (r : W) (F : Finset (Sym2 W)) (hF : F⊆G.edgeFinset) :
    topCoeff (∏ e ∈ F,wedge (edgeVec r e))=
      if (SimpleGraph.fromEdgeSet (F : Set (Sym2 W))).IsTree then 1 else 0 := by
  let H := SimpleGraph.fromEdgeSet (F : Set (Sym2 W))
  letI : Fintype H.edgeSet := Fintype.ofFinite _
  have he : H.edgeSet=(F : Set (Sym2 W)) := subset_edgeSet_eq G F hF
  have hp : (∏ e : H.edgeSet,wedge (edgeVec r e.val))=∏ e ∈ F,wedge (edgeVec r e) := by
    let eqv : H.edgeSet ≃ ↥F := Equiv.subtypeEquivRight fun e=>by rw [he]; rfl
    calc
      _ = ∏ e : ↥F,wedge (edgeVec r e.val) := Equiv.prod_comp eqv (fun e : ↥F=>wedge (edgeVec r e.val))
      _ = _ := by rw [Finset.univ_eq_attach]; exact Finset.prod_attach F (fun e : Sym2 W=>wedge (edgeVec r e))
  rw [←hp]
  exact graph_wedge_tree H r

def candidateEdges (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ) : Finset (Finset (Sym2 W)) :=
  G.edgeFinset.powerset.filter (fun F=>∀x∈X,(SimpleGraph.fromEdgeSet (F : Set (Sym2 W))).degree x∈D x)

def validTrees (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ) : Finset (Finset (Sym2 W)) :=
  (candidateEdges G X D).filter (fun F=>(SimpleGraph.fromEdgeSet (F : Set (Sym2 W))).IsTree)

theorem parity_as_exterior_sum (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ) (r : W) :
    ((validTrees G X D).card : ZMod 2)=
      topCoeff (∑ F∈candidateEdges G X D,∏ e∈F,wedge (edgeVec r e)) := by
  rw [map_sum]
  unfold validTrees
  rw [Finset.card_filter,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro F hF
  have hsub : F⊆G.edgeFinset := Finset.mem_powerset.mp (Finset.mem_filter.mp hF).1
  rw [graph_edge_wedge_finset G r F hsub]
  split_ifs <;> simp

end
end DegreeParity

#print axioms DegreeParity.topAlt_product
#print axioms DegreeParity.topAlt_basis_eval
#print axioms DegreeParity.topAlt_ne_card
#print axioms DegreeParity.topAlt_nonzero
#print axioms DegreeParity.topAlt_basis_full
#print axioms DegreeParity.topAlt_nonzero_iff_span
#print axioms DegreeParity.topCoeff_family
#print axioms DegreeParity.vertexVec_root
#print axioms DegreeParity.vertexVec_nonroot
#print axioms DegreeParity.edgeVec_pair
#print axioms DegreeParity.edge_in_span
#print axioms DegreeParity.walk_in_span
#print axioms DegreeParity.connected_span_top
#print axioms DegreeParity.cutFunctional_basis
#print axioms DegreeParity.cutFunctional_vertex
#print axioms DegreeParity.cutFunctional_edge
#print axioms DegreeParity.span_top_connected
#print axioms DegreeParity.incidence_span_iff_connected
#print axioms DegreeParity.graph_wedge_tree
#print axioms DegreeParity.subset_edgeSet_eq
#print axioms DegreeParity.graph_edge_wedge_finset
#print axioms DegreeParity.parity_as_exterior_sum
