import Sorting.Counts
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]

def src (F S : Layer I) (i : I) : Prop := if S.mate i=i then F.low i=true else S.low i=true
def snk (F S : Layer I) (i : I) : Prop := if S.mate i=i then F.low i=false else S.low i=false
def noIsolated (F S : Layer I) : Prop := ∀ i,S.mate i=i→F.mate i≠i
def uniformEnds (F S : Layer I) : Prop :=
  ∀ i j,S.mate i=i→S.mate j=j→F.low i=F.low j

omit [Fintype I] in
theorem src_or_snk (F S : Layer I) (i : I) : src F S i ∨ snk F S i := by
  unfold src snk
  split <;> simp

omit [Fintype I] in
theorem src_not_snk (F S : Layer I) (i : I) : src F S i ↔ ¬snk F S i := by
  unfold src snk
  split <;> simp

omit [Fintype I] in
theorem first_src (F S : Layer I) {a b : I} (he : F.edge a b) :
    src F S (S.lowOut a) := by
  have h := S.lowOut_type a
  unfold src
  split
  · rename_i hf
    have hm := S.lowOut_mem a
    have hh := S.block_same hm
    have hsingleton : a=S.lowOut a := by
      have hmem : a∈S.block (S.lowOut a) := by rw [hh];exact (S.mem_block a a).2 (Or.inl rfl)
      rw [S.mem_block,hf] at hmem
      exact hmem.elim id id
    rw [←hsingleton]
    exact he.2.2
  · rename_i hf
    exact h.resolve_left hf

omit [Fintype I] in
theorem first_snk (F S : Layer I) {a b : I} (he : F.edge a b) :
    snk F S (S.highOut b) := by
  have h := S.highOut_type b
  unfold snk
  split
  · rename_i hf
    have hm := S.highOut_mem b
    have hh := S.block_same hm
    have hsingleton : b=S.highOut b := by
      have hmem : b∈S.block (S.highOut b) := by rw [hh];exact (S.mem_block b b).2 (Or.inl rfl)
      rw [S.mem_block,hf] at hmem
      exact hmem.elim id id
    rw [←hsingleton]
    exact F.edge_high a b he
  · rename_i hf
    exact h.resolve_left hf

