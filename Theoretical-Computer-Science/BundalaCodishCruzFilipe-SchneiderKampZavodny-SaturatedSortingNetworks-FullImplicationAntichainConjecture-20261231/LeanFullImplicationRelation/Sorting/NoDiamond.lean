import Sorting.Crossing
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem mem_strictSet (F S : Layer I) (p : I×I) : p∈strictSet F S ↔ strict F S p.1 p.2 := by
  classical
  simp [strictSet]

theorem strictSet_subset (F S G T : Layer I) (hincl : ∀ i j,strict G T i j→strict F S i j) :
    strictSet G T⊆strictSet F S := by
  intro p hp
  exact (mem_strictSet F S p).2 (hincl _ _ ((mem_strictSet G T p).1 hp))

theorem perfect_stick_extra (F S G T : Layer I) (hC : NoDiamondSaturated F S) (hD : NoDiamondSaturated G T)
    (hf : ∀ i,F.mate i≠i) (hs : ∀ i,S.mate i≠i)
    (hincl : ∀ i j,strict G T i j→strict F S i j)
    {a b : I} (he : twoStick G T a b) :
    2≤((strictSet F S) \ (strictSet G T)).card := by
  have h : strict G T a b := by
    have hh := first_projection_imp G T hD.noRepeat he.1
    simpa [Layer.lowOut,Layer.highOut,Layer.lowLike,Layer.highLike,he.2.1,he.2.2] using hh
  obtain ⟨p,q,hne,hp,hq,hpc,hqc⟩ := perfect_has_two_crossing F S hC.noRepeat hC.noAligned hf hs (hincl a b h)
  have hsub : ({p,q}:Finset (I×I))⊆strictSet F S \ strictSet G T := by
    intro x hx
    simp at hx
    rcases hx with h|h
    · subst x
      exact Finset.mem_sdiff.mpr ⟨(mem_strictSet F S p).2 hp,fun h => crosses_not_stick G T hD.noRepeat hD.noAligned he hpc ((mem_strictSet G T p).1 h)⟩
    · subst x
      exact Finset.mem_sdiff.mpr ⟨(mem_strictSet F S q).2 hq,fun h => crosses_not_stick G T hD.noRepeat hD.noAligned he hqc ((mem_strictSet G T q).1 h)⟩
  have hh := Finset.card_le_card hsub
  rwa [Finset.card_insert_of_notMem (by simpa using hne),Finset.card_singleton] at hh

theorem no_diamond_antichain (F S G T : Layer I) (hC : NoDiamondSaturated F S) (hD : NoDiamondSaturated G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) :
    ∀ i j,strict F S i j↔strict G T i j := by
  by_cases hiD : ∃ i,isolated G T i
  · exact isolated_case_equality F S G T hC hD hincl hiD
  have hiC : ¬∃ i,isolated F S i := by
    rintro ⟨i,hi⟩
    exact hiD ⟨i,isolated_in_subset F S G T hC hD hincl hi⟩
  have ht := types_eq_no_isolated F S G T hC hD (no_isolated_of_not F S hiC) (no_isolated_of_not G T hiD) hincl
  have hsub := strictSet_subset F S G T hincl
  have hcard := Finset.card_le_card hsub
  have hfirst : F.edgeSet.card=G.edgeSet.card := by
    rw [F.maximal_edge_count hC.maximalFirst,G.maximal_edge_count hD.maximalFirst]
  have hc := strictSet_card F S hC.noRepeat hC.noAligned
  have hd := strictSet_card G T hD.noRepeat hD.noAligned
  have hs := S.edge_card_formula
  have htt := T.edge_card_formula
  by_cases h2C : ∃ a b,twoStick F S a b
  · have hfreeC := (hC.twoStickCase h2C).2
    by_cases h2D : ∃ a b,twoStick G T a b
    · have hfreeD := (hD.twoStickCase h2D).2
      apply eq_from_count F S G T hincl
      omega
    · obtain ⟨a,b,he⟩ := h2C
      have hb := stick_source_sink_balance F S hC he
      rw [ht.1,ht.2] at hb
      have hf := balanced_uniform_perfect G T (hD.ordinaryEnds hiD h2D) hb
      exfalso
      omega
  · by_cases h2D : ∃ a b,twoStick G T a b
    · obtain ⟨a,b,he⟩ := h2D
      have h2 := hD.twoStickCase ⟨a,b,he⟩
      have hb := stick_source_sink_balance G T hD he
      rw [←ht.1,←ht.2] at hb
      have hs0 := balanced_uniform_perfect F S (hC.ordinaryEnds hiC h2C) hb
      have hf0 : F.free.card=0 := by
        have hF := F.edge_card_formula
        have hG := G.edge_card_formula
        omega
      have hextra := perfect_stick_extra F S G T hC hD (free_card_zero F hf0)
        (free_card_zero S hs0) hincl he
      have hdiff := Finset.card_sdiff_add_card_eq_card hsub
      exfalso
      omega
    · exact ordinary_implication_antichain F S G T
        ⟨hC.noRepeat,hC.noAligned,no_isolated_of_not F S hiC,hC.ordinaryEnds hiC h2C,hC.maximalFirst⟩
        ⟨hD.noRepeat,hD.noAligned,no_isolated_of_not G T hiD,hD.ordinaryEnds hiD h2D,hD.maximalFirst⟩ hincl

theorem no_diamond_output_inclusion (F S G T : Layer I) (hC : NoDiamondSaturated F S) (hD : NoDiamondSaturated G T)
    (h : outputSet F S⊆outputSet G T) : ∀ i j,implies F S i j↔implies G T i j := by
  intro i j
  by_cases he : i=j
  · subst j; simp [implies]
  · simpa [strict,he] using no_diamond_antichain F S G T hC hD (output_inclusion_implication F S G T h) i j
end Sorting

#print axioms Sorting.mem_strictSet
#print axioms Sorting.strictSet_subset
#print axioms Sorting.perfect_stick_extra
#print axioms Sorting.no_diamond_antichain
#print axioms Sorting.no_diamond_output_inclusion
