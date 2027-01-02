import Incidence
import MultiCenter
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
namespace DegreeParity.AllStars
noncomputable section
open scoped BigOperators
open Classical
variable {S R : Type*} [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R]
abbrev Vert := S⊕R

def graphOf (Y : S→Finset R) (H : SimpleGraph R) : SimpleGraph (S⊕R) where
  Adj x y := match x,y with
    | Sum.inl s,Sum.inr r => r∈Y s
    | Sum.inr r,Sum.inl s => r∈Y s
    | Sum.inr r,Sum.inr t => H.Adj r t
    | _,_ => False
  symm := by intro x y; cases x <;> cases y <;> simp_all [H.adj_comm]
  loopless := ⟨by intro x; cases x <;> simp⟩

def localStar (G : SimpleGraph (S⊕R)) (s : S) : Finset R :=
  Finset.univ.filter (fun r=>G.Adj (Sum.inl s) (Sum.inr r))

def innerGraph (G : SimpleGraph (S⊕R)) : SimpleGraph R :=
  G.comap Sum.inr

omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] in
theorem graphOf_le (Y N : S→Finset R) (H G : SimpleGraph R)
    (hY : ∀s,Y s⊆N s) (hH : H≤G) : graphOf Y H≤graphOf N G := by
  intro x y h
  cases x <;> cases y
  · exact False.elim h
  · exact hY _ h
  · exact hY _ h
  · exact hH h

omit [Fintype S] [DecidableEq S] [DecidableEq R] in
theorem localStar_graphOf (Y : S→Finset R) (H : SimpleGraph R) (s : S) :
    localStar (graphOf Y H) s=Y s := by
  ext r
  simp [localStar,graphOf]

omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] in
theorem innerGraph_graphOf (Y : S→Finset R) (H : SimpleGraph R) :
    innerGraph (graphOf Y H)=H := rfl

omit [Fintype S] [DecidableEq S] [DecidableEq R] in
theorem graphOf_recover (N : S→Finset R) (G : SimpleGraph R) (T : SimpleGraph (S⊕R))
    (hT : T≤graphOf N G) : graphOf (localStar T) (innerGraph T)=T := by
  ext x y
  cases x <;> cases y
  · exact iff_of_false id (fun h=>hT h)
  · simp [graphOf,localStar]
  · rw [T.adj_comm]; simp [graphOf,localStar]
  · rfl

omit [Fintype S] [DecidableEq S] [DecidableEq R] in
theorem localStar_le (Y : S→Finset R) (G : SimpleGraph R) (T : SimpleGraph (S⊕R))
    (hT : T≤graphOf Y G) (s : S) : localStar T s⊆Y s := by
  intro r hr
  exact hT (Finset.mem_filter.mp hr).2

omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] in
theorem innerGraph_le (Y : S→Finset R) (G : SimpleGraph R) (T : SimpleGraph (S⊕R))
    (hT : T≤graphOf Y G) : innerGraph T≤G := by
  intro u v h
  exact hT h

omit [DecidableEq S] [DecidableEq R] in
theorem localStar_degree (N : S→Finset R) (G : SimpleGraph R) (T : SimpleGraph (S⊕R))
    (hT : T≤graphOf N G) (s : S) : (localStar T s).card=T.degree (Sum.inl s) := by
  rw [←SimpleGraph.card_neighborFinset_eq_degree]
  apply Finset.card_bij (fun r _=>Sum.inr r)
  · intro r hr
    exact (SimpleGraph.mem_neighborFinset T _ _).mpr (Finset.mem_filter.mp hr).2
  · intro u hu v hv he
    exact Sum.inr.inj he
  · intro v hv
    have ha := (SimpleGraph.mem_neighborFinset T _ _).mp hv
    cases v with
    | inl t => exact False.elim (hT ha)
    | inr r=>exact ⟨r,Finset.mem_filter.mpr ⟨Finset.mem_univ _,ha⟩,rfl⟩

def choices (N : S→Finset R) (D : S→Finset ℕ) (s : S) :=
  (N s).powerset.filter (fun Y=>Y.card∈D s)

