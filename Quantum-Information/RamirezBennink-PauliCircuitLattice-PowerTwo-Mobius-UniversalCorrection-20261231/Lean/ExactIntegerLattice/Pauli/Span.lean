import Pauli.Parity
namespace Pauli
open scoped BigOperators
variable {α ι : Type*} [DecidableEq α] (S : ι→Finset α)

def lattice : Submodule ℤ (ι→ℤ) := Submodule.span ℤ (Set.range (B S))

def positiveRow (T : Finset α) : ι→ℤ := (2:ℤ)^(T.card-1) • indicator S T

def supported (T : Finset α) : Prop := T.Nonempty ∧ ∃ i,T⊆S i

def rowLattice : Submodule ℤ (ι→ℤ) :=
    Submodule.span ℤ {v | ∃ T, supported S T ∧ v=positiveRow S T}

theorem row_empty : row S ∅=0 := by simp [row,coefficient]

theorem unsupported_zero (T : Finset α) (h : ¬∃ i,T⊆S i) : row S T=0 := by
  funext i
  rw [row_apply,if_neg (fun hh=>h ⟨i,hh⟩)]
  rfl

theorem row_sign (T : Finset α) (h : T.Nonempty) :
    row S T=(-1:ℤ)^(T.card-1) • positiveRow S T := by
  rw [row,positiveRow,coefficient,if_neg (Finset.nonempty_iff_ne_empty.mp h),neg_pow,mul_smul]

theorem sign_cancel (n : ℕ) : (-1:ℤ)^n*(-1:ℤ)^n=1 := by
  rw [← mul_pow]
  norm_num

theorem positive_sign (T : Finset α) (h : T.Nonempty) :
    positiveRow S T=(-1:ℤ)^(T.card-1) • row S T := by
  rw [row_sign S T h,smul_smul,sign_cancel,one_smul]

theorem all_rows_mem (T : Finset α) : row S T∈lattice S := by
  induction T using Finset.strongInductionOn with
  | _ T ih =>
    have hB : B S T∈lattice S := Submodule.subset_span ⟨T,rfl⟩
    have H := Finset.sum_erase_add T.powerset (row S) (Finset.mem_powerset.mpr (Finset.Subset.rfl))
    rw [← parity_expansion S T] at H
    have hsum : ∑ U∈T.powerset.erase T,row S U∈lattice S := by
      apply Submodule.sum_mem
      intro U hU
      obtain ⟨hne,hu⟩:=Finset.mem_erase.mp hU
      exact ih U (Finset.ssubset_iff_subset_ne.mpr ⟨Finset.mem_powerset.mp hu,hne⟩)
    have he : row S T=B S T-∑ U∈T.powerset.erase T,row S U := by
      rw [← H]
      abel
    rw [he]
    exact (lattice S).sub_mem hB hsum

theorem supported_row_mem (T : Finset α) (h : T.Nonempty) : positiveRow S T∈lattice S := by
  rw [positive_sign S T h]
  exact (lattice S).smul_mem _ (all_rows_mem S T)

theorem all_rows_in_rowLattice (T : Finset α) : row S T∈rowLattice S := by
  classical
  by_cases h : T.Nonempty
  · by_cases hs : ∃ i,T⊆S i
    · rw [row_sign S T h]
      exact (rowLattice S).smul_mem _ (Submodule.subset_span ⟨T,⟨h,hs⟩,rfl⟩)
    · rw [unsupported_zero S T hs]
      exact (rowLattice S).zero_mem
  · rw [Finset.not_nonempty_iff_eq_empty.mp h,row_empty]
    exact (rowLattice S).zero_mem

theorem exact_span : lattice S=rowLattice S := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro v ⟨U,rfl⟩
    rw [parity_expansion]
    exact (rowLattice S).sum_mem (fun T _=>all_rows_in_rowLattice S T)
  · apply Submodule.span_le.mpr
    rintro v ⟨T,hT,rfl⟩
    exact supported_row_mem S T hT.1

end Pauli

#print axioms Pauli.row_empty
#print axioms Pauli.unsupported_zero
#print axioms Pauli.row_sign
#print axioms Pauli.sign_cancel
#print axioms Pauli.positive_sign
#print axioms Pauli.all_rows_mem
#print axioms Pauli.supported_row_mem
#print axioms Pauli.all_rows_in_rowLattice
#print axioms Pauli.exact_span