omit [Fintype I] in
theorem strict_types (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    {i j : I} (h : strict F S i j) : src F S i ∧ snk F S j := by
  rcases (strict_ordinary_iff F S hn ha i j).1 h with he|⟨a,b,he,ha',hb'⟩
  · have hm : S.mate i≠i := by rw [he.1];exact he.2.1.symm
    have hm' : S.mate j≠j := by rw [S.edge_mate i j he];exact he.2.1
    exact ⟨by simp [src,hm,he.2.2],by simp [snk,hm',S.edge_high i j he]⟩
  · rw [←ha',←hb']
    exact ⟨first_src F S he,first_snk F S he⟩

omit [Fintype I] in
theorem src_exists (F S : Layer I) (hn : noRepeat F S) (hi : noIsolated F S) (i : I)
    (hs : src F S i) : ∃ j,strict F S i j := by
  by_cases hf : S.mate i=i
  · have h : F.edge i (F.mate i) := ⟨rfl,Ne.symm (hi i hf),by simpa [src,hf] using hs⟩
    refine ⟨S.highOut (F.mate i),?_⟩
    have he := first_projection_imp F S hn h
    have he' : S.lowOut i=i := by simp [Layer.lowOut,Layer.lowLike,hf]
    rwa [he'] at he
  · have he : S.edge i (S.mate i) := ⟨rfl,Ne.symm hf,by simpa [src,hf] using hs⟩
    exact ⟨S.mate i,he.2.1,fun b => S.run_admissible (F.run b) i _ he⟩

omit [Fintype I] in
theorem snk_exists (F S : Layer I) (hn : noRepeat F S) (hi : noIsolated F S) (i : I)
    (hs : snk F S i) : ∃ j,strict F S j i := by
  by_cases hf : S.mate i=i
  · have hl : F.low i=false := by simpa [snk,hf] using hs
    have h : F.edge (F.mate i) i := ⟨F.inv i,hi i hf,by rw [F.opposite i (hi i hf),hl];rfl⟩
    refine ⟨S.lowOut (F.mate i),?_⟩
    have he := first_projection_imp F S hn h
    have he' : S.highOut i=i := by simp [Layer.highOut,Layer.highLike,hf]
    rwa [he'] at he
  · have hl : S.low i=false := by simpa [snk,hf] using hs
    have he : S.edge (S.mate i) i := ⟨S.inv i,hf,by rw [S.opposite i hf,hl];rfl⟩
    exact ⟨S.mate i,he.2.1,fun b => S.run_admissible (F.run b) _ i he⟩

omit [Fintype I] in
theorem src_iff_outgoing (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    (hi : noIsolated F S) (i : I) : src F S i ↔ ∃ j,strict F S i j :=
  ⟨src_exists F S hn hi i,fun ⟨_,h⟩ => (strict_types F S hn ha h).1⟩
omit [Fintype I] in
theorem snk_iff_incoming (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    (hi : noIsolated F S) (i : I) : snk F S i ↔ ∃ j,strict F S j i :=
  ⟨snk_exists F S hn hi i,fun ⟨_,h⟩ => (strict_types F S hn ha h).2⟩

noncomputable def srcSet (F S : Layer I) : Finset I := by
  classical
  exact Finset.univ.filter (src F S)
noncomputable def snkSet (F S : Layer I) : Finset I := by
  classical
  exact Finset.univ.filter (snk F S)

theorem mem_srcSet (F S : Layer I) (i : I) : i∈srcSet F S ↔ src F S i := by
  classical
  simp [srcSet]
theorem mem_snkSet (F S : Layer I) (i : I) : i∈snkSet F S ↔ snk F S i := by
  classical
  simp [snkSet]

theorem low_subset_src (F S : Layer I) : S.pairedLow⊆srcSet F S := by
  intro i hi
  rw [mem_srcSet,src,if_neg ((S.mem_pairedLow i).1 hi).1]
  exact ((S.mem_pairedLow i).1 hi).2

theorem high_subset_snk (F S : Layer I) : S.pairedHigh⊆snkSet F S := by
  intro i hi
  rw [mem_snkSet,snk,if_neg ((S.mem_pairedHigh i).1 hi).1]
  exact ((S.mem_pairedHigh i).1 hi).2

theorem second_card_from_types (F S : Layer I) (hu : uniformEnds F S) :
    S.edgeSet.card = min (srcSet F S).card (snkSet F S).card := by
  have hl := Finset.card_le_card (low_subset_src F S)
  have hh := Finset.card_le_card (high_subset_snk F S)
  rw [←S.edge_card] at hl
  rw [S.high_card,←S.edge_card] at hh
  by_cases h : ∃ i,S.mate i=i ∧ F.low i=true
  · obtain ⟨i,hi,hli⟩ := h
    have hset : snkSet F S=S.pairedHigh := by
      apply Finset.Subset.antisymm _ (high_subset_snk F S)
      intro j hj
      have hs := (mem_snkSet F S j).1 hj
      have hf : S.mate j≠j := by
        intro h
        have hl := hu i j hi h
        simp [snk,h,←hl,hli] at hs
      exact (S.mem_pairedHigh j).2 ⟨hf,by simpa [snk,hf] using hs⟩
    rw [hset,S.high_card,←S.edge_card,min_eq_right]
    exact hl
  · have hset : srcSet F S=S.pairedLow := by
      apply Finset.Subset.antisymm _ (low_subset_src F S)
      intro j hj
      have hs := (mem_srcSet F S j).1 hj
      have hf : S.mate j≠j := by
        intro hf
        exact h ⟨j,hf,by simpa [src,hf] using hs⟩
      exact (S.mem_pairedLow j).2 ⟨hf,by simpa [src,hf] using hs⟩
    rw [hset,←S.edge_card,min_eq_left]
    exact hh

structure Ordinary (F S : Layer I) : Prop where
  noRepeat : noRepeat F S
  noAligned : noAligned F S
  noIsolated : noIsolated F S
  uniformEnds : uniformEnds F S
  maximalFirst : F.free.card≤1

theorem ordinary_type_eq (F S G T : Layer I) (hC : Ordinary F S) (hD : Ordinary G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) :
    (∀ i,src F S i↔src G T i) ∧ (∀ i,snk F S i↔snk G T i) := by
  have hsrc : ∀ i,src G T i→src F S i := by
    intro i hi
    obtain ⟨j,hj⟩ := src_exists G T hD.noRepeat hD.noIsolated i hi
    exact (strict_types F S hC.noRepeat hC.noAligned (hincl i j hj)).1
  have hsnk : ∀ i,snk G T i→snk F S i := by
    intro i hi
    obtain ⟨j,hj⟩ := snk_exists G T hD.noRepeat hD.noIsolated i hi
    exact (strict_types F S hC.noRepeat hC.noAligned (hincl j i hj)).2
  constructor
  · intro i
    refine ⟨?_,hsrc i⟩
    intro hi
    rcases src_or_snk G T i with hs|hs
    · exact hs
    · exact ((src_not_snk F S i).1 hi (hsnk i hs)).elim
  · intro i
    refine ⟨?_,hsnk i⟩
    intro hi
    rcases src_or_snk G T i with hs|hs
    · exact ((src_not_snk F S i).1 (hsrc i hs) hi).elim
    · exact hs

/-- The actual first and second Boolean implication relations are incomparable by
strict inclusion in the ordinary saturated structural case, i.e. after removing
the exceptional components in the paper. -/
theorem ordinary_implication_antichain (F S G T : Layer I) (hC : Ordinary F S) (hD : Ordinary G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j) :
    ∀ i j,strict F S i j↔strict G T i j := by
  have ht := ordinary_type_eq F S G T hC hD hincl
  have hsrc : srcSet F S=srcSet G T := by ext i; rw [mem_srcSet,mem_srcSet,ht.1 i]
  have hsnk : snkSet F S=snkSet G T := by ext i; rw [mem_snkSet,mem_snkSet,ht.2 i]
  have hsecond : S.edgeSet.card=T.edgeSet.card := by
    rw [second_card_from_types F S hC.uniformEnds,hsrc,hsnk,←second_card_from_types G T hD.uniformEnds]
  have hfirst : F.edgeSet.card=G.edgeSet.card := by
    rw [F.maximal_edge_count hC.maximalFirst,G.maximal_edge_count hD.maximalFirst]
  have hcard : (strictSet F S).card=(strictSet G T).card := by
    rw [strictSet_card F S hC.noRepeat hC.noAligned,strictSet_card G T hD.noRepeat hD.noAligned,hfirst,hsecond]
  have hsub : strictSet G T⊆strictSet F S := by
    rintro ⟨i,j⟩ h
    simp only [strictSet,Finset.mem_filter,Finset.mem_univ,true_and] at h ⊢
    exact hincl i j h
  have he := Finset.eq_of_subset_of_card_le hsub (by omega)
  intro i j
  have hh := congrArg (fun s : Finset (I×I) => (i,j)∈s) he.symm
  simpa [strictSet] using Iff.of_eq hh

def outputSet (F S : Layer I) : Set (I→Bool) := Set.range (output F S)

omit [Fintype I] in
theorem output_inclusion_implication (F S G T : Layer I)
    (h : outputSet F S⊆outputSet G T) : ∀ i j,strict G T i j→strict F S i j := by
  intro i j ⟨hne,hh⟩
  refine ⟨hne,?_⟩
  intro b
  have hm : output F S b∈outputSet F S := ⟨b,rfl⟩
  obtain ⟨a,ha⟩ := h hm
  rw [←ha]
  exact hh a

theorem ordinary_output_inclusion_relation_eq (F S G T : Layer I)
    (hC : Ordinary F S) (hD : Ordinary G T) (h : outputSet F S⊆outputSet G T) :
    ∀ i j,implies F S i j ↔ implies G T i j := by
  intro i j
  by_cases hne : i=j
  · subst j; simp [implies]
  · have he := ordinary_implication_antichain F S G T hC hD (output_inclusion_implication F S G T h) i j
    simpa [strict,hne] using he
end Sorting

#print axioms Sorting.src
#print axioms Sorting.snk
#print axioms Sorting.noIsolated
#print axioms Sorting.uniformEnds
#print axioms Sorting.src_or_snk
#print axioms Sorting.src_not_snk
#print axioms Sorting.first_src
#print axioms Sorting.first_snk
#print axioms Sorting.strict_types
#print axioms Sorting.src_exists
#print axioms Sorting.snk_exists
#print axioms Sorting.src_iff_outgoing
#print axioms Sorting.snk_iff_incoming
#print axioms Sorting.srcSet
#print axioms Sorting.snkSet
#print axioms Sorting.mem_srcSet
#print axioms Sorting.mem_snkSet
#print axioms Sorting.low_subset_src
#print axioms Sorting.high_subset_snk
#print axioms Sorting.second_card_from_types
#print axioms Sorting.Ordinary
#print axioms Sorting.ordinary_type_eq
#print axioms Sorting.ordinary_implication_antichain
#print axioms Sorting.outputSet
#print axioms Sorting.output_inclusion_implication
#print axioms Sorting.ordinary_output_inclusion_relation_eq
