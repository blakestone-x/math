import Sorting.Exceptional
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem free_card_zero (L : Layer I) (h : L.free.card=0) : ∀ i,L.mate i≠i := by
  intro i hi
  have hh := (L.mem_free i).2 hi
  rw [Finset.card_eq_zero.mp h] at hh
  exact Finset.notMem_empty i hh

theorem free_exact_pair (F S : Layer I) (h : NoDiamondSaturated F S) {a b : I} (he : twoStick F S a b) :
    S.free={a,b} := by
  classical
  have hcard := (h.twoStickCase ⟨a,b,he⟩).2
  have hsub : ({a,b}:Finset I)⊆S.free := by
    intro i hi
    simp at hi
    rcases hi with hia|hib
    · subst i; exact (S.mem_free a).2 he.2.1
    · subst i; exact (S.mem_free b).2 he.2.2
  symm
  apply Finset.eq_of_subset_of_card_le hsub
  rw [hcard,Finset.card_insert_of_notMem (by simpa using he.1.2.1),Finset.card_singleton]

theorem stick_source_sink_balance (F S : Layer I) (h : NoDiamondSaturated F S) {a b : I} (he : twoStick F S a b) :
    (srcSet F S).card=(snkSet F S).card := by
  have hf := free_exact_pair F S h he
  have hl := he.1.2.2
  have hh := F.edge_high a b he.1
  have hsrc : srcSet F S=S.pairedLow∪{a} := by
    ext i
    rw [mem_srcSet,Finset.mem_union,S.mem_pairedLow,Finset.mem_singleton]
    unfold src
    by_cases hi : S.mate i=i
    · have hm := (S.mem_free i).2 hi
      rw [hf] at hm
      simp at hm
      rcases hm with rfl|rfl
      · simp [hi,hl]
      · simp [hi,hh,he.1.2.1.symm]
    · have hn : i≠a := fun h => hi (h.symm ▸ he.2.1)
      simp [hi,hn]
  have hsnk : snkSet F S=S.pairedHigh∪{b} := by
    ext i
    rw [mem_snkSet,Finset.mem_union,S.mem_pairedHigh,Finset.mem_singleton]
    unfold snk
    by_cases hi : S.mate i=i
    · have hm := (S.mem_free i).2 hi
      rw [hf] at hm
      simp at hm
      rcases hm with rfl|rfl
      · simp [hi,hl,he.1.2.1]
      · simp [hi,hh]
    · have hn : i≠b := fun h => hi (h.symm ▸ he.2.2)
      simp [hi,hn]
  rw [hsrc,hsnk,Finset.card_union_of_disjoint,Finset.card_union_of_disjoint,
    S.high_card,Finset.card_singleton,Finset.card_singleton]
  · apply Finset.disjoint_left.mpr
    intro i hi hj
    rw [Finset.mem_singleton] at hj
    subst i
    exact ((S.mem_pairedHigh b).1 hi).1 he.2.2
  · apply Finset.disjoint_left.mpr
    intro i hi hj
    rw [Finset.mem_singleton] at hj
    subst i
    exact ((S.mem_pairedLow a).1 hi).1 he.2.1

theorem src_snk_cover (F S : Layer I) : srcSet F S∪snkSet F S=Finset.univ := by
  ext i
  rw [Finset.mem_union,mem_srcSet,mem_snkSet]
  exact ⟨fun _ => Finset.mem_univ _,fun _ => src_or_snk F S i⟩
theorem src_snk_disjoint (F S : Layer I) : Disjoint (srcSet F S) (snkSet F S) := by
  apply Finset.disjoint_left.mpr
  intro i hi hj
  exact (src_not_snk F S i).1 ((mem_srcSet F S i).1 hi) ((mem_snkSet F S i).1 hj)

theorem balanced_uniform_perfect (F S : Layer I) (hu : uniformEnds F S)
    (hb : (srcSet F S).card=(snkSet F S).card) : S.free.card=0 := by
  have hcard := congrArg Finset.card (src_snk_cover F S)
  rw [Finset.card_union_of_disjoint (src_snk_disjoint F S),Finset.card_univ] at hcard
  have hsecond := second_card_from_types F S hu
  rw [←hb,min_self] at hsecond
  have h := S.edge_card_formula
  omega

omit [Fintype I] in
theorem free_vertex_lowOut (S : Layer I) {i a : I} (hi : S.mate i=i) (h : S.lowOut a=i) : a=i := by
  have hh := S.block_same (S.lowOut_mem a)
  rw [h] at hh
  have hm : a∈S.block i := by rw [hh]; exact (S.mem_block a a).2 (Or.inl rfl)
  simpa [Layer.mem_block,hi] using hm

omit [Fintype I] in
theorem free_vertex_highOut (S : Layer I) {i a : I} (hi : S.mate i=i) (h : S.highOut a=i) : a=i := by
  have hh := S.block_same (S.highOut_mem a)
  rw [h] at hh
  have hm : a∈S.block i := by rw [hh]; exact (S.mem_block a a).2 (Or.inl rfl)
  simpa [Layer.mem_block,hi] using hm

omit [Fintype I] in
theorem twoStick_only_edge (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S) {a b : I}
    (he : twoStick F S a b) {i j : I} (h : strict F S i j)
    (ht : i=a∨i=b∨j=a∨j=b) : i=a∧j=b := by
  rcases (strict_ordinary_iff F S hn ha i j).1 h with hs|⟨u,v,hf,hu,hv⟩
  · rcases ht with hia|hib|hja|hjb
    · subst i; exact (hs.2.1 (he.2.1.symm.trans hs.1)).elim
    · subst i; exact (hs.2.1 (he.2.2.symm.trans hs.1)).elim
    · subst j; exact (hs.2.1 ((S.edge_mate i a hs).symm.trans he.2.1)).elim
    · subst j; exact (hs.2.1 ((S.edge_mate i b hs).symm.trans he.2.2)).elim
  · rcases ht with hia|hib|hja|hjb
    · have hEq := free_vertex_lowOut S he.2.1 (hu.trans hia)
      rw [hEq] at hf
      have hEq' := F.edge_out_unique hf he.1
      rw [hEq'] at hv
      exact ⟨hia,by simpa [Layer.highOut,Layer.highLike,he.2.2] using hv.symm⟩
    · have hEq := free_vertex_lowOut S he.2.2 (hu.trans hib)
      rw [hEq] at hf
      exact ((by decide : (true:Bool)≠false) (hf.2.2.symm.trans (F.edge_high a b he.1))).elim
    · have hEq := free_vertex_highOut S he.2.1 (hv.trans hja)
      rw [hEq] at hf
      exact (F.edge_no_chain hf he.1).elim
    · have hEq := free_vertex_highOut S he.2.2 (hv.trans hjb)
      rw [hEq] at hf
      have hEq' := F.edge_in_unique hf he.1
      rw [hEq'] at hu
      exact ⟨by simpa [Layer.lowOut,Layer.lowLike,he.2.1] using hu.symm,hjb⟩
end Sorting

#print axioms Sorting.free_card_zero
#print axioms Sorting.free_exact_pair
#print axioms Sorting.stick_source_sink_balance
#print axioms Sorting.src_snk_cover
#print axioms Sorting.src_snk_disjoint
#print axioms Sorting.balanced_uniform_perfect
#print axioms Sorting.free_vertex_lowOut
#print axioms Sorting.free_vertex_highOut
#print axioms Sorting.twoStick_only_edge
