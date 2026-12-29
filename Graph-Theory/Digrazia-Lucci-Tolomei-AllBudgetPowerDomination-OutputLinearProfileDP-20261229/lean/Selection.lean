import Readout
import Mathlib.Data.Finset.Card

open Finset
namespace P4Profile

def hits {V : Type*} [DecidableEq V] (S T : Finset V) := #(S∩T)

def satisfies {V : Type*} [DecidableEq V] (F : Finset (Finset V)) (S : Finset V) (d : ℕ) :=
  ∀ T ∈ F, d ≤ hits S T

theorem erase_hits {V : Type*} [DecidableEq V] (S T : Finset V) (v : V) :
    hits S T ≤ hits (S.erase v) T + 1 := by
  have he : S.erase v ∩ T = (S∩T).erase v := by
    ext x
    simp only [mem_inter, mem_erase]
    tauto
  unfold hits
  rw [he]
  by_cases h : v ∈ S∩T
  · have := card_erase_of_mem h
    omega
  · rw [erase_eq_of_notMem h]
    omega

theorem max_demand_step {V : Type*} [DecidableEq V]
    (F : Finset (Finset V)) (U : Finset V) (Q : ℕ) (h : ℕ → ℕ)
    (hmax : ∀ a ≤ #U, h a ≤ Q ∧
      (∃ S ⊆ U, #S = a ∧ satisfies F S (h a)) ∧
      ∀ S ⊆ U, #S = a → ∀ d ≤ Q, satisfies F S d → d ≤ h a)
    {a : ℕ} (ha : a+1 ≤ #U) : h (a+1) ≤ h a+1 := by
  obtain ⟨hc,⟨S,hSU,hS,hSat⟩,_⟩ := hmax (a+1) ha
  have hne : S.Nonempty := by
    apply card_pos.mp
    omega
  obtain ⟨v,hv⟩ := hne
  have he : #(S.erase v) = a := by
    have := card_erase_of_mem hv
    omega
  have hSat' : satisfies F (S.erase v) (h (a+1)-1) := by
    intro T hT
    have h1 := hSat T hT
    have h2 := erase_hits S T v
    omega
  have hh := (hmax a (by omega)).2.2 (S.erase v) ((erase_subset v S).trans hSU) he
    (h (a+1)-1) (by omega) hSat'
  omega

theorem min_size_step {V : Type*} [DecidableEq V]
    (F : Finset (Finset V)) (U : Finset V) (g : ℕ → ℕ) {d : ℕ}
    (hw : ∃ S ⊆ U, #S = g (d+1) ∧ satisfies F S (d+1))
    (hmin : ∀ S ⊆ U, satisfies F S d → g d ≤ #S)
    (hf : F.Nonempty) : g d+1 ≤ g (d+1) := by
  obtain ⟨S,hSU,hS,hSat⟩ := hw
  obtain ⟨T,hT⟩ := hf
  have h1 := hSat T hT
  have h2 : hits S T ≤ #S := card_le_card inter_subset_left
  have hne : S.Nonempty := by apply card_pos.mp; omega
  obtain ⟨v,hv⟩ := hne
  have hSat' : satisfies F (S.erase v) d := by
    intro T hT
    have h1 := hSat T hT
    have h2 := erase_hits S T v
    omega
  have hh := hmin (S.erase v) ((erase_subset v S).trans hSU) hSat'
  have he := card_erase_of_mem hv
  omega

end P4Profile

#print axioms P4Profile.erase_hits
#print axioms P4Profile.max_demand_step
#print axioms P4Profile.min_size_step
