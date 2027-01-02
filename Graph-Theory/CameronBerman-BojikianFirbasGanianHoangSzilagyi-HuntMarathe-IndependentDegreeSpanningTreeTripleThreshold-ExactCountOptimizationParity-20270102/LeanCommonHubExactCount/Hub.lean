import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Sum
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
open scoped BigOperators
namespace HubTransfer
noncomputable section
open Classical
variable {S U : Type*} [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]
abbrev Vtx (S U : Type*) := S ⊕ Option U
def starOptions (N : S→Finset U) (s : S) : Finset (Option U) := insert none ((N s).image some)
def selectedOptions (N : S→Finset U) (C : Finset S) (l : S→Option U) (s : S) :
    Finset (Option U) := if s∈C then starOptions N s else {l s}

def hubGraph (N : S→Finset U) (C : Finset S) (l : S→Option U) : SimpleGraph (Vtx S U) where
  Adj x y := match x,y with
    | Sum.inl s, Sum.inr u => u∈selectedOptions N C l s
    | Sum.inr u, Sum.inl s => u∈selectedOptions N C l s
    | _,_ => False
  symm := by intro x y; cases x <;> cases y <;> simp
  loopless := ⟨by intro x; cases x <;> simp⟩

def covered (N : S→Finset U) (C : Finset S) : Finset U := C.biUnion N
def connectedMark (N : S→Finset U) (C : Finset S) (l : S→Option U) :
    Vtx S U → Prop
  | Sum.inr none => True
  | Sum.inr (some u) => u∈covered N C
  | Sum.inl s => s∈C ∨ match l s with
      | none=>True
      | some u=>u∈covered N C

omit [Fintype S] [Fintype U] in
theorem adjacency_mark_cross (N : S→Finset U) (C : Finset S) (l : S→Option U)
    (s : S) (u : Option U) (h : u∈selectedOptions N C l s) :
    connectedMark N C l (Sum.inl s) ↔ connectedMark N C l (Sum.inr u) := by
  by_cases hs : s∈C
  · simp [connectedMark,hs]
    rw [selectedOptions,if_pos hs] at h
    cases u with
    | none => trivial
    | some u =>
      change u∈covered N C
      apply Finset.mem_biUnion.mpr
      exact ⟨s,hs,by simpa [starOptions] using h⟩
  · rw [selectedOptions,if_neg hs,Finset.mem_singleton] at h
    subst u
    cases hl : l s <;> simp [connectedMark,hs,hl]

omit [Fintype S] [Fintype U] in
theorem adjacency_mark (N : S→Finset U) (C : Finset S) (l : S→Option U)
    {x y : Vtx S U} (h : (hubGraph N C l).Adj x y) :
    connectedMark N C l x ↔ connectedMark N C l y := by
  cases x <;> cases y
  · exact False.elim h
  · exact adjacency_mark_cross N C l _ _ h
  · exact (adjacency_mark_cross N C l _ _ h).symm
  · exact False.elim h

omit [Fintype S] [Fintype U] in
theorem walk_mark (N : S→Finset U) (C : Finset S) (l : S→Option U)
    {x y : Vtx S U} (w : (hubGraph N C l).Walk x y) :
    connectedMark N C l x ↔ connectedMark N C l y := by
  induction w with
  | nil=>rfl
  | cons h w ih => exact (adjacency_mark N C l h).trans ih

omit [Fintype S] in
theorem connected_covers (N : S→Finset U) (C : Finset S) (l : S→Option U)
    (h : (hubGraph N C l).Connected) : covered N C=Finset.univ := by
  ext u
  simp only [Finset.mem_univ,iff_true]
  obtain ⟨w⟩ := h.preconnected (Sum.inr none) (Sum.inr (some u))
  exact (walk_mark N C l w).mp trivial

