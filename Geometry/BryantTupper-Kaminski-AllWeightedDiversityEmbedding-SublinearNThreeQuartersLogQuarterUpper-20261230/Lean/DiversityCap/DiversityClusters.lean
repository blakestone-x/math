import DiversityHypergraph
open scoped BigOperators
noncomputable section
open Classical
namespace DiversityHypergraph
universe u v
variable {V:Type u} {E:Type v} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

def LegalClusters (edges:E→Finset V) (k:ℕ) (C:Finset (Finset V)) : Prop :=
  (∀ A∈C,k<A.card ∧ ∃e,A⊆edges e) ∧
  (↑C:Set (Finset V)).PairwiseDisjoint id

def coveredPoints (C:Finset (Finset V)) : Finset V := C.biUnion id

omit [Fintype E] [DecidableEq E] in
theorem cluster_find (edges:E→Finset V) (k:ℕ) :
    ∃ C:Finset (Finset V), LegalClusters edges k C ∧
      ∀e,(edges e \ coveredPoints C).card≤k := by
  let Good:Finset (Finset (Finset V)):=Finset.univ.filter (LegalClusters edges k)
  have hne:Good.Nonempty:=⟨∅,Finset.mem_filter.2 ⟨Finset.mem_univ _,by
    constructor
    · simp
    · intro a ha; simp at ha⟩⟩
  obtain ⟨C,hC,hmax⟩:=Finset.exists_max_image Good (fun C=>(coveredPoints C).card) hne
  have hlegal:LegalClusters edges k C:=(Finset.mem_filter.1 hC).2
  refine ⟨C,hlegal,?_⟩
  intro e
  by_contra h
  push Not at h
  let A:=edges e \ coveredPoints C
  have hA:k<A.card:=h
  have hpos:0<A.card:=by omega
  have hAn:A.Nonempty:=Finset.card_pos.1 hpos
  have hd:Disjoint A (coveredPoints C):=Finset.disjoint_left.2 (fun x hx=> (Finset.mem_sdiff.1 hx).2)
  have hnew:LegalClusters edges k (insert A C):=by
    constructor
    · intro B hB
      rcases Finset.mem_insert.mp hB with heq|hm
      · subst B
        exact ⟨hA,⟨e,Finset.sdiff_subset⟩⟩
      · exact hlegal.1 B hm
    · intro B hB D hD hneq
      change B∈insert A C at hB
      change D∈insert A C at hD
      rcases Finset.mem_insert.mp hB with hB|hB <;>
        rcases Finset.mem_insert.mp hD with hD|hD
      · exact False.elim (hneq (hB.trans hD.symm))
      · subst B
        exact hd.mono_right (Finset.subset_biUnion_of_mem id hD)
      · subst D
        exact hd.symm.mono_left (Finset.subset_biUnion_of_mem id hB)
      · exact hlegal.2 hB hD hneq
  have heq:coveredPoints (insert A C)=A∪coveredPoints C:=by
    simp [coveredPoints,Finset.biUnion_insert]
  have hss:coveredPoints C⊂coveredPoints (insert A C):=by
    rw [heq]
    refine Finset.ssubset_iff_subset_ne.2 ⟨Finset.subset_union_right,?_⟩
    intro heq
    obtain ⟨a,ha⟩:=hAn
    exact (Finset.disjoint_left.1 hd ha) (heq.symm ▸ Finset.mem_union_left _ ha)
  have hlt:=Finset.card_lt_card hss
  have hle:=hmax _ (Finset.mem_filter.2 ⟨Finset.mem_univ _,hnew⟩)
  omega

omit [Fintype E] [DecidableEq E] in
theorem clusters_card_bound (edges:E→Finset V) (k:ℕ) (C:Finset (Finset V))
    (h:LegalClusters edges k C) : C.card*(k+1)≤Fintype.card V := by
  have hh:(coveredPoints C).card=∑ A∈C,A.card:=Finset.card_biUnion h.2
  have hs:(∑ A∈C,(k+1))≤∑ A∈C,A.card:=Finset.sum_le_sum (fun A hA=>by have :=(h.1 A hA).1;omega)
  rw [←hh] at hs
  simp only [Finset.sum_const,nsmul_eq_mul] at hs
  exact hs.trans (Finset.card_le_univ _)

