import Sorting.Components
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false

theorem pure_component_diff (S T : Layer I) {x : I} (hx : diff S T x) :
    Orbit.component S T x⊆{x | diff S T x} :=
  Orbit.component_subset_closed S T _ (diff_closed_S S T) (diff_closed_T S T) hx

theorem pure_component_graph_closed (F S G T : Layer I)
    (hnF : noRepeat F S) (haF : noAligned F S) (hnG : noRepeat G T) (haG : noAligned G T)
    (he : ∀ a b,strict F S a b↔strict G T a b) {x : I} (hx : diff S T x)
    (hdeg : ∀ y∈Orbit.component S T x,deg F S y≤2) :
    ∀ a∈Orbit.component S T x, ∀ b,adj F S a b→b∈Orbit.component S T x := by
  intro a ha b hab
  rcases diff_low_degree_edges F S G T hnF haF hnG haG he (pure_component_diff S T hx ha) (hdeg a ha) hab with rfl|rfl
  · exact Orbit.component_closed_S S T x a ha
  · exact Orbit.component_closed_T S T x a ha

theorem first_closed_of_graph (F S : Layer I) (hn : noRepeat F S) (U : Set I) (hS : closed S U)
    (h : ∀ a∈U,∀ b,adj F S a b→b∈U) : closed F U := by
  intro i hi
  by_cases hf : F.mate i=i
  · rwa [hf]
  by_cases hl : F.low i=true
  · have he : F.edge i (F.mate i) := ⟨rfl,Ne.symm hf,hl⟩
    have hh := first_projection_imp F S hn he
    have h₁ := (closed_block_iff S U hS (S.lowOut_mem i)).2 hi
    have h₂ := h _ h₁ _ (Or.inl hh)
    exact (closed_block_iff S U hS (S.highOut_mem (F.mate i))).1 h₂
  · have he : F.edge (F.mate i) i := ⟨F.inv i,hf,by rw [F.opposite i hf,Bool.eq_false_of_not_eq_true hl];rfl⟩
    have hh := first_projection_imp F S hn he
    have h₁ := (closed_block_iff S U hS (S.highOut_mem i)).2 hi
    have h₂ := h _ h₁ _ (Or.inr hh)
    exact (closed_block_iff S U hS (S.lowOut_mem (F.mate i))).1 h₂

theorem restrict_free_le_set (L : Layer I) (U : Set I) [Fintype U] (hc : closed L U) :
    (L.restrict U hc).free.card≤L.free.card := by
  classical
  let e : U↪I := ⟨Subtype.val,Subtype.val_injective⟩
  have hsub : (L.restrict U hc).free.map e⊆L.free := by
    intro i hi
    obtain ⟨a,ha,rfl⟩ := Finset.mem_map.mp hi
    exact (L.mem_free a.val).2 ((L.restrict_free_iff U hc a).1 (((L.restrict U hc).mem_free a).1 ha))
  simpa using Finset.card_le_card hsub

theorem restrict_noAligned (F S : Layer I) (U : Set I) (hF : closed F U) (hS : closed S U)
    (ha : noAligned F S) : noAligned (F.restrict U hF) (S.restrict U hS) :=
  fun a b he => ha a.val b.val ((restrict_aligned F S U hF hS a b).1 he)

theorem restricted_matching_free_equal (F S G T : Layer I) (hnF : noRepeat F S) (haF : noAligned F S)
    (hnG : noRepeat G T) (haG : noAligned G T) (h : ∀ i j,strict F S i j↔strict G T i j)
    (hfF : F.free.card≤1) (hfG : G.free.card≤1) (U : Set I) [Fintype U]
    (hF : closed F U) (hS : closed S U) (hG : closed G U) (hT : closed T U) :
    (S.restrict U hS).free.card=(T.restrict U hT).free.card := by
  classical
  let F' := F.restrict U hF
  let S' := S.restrict U hS
  let G' := G.restrict U hG
  let T' := T.restrict U hT
  have h₁ := F'.maximal_edge_count ((restrict_free_le_set F U hF).trans hfF)
  have h₂ := G'.maximal_edge_count ((restrict_free_le_set G U hG).trans hfG)
  have hset : strictSet F' S'=strictSet G' T' := by
    ext p
    rw [mem_strictSet,mem_strictSet,restrict_strict,restrict_strict,h]
  have hcard := congrArg Finset.card hset
  rw [strictSet_card F' S' (restrict_noRepeat F S U hF hS hnF) (restrict_noAligned F S U hF hS haF),
      strictSet_card G' T' (restrict_noRepeat G T U hG hT hnG) (restrict_noAligned G T U hG hT haG)] at hcard
  have hh := S'.edge_card_formula
  have hh' := T'.edge_card_formula
  change S'.free.card=T'.free.card
  omega

instance srcDecidable (F S : Layer I) (i : I) : Decidable (src F S i) := by
  unfold src
  split <;> infer_instance

