import TripleUnion
import Mathlib.Order.Preorder.Finite

noncomputable section

namespace ConnectedTriple
open SimpleGraph
variable {V : Type*} (G H : SimpleGraph V)

def MaximalBlock (A : Set V) : Prop :=
  Admissible G A ∧ ∀ B, Admissible G B → A⊆B → B⊆A

theorem exists_maximal_block [Finite V] {A : Set V} (ha : Admissible G A) :
    ∃ B, MaximalBlock G B ∧ A⊆B := by
  classical
  let ss : Set (Set V) := {B | A⊆B ∧ Admissible G B}
  obtain ⟨B,hB⟩ := (Set.toFinite ss).exists_maximal ⟨A,Set.Subset.rfl,ha⟩
  have hh : A⊆B ∧ Admissible G B := hB.prop
  exact ⟨B,⟨hh.2,fun C hc hbc=>hB.le_of_ge ⟨hh.1.trans hbc,hc⟩ hbc⟩,hh.1⟩

theorem maximal_blocks_eq_of_inter {A B : Set V} (ha : MaximalBlock G A)
    (hb : MaximalBlock G B) (hi : (A∩B).Nonempty) : A=B := by
  classical
  by_cases hab : A⊆B
  · exact Set.Subset.antisymm hab (ha.2 B hb.1 hab)
  by_cases hba : B⊆A
  · exact Set.Subset.antisymm (hb.2 A ha.1 hba) hba
  obtain ⟨u,hu,hu'⟩ := Set.not_subset.mp hab
  obtain ⟨w,hw,hw'⟩ := Set.not_subset.mp hba
  have hc := overlapping_admissible_union G A B ha.1 hb.1 hi ⟨u,hu,hu'⟩ ⟨w,hw,hw'⟩
  exact (hw' (ha.2 (A∪B) hc Set.subset_union_left (Or.inr hw))).elim

def Shared (a b : V) : Prop :=
  ∃ S, MaximalBlock G S ∧ a∈S ∧ b∈S

theorem shared_symm {a b : V} (hh : Shared G a b) : Shared G b a := by
  obtain ⟨S,hs,ha,hb⟩ := hh
  exact ⟨S,hs,hb,ha⟩

theorem outside_not_shared {a c : V} {S : Set V}
    (hs : MaximalBlock G S) (ha : a∈S) (hc : c∉S) : ¬Shared G a c := by
  rintro ⟨T,ht,ha',hc'⟩
  have he := maximal_blocks_eq_of_inter G hs ht ⟨a,ha,ha'⟩
  exact hc (he ▸ hc')

def FixedOutside : Prop :=
  ∀ a b, ¬Shared G a b → (G.Adj a b ↔ H.Adj a b)

def LocalSame : Prop :=
  ∀ S, MaximalBlock G S → ∀ a∈S,∀ b∈S,∀ c∈S,
    a≠b → a≠c → b≠c → (Triple G a b c ↔ Triple H a b c)

theorem triple_swap (a b c : V) : Triple G a b c ↔ Triple G b a c := by
  unfold Triple
  rw [G.adj_comm b a]
  tauto

theorem triple_cycle (a b c : V) : Triple G a b c ↔ Triple G b c a := by
  unfold Triple
  rw [G.adj_comm b a,G.adj_comm c a]
  tauto

theorem block_pair_preserves (hf : FixedOutside G H) (hl : LocalSame G H)
    {a b c : V} (hab : a≠b) (hac : a≠c) (hbc : b≠c)
    (hsh : Shared G a b) : Triple G a b c ↔ Triple H a b c := by
  classical
  obtain ⟨S,hs,ha,hb⟩ := hsh
  by_cases hc : c∈S
  · exact hl S hs a ha b hb c hc hab hac hbc
  · have hca := hf a c (outside_not_shared G hs ha hc)
    have hcb := hf b c (outside_not_shared G hs hb hc)
    have hG := hs.1.1 c hc a ha b hb
    rw [G.adj_comm c a,G.adj_comm c b] at hG
    unfold Triple
    tauto

theorem sameTriple_iff_blocks [Finite V] :
    SameTriple G H ↔ FixedOutside G H ∧ LocalSame G H := by
  classical
  constructor
  · intro h
    refine ⟨?_,fun S _ a _ b _ c _=>h a b c⟩
    intro a b hn
    apply unchanged G H
    intro hd
    obtain ⟨A,hA,ha,hb⟩ := changed_in_admissible G H h hd
    obtain ⟨B,hB,hab⟩ := exists_maximal_block G hA
    exact hn ⟨B,hB,hab ha,hab hb⟩
  · rintro ⟨hf,hl⟩ a b c hab hac hbc
    by_cases h1 : Shared G a b
    · exact block_pair_preserves G H hf hl hab hac hbc h1
    by_cases h2 : Shared G a c
    · exact (triple_swap G a b c).trans ((triple_cycle G b a c).trans
        ((block_pair_preserves G H hf hl hac hab hbc.symm h2).trans
        ((triple_cycle H b a c).symm.trans (triple_swap H a b c).symm)))
    by_cases h3 : Shared G b c
    · exact (triple_cycle G a b c).trans ((block_pair_preserves G H hf hl hbc hab.symm hac.symm h3).trans (triple_cycle H a b c).symm)
    have hG1 := hf a b h1
    have hG2 := hf a c h2
    have hG3 := hf b c h3
    unfold Triple
    tauto

end ConnectedTriple

#print axioms ConnectedTriple.MaximalBlock
#print axioms ConnectedTriple.exists_maximal_block
#print axioms ConnectedTriple.maximal_blocks_eq_of_inter
#print axioms ConnectedTriple.Shared
#print axioms ConnectedTriple.shared_symm
#print axioms ConnectedTriple.outside_not_shared
#print axioms ConnectedTriple.FixedOutside
#print axioms ConnectedTriple.LocalSame
#print axioms ConnectedTriple.triple_swap
#print axioms ConnectedTriple.triple_cycle
#print axioms ConnectedTriple.block_pair_preserves
#print axioms ConnectedTriple.sameTriple_iff_blocks
