import Mathlib.Tactic
namespace Sorting
set_option linter.unnecessarySeqFocus false
variable {I : Type*}
structure Layer (I : Type*) where
  mate : I→I
  inv : Function.Involutive mate
  low : I→Bool
  opposite : ∀ i, mate i≠i → low (mate i)= !low i
namespace Layer
variable (L : Layer I)
def edge (a b : I) : Prop := L.mate a=b ∧ a≠b ∧ L.low a=true

theorem edge_mate (a b : I) (h : L.edge a b) : L.mate b=a := by
  rw [← h.1,L.inv]
theorem edge_high (a b : I) (h : L.edge a b) : L.low b=false := by
  rw [← h.1,L.opposite a (by rw [h.1]; exact h.2.1.symm),h.2.2]
  rfl
theorem edge_out_unique {a b c : I} (h : L.edge a b) (h' : L.edge a c) : b=c :=
  h.1.symm.trans h'.1
theorem edge_in_unique {a b c : I} (h : L.edge a c) (h' : L.edge b c) : a=b :=
  L.inv.injective (h.1.trans h'.1.symm)
theorem edge_no_chain {a b c : I} (h : L.edge a b) (h' : L.edge b c) : False := by
  have hh := h'.2.2
  rw [L.edge_high a b h] at hh
  contradiction

def run [DecidableEq I] (b : I→Bool) (i : I) : Bool :=
  if L.mate i=i then b i else if L.low i then b i && b (L.mate i) else b i || b (L.mate i)

def admissible (b : I→Bool) : Prop := ∀ a c, L.edge a c → b a ≤ b c

theorem run_admissible [DecidableEq I] (b : I→Bool) : L.admissible (L.run b) := by
  intro a c h
  have hm := L.edge_mate a c h
  have hl := L.edge_high a c h
  unfold run
  rw [h.1,hm,if_neg h.2.1.symm,if_neg h.2.1,h.2.2,hl]
  simp
  cases b a <;> cases b c <;> decide

theorem run_fixed [DecidableEq I] (b : I→Bool) (h : L.admissible b) : L.run b=b := by
  funext i
  unfold run
  by_cases hf : L.mate i=i
  · simp [hf]
  · rw [if_neg hf]
    cases hl : L.low i
    · have he : L.edge (L.mate i) i :=
        ⟨L.inv i,hf,by rw [L.opposite i hf,hl];rfl⟩
      have hh := h _ _ he
      cases hb : b i <;> cases hc : b (L.mate i) <;> simp_all <;> exact (by decide : ¬ (true≤false)) hh
    · have he : L.edge i (L.mate i) := ⟨rfl,Ne.symm hf,hl⟩
      have hh := h _ _ he
      cases hb : b i <;> cases hc : b (L.mate i) <;> simp_all <;> exact (by decide : ¬ (true≤false)) hh

theorem admissible_extension (S T : Set I)
    (hd : Disjoint S T) (hF : ∀ a∈S, ∀ b∈T, ¬L.edge a b) :
    ∃ b : I→Bool, L.admissible b ∧ (∀ i∈S,b i=true) ∧ (∀ i∈T,b i=false) := by
  classical
  let b : I→Bool := fun i => decide (i∈S ∨ ∃ a∈S,L.edge a i)
  refine ⟨b,?_,?_,?_⟩
  · intro a c he
    by_cases h : b a=true
    · have hh : a∈S ∨ ∃ k∈S,L.edge k a := by simpa [b] using h
      have hc : b c=true := by
        rcases hh with ha|⟨k,_,hk⟩
        · simp [b,show ∃ k∈S,L.edge k c from ⟨a,ha,he⟩]
        · exact (L.edge_no_chain hk he).elim
      simp [h,hc]
    · have hh : b a=false := Bool.eq_false_of_not_eq_true h
      simp [hh]
  · intro i hi; simp [b,hi]
  · intro i hi
    have hn : i∉S := fun hs => Set.disjoint_left.mp hd hs hi
    have he : ¬∃ a∈S,L.edge a i := by rintro ⟨a,ha,he⟩; exact hF a ha i hi he
    simp [b,hn,he]

theorem forced_compatibility (S T : Set I) :
    (∃ b : I→Bool, L.admissible b ∧ (∀ i∈S,b i=true) ∧ (∀ i∈T,b i=false)) ↔
    Disjoint S T ∧ ∀ a∈S, ∀ b∈T, ¬L.edge a b := by
  constructor
  · rintro ⟨b,hb,hS,hT⟩
    constructor
    · apply Set.disjoint_left.mpr
      intro i hi hj
      have hh := hT i hj
      rw [hS i hi] at hh
      contradiction
    · intro a ha c hc he
      have hh := hb a c he
      rw [hS a ha,hT c hc] at hh
      contradiction
  · rintro ⟨hd,hF⟩
    exact L.admissible_extension S T hd hF
end Layer

def output [DecidableEq I] (F S : Layer I) (b : I→Bool) : I→Bool :=
  S.run (F.run b)

def implies [DecidableEq I] (F S : Layer I) (i j : I) : Prop :=
  ∀ b : I→Bool, output F S b i ≤ output F S b j

theorem implication_intermediate [DecidableEq I] (F S : Layer I) (i j : I) :
    implies F S i j ↔ ∀ b : I→Bool,F.admissible b→ S.run b i ≤ S.run b j := by
  constructor
  · intro h b hb
    have hh := h b
    simpa [output,F.run_fixed b hb] using hh
  · intro h b
    exact h (F.run b) (F.run_admissible b)
end Sorting

#print axioms Sorting.Layer
#print axioms Sorting.Layer.edge
#print axioms Sorting.Layer.edge_mate
#print axioms Sorting.Layer.edge_high
#print axioms Sorting.Layer.edge_out_unique
#print axioms Sorting.Layer.edge_in_unique
#print axioms Sorting.Layer.edge_no_chain
#print axioms Sorting.Layer.run
#print axioms Sorting.Layer.admissible
#print axioms Sorting.Layer.run_admissible
#print axioms Sorting.Layer.run_fixed
#print axioms Sorting.Layer.admissible_extension
#print axioms Sorting.Layer.forced_compatibility
#print axioms Sorting.output
#print axioms Sorting.implies
#print axioms Sorting.implication_intermediate
