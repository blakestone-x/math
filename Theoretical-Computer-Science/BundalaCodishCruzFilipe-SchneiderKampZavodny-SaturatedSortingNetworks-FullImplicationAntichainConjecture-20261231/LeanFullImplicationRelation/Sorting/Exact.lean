import Sorting.Local
namespace Sorting
variable {I : Type*} [DecidableEq I]

def noRepeat (F S : Layer I) : Prop :=
  ∀ i,F.mate i≠i → S.mate i≠F.mate i

theorem same_block (F S : Layer I) (hn : noRepeat F S) (i j : I)
    (hij : i≠j) (hb : j∈S.block i) :
    implies F S i j ↔ S.edge i j := by
  classical
  have hm : S.mate i=j := by
    rcases (S.mem_block i j).1 hb with h|h
    · exact (hij h.symm).elim
    · exact h.symm
  have hmf : S.mate j=i := by rw [←hm,S.inv]
  have hi : S.mate i≠i := by rw [hm]; exact hij.symm
  have hj : S.mate j≠j := by rw [hmf]; exact hij
  by_cases hl : S.low i=true
  · have he : S.edge i j := ⟨hm,hij,hl⟩
    constructor
    · intro _; exact he
    · intro _ b
      exact S.run_admissible (F.run b) i j he
  · have hli : S.low i=false := Bool.eq_false_of_not_eq_true hl
    have hlj : S.low j=true := by rw [←hm,S.opposite i hi,hli];rfl
    have he : ¬F.edge i j := by
      intro he
      exact hn i (by rw [he.1]; exact hij.symm) (hm.trans he.1.symm)
    have hcompat : ∃ b : I→Bool,F.admissible b ∧ (∀ a∈({i}:Set I),b a=true) ∧
      ∀ a∈({j}:Set I),b a=false := by
      apply (F.forced_compatibility _ _).2
      simp [hij,he]
    obtain ⟨b,hb',h1,h0⟩ := hcompat
    have hbi := h1 i (by simp)
    have hbj := h0 j (by simp)
    have hrun1 : S.run b i=true := by simp [Layer.run,hm,hli,hbi,hbj]
    have hrun0 : S.run b j=false := by simp [Layer.run,hmf,hlj,hbi,hbj,hij]
    constructor
    · intro h
      have hh := (implication_intermediate F S i j).1 h b hb'
      rw [hrun1,hrun0] at hh
      exact ((by decide : ¬(true≤false)) hh).elim
    · intro h
      exact (hl h.2.2).elim

def arrow (F S : Layer I) (i j : I) : Prop :=
  ∃ a∈S.block i,∃ b∈S.block j,F.edge a b

def aligned (F S : Layer I) (i j : I) : Prop :=
  S.mate i≠i ∧ S.mate j≠j ∧
    (∀ a∈S.block i,∃ b∈S.block j,F.edge a b)

theorem aligned_dest (F S : Layer I) (i j : I) (ha : aligned F S i j) :
    ∀ b∈S.block j,∃ a∈S.block i,F.edge a b := by
  obtain ⟨p,hp,hep⟩ := ha.2.2 i ((S.mem_block i i).2 (Or.inl rfl))
  obtain ⟨q,hq,heq⟩ := ha.2.2 (S.mate i) ((S.mem_block i _).2 (Or.inr rfl))
  have hpq : p≠q := by
    intro h; subst q
    exact ha.1 (F.edge_in_unique heq hep)
  intro b hb
  have h : b=p ∨ b=q := by
    rw [S.mem_block] at hp hq hb
    rcases hp with rfl|rfl <;> rcases hq with hq|hq <;> rcases hb with hb|hb <;> aesop
  rcases h with rfl|rfl
  · exact ⟨i,(S.mem_block i i).2 (Or.inl rfl),hep⟩
  · exact ⟨S.mate i,(S.mem_block i _).2 (Or.inr rfl),heq⟩

