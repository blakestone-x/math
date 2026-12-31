import PakPerm.Total
import Mathlib.GroupTheory.Perm.Option
namespace PakInt
open PakPerm
variable {I : Type*} [Fintype I] [DecidableEq I]

def replace (A : I→I→ℤ) (i j : I) (r : ℤ) (a b : I) : ℤ :=
  if a=i ∧ b=j then r else A a b

def insertVertex (A : I→I→ℤ) (i j : I) (r s t : ℤ) : Option I → Option I → ℤ
  | none,none => 1
  | none,some b => if b=j then t else 0
  | some a,none => if a=i then s else 0
  | some a,some b => replace A i j r a b

def augment (k : Option I) (σ : Equiv.Perm I) : Equiv.Perm (Option I) :=
  Equiv.Perm.decomposeOption.symm (k,σ)

omit [Fintype I] in
theorem augment_none (k : Option I) (σ : Equiv.Perm I) : augment k σ none = k := by
  simp [augment]
omit [Fintype I] in
theorem augment_fixed (σ : Equiv.Perm I) (a : I) : augment none σ (some a) = some (σ a) := by
  simp [augment]
omit [Fintype I] in
theorem augment_hit (σ : Equiv.Perm I) (a k : I) (h : σ a=k) :
    augment (some k) σ (some a) = none := by
  simp [augment,h]
omit [Fintype I] in
theorem augment_miss (σ : Equiv.Perm I) (a k : I) (h : σ a≠k) :
    augment (some k) σ (some a) = some (σ a) := by
  simp only [augment, Equiv.Perm.decomposeOption_symm_apply,Equiv.Perm.mul_apply,Equiv.optionCongr_apply,
    Option.map_some]
  exact Equiv.swap_apply_of_ne_of_ne (by simp) (by simpa using h)

noncomputable def rowTerm (A : I→I→ℤ) (σ : Equiv.Perm I) : ℤ := ∏ a,A a (σ a)
noncomputable def restTerm (A : I→I→ℤ) (i : I) (σ : Equiv.Perm I) : ℤ :=
  ∏ a ∈ Finset.univ.erase i,A a (σ a)

theorem rowTerm_split (A : I→I→ℤ) (i : I) (σ : Equiv.Perm I) :
    rowTerm A σ = A i (σ i)*restTerm A i σ := by
  unfold rowTerm restTerm
  exact (Finset.mul_prod_erase _ _ (Finset.mem_univ i)).symm

theorem restTerm_replace (A : I→I→ℤ) (i j : I) (r : ℤ) (σ : Equiv.Perm I) :
    restTerm (replace A i j r) i σ = restTerm A i σ := by
  unfold restTerm
  apply Finset.prod_congr rfl
  intro a ha
  have hn := (Finset.mem_erase.mp ha).1
  simp [replace,hn]

theorem none_term (A : I→I→ℤ) (i j : I) (r s t : ℤ) (σ : Equiv.Perm I) :
    rowTerm (insertVertex A i j r s t) (augment none σ) = rowTerm (replace A i j r) σ := by
  unfold rowTerm
  rw [Fintype.prod_option]
  simp [augment_none,augment_fixed,insertVertex]

theorem other_term_zero (A : I→I→ℤ) (i j k : I) (r s t : ℤ) (σ : Equiv.Perm I)
    (h : k≠j) : rowTerm (insertVertex A i j r s t) (augment (some k) σ)=0 := by
  unfold rowTerm
  rw [Fintype.prod_option,augment_none]
  simp [insertVertex,h]

