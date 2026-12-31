import Sorting.Layers
namespace Sorting
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
variable {I : Type*} [DecidableEq I]
namespace Layer
variable (L : Layer I)
def block (i : I) : Set I := {i,L.mate i}
abbrev lowLike (i : I) : Prop := L.mate i=i ∨ L.low i=true
abbrev highLike (i : I) : Prop := L.mate i=i ∨ L.low i=false

def ones (i : I) (A : Set I) : Prop :=
  if L.lowLike i then A=L.block i else ∃ a∈L.block i,A={a}
def zeros (i : I) (A : Set I) : Prop :=
  if L.highLike i then A=L.block i else ∃ a∈L.block i,A={a}

theorem mem_block (i a : I) : a∈L.block i ↔ a=i ∨ a=L.mate i := by simp [block]

theorem block_mate (i : I) : L.block (L.mate i)=L.block i := by
  ext a
  rw [mem_block,mem_block,L.inv]; exact or_comm

theorem block_same {i j : I} (h : j∈L.block i) : L.block j=L.block i := by
  rcases (L.mem_block i j).1 h with rfl|rfl
  · rfl
  · exact L.block_mate i

theorem block_disjoint {i j : I} (h : j∉L.block i) : Disjoint (L.block i) (L.block j) := by
  apply Set.disjoint_left.mpr
  intro a ha hb
  have he := L.block_same ha
  have he' := L.block_same hb
  apply h
  rw [←he,he']
  exact (L.mem_block j j).2 (Or.inl rfl)

theorem block_full_ones (b : I→Bool) (i : I) :
    (∀ a∈L.block i,b a=true) ↔ b i=true ∧ b (L.mate i)=true := by
  simp only [mem_block,forall_eq_or_imp,forall_eq]

theorem block_full_zeros (b : I→Bool) (i : I) :
    (∀ a∈L.block i,b a=false) ↔ b i=false ∧ b (L.mate i)=false := by
  simp only [mem_block,forall_eq_or_imp,forall_eq]

theorem run_one (b : I→Bool) (i : I) :
    L.run b i=true ↔ ∃ A : Set I,L.ones i A ∧ ∀ a∈A,b a=true := by
  classical
  unfold run ones
  by_cases hf : L.mate i=i
  · simp [hf,lowLike,block_full_ones]
  · by_cases hl : L.low i=true
    · simp [hf,hl,lowLike,block_full_ones]
    · simp [hf,hl,lowLike,mem_block]

theorem run_zero (b : I→Bool) (i : I) :
    L.run b i=false ↔ ∃ A : Set I,L.zeros i A ∧ ∀ a∈A,b a=false := by
  classical
  unfold run zeros
  by_cases hf : L.mate i=i
  · simp [hf,highLike,block_full_zeros]
  · by_cases hl : L.low i=false
    · simp [hf,hl,highLike,block_full_zeros]
    · simp [hf,hl,highLike,mem_block]; cases b i <;> simp

theorem ones_subset {i : I} {A : Set I} (h : L.ones i A) : A⊆L.block i := by
  unfold ones at h
  split at h
  · rw [h]
  · obtain ⟨a,ha,rfl⟩ := h
    simpa using ha

theorem zeros_subset {i : I} {A : Set I} (h : L.zeros i A) : A⊆L.block i := by
  unfold zeros at h
  split at h
  · rw [h]
  · obtain ⟨a,ha,rfl⟩ := h
    simpa using ha
end Layer

theorem implication_forcing (F S : Layer I) (i j : I) :
    implies F S i j ↔
    ∀ A B : Set I,S.ones i A→S.zeros j B→
      ¬Disjoint A B ∨ ∃ a∈A, ∃ b∈B,F.edge a b := by
  classical
  rw [implication_intermediate]
  constructor
  · intro h A B ha hb
    by_contra! hn
    have he := (F.forced_compatibility A B).2 ⟨hn.1,hn.2⟩
    obtain ⟨b,hb',hA,hB⟩ := he
    have h1 := (S.run_one b i).2 ⟨A,ha,hA⟩
    have h0 := (S.run_zero b j).2 ⟨B,hb,hB⟩
    have hh := h b hb'
    rw [h1,h0] at hh
    exact (by decide : ¬ (true≤false)) hh
  · intro h b hb
    by_contra! hn
    have h1 : S.run b i=true := by cases hi : S.run b i <;> cases hj : S.run b j <;> simp_all <;> exact (by decide : ¬(true < false)) hn
    have h0 : S.run b j=false := by cases hi : S.run b i <;> cases hj : S.run b j <;> simp_all
    obtain ⟨A,ha,hA⟩ := (S.run_one b i).1 h1
    obtain ⟨B,hb',hB⟩ := (S.run_zero b j).1 h0
    have hh := (F.forced_compatibility A B).1 ⟨b,hb,hA,hB⟩
    rcases h A B ha hb' with hd|⟨a,ha,c,hc,he⟩
    · exact hd hh.1
    · exact hh.2 a ha c hc he

theorem disjoint_block_implication (F S : Layer I) (i j : I) (h : j∉S.block i) :
    implies F S i j ↔
    ∀ A B : Set I,S.ones i A→S.zeros j B→∃ a∈A, ∃ b∈B,F.edge a b := by
  rw [implication_forcing]
  constructor
  · intro hi A B ha hb
    have hd := (S.block_disjoint h).mono (S.ones_subset ha) (S.zeros_subset hb)
    exact (hi A B ha hb).resolve_left (not_not_intro hd)
  · intro hi A B ha hb
    exact Or.inr (hi A B ha hb)

theorem distinct_low_high (F S : Layer I) (i j : I) (hd : j∉S.block i)
    (hi : S.lowLike i) (hj : S.highLike j) :
    implies F S i j ↔ ∃ a∈S.block i,∃ b∈S.block j,F.edge a b := by
  classical
  rw [disjoint_block_implication F S i j hd]
  simp [Layer.ones,Layer.zeros,hi,hj]

theorem distinct_low_low (F S : Layer I) (i j : I) (hd : j∉S.block i)
    (hi : S.lowLike i) (hj : ¬ S.highLike j) :
    implies F S i j ↔ ∀ b∈S.block j,∃ a∈S.block i,F.edge a b := by
  classical
  rw [disjoint_block_implication F S i j hd]
  simp [Layer.ones,Layer.zeros,hi,hj]
  aesop

theorem distinct_high_high (F S : Layer I) (i j : I) (hd : j∉S.block i)
    (hi : ¬S.lowLike i) (hj : S.highLike j) :
    implies F S i j ↔ ∀ a∈S.block i,∃ b∈S.block j,F.edge a b := by
  classical
  rw [disjoint_block_implication F S i j hd]
  simp [Layer.ones,Layer.zeros,hi,hj]
  aesop

theorem distinct_high_low (F S : Layer I) (i j : I) (hd : j∉S.block i)
    (hi : ¬S.lowLike i) (hj : ¬S.highLike j) :
    ¬implies F S i j := by
  classical
  rw [disjoint_block_implication F S i j hd]
  simp [Layer.ones,Layer.zeros,hi,hj]
  refine ⟨i,(S.mem_block i i).2 (Or.inl rfl),?_⟩
  by_cases h : F.edge i j
  · refine ⟨S.mate j,(S.mem_block j _).2 (Or.inr rfl),?_⟩
    intro h'
    exact hj (Or.inl (F.edge_out_unique h h').symm)
  · exact ⟨j,(S.mem_block j j).2 (Or.inl rfl),h⟩
end Sorting

#print axioms Sorting.Layer.block
#print axioms Sorting.Layer.lowLike
#print axioms Sorting.Layer.highLike
#print axioms Sorting.Layer.ones
#print axioms Sorting.Layer.zeros
#print axioms Sorting.Layer.mem_block
#print axioms Sorting.Layer.block_mate
#print axioms Sorting.Layer.block_same
#print axioms Sorting.Layer.block_disjoint
#print axioms Sorting.Layer.block_full_ones
#print axioms Sorting.Layer.block_full_zeros
#print axioms Sorting.Layer.run_one
#print axioms Sorting.Layer.run_zero
#print axioms Sorting.Layer.ones_subset
#print axioms Sorting.Layer.zeros_subset
#print axioms Sorting.implication_forcing
#print axioms Sorting.disjoint_block_implication
#print axioms Sorting.distinct_low_high
#print axioms Sorting.distinct_low_low
#print axioms Sorting.distinct_high_high
#print axioms Sorting.distinct_high_low