theorem source_color_proper (F S G T : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    (he : ∀ a b,strict F S a b↔strict G T a b) (i : I) (hi : T.mate i≠i) :
    decide (src F S (T.mate i)) = !(decide (src F S i)) := by
  rcases adj_edgeAt G T i hi with h|h
  · have hh := strict_types F S hn ha ((he _ _).2 h)
    simp [hh.1,show ¬src F S (T.mate i) from fun he => (src_not_snk F S _).1 he hh.2]
  · have hh := strict_types F S hn ha ((he _ _).2 h)
    simp [hh.1,show ¬src F S i from fun he => (src_not_snk F S _).1 he hh.2]

theorem pure_component_reflection (F S G T : Layer I)
    (hnF : noRepeat F S) (haF : noAligned F S) (hnG : noRepeat G T) (haG : noAligned G T)
    (hfF : F.free.card≤1) (hfG : G.free.card≤1) (he : ∀ a b,strict F S a b↔strict G T a b)
    (x : I) (hx : diff S T x) (hdeg : ∀ y∈Orbit.component S T x,deg F S y≤2) :
    let U := Orbit.component S T x
    ∃ e : U≃U,
      (∀ a : U,(e ((S.restrict U (Orbit.component_closed_S S T x)).mate a)).val =
        T.mate (e a).val) ∧
      (∀ a b : U,strict F S (e a).val (e b).val↔strict F S a.val b.val) := by
  classical
  let U := Orbit.component S T x
  letI : Fintype U := Fintype.ofFinite _
  let hS := Orbit.component_closed_S S T x
  let hT := Orbit.component_closed_T S T x
  let S' := S.restrict U hS
  let T' := T.restrict U hT
  have hclosed := pure_component_graph_closed F S G T hnF haF hnG haG he hx hdeg
  have hF := first_closed_of_graph F S hnF U hS hclosed
  have hG : closed G U := first_closed_of_graph G T hnG U hT (by
    intro a ha b hb; exact hclosed a ha b (hb.elim (fun h => Or.inl ((he _ _).2 h)) (fun h => Or.inr ((he _ _).2 h))))
  have hcnt : S'.free.card=T'.free.card := restricted_matching_free_equal F S G T hnF haF hnG haG he hfF hfG U hF hS hG hT
  let c : U→Bool := fun i => decide (src F S i.val)
  have hcS : Orbit.properColor S' c := by
    intro i hi
    change decide (src F S (S.mate i.val)) = !(decide (src F S i.val))
    exact source_color_proper F S F S hnF haF (fun _ _ => Iff.rfl) i.val (fun h => hi (Subtype.ext h))
  have hcT : Orbit.properColor T' c := by
    intro i hi
    change decide (src F S (T.mate i.val)) = !(decide (src F S i.val))
    exact source_color_proper F S G T hnF haF he i.val (fun h => hi (Subtype.ext h))
  obtain ⟨e,heS,heT,hec⟩ := Orbit.component_reflection S' T' c ⟨x,Orbit.component_refl S T x⟩ hcS hcT hcnt
    (Orbit.component_restrict_covered S T x)
  refine ⟨e,fun a => congrArg Subtype.val (heS a),?_⟩
  have hadj (a b : U) : adj F S a.val b.val ↔
      a≠b ∧ (b=S'.mate a∨b=T'.mate a) := by
    constructor
    · intro h
      have hh := diff_low_degree_edges F S G T hnF haF hnG haG he (pure_component_diff S T hx a.property) (hdeg a.val a.property) h
      exact ⟨fun h' => adj_ne h (congrArg Subtype.val h'),hh.elim (fun h => Or.inl (Subtype.ext h)) (fun h => Or.inr (Subtype.ext h))⟩
    · rintro ⟨hne,h|h⟩
      · have hh := adj_edgeAt F S a.val (fun h' => hne (h.trans (Subtype.ext h')).symm)
        simpa [h] using hh
      · have hh := adj_edgeAt G T a.val (fun h' => hne (h.trans (Subtype.ext h')).symm)
        have hh' : adj G T a.val b.val := by simpa [h] using hh
        exact hh'.elim (fun h => Or.inl ((he _ _).2 h)) (fun h => Or.inr ((he _ _).2 h))
  have heAdj (a b : U) : adj F S (e a).val (e b).val↔adj F S a.val b.val := by
    rw [hadj,hadj]
    constructor
    · rintro ⟨hne,h|h⟩
      · exact ⟨fun h => hne (congrArg e h),Or.inr (e.injective (h.trans (heT a).symm))⟩
      · exact ⟨fun h => hne (congrArg e h),Or.inl (e.injective (h.trans (heS a).symm))⟩
    · rintro ⟨hne,h|h⟩
      · exact ⟨fun h => hne (e.injective h),Or.inr ((congrArg e h).trans (heS a))⟩
      · exact ⟨fun h => hne (e.injective h),Or.inl ((congrArg e h).trans (heT a))⟩
  have hSrc (a : U) : src F S (e a).val↔src F S a.val := by have h := hec a; simpa [c] using h
  intro a b
  constructor
  · intro hs'
    have hh := (heAdj a b).1 (Or.inl hs')
    have hsrc := (hSrc a).1 (strict_types F S hnF haF hs').1
    rcases hh with h|h
    · exact h
    · exact ((src_not_snk F S a.val).1 hsrc (strict_types F S hnF haF h).2).elim
  · intro hs'
    have hh := (heAdj a b).2 (Or.inl hs')
    have hsrc := (hSrc a).2 (strict_types F S hnF haF hs').1
    rcases hh with h|h
    · exact h
    · exact ((src_not_snk F S (e a).val).1 hsrc (strict_types F S hnF haF h).2).elim
end Sorting

#print axioms Sorting.pure_component_diff
#print axioms Sorting.pure_component_graph_closed
#print axioms Sorting.first_closed_of_graph
#print axioms Sorting.restrict_free_le_set
#print axioms Sorting.restrict_noAligned
#print axioms Sorting.restricted_matching_free_equal
#print axioms Sorting.srcDecidable
#print axioms Sorting.source_color_proper
#print axioms Sorting.pure_component_reflection
