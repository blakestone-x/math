import Sorting.FixedMatching
namespace Sorting
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [DecidableEq I]

def touches (i : I) (p : I×I) : Prop := p.1=i∨p.2=i
noncomputable def inc (A : Finset (I×I)) (i : I) : Finset (I×I) := by
  classical
  exact A.filter (touches i)
noncomputable def deg (F S : Layer I) (i : I) : ℕ := (inc (strictSet F S) i).card

omit [Fintype I] [DecidableEq I] in
theorem mem_inc (A : Finset (I×I)) (i : I) (p : I×I) : p∈inc A i ↔ p∈A∧touches i p := by
  classical
  simp [inc]
theorem inc_union (A B : Finset (I×I)) (i : I) :
    inc (A∪B) i=inc A i∪inc B i := by
  ext p; simp only [mem_inc,Finset.mem_union];tauto

theorem inc_disjoint (A B : Finset (I×I)) (i : I) (hd : Disjoint A B) : Disjoint (inc A i) (inc B i) := by
  apply Finset.disjoint_left.mpr
  intro x ha hb
  exact Finset.disjoint_left.mp hd ((mem_inc A i x).1 ha).1 ((mem_inc B i x).1 hb).1

theorem deg_split (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S) (i : I) :
    deg F S i=(inc S.edgeSet i).card+(inc (projectedSet F S) i).card := by
  unfold deg
  rw [strictSet_eq_union F S hn ha,inc_union,Finset.card_union_of_disjoint (inc_disjoint _ _ _ (projected_disjoint F S hn))]

theorem edge_inc_free (L : Layer I) (i : I) (h : L.mate i=i) : inc L.edgeSet i=∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro p hp
  obtain ⟨he,ht⟩ := (mem_inc L.edgeSet i p).1 hp
  have he' := (L.mem_edgeSet _ _).1 (show (p.1,p.2)∈L.edgeSet from he)
  rcases ht with ht|ht
  · have hm := he'.1
    rw [ht,h] at hm
    exact he'.2.1 (ht.trans hm)
  · have hm := L.edge_mate _ _ he'
    rw [ht,h] at hm
    exact he'.2.1 (hm.symm.trans ht.symm)