theorem hit_term_zero (A : I→I→ℤ) (i j : I) (r s t : ℤ) (σ : Equiv.Perm I)
    (h : σ i≠j) : rowTerm (insertVertex A i j r s t) (augment (some j) σ)=0 := by
  unfold rowTerm
  rw [Fintype.prod_option]
  have hn : σ.symm j≠i := by intro he; apply h; simp [← he]
  have he : augment (some j) σ (some (σ.symm j))=none := augment_hit σ _ _ (σ.apply_symm_apply j)
  have hz : (∏ a : I, insertVertex A i j r s t (some a) (augment (some j) σ (some a)))=0 :=
    Finset.prod_eq_zero (Finset.mem_univ (σ.symm j)) (by rw [he]; simp [insertVertex,hn])
  rw [hz,mul_zero]

theorem hit_term (A : I→I→ℤ) (i j : I) (r s t : ℤ) (σ : Equiv.Perm I)
    (h : σ i=j) :
    rowTerm (insertVertex A i j r s t) (augment (some j) σ) = s*t*restTerm A i σ := by
  unfold rowTerm restTerm
  rw [Fintype.prod_option,augment_none]
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i)]
  rw [augment_hit σ i j h]
  have he : (∏ a ∈ Finset.univ.erase i,
      insertVertex A i j r s t (some a) (augment (some j) σ (some a))) =
      ∏ a ∈ Finset.univ.erase i, A a (σ a) := by
    apply Finset.prod_congr rfl
    intro a ha
    have hn := (Finset.mem_erase.mp ha).1
    have hmiss : σ a ≠ j := fun he => hn (σ.injective (he.trans h.symm))
    rw [augment_miss σ a j hmiss]
    simp [insertVertex,replace,hn]
  rw [he]
  simp [insertVertex]
  ring

theorem insert_permanent (A : I→I→ℤ) (i j : I) (r s t : ℤ) :
    permanent (insertVertex A i j r s t) = permanent (replace A i j (r+s*t)) := by
  classical
  unfold permanent
  change (∑ σ : Equiv.Perm (Option I), rowTerm (insertVertex A i j r s t) σ) =
      ∑ σ : Equiv.Perm I, rowTerm (replace A i j (r+s*t)) σ
  rw [← Equiv.Perm.decomposeOption.symm.sum_comp, Fintype.sum_prod_type, Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro σ _
  change (∑ k : Option I, rowTerm (insertVertex A i j r s t) (augment k σ)) = _
  rw [Fintype.sum_option,none_term]
  rw [Finset.sum_eq_single j]
  · rw [rowTerm_split (replace A i j r) i σ, rowTerm_split (replace A i j (r+s*t)) i σ,
      restTerm_replace,restTerm_replace]
    by_cases h : σ i=j
    · rw [hit_term A i j r s t σ h]
      simp [replace,h]
      ring
    · rw [hit_term_zero A i j r s t σ h]
      simp [replace,h]
  · intro k _ hk
    exact other_term_zero A i j k r s t σ hk
  · simp

omit [Fintype I] in
theorem replace_same (A : I→I→ℤ) (i j : I) : replace A i j (A i j)=A := by
  funext a b
  unfold replace
  split
  · rename_i h; rw [h.1,h.2]
  · rfl

theorem exact_insert (A : I→I→ℤ) (i j : I) (r s t : ℤ) (h : A i j=r+s*t) :
    permanent (insertVertex A i j r s t) = permanent A := by
  rw [insert_permanent,← h,replace_same]
end PakInt

#print axioms PakInt.replace
#print axioms PakInt.insertVertex
#print axioms PakInt.augment
#print axioms PakInt.augment_none
#print axioms PakInt.augment_fixed
#print axioms PakInt.augment_hit
#print axioms PakInt.augment_miss
#print axioms PakInt.rowTerm
#print axioms PakInt.restTerm
#print axioms PakInt.rowTerm_split
#print axioms PakInt.restTerm_replace
#print axioms PakInt.none_term
#print axioms PakInt.other_term_zero
#print axioms PakInt.hit_term_zero
#print axioms PakInt.hit_term
#print axioms PakInt.insert_permanent
#print axioms PakInt.replace_same
#print axioms PakInt.exact_insert