def blockOf (C:Finset (Finset V)) (x:V) : Finset V :=
  if h:∃ A∈C,x∈A then Classical.choose h else {x}

omit [Fintype V] in
theorem block_mem_self (C:Finset (Finset V)) (x:V) : x∈blockOf C x := by
  unfold blockOf
  split
  · exact (Classical.choose_spec ‹∃ A∈C,x∈A›).2
  · simp

omit [Fintype V] in
theorem block_is_cluster_or_single (C:Finset (Finset V)) (x:V) :
    blockOf C x∈C ∨ blockOf C x={x} := by
  unfold blockOf
  split
  · exact Or.inl (Classical.choose_spec ‹∃ A∈C,x∈A›).1
  · exact Or.inr rfl

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem block_eq_cluster {edges:E→Finset V} {k:ℕ} {C:Finset (Finset V)}
    (h:LegalClusters edges k C) {A:Finset V} (hA:A∈C) {x:V} (hx:x∈A) :
    blockOf C x=A := by
  unfold blockOf
  rw [dif_pos ⟨A,hA,hx⟩]
  have hh:=Classical.choose_spec (show ∃ B∈C,x∈B from ⟨A,hA,hx⟩)
  by_contra hne
  exact Finset.disjoint_left.1 (h.2 hh.1 hA hne) hh.2 hx

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem block_not_cluster_iff {edges:E→Finset V} {k:ℕ} {C:Finset (Finset V)}
    (h:LegalClusters edges k C) (x:V) :
    blockOf C x∉C ↔ x∉coveredPoints C := by
  constructor
  · intro hB hx
    obtain ⟨A,hA,hxA⟩:=Finset.mem_biUnion.1 hx
    exact hB (block_eq_cluster h hA hxA ▸ hA)
  · intro hx hB
    exact hx (Finset.mem_biUnion.2 ⟨_,hB,block_mem_self C x⟩)