def TreeData (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) :=
  {p : ((s : S)→{Y : Finset R // Y∈choices N D s}) × {F : Finset (Sym2 R) // F⊆G.edgeFinset} //
      (graphOf (fun s=>p.1 s|>.val) (SimpleGraph.fromEdgeSet (p.2.val : Set (Sym2 R)))).IsTree}

def GoodTrees (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) :=
  {T : SimpleGraph (S⊕R) // T≤graphOf N G ∧ T.IsTree ∧ ∀s,T.degree (Sum.inl s)∈D s}

def dataToTree (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R)
    (p : TreeData N D G) : GoodTrees N D G := by
  have hY : ∀s,(p.val.1 s).val⊆N s := fun s=>Finset.mem_powerset.mp (Finset.mem_filter.mp (p.val.1 s).property).1
  have hF : SimpleGraph.fromEdgeSet (p.val.2.val : Set (Sym2 R))≤G := by
    rw [SimpleGraph.fromEdgeSet_le]
    intro e he
    exact (SimpleGraph.mem_edgeFinset.mp (p.val.2.property he.1))
  have hh := graphOf_le _ _ _ _ hY hF
  refine ⟨_,hh,p.property,?_⟩
  intro s
  rw [←localStar_degree N G _ hh,localStar_graphOf]
  exact (Finset.mem_filter.mp (p.val.1 s).property).2

omit [DecidableEq S] [DecidableEq R] in
theorem dataToTree_inj (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) :
    Function.Injective (dataToTree N D G) := by
  intro p q h
  have he := congrArg Subtype.val h
  apply Subtype.ext
  apply Prod.ext
  · funext s
    apply Subtype.ext
    have hh := congrArg (fun T : SimpleGraph (S⊕R)=>localStar T s) he
    change localStar (graphOf _ _) s=localStar (graphOf _ _) s at hh
    rw [localStar_graphOf,localStar_graphOf] at hh
    exact hh
  · apply Subtype.ext
    have hh := congrArg (fun T : SimpleGraph (S⊕R)=>innerGraph T) he
    change innerGraph (graphOf _ _) = innerGraph (graphOf _ _) at hh
    rw [innerGraph_graphOf,innerGraph_graphOf] at hh
    have heq := congrArg SimpleGraph.edgeSet hh
    rw [subset_edgeSet_eq G _ p.val.2.property,subset_edgeSet_eq G _ q.val.2.property] at heq
    exact Finset.coe_injective heq

omit [DecidableEq S] [DecidableEq R] in
theorem dataToTree_surj (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) :
    Function.Surjective (dataToTree N D G) := by
  intro T
  let Y : (s : S)→{Y :Finset R // Y∈choices N D s} := fun s=>⟨localStar T.val s,Finset.mem_filter.mpr
    ⟨Finset.mem_powerset.mpr (localStar_le N G T.val T.property.1 s),
      by rw [localStar_degree N G T.val T.property.1]; exact T.property.2.2 s⟩⟩
  let F : {F : Finset (Sym2 R) // F⊆G.edgeFinset} := ⟨(innerGraph T.val).edgeFinset,SimpleGraph.edgeFinset_mono (innerGraph_le N G T.val T.property.1)⟩
  have he : graphOf (fun s=>(Y s).val) (SimpleGraph.fromEdgeSet (F.val : Set (Sym2 R)))=T.val := by
    change graphOf (localStar T.val) (SimpleGraph.fromEdgeSet ((innerGraph T.val).edgeFinset : Set (Sym2 R)))=T.val
    rw [SimpleGraph.coe_edgeFinset,SimpleGraph.fromEdgeSet_edgeSet,graphOf_recover N G T.val T.property.1]
  exact ⟨⟨⟨Y,F⟩,he.symm ▸ T.property.2.1⟩,Subtype.ext he⟩

omit [DecidableEq S] [DecidableEq R] in
theorem graph_data_card (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) :
    Nat.card (GoodTrees N D G)=Nat.card (TreeData N D G) :=
  (Nat.card_congr (Equiv.ofBijective _ ⟨dataToTree_inj N D G,dataToTree_surj N D G⟩)).symm

end
end DegreeParity.AllStars

namespace DegreeParity.AllStars
noncomputable section
open scoped BigOperators
open Classical
variable {S R : Type*} [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R]
def starEdge (s : S) (r : R) : Sym2 (S⊕R) := s(Sum.inl s,Sum.inr r)
def innerEdge (e : Sym2 R) : Sym2 (S⊕R) := e.map Sum.inr

def starEdges (Y : S→Finset R) (s : S) : Finset (Sym2 (S⊕R)) := (Y s).image (starEdge s)
def allStarEdges (Y : S→Finset R) : Finset (Sym2 (S⊕R)) := Finset.univ.biUnion (starEdges Y)
def innerEdges (H : SimpleGraph R) : Finset (Sym2 (S⊕R)) := H.edgeFinset.image innerEdge

omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] in
theorem starEdge_inj (s : S) : Function.Injective (starEdge (R:=R) s) := by
  intro u v h
  rcases Sym2.eq_iff.mp h with h|h
  · exact Sum.inr.inj h.2
  · cases h.1

omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] in
theorem innerEdge_inj : Function.Injective (innerEdge (S:=S) (R:=R)) := by
  intro e f
  refine Sym2.inductionOn e ?_
  intro u v
  refine Sym2.inductionOn f ?_
  intro x y h
  rcases Sym2.eq_iff.mp h with h|h
  · exact Sym2.eq_iff.mpr (Or.inl ⟨Sum.inr.inj h.1,Sum.inr.inj h.2⟩)
  · exact Sym2.eq_iff.mpr (Or.inr ⟨Sum.inr.inj h.1,Sum.inr.inj h.2⟩)

omit [Fintype R] in
theorem starEdges_disjoint (Y : S→Finset R) :
    (↑(Finset.univ : Finset S) : Set S).PairwiseDisjoint (starEdges Y) := by
  intro s hs t ht hst
  apply Finset.disjoint_left.mpr
  intro e he hf
  obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp he
  obtain ⟨v,hv,h⟩ := Finset.mem_image.mp hf
  rcases Sym2.eq_iff.mp h with h|h
  · exact hst (Sum.inl.inj h.1).symm
  · cases h.1

theorem star_inner_disjoint (Y : S→Finset R) (H : SimpleGraph R) :
    Disjoint (allStarEdges Y) (innerEdges (S:=S) H) := by
  apply Finset.disjoint_left.mpr
  intro e he hf
  obtain ⟨s,hs,he⟩ := Finset.mem_biUnion.mp he
  obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp he
  obtain ⟨f,hf,h⟩ := Finset.mem_image.mp hf
  revert h
  refine Sym2.inductionOn f ?_
  intro x y h
  rcases Sym2.eq_iff.mp h with h|h
  · cases h.1
  · cases h.2

theorem graph_edges_partition (Y : S→Finset R) (H : SimpleGraph R) :
    (graphOf Y H).edgeFinset=allStarEdges Y∪innerEdges (S:=S) H := by
  ext e
  refine Sym2.inductionOn e ?_
  intro x y
  constructor
  · intro he
    have h := (SimpleGraph.mem_edgeSet _).mp (SimpleGraph.mem_edgeFinset.mp he)
    cases x with
    | inl s =>
      cases y with
      | inl t => exact False.elim h
      | inr r => exact Finset.mem_union_left _ (Finset.mem_biUnion.mpr
        ⟨s,Finset.mem_univ _,Finset.mem_image.mpr ⟨r,h,rfl⟩⟩)
    | inr r =>
      cases y with
      | inl s => exact Finset.mem_union_left _ (Finset.mem_biUnion.mpr
        ⟨s,Finset.mem_univ _,Finset.mem_image.mpr ⟨r,h,Sym2.eq_iff.mpr (Or.inr ⟨rfl,rfl⟩)⟩⟩)
      | inr t => exact Finset.mem_union_right _ (Finset.mem_image.mpr
        ⟨s(r,t),SimpleGraph.mem_edgeFinset.mpr ((SimpleGraph.mem_edgeSet _).mpr h),rfl⟩)
  · intro he
    rcases Finset.mem_union.mp he with he|he
    · obtain ⟨s,hs,he⟩ := Finset.mem_biUnion.mp he
      obtain ⟨r,hr,h⟩ := Finset.mem_image.mp he
      rw [←h]
      exact SimpleGraph.mem_edgeFinset.mpr ((SimpleGraph.mem_edgeSet _).mpr hr)
    · obtain ⟨f,hf,h⟩ := Finset.mem_image.mp he
      rw [←h]
      revert hf
      refine Sym2.inductionOn f ?_
      intro u v h
      exact SimpleGraph.mem_edgeFinset.mpr ((SimpleGraph.mem_edgeSet _).mpr ((SimpleGraph.mem_edgeSet H).mp (SimpleGraph.mem_edgeFinset.mp h)))

theorem graph_edge_product {A : Type*} [CommMonoid A] (Y : S→Finset R) (H : SimpleGraph R)
    (w : Sym2 (S⊕R)→A) :
    (∏ e∈(graphOf Y H).edgeFinset,w e)=
      (∏ s : S,∏ r∈Y s,w (starEdge s r))*(∏ e∈H.edgeFinset,w (innerEdge e)) := by
  rw [graph_edges_partition,Finset.prod_union (star_inner_disjoint Y H),allStarEdges,
    Finset.prod_biUnion (starEdges_disjoint Y),innerEdges,Finset.prod_image innerEdge_inj.injOn]
  congr 1
  apply Finset.prod_congr rfl
  intro s hs
  exact Finset.prod_image (starEdge_inj s).injOn

end
end DegreeParity.AllStars

namespace DegreeParity.AllStars
noncomputable section
open scoped BigOperators
open Classical
variable {S R : Type*} [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R]

theorem graph_edge_product_sum {A : Type*} [CommSemiring A]
    (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) (w : Sym2 (S⊕R)→A) :
    letI : Fintype ((s : S)→{Y : Finset R // Y∈choices N D s}) := inferInstance
    letI : Fintype {F : Finset (Sym2 R) // F⊆G.edgeFinset} := Fintype.ofFinite _
    (∑ p : ((s : S)→{Y : Finset R // Y∈choices N D s}) × {F : Finset (Sym2 R) // F⊆G.edgeFinset},
      ∏ e∈(graphOf (fun s=>(p.1 s).val) (SimpleGraph.fromEdgeSet (p.2.val : Set (Sym2 R)))).edgeFinset,w e) =
    (∏ s : S,∑ Y∈choices N D s,∏ r∈Y,w (starEdge s r))*
      (∏ e∈G.edgeFinset,(1+w (innerEdge e))) := by
  let C := (s : S)→{Y : Finset R // Y∈choices N D s}
  let F := {F : Finset (Sym2 R) // F⊆G.edgeFinset}
  letI : Fintype C := inferInstance
  letI : Fintype F := Fintype.ofFinite _
  rw [Fintype.sum_prod_type]
  have he (p : C) (q : F) : (∏ e∈(graphOf (fun s=>(p s).val) (SimpleGraph.fromEdgeSet (q.val : Set (Sym2 R)))).edgeFinset,w e)=
    (∏ s : S,∏ r∈(p s).val,w (starEdge s r))*(∏ e∈q.val,w (innerEdge e)) := by
    rw [graph_edge_product]
    congr 1
    have hsub := subset_edgeSet_eq G q.val q.property
    congr 1
    apply Finset.coe_injective
    rw [SimpleGraph.coe_edgeFinset,hsub]
  simp_rw [he,←Finset.mul_sum,←Finset.sum_mul]
  congr 1
  · calc
      _ = ∏ s : S,∑ Y : ↥(choices N D s),∏ r∈Y.val,w (starEdge s r) :=
        (Fintype.prod_sum (fun s (Y : ↥(choices N D s))=>∏ r∈Y.val,w (starEdge s r))).symm
      _ = _ := by
        apply Finset.prod_congr rfl
        intro s hs
        rw [Finset.univ_eq_attach]
        exact Finset.sum_attach (choices N D s) (fun Y=>∏ r∈Y,w (starEdge s r))
  · -- convert full subset type to powerset by identical subtype values
    let eqv : F ≃ ↥G.edgeFinset.powerset :=
      Equiv.subtypeEquivRight (fun q=>Finset.mem_powerset.symm)
    calc
      _ = ∑ q : ↥G.edgeFinset.powerset,∏ e∈q.val,w (innerEdge e) :=
        Equiv.sum_comp eqv (fun q : ↥G.edgeFinset.powerset=>∏ e∈q.val,w (innerEdge e))
      _ = ∑ q∈G.edgeFinset.powerset,∏ e∈q,w (innerEdge e) := by
        rw [Finset.univ_eq_attach]
        exact Finset.sum_attach G.edgeFinset.powerset (fun q=>∏ e∈q,w (innerEdge e))
      _ = ∏ e ∈ G.edgeFinset,(w (innerEdge e)+1) := (Finset.prod_add_one (f:=fun e : Sym2 R=>w (innerEdge e)) G.edgeFinset).symm
      _ = ∏ e∈G.edgeFinset,(1+w (innerEdge e)) := Finset.prod_congr rfl (fun e _=>add_comm _ _)

end
end DegreeParity.AllStars

namespace DegreeParity.AllStars
noncomputable section
open scoped BigOperators
open Classical
variable {S R : Type*} [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R]
  [LinearOrder R] [LinearOrder (S⊕R)]

def embedReduced (r : R) (i : RootCoord r) : RootCoord (Sum.inr r : S⊕R) :=
  ⟨Sum.inr i.val,fun h=>i.property (Sum.inr.inj h)⟩
def centerReduced (r : R) (s : S) : RootCoord (Sum.inr r : S⊕R) :=
  ⟨Sum.inl s,by simp⟩
omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] [LinearOrder R] [LinearOrder (S ⊕ R)] in
theorem embedReduced_inj (r : R) : Function.Injective (embedReduced (S:=S) r) := by
  intro i j h
  exact Subtype.ext (Sum.inr.inj (congrArg Subtype.val h))
omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] [LinearOrder R] [LinearOrder (S ⊕ R)] in
theorem centerReduced_inj (r : R) : Function.Injective (centerReduced (S:=S) r) := by
  intro i j h
  exact Sum.inl.inj (congrArg Subtype.val h)
omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] [LinearOrder R] [LinearOrder (S ⊕ R)] in
theorem embed_center_disjoint (r : R) (i : RootCoord r) (s : S) :
    embedReduced r i≠centerReduced r s := by
  intro h
  cases congrArg Subtype.val h

omit [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R] [LinearOrder R] [LinearOrder (S ⊕ R)] in
theorem embed_center_cover (r : R) (k : RootCoord (Sum.inr r : S⊕R)) :
    (∃i,embedReduced r i=k)∨(∃s,centerReduced r s=k) := by
  obtain ⟨k,hk⟩:=k
  cases k with
  | inl s => exact Or.inr ⟨s,rfl⟩
  | inr u => exact Or.inl ⟨⟨u,fun h=>hk (congrArg Sum.inr h)⟩,rfl⟩

omit [Fintype S] [LinearOrder R] [LinearOrder (S ⊕ R)] in
theorem pad_vertex_reduced (r u : R) :
    padAlong (embedReduced (S:=S) r) (vertexVec r u)=vertexVec (Sum.inr r : S⊕R) (Sum.inr u) := by
  by_cases hu : u=r
  · subst u
    simp [vertexVec]
  · have h1 : (Sum.inr u : S⊕R)≠Sum.inr r := fun h=>hu (Sum.inr.inj h)
    rw [vertexVec,dif_pos hu,vertexVec,dif_pos h1,padAlong_unit]
    rfl

omit [Fintype S] [LinearOrder R] [LinearOrder (S ⊕ R)] in
theorem starEdge_vec (r u : R) (s : S) :
    edgeVec (Sum.inr r : S⊕R) (starEdge s u)=
      padAlong (embedReduced (S:=S) r) (vertexVec r u)+unitVec (centerReduced r s) := by
  rw [starEdge,edgeVec_pair,pad_vertex_reduced,add_comm]
  congr 1

omit [Fintype S] [LinearOrder R] [LinearOrder (S ⊕ R)] in
theorem innerEdge_vec (r : R) (e : Sym2 R) :
    edgeVec (Sum.inr r : S⊕R) (innerEdge e)=padAlong (embedReduced (S:=S) r) (edgeVec r e) := by
  refine Sym2.inductionOn e ?_
  intro u v
  rw [innerEdge,Sym2.map_mk,edgeVec_pair,edgeVec_pair,map_add,pad_vertex_reduced,pad_vertex_reduced]

local instance extCommRingRootOld (r : R) : CommRing (E (V (RootCoord r))) where
  __ := (inferInstance : Ring (E (V (RootCoord r))))
  mul_comm := fun x y => (all_commute x y).eq
local instance extCommRingRootNew (r : R) : CommRing (E (V (RootCoord (Sum.inr r : S⊕R)))) where
  __ := (inferInstance : Ring (E (V (RootCoord (Sum.inr r : S⊕R)))))
  mul_comm := fun x y => (all_commute x y).eq

omit [LinearOrder R] in
theorem graphWedgeCoeff (T : SimpleGraph (S⊕R)) (r : R) :
    topCoeff (∏ e∈T.edgeFinset,wedge (edgeVec (Sum.inr r) e)) =
      if T.IsTree then 1 else 0 := by
  rw [graph_edge_wedge_finset T _ _ (Finset.Subset.rfl),SimpleGraph.coe_edgeFinset,SimpleGraph.fromEdgeSet_edgeSet]

omit [LinearOrder R] in
theorem count_data_indicator (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) (r : R) :
    letI : Fintype ((s : S)→{Y : Finset R // Y∈choices N D s}) := inferInstance
    letI : Fintype {F : Finset (Sym2 R) // F⊆G.edgeFinset} := Fintype.ofFinite _
    (Nat.card (TreeData N D G):ZMod 2) =
      topCoeff (∑ p : ((s : S)→{Y : Finset R // Y∈choices N D s}) × {F : Finset (Sym2 R) // F⊆G.edgeFinset},
        ∏ e∈(graphOf (fun s=>(p.1 s).val) (SimpleGraph.fromEdgeSet (p.2.val : Set (Sym2 R)))).edgeFinset,
          wedge (edgeVec (Sum.inr r) e)) := by
  let C := (s : S)→{Y : Finset R // Y∈choices N D s}
  let F := {F : Finset (Sym2 R) // F⊆G.edgeFinset}
  letI : Fintype C := inferInstance
  letI : Fintype F := Fintype.ofFinite _
  unfold TreeData
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype,Finset.card_filter,Nat.cast_sum,map_sum]
  apply Finset.sum_congr rfl
  intro p hp
  rw [graphWedgeCoeff]
  split_ifs <;> simp

def restProduct (G : SimpleGraph R) (r : R) : E (V (RootCoord r)) :=
  ∏ e∈G.edgeFinset,(1+wedge (edgeVec r e))

theorem full_graph_factor_identity (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) (r : R) :
    (Nat.card (GoodTrees N D G):ZMod 2)=
      topCoeff (restProduct G r * ∏ s : S,starChoicesB (vertexVec r) (choices N D s)) := by
  rw [graph_data_card N D G,count_data_indicator N D G r,graph_edge_product_sum]
  have hr : (∏ e∈G.edgeFinset,(1+wedge (edgeVec (Sum.inr r : S⊕R) (innerEdge e))))=
      extAlong (embedReduced (S:=S) r) (restProduct G r) := by
    unfold restProduct
    rw [map_prod]
    apply Finset.prod_congr rfl
    intro e he
    rw [innerEdge_vec,map_add,map_one,extAlong_wedge]
  rw [hr]
  have hstar : (∏ s : S,∑ Y∈choices N D s,∏ t∈Y,wedge (edgeVec (Sum.inr r : S⊕R) (starEdge s t)))=
      ∏ s : S,∑ Y∈choices N D s,∏ t∈Y,wedge (padAlong (embedReduced (S:=S) r) (vertexVec r t)+unitVec (centerReduced r s)) := by
    simp only [starEdge_vec]
  rw [hstar,mul_comm]
  exact all_centered_choices_eliminate _ (embedReduced_inj r) _ (centerReduced_inj r)
    (embed_center_disjoint r) (embed_center_cover r) (fun _=>vertexVec r) (choices N D) (restProduct G r)

end
end DegreeParity.AllStars

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
local instance extCommRingFactorLocal : CommRing (E M) where
  __ := (inferInstance : Ring (E M))
  mul_comm := fun x y => (all_commute x y).eq
variable {I J : Type*} [DecidableEq I] [DecidableEq J]

omit [DecidableEq I] [DecidableEq J] in
theorem elementary_reindex (v : I→M) (f : J↪I) (U : Finset J) (k : ℕ) :
    elementary v (U.map f) k=elementary (fun j=>v (f j)) U k := by
  rw [elementary,elementary,Finset.powersetCard_map,Finset.sum_map]
  apply Finset.sum_congr rfl
  intro A hA
  exact Finset.prod_map A f (fun i=>wedge (v i))

theorem localForm_reindex (v : I→M) (f : J↪I) (U : Finset J) (D : Finset ℕ) :
    localForm v (U.map f) D=localForm (fun j=>v (f j)) U D := by
  rw [local_form_parity,local_form_parity,Finset.card_map]
  apply Finset.sum_congr rfl
  intro k hk
  rw [elementary_reindex]

def Factorable (z : E M) : Prop :=
  z=0 ∨ ∃ (L : List M) (Q : List (M×M)),
    z=(L.map (fun v=>wedge v)).prod*(Q.map (fun p=>1+wedge p.1*wedge p.2)).prod ∧ L.length≤3 ∧ Q.length≤1

theorem factorable_fin (n : ℕ) (hn : n≤4) (v : Fin n→M) (D : Finset ℕ) :
    Factorable (localForm v Finset.univ D) := by
  have he : n=0∨n=1∨n=2∨n=3∨n=4 := by omega
  rcases he with rfl|rfl|rfl|rfl|rfl
  · left
    simp [localForm]
  · rw [local_fin1]
    by_cases h : 1∈D
    · right
      exact ⟨[],[],by simp [h]⟩
    · left; simp [h]
  · rw [local_fin2]
    by_cases h : 2∈D
    · right
      exact ⟨[v 0+v 1],[],by simp [h]⟩
    · left; simp [h]
  · rw [local_fin3]
    by_cases h1 : 1∈D <;> by_cases h3 : 3∈D
    · right; exact ⟨[],[(v 0+v 2,v 1+v 2)],by simp [h1,h3]⟩
    · right; exact ⟨[],[],by simp [h1,h3]⟩
    · right; exact ⟨[v 0+v 2,v 1+v 2],[],by simp [h1,h3]⟩
    · left; simp [h1,h3]
  · rw [local_fin4_optional]
    let a := v 0+v 3
    let b := v 1+v 3
    let c := v 2+v 3
    have hs : wedge a+wedge b+wedge c=wedge (a+b+c) := by simp [anchor_two]
    change Factorable (if 2∈D then if 4∈D then (wedge a+wedge b+wedge c)*(1+wedge a*wedge b) else
      wedge a+wedge b+wedge c else if 4∈D then (wedge a+wedge b+wedge c)*wedge a*wedge b else 0)
    rw [hs]
    by_cases h2 : 2∈D <;> by_cases h4 : 4∈D
    · right; exact ⟨[a+b+c],[(a,b)],by simp [h2,h4]⟩
    · right; exact ⟨[a+b+c],[],by simp [h2,h4]⟩
    · right
      refine ⟨[a+b+c,a,b],[],?_,by simp,by simp⟩
      simp [h2,h4,mul_assoc]
    · left; simp [h2,h4]

theorem factorable_small (v : I→M) (U : Finset I) (D : Finset ℕ) (hU : U.card≤4) :
    Factorable (localForm v U D) := by
  let e : Fin U.card≃U := Fintype.equivOfCardEq (by simp [Fintype.card_coe])
  let f : Fin U.card↪I := ⟨fun i=>(e i).val,Subtype.val_injective.comp e.injective⟩
  have he : Finset.univ.map f=U := by
    ext i
    constructor
    · intro hi
      obtain ⟨j,hj,rfl⟩ := Finset.mem_map.mp hi
      exact (e j).property
    · intro hi
      exact Finset.mem_map.mpr ⟨e.symm ⟨i,hi⟩,Finset.mem_univ _,by simp [f]⟩
  rw [←he,localForm_reindex]
  exact factorable_fin U.card hU _ _

end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {I J : Type*} [DecidableEq J] [Fintype I] [DecidableEq I] [LinearOrder I]
local instance extCommRingBridge : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem starChoices_localForm (v : J→V I) (U : Finset J) (D : Finset ℕ) :
    starChoicesB v (U.powerset.filter (fun Y=>Y.card∈D))=localForm v U D := by
  unfold starChoicesB localForm
  let A := (U.powerset.filter (fun Y=>Y.card∈D)).filter (fun Y=>Y.Nonempty)
  have he : ∑ Y∈A,starForm v Y=∑ Y∈U.powerset.filter (fun Y=>Y.card∈D),starForm v Y := by
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro Y hY h
    have hn : ¬Y.Nonempty := fun hy=>h (Finset.mem_filter.mpr ⟨hY,hy⟩)
    have hy : Y=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
    simp [hy,starForm]
  rw [←he,←Finset.sum_filter]
  rw [Finset.sum_sigma']
  symm
  apply Finset.sum_bij (fun p _=>p.2)
  · intro p hp
    have h1 := Finset.mem_sigma.mp hp
    have h2 := Finset.mem_filter.mp h1.1
    have h3 := Finset.mem_powersetCard.mp h1.2
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr h3.1,?_⟩,?_⟩
    · rw [h3.2]; exact h2.2
    · exact Finset.card_pos.mp (by rw [h3.2]; omega)
  · intro p hp q hq h
    have h1 := (Finset.mem_powersetCard.mp (Finset.mem_sigma.mp hp).2).2
    have h2 := (Finset.mem_powersetCard.mp (Finset.mem_sigma.mp hq).2).2
    have heq : p.1=q.1 := by rw [h,h2] at h1; omega
    exact Sigma.ext heq (heq_of_eq h)
  · intro Y hY
    have hh := Finset.mem_filter.mp hY
    have hs := Finset.mem_filter.mp hh.1
    have hpos := Finset.card_pos.mpr hh.2
    have hle := Finset.card_le_card (Finset.mem_powerset.mp hs.1)
    refine ⟨⟨Y.card-1,Y⟩,Finset.mem_sigma.mpr ⟨?_,?_⟩,rfl⟩
    · apply Finset.mem_filter.mpr
      refine ⟨Finset.mem_range.mpr (by change Y.card-1<U.card; omega),?_⟩
      change Y.card-1+1∈D
      rw [Nat.sub_add_cancel (by omega)]
      exact hs.2
    · exact Finset.mem_powersetCard.mpr ⟨Finset.mem_powerset.mp hs.1,by change Y.card=Y.card-1+1; omega⟩
  · intros
    rfl

end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
local instance extCommRingProductFactor : CommRing (E M) where
  __ := (inferInstance : Ring (E M))
  mul_comm := fun x y => (all_commute x y).eq
variable {X : Type*} [DecidableEq X]
theorem factorable_product (U : Finset X) (z : X→E M) (hz : ∀x∈U,Factorable (z x)) :
    (∏ x∈U,z x)=0 ∨ ∃ (L : List M) (Q : List (M×M)),
      (∏ x∈U,z x)=(L.map (fun v=>wedge v)).prod*(Q.map (fun p=>1+wedge p.1*wedge p.2)).prod ∧
      L.length≤3*U.card ∧ Q.length≤U.card := by
  induction U using Finset.induction_on with
  | empty => right; exact ⟨[],[],by simp⟩
  | insert x U hx ih =>
    rw [Finset.prod_insert hx]
    have h1 := hz x (Finset.mem_insert_self _ _)
    have h2 := ih (fun y hy=>hz y (Finset.mem_insert_of_mem hy))
    rcases h1 with h1|⟨L,Q,hL,hLn,hQn⟩
    · left; rw [h1,zero_mul]
    rcases h2 with h2|⟨L',Q',hL',hLn',hQn'⟩
    · left; rw [h2,mul_zero]
    right
    refine ⟨L++L',Q++Q',?_,?_,?_⟩
    · rw [hL,hL',List.map_append,List.map_append,List.prod_append,List.prod_append]
      ring
    · simp only [List.length_append,Finset.card_insert_of_notMem hx]; omega
    · simp only [List.length_append,Finset.card_insert_of_notMem hx]; omega
end
end DegreeParity

namespace DegreeParity.AllStars
noncomputable section
open scoped BigOperators
open Classical
variable {S R : Type*} [Fintype S] [Fintype R] [DecidableEq S] [DecidableEq R]
  [LinearOrder R] [LinearOrder (S⊕R)]
local instance extCommRingFinalRoot (r : R) : CommRing (E (V (RootCoord r))) where
  __ := (inferInstance : Ring (E (V (RootCoord r))))
  mul_comm := fun x y => (all_commute x y).eq

def restList (G : SimpleGraph R) (r : R) : List (V (RootCoord r)) :=
  G.edgeFinset.toList.map (edgeVec r)

omit [LinearOrder R] in
theorem restList_product (G : SimpleGraph R) (r : R) :
    ((restList G r).map (fun v=>1+wedge v)).prod=restProduct G r := by
  unfold restList restProduct
  rw [List.map_map]
  exact Finset.prod_map_toList _ _

theorem full_graph_parity_determinants (N : S→Finset R) (D : S→Finset ℕ) (G : SimpleGraph R) (r : R)
    (hN : ∀s,(N s).card≤4) :
    (Nat.card (GoodTrees N D G):ZMod 2)=0 ∨
      ∃ (M : List (V (RootCoord r))) (Q : List (V (RootCoord r)×V (RootCoord r))),
      M.length≤3*Fintype.card S ∧ Q.length≤Fintype.card S ∧
      (Nat.card (GoodTrees N D G):ZMod 2)=
        (factorState M (restList G r) Q false).detValue+
        (factorState M (restList G r) Q true).detValue := by
  rw [full_graph_factor_identity]
  have hloc : ∀s,starChoicesB (vertexVec r) (choices N D s)=localForm (vertexVec r) (N s) (D s) := by
    intro s
    exact starChoices_localForm _ _ _
  have heq : (∏ s : S,starChoicesB (vertexVec r) (choices N D s))=
      ∏ s : S,localForm (vertexVec r) (N s) (D s) :=
    Finset.prod_congr rfl (fun s _=>hloc s)
  rw [heq]
  have h := factorable_product Finset.univ (fun s=>localForm (vertexVec r) (N s) (D s))
    (fun s _=>factorable_small _ _ _ (hN s))
  rcases h with h|⟨M,Q,h,hM,hQ⟩
  · left; rw [h,mul_zero,map_zero]
  · right
    refine ⟨M,Q,by simpa using hM,by simpa using hQ,?_⟩
    rw [h,←restList_product]
    have he : ((restList G r).map (fun v=>1+wedge v)).prod*
        ((M.map (fun v=>wedge v)).prod*(Q.map (fun p=>1+wedge p.1*wedge p.2)).prod) =
        (M.map (fun v=>wedge v)).prod*((restList G r).map (fun v=>1+wedge v)).prod*
          (Q.map (fun p=>1+wedge p.1*wedge p.2)).prod := by ring
    rw [he]
    exact factorState_determinants M (restList G r) Q
end
end DegreeParity.AllStars

namespace DegreeParity
noncomputable section
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
omit [DecidableEq I] in
theorem factorState_matrix_size (M O : List (V I)) (Q : List (V I×V I)) (flag : Bool) :
    Nat.card ((factorState M O Q flag).run ((factorState M O Q flag).L.length)).I =
      Fintype.card I+M.length+(if flag then 1 else 0) := by
  let s := factorState M O Q flag
  letI := (s.run s.L.length).fin
  rw [Nat.card_eq_fintype_card]
  change @Fintype.card (s.run s.L.length).I (s.run s.L.length).fin=_
  rw [BorderState.run_card s s.L.length le_rfl]
  unfold s factorState
  cases flag <;> simp [Nat.add_assoc]
end
end DegreeParity

#print axioms DegreeParity.AllStars.graphOf_le
#print axioms DegreeParity.AllStars.localStar_graphOf
#print axioms DegreeParity.AllStars.innerGraph_graphOf
#print axioms DegreeParity.AllStars.graphOf_recover
#print axioms DegreeParity.AllStars.localStar_le
#print axioms DegreeParity.AllStars.innerGraph_le
#print axioms DegreeParity.AllStars.localStar_degree
#print axioms DegreeParity.AllStars.dataToTree_inj
#print axioms DegreeParity.AllStars.dataToTree_surj
#print axioms DegreeParity.AllStars.graph_data_card
#print axioms DegreeParity.AllStars.starEdge_inj
#print axioms DegreeParity.AllStars.innerEdge_inj
#print axioms DegreeParity.AllStars.starEdges_disjoint
#print axioms DegreeParity.AllStars.star_inner_disjoint
#print axioms DegreeParity.AllStars.graph_edges_partition
#print axioms DegreeParity.AllStars.graph_edge_product
#print axioms DegreeParity.AllStars.graph_edge_product_sum
#print axioms DegreeParity.AllStars.embedReduced_inj
#print axioms DegreeParity.AllStars.centerReduced_inj
#print axioms DegreeParity.AllStars.embed_center_disjoint
#print axioms DegreeParity.AllStars.embed_center_cover
#print axioms DegreeParity.AllStars.pad_vertex_reduced
#print axioms DegreeParity.AllStars.starEdge_vec
#print axioms DegreeParity.AllStars.innerEdge_vec
#print axioms DegreeParity.AllStars.graphWedgeCoeff
#print axioms DegreeParity.AllStars.count_data_indicator
#print axioms DegreeParity.AllStars.full_graph_factor_identity
#print axioms DegreeParity.elementary_reindex
#print axioms DegreeParity.localForm_reindex
#print axioms DegreeParity.factorable_fin
#print axioms DegreeParity.factorable_small
#print axioms DegreeParity.starChoices_localForm
#print axioms DegreeParity.factorable_product
#print axioms DegreeParity.AllStars.restList_product
#print axioms DegreeParity.AllStars.full_graph_parity_determinants
#print axioms DegreeParity.factorState_matrix_size