theorem edge_inc_paired (L : Layer I) (i : I) (h : L.mate i≠i) : inc L.edgeSet i={L.edgeAt i} := by
  ext p
  rw [mem_inc,Finset.mem_singleton]
  constructor
  · rintro ⟨he,ht⟩
    have he' := (L.mem_edgeSet p.1 p.2).1 (show (p.1,p.2)∈L.edgeSet from he)
    rcases ht with ht|ht
    · have hh : p.2=L.mate i := by rw [←ht,he'.1]
      have hl : L.low i=true := ht ▸ he'.2.2
      apply Prod.ext
      · simpa [Layer.edgeAt,hl] using ht
      · simpa [Layer.edgeAt,hl] using hh
    · have hh : p.1=L.mate i := by rw [←ht,L.edge_mate _ _ he']
      have hl : L.low i=false := ht ▸ L.edge_high _ _ he'
      apply Prod.ext
      · simpa [Layer.edgeAt,hl] using hh
      · simpa [Layer.edgeAt,hl] using ht
  · rintro rfl
    exact ⟨(L.mem_edgeSet _ _).2 (L.edgeAt_edge i h),L.edgeAt_incident i⟩

def inBlock (S : Layer I) (i : I) (p : I×I) : Prop := p.1∈S.block i∨p.2∈S.block i

noncomputable def blockEdges (F S : Layer I) (i : I) : Finset (I×I) := by
  classical
  exact F.edgeSet.filter (inBlock S i)

noncomputable def blockPair (S : Layer I) (i : I) : Finset I := {i,S.mate i}

omit [Fintype I] in
theorem mem_blockPair (S : Layer I) (i a : I) : a∈blockPair S i ↔ a∈S.block i := by
  simp [blockPair,Layer.mem_block]

theorem blockEdges_count (F S : Layer I) (i : I) :
    (blockEdges F S i).card≤(blockPair S i).card := by
  classical
  let f : I×I→I := fun p => if p.1∈S.block i then p.1 else p.2
  have hinj : Set.InjOn f (↑(blockEdges F S i):Set (I×I)) := by
    intro p hp q hq he
    have hp' : F.edge p.1 p.2 := (F.mem_edgeSet _ _).1 (Finset.mem_filter.mp hp).1
    have hq' : F.edge q.1 q.2 := (F.mem_edgeSet _ _).1 (Finset.mem_filter.mp hq).1
    have hpa := F.edge_high _ _ hp'
    have hqa := F.edge_high _ _ hq'
    unfold f at he
    split at he <;> split at he
    · exact Prod.ext he (F.edge_out_unique hp' (he.symm ▸ hq'))
    · exact ((by decide : (true:Bool)≠false) (hp'.2.2.symm.trans (he ▸ hqa))).elim
    · exact ((by decide : (true:Bool)≠false) (hq'.2.2.symm.trans (he ▸ hpa))).elim
    · exact Prod.ext (F.edge_in_unique hp' (he.symm ▸ hq')) he
  have hsub : (blockEdges F S i).image f⊆blockPair S i := by
    intro x hx
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hx
    have hh := (Finset.mem_filter.mp hp).2
    rw [mem_blockPair]
    unfold f
    split
    · assumption
    · rename_i h;exact hh.resolve_left h
  have h := Finset.card_le_card hsub
  rwa [Finset.card_image_of_injOn hinj] at h

theorem projected_inc_subset (F S : Layer I) (i : I) :
    inc (projectedSet F S) i⊆(blockEdges F S i).image (projected S) := by
  classical
  intro p hp
  obtain ⟨h,ht⟩ := (mem_inc _ i p).1 hp
  obtain ⟨q,hq,rfl⟩ := Finset.mem_image.mp h
  refine Finset.mem_image.mpr ⟨q,Finset.mem_filter.mpr ⟨hq,?_⟩,rfl⟩
  rcases ht with h|h
  · have h' := S.block_same (S.lowOut_mem q.1)
    change S.lowOut q.1=i at h
    rw [h] at h'
    exact Or.inl (by rw [h'];exact (S.mem_block _ _).2 (Or.inl rfl))
  · have h' := S.block_same (S.highOut_mem q.2)
    change S.highOut q.2=i at h
    rw [h] at h'
    exact Or.inr (by rw [h'];exact (S.mem_block _ _).2 (Or.inl rfl))

theorem projected_inc_card (F S : Layer I) (i : I) :
    (inc (projectedSet F S) i).card≤(blockPair S i).card := by
  exact (Finset.card_le_card (projected_inc_subset F S i)).trans
    (Finset.card_image_le.trans (blockEdges_count F S i))

theorem unmatched_degree_le_one (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    (i : I) (hi : S.mate i=i) : deg F S i≤1 := by
  rw [deg_split F S hn ha,edge_inc_free S i hi,Finset.card_empty,zero_add]
  have h := projected_inc_card F S i
  simpa [blockPair,hi] using h

theorem degree_le_three (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S) (i : I) :
    deg F S i≤3 := by
  by_cases hi : S.mate i=i
  · exact (unmatched_degree_le_one F S hn ha i hi).trans (by decide)
  · rw [deg_split F S hn ha,edge_inc_paired S i hi,Finset.card_singleton]
    have hh := projected_inc_card F S i
    have hc : (blockPair S i).card=2 := by
      unfold blockPair
      rw [Finset.card_insert_of_notMem (by simpa using Ne.symm hi),Finset.card_singleton]
    omega

theorem projected_inc_disjoint_mate (F S : Layer I) (hn : noRepeat F S) (i : I) (hi : S.mate i≠i) :
    Disjoint (inc (projectedSet F S) i) (inc (projectedSet F S) (S.mate i)) := by
  apply Finset.disjoint_left.mpr
  intro p hp hq
  obtain ⟨he,ht⟩ := (mem_inc _ _ _).1 hp
  have ht' := ((mem_inc _ _ _).1 hq).2
  obtain ⟨r,hr,heq⟩ := Finset.mem_image.mp he
  have hd := first_projection_distinct F S hn ((F.mem_edgeSet _ _).1 (show (r.1,r.2)∈F.edgeSet from hr))
  have hd' : p.2∉S.block p.1 := by
    have he₁ : S.lowOut r.1=p.1 := congrArg Prod.fst heq
    have he₂ : S.highOut r.2=p.2 := congrArg Prod.snd heq
    rw [he₁,he₂] at hd
    exact hd
  rcases ht with h|h <;> rcases ht' with h'|h'
  · exact hi (h'.symm.trans h)
  · exact hd' (by rw [h,h']; exact (S.mem_block _ _).2 (Or.inr rfl))
  · exact hd' (by rw [h,h']; exact (S.mem_block _ _).2 (Or.inr (S.inv i).symm))
  · exact hi (h'.symm.trans h)

theorem block_degree_sum_le_four (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    (i : I) (hi : S.mate i≠i) : deg F S i+deg F S (S.mate i)≤4 := by
  have hi' : S.mate (S.mate i)≠S.mate i := by rw [S.inv];exact Ne.symm hi
  rw [deg_split F S hn ha i,deg_split F S hn ha (S.mate i),edge_inc_paired S i hi,
    edge_inc_paired S (S.mate i) hi',Finset.card_singleton,Finset.card_singleton]
  have he : blockEdges F S (S.mate i)=blockEdges F S i := by
    classical
    ext p
    simp only [blockEdges,Finset.mem_filter,inBlock]
    rw [S.block_mate i]
  have hsub : inc (projectedSet F S) i∪inc (projectedSet F S) (S.mate i)⊆(blockEdges F S i).image (projected S) := by
    intro p hp
    rcases Finset.mem_union.mp hp with h|h
    · exact projected_inc_subset F S i h
    · have hh := projected_inc_subset F S (S.mate i) h
      rw [he] at hh
      exact hh
  have h := (Finset.card_le_card hsub).trans (Finset.card_image_le.trans (blockEdges_count F S i))
  rw [Finset.card_union_of_disjoint (projected_inc_disjoint_mate F S hn i hi)] at h
  have hc : (blockPair S i).card=2 := by
    unfold blockPair
    rw [Finset.card_insert_of_notMem (by simpa using Ne.symm hi),Finset.card_singleton]
  omega
end Sorting

#print axioms Sorting.touches
#print axioms Sorting.inc
#print axioms Sorting.deg
#print axioms Sorting.mem_inc
#print axioms Sorting.inc_union
#print axioms Sorting.inc_disjoint
#print axioms Sorting.deg_split
#print axioms Sorting.edge_inc_free
#print axioms Sorting.edge_inc_paired
#print axioms Sorting.inBlock
#print axioms Sorting.blockEdges
#print axioms Sorting.blockPair
#print axioms Sorting.mem_blockPair
#print axioms Sorting.blockEdges_count
#print axioms Sorting.projected_inc_subset
#print axioms Sorting.projected_inc_card
#print axioms Sorting.unmatched_degree_le_one
#print axioms Sorting.degree_le_three
#print axioms Sorting.projected_inc_disjoint_mate
#print axioms Sorting.block_degree_sum_le_four
