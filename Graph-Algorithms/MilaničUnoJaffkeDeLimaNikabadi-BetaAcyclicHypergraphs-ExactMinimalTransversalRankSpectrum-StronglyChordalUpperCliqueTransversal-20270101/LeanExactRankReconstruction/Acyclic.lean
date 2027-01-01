import Core
open scoped BigOperators
namespace TransversalRanks
variable {V : Type*} [Fintype V] [DecidableEq V]
def BadCycle (H : Finset (Finset V)) (n : ℕ) : Prop :=
  ∃ (v : Fin (n+3)→V) (e : Fin (n+3)→Finset V),
    Function.Injective v ∧ Function.Injective e ∧ (∀ j,e j∈H) ∧
      ∀ i j,v i∈e j ↔ i=j ∨ i=j+1
def Beta (H : Finset (Finset V)) : Prop := ∀ n, ¬BadCycle H n
theorem distinct_cycle_rows {n : ℕ} {i j : Fin (n+3)} (h : ∀ k : Fin (n+3), (i=k ∨ i=k+1) ↔ (j=k ∨ j=k+1)) : i=j := by
  by_contra hn
  have h1 : j=i+1 := ((h i).mp (Or.inl rfl)).resolve_left (Ne.symm hn)
  have h2 : i=j+1 := ((h j).mpr (Or.inl rfl)).resolve_left hn
  have h3 : i=i+(1+1) := by rw [← add_assoc,← h1]; exact h2
  have hz : (0:Fin (n+3))=1+1 := add_left_cancel (by simpa only [add_zero] using h3)
  have hh := congrArg Fin.val hz
  have ho : ((1:Fin (n+3)):ℕ)=1 := by rw [Fin.val_one',Nat.mod_eq_of_lt (by omega)]
  simp only [Fin.val_zero,Fin.val_add,ho] at hh
  have hmod : (1+1)%(n+3)=2 := Nat.mod_eq_of_lt (by omega)
  omega
theorem beta_twin (H : Finset (Finset V)) (hH : Beta H) (r : V→ℕ) : Beta (twinHyper r H) := by
  intro n h
  obtain ⟨v,e,hv,he,hE,hinc⟩ := h
  have hex : ∀ j, ∃ f∈H,twinEdge r f=e j := fun j=>Finset.mem_image.mp (hE j)
  choose f hf hfe using hex
  have hfi : Function.Injective f := by
    intro a b hab
    apply he
    rw [← hfe a,← hfe b,hab]
  have hproj : Function.Injective (Sigma.fst∘v) := by
    intro a b hab
    apply distinct_cycle_rows
    intro k
    rw [← hinc a k,← hinc b k,← hfe k,mem_twinEdge,mem_twinEdge]
    exact Iff.of_eq (congrArg (fun u=>u∈f k) hab)
  refine hH n ⟨Sigma.fst∘v,f,hproj,hfi,hf,?_⟩
  intro i j
  change (v i).1∈f j ↔ _
  rw [← mem_twinEdge r (f j) (v i),hfe]
  exact hinc i j
end TransversalRanks
#print axioms TransversalRanks.BadCycle
#print axioms TransversalRanks.Beta
#print axioms TransversalRanks.distinct_cycle_rows
#print axioms TransversalRanks.beta_twin