omit [Fintype S] in
theorem covers_connected (N : S→Finset U) (C : Finset S) (l : S→Option U)
    (h : covered N C=Finset.univ) : (hubGraph N C l).Connected := by
  rw [SimpleGraph.connected_iff]
  refine ⟨?_,⟨Sum.inr none⟩⟩
  have hu : ∀u : Option U,(hubGraph N C l).Reachable (Sum.inr none) (Sum.inr u) := by
    intro u
    cases u with
    | none => exact ⟨SimpleGraph.Walk.nil⟩
    | some u =>
      obtain ⟨s,hs,hu⟩ := Finset.mem_biUnion.mp (show u∈covered N C from h ▸ Finset.mem_univ _)
      have he : (hubGraph N C l).Adj (Sum.inr none) (Sum.inl s) := by
        change none∈selectedOptions N C l s
        simp [selectedOptions,hs,starOptions]
      have hf : (hubGraph N C l).Adj (Sum.inl s) (Sum.inr (some u)) := by
        change some u∈selectedOptions N C l s
        simp [selectedOptions,hs,starOptions,hu]
      exact he.reachable.trans hf.reachable
  have hv : ∀v : Vtx S U,(hubGraph N C l).Reachable (Sum.inr none) v := by
    intro v
    cases v with
    | inr u => exact hu u
    | inl s =>
      by_cases hs : s∈C
      · apply SimpleGraph.Adj.reachable
        change none∈selectedOptions N C l s
        simp [selectedOptions,hs,starOptions]
      · apply (hu (l s)).trans
        apply SimpleGraph.Adj.reachable
        change l s∈selectedOptions N C l s
        simp [selectedOptions,hs]
  exact fun x y=>(hv x).symm.trans (hv y)

omit [Fintype S] in
theorem connected_iff_cover (N : S→Finset U) (C : Finset S) (l : S→Option U) :
    (hubGraph N C l).Connected ↔ covered N C=Finset.univ :=
  ⟨connected_covers N C l,covers_connected N C l⟩

end
end HubTransfer

namespace HubTransfer
noncomputable section
open Classical
variable {S U : Type*} [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]
def edgeChoiceSet (N : S→Finset U) (C : Finset S) (l : S→Option U) :
    Finset (Σ _s : S,Option U) := Finset.univ.sigma (selectedOptions N C l)

def edgeChoiceMap (N : S→Finset U) (C : Finset S) (l : S→Option U)
    (p : edgeChoiceSet N C l) : (hubGraph N C l).edgeSet :=
  ⟨s(Sum.inl p.val.1,Sum.inr p.val.2),(SimpleGraph.mem_edgeSet _).mpr (Finset.mem_sigma.mp p.property).2⟩

omit [Fintype U] in
theorem edgeChoiceMap_injective (N : S→Finset U) (C : Finset S) (l : S→Option U) :
    Function.Injective (edgeChoiceMap N C l) := by
  intro p q he
  apply Subtype.ext
  have hh : s((Sum.inl p.val.1 : Vtx S U),Sum.inr p.val.2)=s(Sum.inl q.val.1,Sum.inr q.val.2) :=
    congrArg Subtype.val he
  rcases Sym2.eq_iff.mp hh with h|h
  · exact Sigma.ext (Sum.inl.inj h.1) (heq_of_eq (Sum.inr.inj h.2))
  · cases h.1

omit [Fintype U] in
theorem edgeChoiceMap_surjective (N : S→Finset U) (C : Finset S) (l : S→Option U) :
    Function.Surjective (edgeChoiceMap N C l) := by
  intro e
  obtain ⟨t,ht⟩ := e
  refine Sym2.inductionOn t ?_ ht
  intro x y hxy
  cases x with
  | inl s =>
    cases y with
    | inl s' => exact False.elim ((SimpleGraph.mem_edgeSet _).mp hxy)
    | inr u =>
      refine ⟨⟨⟨s,u⟩,Finset.mem_sigma.mpr ⟨Finset.mem_univ _,(SimpleGraph.mem_edgeSet _).mp hxy⟩⟩,rfl⟩
  | inr u =>
    cases y with
    | inr u' => exact False.elim ((SimpleGraph.mem_edgeSet _).mp hxy)
    | inl s =>
      refine ⟨⟨⟨s,u⟩,Finset.mem_sigma.mpr ⟨Finset.mem_univ _,(SimpleGraph.mem_edgeSet _).mp hxy⟩⟩,?_⟩
      apply Subtype.ext
      exact Sym2.eq_iff.mpr (Or.inr ⟨rfl,rfl⟩)

omit [Fintype U] in
theorem edge_card (N : S→Finset U) (C : Finset S) (l : S→Option U) :
    Nat.card (hubGraph N C l).edgeSet = ∑ s : S,(selectedOptions N C l s).card := by
  rw [←Nat.card_congr (Equiv.ofBijective (edgeChoiceMap N C l)
    ⟨edgeChoiceMap_injective N C l,edgeChoiceMap_surjective N C l⟩),
    Nat.card_eq_fintype_card,Fintype.card_coe]
  exact Finset.card_sigma _ _

