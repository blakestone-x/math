import Perfectness

namespace BergeWing
def next {n : Nat} (i : Fin n) : Fin n := ⟨if i.val+1<n then i.val+1 else 0, by split <;> omega⟩
def prev {n : Nat} (i : Fin n) : Fin n := ⟨if i.val=0 then n-1 else i.val-1, by split <;> omega⟩
theorem next_prev {n : Nat} (i : Fin n) : next (prev i) = i := by
  apply Fin.ext
  simp only [next,prev]
  split <;> split <;> omega
theorem prev_ne_next {n : Nat} (hn : 3 ≤ n) (i : Fin n) : prev i ≠ next i := by
  intro he
  have h := congrArg Fin.val he
  simp only [prev,next] at h
  split at h <;> split at h <;> omega
def cycle {n : Nat} (f : Fin n → V) : Prop := Function.Injective f ∧ ∀ i, adj (f i) (f (next i))
def fullyWinged {n : Nat} (f : Fin n → V) : Prop :=
  ∀ i, ∃ w : V, (∀ j, w ≠ f j) ∧ adj (f i) w ∧ adj (f (next i)) w
def crossing {n : Nat} (f : Fin n → V) : Prop :=
  ∃ i j k l : Fin n, i < j ∧ j < k ∧ k < l ∧ adj (f i) (f k) ∧ adj (f j) (f l)
theorem central_of_winged {n : Nat} (hn : 3 ≤ n) (f : Fin n → V)
    (hc : cycle f) (hw : fullyWinged f) (i : Fin n) : (f i).val < 5 := by
  by_contra hh
  obtain ⟨w, hout, hwa, _⟩ := hw i
  have hp := hc.2 (prev i)
  rw [next_prev] at hp
  have h := wing_neighbors (f i) (by omega) (f (prev i)) (f (next i)) w
    (adj_symm _ _ hp) (hc.2 i) hwa
  rcases h with h|h|h
  · exact prev_ne_next hn i (hc.1 h)
  · exact hout _ h.symm
  · exact hout _ h.symm
theorem central_size_bound {n : Nat} (f : Fin n → V) (hi : Function.Injective f)
    (hc : ∀ i, (f i).val < 5) : n ≤ 5 := by
  let g : Fin n → Fin 5 := fun i => ⟨(f i).val,hc i⟩
  have hg : Function.Injective g := fun a b h => hi (Fin.ext (congrArg (fun x : Fin 5 => x.val) h))
  simpa using Fintype.card_le_of_injective g hg
def pentAdj (a b : V) : Prop :=
  a.val < 5 ∧ b.val < 5 ∧ (a.val + 1 = b.val ∨ b.val+1=a.val ∨
    (a.val=0 ∧ b.val=4) ∨ (a.val=4 ∧ b.val=0))
instance (a b : V) : Decidable (pentAdj a b) := by unfold pentAdj; infer_instance
theorem chord_common_central : ∀ a b w : V, adj a b → a.val < 5 → b.val < 5 →
    ¬ pentAdj a b → adj a w → adj b w → w.val < 5 := by decide
theorem central_triangle_unwingable :
  ∀ a b c : V, a.val < 5 → b.val < 5 → c.val < 5 → triangle a b c →
    ((∀ w : V, adj a w → adj b w → w = a ∨ w = b ∨ w = c) ∨
     (∀ w : V, adj b w → adj c w → w = a ∨ w = b ∨ w = c) ∨
     (∀ w : V, adj c w → adj a w → w = a ∨ w = b ∨ w = c)) := by decide
end BergeWing

#print axioms BergeWing.next
#print axioms BergeWing.prev
#print axioms BergeWing.next_prev
#print axioms BergeWing.prev_ne_next
#print axioms BergeWing.cycle
#print axioms BergeWing.fullyWinged
#print axioms BergeWing.crossing
#print axioms BergeWing.central_of_winged
#print axioms BergeWing.central_size_bound
#print axioms BergeWing.pentAdj
#print axioms BergeWing.chord_common_central
#print axioms BergeWing.central_triangle_unwingable