abbrev Block (C:Finset (Finset V)) := {A:Finset V // ∃x,blockOf C x=A}

def block (C:Finset (Finset V)) (x:V) : Block C :=⟨blockOf C x,⟨x,rfl⟩⟩

omit [Fintype V] in
theorem block_surjective (C:Finset (Finset V)) : Function.Surjective (block C) := by
  intro A
  obtain ⟨x,hx⟩:=A.prop
  exact ⟨x,Subtype.ext hx⟩

noncomputable instance (C:Finset (Finset V)) : Fintype (Block C) :=
  Fintype.ofSurjective (block C) (block_surjective C)

def bigBlocks (C:Finset (Finset V)) : Finset (Block C):=
  Finset.univ.filter fun A=>A.val∈C

theorem bigBlocks_card (C:Finset (Finset V)) : (bigBlocks C).card≤C.card := by
  apply Finset.card_le_card_of_injOn Subtype.val
  · intro A hA
    exact (Finset.mem_filter.1 hA).2
  · exact Subtype.val_injective.injOn

theorem block_card_le (C:Finset (Finset V)) : Fintype.card (Block C)≤Fintype.card V :=
  Fintype.card_le_of_surjective _ (block_surjective C)

def blockImage (C:Finset (Finset V)) (A:Finset V) : Finset (Block C):=
  A.image (block C)

omit [Fintype E] [DecidableEq E] in
theorem blockImage_small_count {edges:E→Finset V} {k:ℕ} {C:Finset (Finset V)}
    (h:LegalClusters edges k C) (hstop:∀ e,(edges e \ coveredPoints C).card≤k)
    (e:E) : (blockImage C (edges e) \ bigBlocks C).card≤k := by
  have hsub:(blockImage C (edges e) \ bigBlocks C)⊆(edges e \ coveredPoints C).image (block C):=by
    intro B hB
    obtain ⟨hB,hn⟩:=Finset.mem_sdiff.1 hB
    obtain ⟨x,hx,rfl⟩:=Finset.mem_image.1 hB
    have hh:blockOf C x∉C:=by
      simpa [bigBlocks,block] using hn
    exact Finset.mem_image_of_mem _ (Finset.mem_sdiff.2 ⟨hx,(block_not_cluster_iff h x).1 hh⟩)
  exact (Finset.card_le_card hsub).trans (Finset.card_image_le.trans (hstop e))

section Star

def hub (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V) (e:E) : Block C :=
  if h:(blockImage C (edges e)).Nonempty then Classical.choose h else block C a₀

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem hub_mem (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V) {e:E}
    (h:(blockImage C (edges e)).Nonempty) : hub edges C a₀ e∈blockImage C (edges e) := by
  unfold hub
  rw [dif_pos h]
  exact Classical.choose_spec h

def starEdges (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V) : E×Block C→Finset (Block C) :=
  fun z=>if z.2∈blockImage C (edges z.1) then {hub edges C a₀ z.1,z.2} else ∅

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem star_card (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V) (z:E×Block C) :
    (starEdges edges C a₀ z).card≤2 := by
  unfold starEdges
  split
  · exact Finset.card_insert_le _ _ |>.trans (by simp)
  · simp

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem star_mem_image (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    {z:E×Block C} {b:Block C} (h:b∈starEdges edges C a₀ z) :
    b∈blockImage C (edges z.1) := by
  unfold starEdges at h
  split at h
  · rename_i he
    rcases Finset.mem_insert.mp h with h|h
    · rw [h]
      exact hub_mem edges C a₀ ⟨z.2,he⟩
    · have hh:b=z.2:=Finset.mem_singleton.1 h
      rwa [hh]
  · simp at h

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem star_edge_to_hub (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (e:E) (b:Block C) (h:b∈blockImage C (edges e)) :
    b∈starEdges edges C a₀ (e,b) ∧ hub edges C a₀ e∈starEdges edges C a₀ (e,b) := by
  simp [starEdges,h]

omit [Fintype V] [Fintype E] in
theorem star_path_two (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (e:E) {x y:Block C} (hx:x∈blockImage C (edges e)) (hy:y∈blockImage C (edges e)) :
    Reach (starEdges edges C a₀) {(e,x),(e,y)} x y := by
  have h1:=star_edge_to_hub edges C a₀ e x hx
  have h2:=star_edge_to_hub edges C a₀ e y hy
  exact .step (.step (.refl _) (e,x) (by simp) h1.1 h1.2) (e,y) (by simp) h2.2 h2.1

theorem star_connectivity (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (hconn:∀ x y,Reach edges Finset.univ x y) :
    ∀ x y,Reach (starEdges edges C a₀) Finset.univ x y := by
  have hh (u v:V) (h:Reach edges Finset.univ u v) :
      Reach (starEdges edges C a₀) Finset.univ (block C u) (block C v) := by
    induction h with
    | refl => exact .refl _
    | step _ e he hv hz ih =>
      exact reach_trans ih (reach_mono (Finset.subset_univ _)
        (star_path_two edges C a₀ e (Finset.mem_image_of_mem _ hv) (Finset.mem_image_of_mem _ hz)))
  intro x y
  obtain ⟨u,rfl⟩:=block_surjective C x
  obtain ⟨v,rfl⟩:=block_surjective C y
  exact hh _ _ (hconn _ _)

def visited (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) : Finset (Block C) := F.biUnion (starEdges edges C a₀)

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem visited_card_bound (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) : (visited edges C a₀ F).card≤2*F.card := by
  apply Finset.card_biUnion_le.trans
  have hh:∑ z∈F,(starEdges edges C a₀ z).card≤∑ _z∈F,2:=
    Finset.sum_le_sum (fun z _=>star_card edges C a₀ z)
  simpa [Nat.mul_comm] using hh

def clusterWitness (edges:E→Finset V) (k:ℕ) (C:Finset (Finset V))
    (h:LegalClusters edges k C) (A:Finset V) (hA:A∈C) : E :=
  Classical.choose (h.1 A hA).2

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem clusterWitness_mem (edges:E→Finset V) (k:ℕ) (C:Finset (Finset V))
    (h:LegalClusters edges k C) (A:Finset V) (hA:A∈C) :
    A⊆edges (clusterWitness edges k C h A hA):=Classical.choose_spec (h.1 A hA).2

def clusterLabels (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) (k:ℕ) (h:LegalClusters edges k C) : Finset E :=
  ((visited edges C a₀ F).filter (fun B:Block C=>B.val∈C)).attach.image
    (fun B:↥((visited edges C a₀ F).filter (fun B:Block C=>B.val∈C))=>
      clusterWitness edges k C h B.val.val (Finset.mem_filter.mp B.prop).2)

def liftedFamily (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) (k:ℕ) (h:LegalClusters edges k C) : Finset E :=
  F.image Prod.fst ∪ clusterLabels edges C a₀ F k h

omit [Fintype V] [Fintype E] in
theorem lifted_card_bound (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) (k:ℕ) (h:LegalClusters edges k C) :
    (liftedFamily edges C a₀ F k h).card≤3*F.card := by
  unfold liftedFamily
  have hc:(clusterLabels edges C a₀ F k h).card≤(visited edges C a₀ F).card:=by
    unfold clusterLabels
    apply Finset.card_image_le.trans
    rw [Finset.card_attach]
    exact Finset.card_le_card (Finset.filter_subset _ _)
  have hl: (F.image Prod.fst).card≤F.card:=Finset.card_image_le
  have hu:=Finset.card_union_le (F.image Prod.fst) (clusterLabels edges C a₀ F k h)
  have hv:=visited_card_bound edges C a₀ F
  omega

omit [Fintype V] [Fintype E] in
theorem same_block_reach (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) (k:ℕ) (h:LegalClusters edges k C)
    (u v:V) (he:block C u=block C v) (hv:block C u∈visited edges C a₀ F) :
    Reach edges (liftedFamily edges C a₀ F k h) u v := by
  have he':blockOf C u=blockOf C v:=congrArg Subtype.val he
  by_cases hc:blockOf C u∈C
  · let e:=clusterWitness edges k C h (blockOf C u) hc
    have hu:u∈edges e:=clusterWitness_mem edges k C h _ hc (block_mem_self C u)
    have hv':v∈edges e:=clusterWitness_mem edges k C h _ hc (he'.symm ▸ block_mem_self C v)
    have hem:e∈clusterLabels edges C a₀ F k h:=by
      unfold clusterLabels
      let B:↥((visited edges C a₀ F).filter fun B=>B.val∈C):=
        ⟨block C u,Finset.mem_filter.2 ⟨hv,hc⟩⟩
      exact Finset.mem_image.2 ⟨B,Finset.mem_attach _ _,rfl⟩
    exact .step (.refl _) e (Finset.mem_union_right _ hem) hu hv'
  · have h1:= (block_is_cluster_or_single C u).resolve_left hc
    have hv':v∈blockOf C u:=he'.symm ▸ block_mem_self C v
    rw [h1] at hv'
    have huv:v=u:=Finset.mem_singleton.1 hv'
    subst v
    exact .refl _

omit [Fintype V] [Fintype E] in
theorem lifted_star_reach (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) (k:ℕ) (h:LegalClusters edges k C) {X Y:Block C}
    (hr:Reach (starEdges edges C a₀) F X Y) :
    ∀ u v:V,block C u=X→block C v=Y→X∈visited edges C a₀ F→
      Reach edges (liftedFamily edges C a₀ F k h) u v := by
  induction hr with
  | refl =>
    intro u v hu hv hx
    exact same_block_reach edges C a₀ F k h u v (hu.trans hv.symm) (hu.symm ▸ hx)
  | @step Y Z hr e he hy hz ih =>
    intro u v hu hv hx
    obtain ⟨a,ha,haY⟩:=Finset.mem_image.1 (star_mem_image edges C a₀ hy)
    obtain ⟨b,hb,hbZ⟩:=Finset.mem_image.1 (star_mem_image edges C a₀ hz)
    have hra:=ih u a hu haY hx
    have he':e.1∈liftedFamily edges C a₀ F k h:=Finset.mem_union_left _ (Finset.mem_image_of_mem _ he)
    have hrb:Reach edges (liftedFamily edges C a₀ F k h) u b:=.step hra e.1 he' ha hb
    have hbvis:block C b∈visited edges C a₀ F:=by
      rw [hbZ]
      exact Finset.mem_biUnion.2 ⟨e,he,hz⟩
    exact reach_trans hrb (same_block_reach edges C a₀ F k h b v (hbZ.trans hv.symm) hbvis)

omit [Fintype V] [Fintype E] [DecidableEq E] in
theorem star_distinct_visited (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) {X Y:Block C} (hr:Reach (starEdges edges C a₀) F X Y)
    (hne:X≠Y) : Y∈visited edges C a₀ F := by
  cases hr with
  | refl => exact False.elim (hne rfl)
  | step _ e he hx hy => exact Finset.mem_biUnion.2 ⟨e,he,hy⟩

omit [Fintype V] [Fintype E] in
/-- A graph-star terminal cover lifts with at most 3t original hyperedges,
    plus the discrete correction for a nontrivial set in one block. -/
theorem star_cover_lift (edges:E→Finset V) (C:Finset (Finset V)) (a₀:V)
    (F:Finset (E×Block C)) (k:ℕ) (h:LegalClusters edges k C) (A:Finset V)
    (hcover:Cover (starEdges edges C a₀) F (blockImage C A)) :
    ∃ G:Finset E,Cover edges G A ∧ G.card≤3*F.card+(if A.card≤1 then 0 else 1) := by
  by_cases hsmall:A.card≤1
  · refine ⟨∅,?_,by simp [hsmall]⟩
    intro u hu v hv
    rw [Finset.card_le_one.mp hsmall u hu v hv]
    exact .refl _
  · rw [if_neg hsmall]
    by_cases hblock:1<(blockImage C A).card
    · refine ⟨liftedFamily edges C a₀ F k h,?_,by have :=lifted_card_bound edges C a₀ F k h;omega⟩
      intro u hu v hv
      have hu':block C u∈blockImage C A:=Finset.mem_image_of_mem _ hu
      have hv':block C v∈blockImage C A:=Finset.mem_image_of_mem _ hv
      obtain ⟨b,hb,hne⟩:=(Finset.one_lt_card_iff_nontrivial.1 hblock).exists_ne (block C u)
      have hvis:=star_distinct_visited edges C a₀ F (hcover b hb _ hu') hne
      exact lifted_star_reach edges C a₀ F k h (hcover _ hu' _ hv') u v rfl rfl hvis
    · obtain ⟨x,y,hx,hy,hne⟩:=Finset.one_lt_card_iff.1 (by omega:1<A.card)
      have hsame:∀u∈A,blockOf C u=blockOf C x:=by
        intro u hu
        have hh:=Finset.card_le_one.mp (le_of_not_gt hblock)
          (block C u) (Finset.mem_image_of_mem _ hu) (block C x) (Finset.mem_image_of_mem _ hx)
        exact congrArg Subtype.val hh
      have hc:blockOf C x∈C:=by
        by_contra hn
        have hh:=(block_is_cluster_or_single C x).resolve_left hn
        have hy':y∈blockOf C x:=hsame y hy ▸ block_mem_self C y
        rw [hh] at hy'
        exact hne (Finset.mem_singleton.1 hy').symm
      let e:=clusterWitness edges k C h (blockOf C x) hc
      refine ⟨{e},?_,by simp⟩
      intro u hu v hv
      exact .step (.refl _) e (Finset.mem_singleton_self _)
        (clusterWitness_mem edges k C h _ hc (hsame u hu ▸ block_mem_self C u))
        (clusterWitness_mem edges k C h _ hc (hsame v hv ▸ block_mem_self C v))

end Star

end DiversityHypergraph

#print axioms DiversityHypergraph.cluster_find
#print axioms DiversityHypergraph.clusters_card_bound
#print axioms DiversityHypergraph.block_mem_self
#print axioms DiversityHypergraph.block_is_cluster_or_single
#print axioms DiversityHypergraph.block_eq_cluster
#print axioms DiversityHypergraph.block_not_cluster_iff
#print axioms DiversityHypergraph.block_surjective
#print axioms DiversityHypergraph.bigBlocks_card
#print axioms DiversityHypergraph.block_card_le
#print axioms DiversityHypergraph.blockImage_small_count
#print axioms DiversityHypergraph.hub_mem
#print axioms DiversityHypergraph.star_card
#print axioms DiversityHypergraph.star_mem_image
#print axioms DiversityHypergraph.star_edge_to_hub
#print axioms DiversityHypergraph.star_path_two
#print axioms DiversityHypergraph.star_connectivity
#print axioms DiversityHypergraph.visited_card_bound
#print axioms DiversityHypergraph.clusterWitness_mem
#print axioms DiversityHypergraph.lifted_card_bound
#print axioms DiversityHypergraph.same_block_reach
#print axioms DiversityHypergraph.lifted_star_reach
#print axioms DiversityHypergraph.star_distinct_visited
#print axioms DiversityHypergraph.star_cover_lift