omit [Fintype S] [Fintype U] [DecidableEq S] in
theorem starOptions_card (N : S→Finset U) (s : S) :
    (starOptions N s).card=(N s).card+1 := by
  unfold starOptions
  rw [Finset.card_insert_of_notMem,Finset.card_image_of_injective _ (Option.some_injective U)]
  simp

omit [Fintype U] in
theorem edge_card_uniform (N : S→Finset U) (C : Finset S) (l : S→Option U)
    (d : ℕ) (hn : ∀s,(N s).card=d) :
    Nat.card (hubGraph N C l).edgeSet = Fintype.card S+d*C.card := by
  rw [edge_card]
  have he : ∀s,(selectedOptions N C l s).card=1+if s∈C then d else 0 := by
    intro s
    by_cases hs : s∈C
    · simp [selectedOptions,hs,starOptions_card,hn,Nat.add_comm]
    · simp [selectedOptions,hs]
  simp only [he,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one]
  rw [←Finset.sum_filter]
  simp [Nat.mul_comm]

theorem tree_iff_cover_card (N : S→Finset U) (C : Finset S) (l : S→Option U)
    (d : ℕ) (hn : ∀s,(N s).card=d) :
    (hubGraph N C l).IsTree ↔ covered N C=Finset.univ ∧ d*C.card=Fintype.card U := by
  rw [SimpleGraph.isTree_iff_connected_and_card,connected_iff_cover,edge_card_uniform N C l d hn,
    Nat.card_eq_fintype_card,Fintype.card_sum,Fintype.card_option]
  constructor <;> rintro ⟨h,hc⟩ <;> exact ⟨h,by omega⟩

end
end HubTransfer

namespace HubTransfer
noncomputable section
open Classical
variable {S U : Type*} [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]
def ExactCover (N : S→Finset U) (C : Finset S) : Prop :=
  covered N C=Finset.univ ∧ (↑C : Set S).PairwiseDisjoint N

omit [Fintype S] [Fintype U] in
theorem card_cover_eq_sum_iff (N : S→Finset U) (C : Finset S) :
    (covered N C).card=∑s∈C,(N s).card ↔ (↑C : Set S).PairwiseDisjoint N := by
  constructor
  · intro h s hs t ht hst
    change s∈C at hs
    change t∈C at ht
    let D := C.erase s
    have hi : insert s D=C := Finset.insert_erase hs
    have hn : s∉D := Finset.notMem_erase _ _
    have hc : covered N C=N s∪covered N D := by rw [←hi]; simp [covered]
    have hsum : (∑ x ∈ C,(N x).card)=(N s).card+∑x∈D,(N x).card := by rw [←hi,Finset.sum_insert hn]
    have hle : (covered N D).card≤∑x∈D,(N x).card := Finset.card_biUnion_le
    have hu := Finset.card_union_add_card_inter (N s) (covered N D)
    rw [hc,hsum] at h
    have hz : (N s∩covered N D).card=0 := by omega
    have hd : Disjoint (N s) (covered N D) := by
      rw [Finset.disjoint_iff_inter_eq_empty]
      exact Finset.card_eq_zero.mp hz
    apply Finset.disjoint_left.mpr
    intro u hu1 hu2
    exact Finset.disjoint_left.mp hd hu1
      (Finset.mem_biUnion.mpr ⟨t,Finset.mem_erase.mpr ⟨Ne.symm hst,ht⟩,hu2⟩)
  · intro h
    exact Finset.card_biUnion h

theorem tree_iff_exact_cover (N : S→Finset U) (C : Finset S) (l : S→Option U)
    (d : ℕ) (hn : ∀s,(N s).card=d) :
    (hubGraph N C l).IsTree ↔ ExactCover N C := by
  rw [tree_iff_cover_card N C l d hn]
  unfold ExactCover
  have hsum : (∑s∈C,(N s).card)=d*C.card := by simp [hn,Nat.mul_comm]
  constructor
  · rintro ⟨hc,he⟩
    refine ⟨hc,(card_cover_eq_sum_iff N C).mp ?_⟩
    rw [hc,Finset.card_univ,hsum,he]
  · rintro ⟨hc,hd⟩
    have he := (card_cover_eq_sum_iff N C).mpr hd
    rw [hc,Finset.card_univ,hsum] at he
    exact ⟨hc,he.symm⟩

