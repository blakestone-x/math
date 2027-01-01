import WingObstruction

namespace BergeWing
def triSet : Fin 7 → Finset V := fun i => ![
 {0,1,5},{1,2,6},{2,3,7},{3,4,8},{4,0,9},{0,1,2},{1,2,3}] i
theorem triangle_list : ∀ a b c : V, triangle a b c ↔ ∃ i : Fin 7, ({a,b,c} : Finset V) = triSet i := by
  decide
theorem tri_card : ∀ i, (triSet i).card = 3 := by decide
def existsTri (s : Finset V) (i : Fin 7) : Prop := triSet i ⊆ s
instance (s : Finset V) (i : Fin 7) : Decidable (existsTri s i) := by unfold existsTri; infer_instance
def present (s : Finset V) : Finset (Fin 7) := Finset.univ.filter (existsTri s)
def mask (t : Finset (Fin 7)) : Nat := ∑ i ∈ t, 2^i.val
def tableP : List Nat := [0,1,2,1,4,5,2,5,8,9,10,9,4,5,10,5,16,1,18,18,20,5,18,5,8,9,10,9,20,5,10,5,32,1,2,1,4,5,2,5,40,9,10,9,40,5,10,5,16,1,18,18,20,5,18,5,40,9,10,9,20,5,10,5,64,1,2,1,4,5,2,5,8,9,10,9,4,5,10,5,80,80,18,18,20,5,18,5,80,9,10,9,20,5,10,5,32,1,2,1,4,5,2,5,40,9,10,9,40,5,10,5,80,80,18,18,20,5,18,5,40,9,10,9,20,5,10,5]
def tableH : List Nat := [0,1,2,2,4,5,4,5,8,9,10,10,8,9,10,10,1,1,3,3,5,5,5,5,16,9,18,18,9,9,20,11,1,1,2,2,4,5,4,5,9,9,10,10,9,9,10,10,1,1,3,3,5,5,5,5,9,9,18,18,9,9,20,11,2,2,2,2,4,5,4,5,8,9,10,10,8,9,10,10,3,3,3,3,5,5,5,5,9,9,18,18,9,9,20,11,2,2,2,2,4,5,4,5,9,9,10,10,9,9,10,10,3,3,3,3,5,5,5,5,9,9,18,18,9,9,20,11]
def selected (t : Finset (Fin 7)) : Finset (Fin 7) :=
  Finset.univ.filter fun i => (tableP[mask t]?).getD 0 |> fun n => n.testBit i.val
def hitting (t : Finset (Fin 7)) : Finset V :=
  Finset.univ.filter fun i => (tableH[mask t]?).getD 0 |> fun n => n.testBit i.val
def allWings (t : Finset (Fin 7)) : Prop := (0 : Fin 7) ∈ t ∧ 1 ∈ t ∧ 2 ∈ t ∧ 3 ∈ t ∧ 4 ∈ t
instance (t : Finset (Fin 7)) : Decidable (allWings t) := by unfold allWings; infer_instance
def pairDisj (p : Finset (Fin 7)) : Prop := ∀ i ∈ p, ∀ j ∈ p, i ≠ j → Disjoint (triSet i) (triSet j)
instance (p : Finset (Fin 7)) : Decidable (pairDisj p) := by unfold pairDisj; infer_instance
def hits (h : Finset V) (t : Finset (Fin 7)) : Prop :=
  ∀ i ∈ t, ¬ Disjoint h (triSet i)
instance (h : Finset V) (t : Finset (Fin 7)) : Decidable (hits h t) := by unfold hits; infer_instance
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triangle_presence_certificate : ∀ t : Finset (Fin 7), ¬ allWings t →
  selected t ⊆ t ∧ pairDisj (selected t) ∧ hits (hitting t) t ∧ (selected t).card = (hitting t).card := by decide
theorem proper_not_all_wings (s : Finset V) (hs : s ≠ Finset.univ) :
    ¬ allWings (present s) := by
  intro h
  have h0 := (Finset.mem_filter.mp h.1).2
  have h1 := (Finset.mem_filter.mp h.2.1).2
  have h2 := (Finset.mem_filter.mp h.2.2.1).2
  have h3 := (Finset.mem_filter.mp h.2.2.2.1).2
  have h4 := (Finset.mem_filter.mp h.2.2.2.2).2
  apply hs
  apply Finset.eq_univ_of_forall
  intro a
  fin_cases a
  all_goals first | exact h0 (by decide) | exact h1 (by decide) | exact h2 (by decide) | exact h3 (by decide) | exact h4 (by decide)
theorem deletion_triangle_free (s h : Finset V) (hh : hits h (present s)) :
    triFree (s \ h) := by
  intro a ha b hb c hc ht
  obtain ⟨i,hi⟩ := (triangle_list a b c).mp ht
  have hs : triSet i ⊆ s := by
    rw [← hi]
    simp only [Finset.insert_subset_iff,Finset.singleton_subset_iff]
    exact ⟨(Finset.mem_sdiff.mp ha).1,(Finset.mem_sdiff.mp hb).1,(Finset.mem_sdiff.mp hc).1⟩
  have hi' : i ∈ present s := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hs⟩
  apply hh i hi'
  rw [← hi]
  rw [Finset.disjoint_right]
  intro x hx hx'
  simp only [Finset.mem_insert,Finset.mem_singleton] at hx
  rcases hx with rfl|rfl|rfl
  · exact (Finset.mem_sdiff.mp ha).2 hx'
  · exact (Finset.mem_sdiff.mp hb).2 hx'
  · exact (Finset.mem_sdiff.mp hc).2 hx'
end BergeWing

#print axioms BergeWing.triSet
#print axioms BergeWing.triangle_list
#print axioms BergeWing.tri_card
#print axioms BergeWing.existsTri
#print axioms BergeWing.present
#print axioms BergeWing.mask
#print axioms BergeWing.tableP
#print axioms BergeWing.tableH
#print axioms BergeWing.selected
#print axioms BergeWing.hitting
#print axioms BergeWing.allWings
#print axioms BergeWing.pairDisj
#print axioms BergeWing.hits
#print axioms BergeWing.triangle_presence_certificate
#print axioms BergeWing.proper_not_all_wings
#print axioms BergeWing.deletion_triangle_free