theorem dest_aligned (F S : Layer I) (i j : I) (hj : S.mate j≠j)
    (ha : ∀ b∈S.block j,∃ a∈S.block i,F.edge a b) : aligned F S i j := by
  obtain ⟨p,hp,hep⟩ := ha j ((S.mem_block j j).2 (Or.inl rfl))
  obtain ⟨q,hq,heq⟩ := ha (S.mate j) ((S.mem_block j _).2 (Or.inr rfl))
  have hpq : p≠q := by
    intro h; subst q
    exact hj (F.edge_out_unique heq hep)
  have hi : S.mate i≠i := by
    intro h
    rw [S.mem_block] at hp hq
    simp [h] at hp hq
    exact hpq (hp.trans hq.symm)
  refine ⟨hi,hj,?_⟩
  intro a ha
  have h : a=p ∨ a=q := by
    rw [S.mem_block] at hp hq ha
    rcases hp with rfl|rfl <;> rcases hq with hq|hq <;> rcases ha with ha|ha <;> aesop
  rcases h with rfl|rfl
  · exact ⟨j,(S.mem_block j j).2 (Or.inl rfl),hep⟩
  · exact ⟨S.mate j,(S.mem_block j _).2 (Or.inr rfl),heq⟩

theorem source_aligned (F S : Layer I) (i j : I) (hi : S.mate i≠i)
    (ha : ∀ a∈S.block i,∃ b∈S.block j,F.edge a b) : aligned F S i j := by
  obtain ⟨p,hp,hep⟩ := ha i ((S.mem_block i i).2 (Or.inl rfl))
  obtain ⟨q,hq,heq⟩ := ha (S.mate i) ((S.mem_block i _).2 (Or.inr rfl))
  have hpq : p≠q := by
    intro h; subst q
    exact hi (F.edge_in_unique heq hep)
  have hj : S.mate j≠j := by
    intro h
    rw [S.mem_block] at hp hq
    simp [h] at hp hq
    exact hpq (hp.trans hq.symm)
  exact ⟨hi,hj,ha⟩

/-- Complete local implication rule for any two matchings with no repeated comparator.
This includes singleton blocks and aligned four-channel diamonds. -/
theorem complete_local_rule (F S : Layer I) (hn : noRepeat F S) (i j : I) (hij : i≠j) :
    implies F S i j ↔
      S.edge i j ∨
      (j∉S.block i ∧
        ((S.lowLike i ∧ S.highLike j ∧ arrow F S i j) ∨
          (aligned F S i j ∧ ((S.lowLike i ∧ ¬S.highLike j) ∨ (¬S.lowLike i ∧ S.highLike j))))) := by
  classical
  by_cases hb : j∈S.block i
  · rw [same_block F S hn i j hij hb]
    simp [hb]
  have hne : ¬S.edge i j := fun h => hb ((S.mem_block i j).2 (Or.inr h.1.symm))
  simp only [hne,false_or,hb,true_and,not_false_eq_true]
  by_cases hi : S.lowLike i <;> by_cases hj : S.highLike j
  · rw [distinct_low_high F S i j hb hi hj]
    simp [hi,hj,arrow]
  · rw [distinct_low_low F S i j hb hi hj]
    simp [hi,hj]
    exact ⟨dest_aligned F S i j (fun h => hj (Or.inl h)),aligned_dest F S i j⟩
  · rw [distinct_high_high F S i j hb hi hj]
    simp [hi,hj]
    exact ⟨source_aligned F S i j (fun h => hi (Or.inl h)),fun h => h.2.2⟩
  · have h := distinct_high_low F S i j hb hi hj
    simp [hi,hj,h]
end Sorting

#print axioms Sorting.noRepeat
#print axioms Sorting.same_block
#print axioms Sorting.arrow
#print axioms Sorting.aligned
#print axioms Sorting.aligned_dest
#print axioms Sorting.dest_aligned
#print axioms Sorting.source_aligned
#print axioms Sorting.complete_local_rule