end
end HubTransfer

namespace HubTransfer
noncomputable section
open Classical
variable {S U : Type*} [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]
def host (N : S→Finset U) : SimpleGraph (Vtx S U) := hubGraph N Finset.univ (fun _=>none)

def localNeighbors (H : SimpleGraph (Vtx S U)) (s : S) : Finset (Option U) :=
  Finset.univ.filter (fun u=>H.Adj (Sum.inl s) (Sum.inr u))

theorem localNeighbors_subset (N : S→Finset U) (H : SimpleGraph (Vtx S U))
    (hH : H≤host N) (s : S) : localNeighbors H s⊆starOptions N s := by
  intro u hu
  have h := hH (Finset.mem_filter.mp hu).2
  change u∈selectedOptions N Finset.univ (fun _=>none) s at h
  simpa [selectedOptions] using h

theorem localNeighbors_card (N : S→Finset U) (H : SimpleGraph (Vtx S U))
    (hH : H≤host N) (s : S) : (localNeighbors H s).card=H.degree (Sum.inl s) := by
  rw [←SimpleGraph.card_neighborFinset_eq_degree]
  apply Finset.card_bij (fun u _=>Sum.inr u)
  · intro u hu
    exact (SimpleGraph.mem_neighborFinset H _ _).mpr (Finset.mem_filter.mp hu).2
  · intro u hu v hv he
    exact Sum.inr.inj he
  · intro v hv
    have ha := (SimpleGraph.mem_neighborFinset H _ _).mp hv
    cases v with
    | inl t => exact False.elim (hH ha)
    | inr u => exact ⟨u,Finset.mem_filter.mpr ⟨Finset.mem_univ _,ha⟩,rfl⟩

omit [Fintype S] in
theorem hub_localNeighbors (N : S→Finset U) (C : Finset S) (l : S→Option U) (s : S) :
    localNeighbors (hubGraph N C l) s=selectedOptions N C l s := by
  ext u
  simp [localNeighbors,hubGraph]

theorem localNeighbors_ext (N : S→Finset U) (H K : SimpleGraph (Vtx S U)) (hH : H≤host N) (hK : K≤host N)
    (he : ∀s,localNeighbors H s=localNeighbors K s) : H=K := by
  ext x y
  cases x <;> cases y
  · exact iff_of_false (fun h=>hH h) (fun h=>hK h)
  · rename_i s u
    have hh := congrArg (fun A : Finset (Option U)=>u∈A) (he s)
    simpa [localNeighbors] using hh
  · rename_i u s
    rw [H.adj_comm,K.adj_comm]
    have hh := congrArg (fun A : Finset (Option U)=>u∈A) (he s)
    simpa [localNeighbors] using hh
  · exact iff_of_false (fun h=>hH h) (fun h=>hK h)

omit [Fintype U] in
theorem hub_le_host (N : S→Finset U) (C : Finset S) (l : S→Option U)
    (hl : ∀s∉C,l s∈starOptions N s) : hubGraph N C l≤host N := by
  intro x y h
  have hh : ∀s u,u∈selectedOptions N C l s→u∈starOptions N s := by
    intro s u hu
    by_cases hs : s∈C
    · simpa [selectedOptions,hs] using hu
    · simp [selectedOptions,hs] at hu
      rw [hu]
      exact hl s hs
  cases x <;> cases y
  · exact False.elim h
  · rename_i s u
    change u∈selectedOptions N Finset.univ (fun _=>none) s
    simpa [selectedOptions] using hh s u h
  · rename_i u s
    change u∈selectedOptions N Finset.univ (fun _=>none) s
    simpa [selectedOptions] using hh s u h
  · exact False.elim h

