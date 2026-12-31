import Pauli.Quotient
namespace Pauli
open scoped BigOperators

def selected (n k : ℕ) : Finset (Finset (Fin n)) :=
    (Finset.univ : Finset (Fin n)).powerset.filter fun T=>0<T.card ∧ T.card≤k

abbrev AllWeights (n k : ℕ) := ↥(selected n k)

def allSupports (n k : ℕ) (a : AllWeights n k) : Finset (Fin n) := a.1

theorem selected_mem (n k : ℕ) (T : Finset (Fin n)) :
    T∈selected n k ↔ 0<T.card ∧ T.card≤k := by
  simp [selected]

theorem allSupports_injective (n k : ℕ) : Function.Injective (allSupports n k) :=
    Subtype.val_injective

theorem allSupports_nonempty (n k : ℕ) (a : AllWeights n k) :
    (allSupports n k a).Nonempty := Finset.card_pos.mp ((selected_mem n k a.1).mp a.2).1

theorem allSupports_bound (n k : ℕ) (a : AllWeights n k) :
    (allSupports n k a).card≤k := ((selected_mem n k a.1).mp a.2).2

theorem allSupports_downward (n k : ℕ) (T : Finset (Fin n)) (h : supported (allSupports n k) T) :
    ∃ a,allSupports n k a=T := by
  obtain ⟨he,a,ha⟩:=h
  exact ⟨⟨T,(selected_mem n k T).mpr ⟨Finset.card_pos.mpr he,(Finset.card_le_card ha).trans (allSupports_bound n k a)⟩⟩,rfl⟩

theorem sum_by_weight (n k : ℕ) (hkn : k≤n) (f : ℕ→ℕ) :
    ∑ a : AllWeights n k,f (allSupports n k a).card =
    ∑ j∈Finset.Ico 1 (k+1),n.choose j*f j := by
  change (∑ a : ↥(selected n k),f a.1.card)=_
  rw [Finset.univ_eq_attach]
  have HH := Finset.sum_attach (selected n k) (fun a=>f a.card)
  rw [HH]
  unfold selected
  rw [Finset.sum_filter,Finset.sum_powerset_apply_card (fun j=>if 0<j ∧ j≤k then f j else 0)]
  simp only [Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  symm
  calc
    _ = ∑ j∈Finset.Ico 1 (k+1), n.choose j*(if 0<j ∧ j≤k then f j else 0) := by
      apply Finset.sum_congr rfl
      intro j hj
      have H := Finset.mem_Ico.mp hj
      rw [if_pos (by omega : 0<j ∧ j≤k)]
    _ = _ := by
      apply Finset.sum_subset
      · intro j hj
        have H := Finset.mem_Ico.mp hj
        exact Finset.mem_range.mpr (by omega)
      · intro j hj hnj
        have H : ¬(0<j ∧ j≤k) := fun h=>hnj (Finset.mem_Ico.mpr (by omega))
        simp [H]

theorem allWeights_card (n k : ℕ) (hkn : k≤n) :
    Fintype.card (AllWeights n k)=∑ j∈Finset.Ico 1 (k+1),n.choose j := by
  have H := sum_by_weight n k hkn (fun _=>1)
  simpa using H

theorem allWeights_index (n k : ℕ) (hkn : k≤n) :
    periodIndex (allSupports n k)=2^(∑ j∈Finset.Ico 1 (k+1),(j-1)*n.choose j) := by
  rw [downward_index_exact _ (allSupports_injective n k) (allSupports_nonempty n k)
    (allSupports_downward n k) k (allSupports_bound n k)]
  rw [sum_by_weight n k hkn (fun t=>t-1)]
  congr 1
  apply Finset.sum_congr rfl
  intro j hj
  exact Nat.mul_comm _ _

end Pauli

#print axioms Pauli.selected_mem
#print axioms Pauli.allSupports_injective
#print axioms Pauli.allSupports_nonempty
#print axioms Pauli.allSupports_bound
#print axioms Pauli.allSupports_downward
#print axioms Pauli.sum_by_weight
#print axioms Pauli.allWeights_card
#print axioms Pauli.allWeights_index