def GoodTree (N : S→Finset U) (d : ℕ) :=
  {H : SimpleGraph (Vtx S U) // H≤host N ∧ H.IsTree ∧ ∀s,H.degree (Sum.inl s)=1 ∨ H.degree (Sum.inl s)=d+1}

def LeafChoices (N : S→Finset U) (C : Finset S) :=
  ∀ s : {s : S // s∉C}, {u : Option U // u∈starOptions N s.val}

def leafMap (N : S→Finset U) (C : Finset S) (l : LeafChoices N C) (s : S) : Option U :=
  if h : s∉C then (l ⟨s,h⟩).val else none

omit [Fintype S] [Fintype U] in
theorem leafMap_valid (N : S→Finset U) (C : Finset S) (l : LeafChoices N C) :
    ∀s∉C,leafMap N C l s∈starOptions N s := by
  intro s hs
  simp [leafMap,hs]

def CoverDecorated (N : S→Finset U) :=
  Σ C : {C : Finset S // ExactCover N C}, LeafChoices N C.val

def fromCover (N : S→Finset U) (d : ℕ) (hn : ∀s,(N s).card=d)
    (p : CoverDecorated N) : GoodTree N d := by
  let C := p.1.val
  let l := leafMap N C p.2
  have hh := hub_le_host N C l (leafMap_valid N C p.2)
  refine ⟨hubGraph N C l,hh,(tree_iff_exact_cover N C l d hn).mpr p.1.property,?_⟩
  intro s
  rw [←localNeighbors_card N _ hh s,hub_localNeighbors]
  by_cases hs : s∈C
  · exact Or.inr (by simp [selectedOptions,hs,starOptions_card,hn])
  · exact Or.inl (by simp [selectedOptions,hs])

end
end HubTransfer
namespace HubTransfer
noncomputable section
open Classical
variable {S U : Type*} [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]
def selected (N : S→Finset U) (d : ℕ) (H : GoodTree N d) : Finset S :=
  Finset.univ.filter (fun s=>H.val.degree (Sum.inl s)=d+1)

theorem selected_local_eq (N : S→Finset U) (d : ℕ) (hn : ∀s,(N s).card=d) (H : GoodTree N d)
    (s : S) (hs : s∈selected N d H) : localNeighbors H.val s=starOptions N s := by
  have he : H.val.degree (Sum.inl s)=d+1 := (Finset.mem_filter.mp hs).2
  apply Finset.eq_of_subset_of_card_le (localNeighbors_subset N H.val H.property.1 s)
  rw [localNeighbors_card N _ H.property.1 s,starOptions_card,hn,he]

theorem unselected_local_singleton (N : S→Finset U) (d : ℕ) (H : GoodTree N d)
    (s : S) (hs : s∉selected N d H) : ∃u,localNeighbors H.val s={u} := by
  have hne : H.val.degree (Sum.inl s)≠d+1 := by
    intro he
    exact hs (Finset.mem_filter.mpr ⟨Finset.mem_univ _,he⟩)
  apply Finset.card_eq_one.mp
  rw [localNeighbors_card N _ H.property.1 s]
  exact (H.property.2.2 s).resolve_right hne

def extractLeaf (N : S→Finset U) (d : ℕ) (H : GoodTree N d) (s : {s : S // s∉selected N d H}) :
    {u : Option U // u∈starOptions N s.val} :=
  let u := Classical.choose (unselected_local_singleton N d H s.val s.property)
  ⟨u,localNeighbors_subset N H.val H.property.1 _ (by
    rw [Classical.choose_spec (unselected_local_singleton N d H s.val s.property)]
    exact Finset.mem_singleton_self _)⟩

theorem extractLeaf_eq (N : S→Finset U) (d : ℕ) (H : GoodTree N d) (s : {s : S // s∉selected N d H}) :
    localNeighbors H.val s.val={(extractLeaf N d H s).val} :=
  Classical.choose_spec (unselected_local_singleton N d H s.val s.property)

theorem recover_graph (N : S→Finset U) (d : ℕ) (hn : ∀s,(N s).card=d) (H : GoodTree N d) :
    hubGraph N (selected N d H) (leafMap N _ (extractLeaf N d H))=H.val := by
  apply localNeighbors_ext N _ _ (hub_le_host _ _ _ (leafMap_valid _ _ _)) H.property.1
  intro s
  rw [hub_localNeighbors]
  by_cases hs : s∈selected N d H
  · rw [selectedOptions,if_pos hs,selected_local_eq N d hn H s hs]
  · rw [selectedOptions,if_neg hs,leafMap,dif_pos hs,extractLeaf_eq N d H ⟨s,hs⟩]

theorem selected_exact_cover (N : S→Finset U) (d : ℕ) (hn : ∀s,(N s).card=d) (H : GoodTree N d) :
    ExactCover N (selected N d H) := by
  apply (tree_iff_exact_cover N _ (leafMap N _ (extractLeaf N d H)) d hn).mp
  rw [recover_graph N d hn H]
  exact H.property.2.1

theorem fromCover_surj (N : S→Finset U) (d : ℕ) (hn : ∀s,(N s).card=d) :
    Function.Surjective (fromCover N d hn) := by
  intro H
  refine ⟨⟨⟨selected N d H,selected_exact_cover N d hn H⟩,extractLeaf N d H⟩,?_⟩
  apply Subtype.ext
  exact recover_graph N d hn H

theorem fromCover_selected (N : S→Finset U) (d : ℕ) (hd : 0<d) (hn : ∀s,(N s).card=d)
    (p : CoverDecorated N) : selected N d (fromCover N d hn p)=p.1.val := by
  ext s
  simp only [selected,Finset.mem_filter,Finset.mem_univ,true_and]
  change (hubGraph N p.1.val (leafMap N p.1.val p.2)).degree (Sum.inl s)=d+1 ↔ s∈p.1.val
  rw [←localNeighbors_card N _ (hub_le_host _ _ _ (leafMap_valid _ _ _)),hub_localNeighbors]
  by_cases hs : s∈p.1.val
  · simp [selectedOptions,hs,starOptions_card,hn]
  · simp [selectedOptions,hs]
    omega

theorem fromCover_inj (N : S→Finset U) (d : ℕ) (hd : 0<d) (hn : ∀s,(N s).card=d) :
    Function.Injective (fromCover N d hn) := by
  rintro ⟨C,l⟩ ⟨D,m⟩ he
  have hCD : C=D := by
    apply Subtype.ext
    rw [←fromCover_selected N d hd hn ⟨C,l⟩,←fromCover_selected N d hd hn ⟨D,m⟩,he]
  subst D
  congr
  funext s
  apply Subtype.ext
  have hgraph := congrArg Subtype.val he
  have hh := congrArg (fun H : SimpleGraph (Vtx S U)=>localNeighbors H s.val) hgraph
  change localNeighbors (hubGraph N C.val (leafMap N C.val l)) s.val =
      localNeighbors (hubGraph N C.val (leafMap N C.val m)) s.val at hh
  rw [hub_localNeighbors,hub_localNeighbors,selectedOptions,selectedOptions,if_neg s.property,if_neg s.property,
    leafMap,leafMap,dif_pos s.property,dif_pos s.property] at hh
  exact Finset.singleton_inj.mp hh
end
end HubTransfer

namespace HubTransfer
noncomputable section
open Classical
variable {S U : Type*} [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]
theorem leafChoices_card (N : S→Finset U) (C : Finset S) (d : ℕ) (hn : ∀s,(N s).card=d) :
    Nat.card (LeafChoices N C)=(d+1)^(Fintype.card S-C.card) := by
  letI : Fintype {s : S // s∉C} := Fintype.ofFinite _
  letI : ∀s : {s : S // s∉C},Fintype {u : Option U // u∈starOptions N s.val} := fun s=>Fintype.ofFinite _
  unfold LeafChoices
  rw [Nat.card_eq_fintype_card,Fintype.card_pi]
  simp only [Fintype.card_coe,starOptions_card,hn,Finset.prod_const,Finset.card_univ]
  congr 1
  rw [Fintype.card_subtype_compl (fun s : S=>s∈C),Fintype.card_coe]

omit [Fintype S] in
theorem exactCover_size (N : S→Finset U) (C : Finset S) (d : ℕ) (hd : 0<d) (hn : ∀s,(N s).card=d)
    (hC : ExactCover N C) : C.card=Fintype.card U/d := by
  have he := (card_cover_eq_sum_iff N C).mpr hC.2
  rw [hC.1,Finset.card_univ] at he
  have hh : ∑s∈C,(N s).card=d*C.card := by simp [hn,Nat.mul_comm]
  rw [hh] at he
  rw [he,Nat.mul_div_cancel_left _ hd]

theorem exact_count (N : S→Finset U) (d : ℕ) (hd : 0<d) (hn : ∀s,(N s).card=d) :
    Nat.card (GoodTree N d)=(d+1)^(Fintype.card S-Fintype.card U/d)*
      Nat.card {C : Finset S // ExactCover N C} := by
  rw [←Nat.card_congr (Equiv.ofBijective (fromCover N d hn) ⟨fromCover_inj N d hd hn,fromCover_surj N d hn⟩)]
  letI : Fintype {C : Finset S // ExactCover N C} := Fintype.ofFinite _
  letI : ∀ C : {C : Finset S // ExactCover N C},Fintype (LeafChoices N C.val) := fun C=>by
    unfold LeafChoices
    infer_instance
  unfold CoverDecorated
  rw [Nat.card_eq_fintype_card,Fintype.card_sigma]
  have he : ∀ C : {C : Finset S // ExactCover N C}, Fintype.card (LeafChoices N C.val)=
      (d+1)^(Fintype.card S-Fintype.card U/d) := by
    intro C
    rw [←Nat.card_eq_fintype_card,leafChoices_card N _ d hn,exactCover_size N _ d hd hn C.property]
  simp only [he,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,Nat.card_eq_fintype_card]
  rw [Nat.mul_comm]
  rfl

end
end HubTransfer

namespace HubTransfer
noncomputable section
open Classical
variable {S U : Type*} [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]
theorem existence_iff (N : S→Finset U) (d : ℕ) (hn : ∀s,(N s).card=d) :
    Nonempty (GoodTree N d) ↔ Nonempty {C : Finset S // ExactCover N C} := by
  constructor
  · rintro ⟨H⟩
    exact ⟨⟨selected N d H,selected_exact_cover N d hn H⟩⟩
  · rintro ⟨C⟩
    exact ⟨fromCover N d hn ⟨C,fun _=>⟨none,by simp [starOptions]⟩⟩⟩

theorem parity_degree_five (N : S→Finset U) (hn : ∀s,(N s).card=4) :
    Nat.card (GoodTree N 4)%2=Nat.card {C : Finset S // ExactCover N C}%2 := by
  rw [exact_count N 4 (by decide) hn,Nat.mul_mod,Nat.pow_mod]
  simp

theorem exact_count_degree_three (N : S→Finset U) (hn : ∀s,(N s).card=2) :
    Nat.card (GoodTree N 2)=3^(Fintype.card S-Fintype.card U/2)*
      Nat.card {C : Finset S // ExactCover N C} :=
  exact_count N 2 (by decide) hn

theorem existence_degree_four (N : S→Finset U) (hn : ∀s,(N s).card=3) :
    Nonempty (GoodTree N 3) ↔ Nonempty {C : Finset S // ExactCover N C} :=
  existence_iff N 3 hn

end
end HubTransfer

#print axioms HubTransfer.adjacency_mark_cross
#print axioms HubTransfer.adjacency_mark
#print axioms HubTransfer.walk_mark
#print axioms HubTransfer.connected_covers
#print axioms HubTransfer.covers_connected
#print axioms HubTransfer.connected_iff_cover
#print axioms HubTransfer.edgeChoiceMap_injective
#print axioms HubTransfer.edgeChoiceMap_surjective
#print axioms HubTransfer.edge_card
#print axioms HubTransfer.starOptions_card
#print axioms HubTransfer.edge_card_uniform
#print axioms HubTransfer.tree_iff_cover_card
#print axioms HubTransfer.card_cover_eq_sum_iff
#print axioms HubTransfer.tree_iff_exact_cover
#print axioms HubTransfer.localNeighbors_subset
#print axioms HubTransfer.localNeighbors_card
#print axioms HubTransfer.hub_localNeighbors
#print axioms HubTransfer.localNeighbors_ext
#print axioms HubTransfer.hub_le_host
#print axioms HubTransfer.leafMap_valid
#print axioms HubTransfer.selected_local_eq
#print axioms HubTransfer.unselected_local_singleton
#print axioms HubTransfer.extractLeaf_eq
#print axioms HubTransfer.recover_graph
#print axioms HubTransfer.selected_exact_cover
#print axioms HubTransfer.fromCover_surj
#print axioms HubTransfer.fromCover_selected
#print axioms HubTransfer.fromCover_inj
#print axioms HubTransfer.leafChoices_card
#print axioms HubTransfer.exactCover_size
#print axioms HubTransfer.exact_count
#print axioms HubTransfer.existence_iff
#print axioms HubTransfer.parity_degree_five
#print axioms HubTransfer.exact_count_degree_three
#print axioms HubTransfer.existence_degree_four
