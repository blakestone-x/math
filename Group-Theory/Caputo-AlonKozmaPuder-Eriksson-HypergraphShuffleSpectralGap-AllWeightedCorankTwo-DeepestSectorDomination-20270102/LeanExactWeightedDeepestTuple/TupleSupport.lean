import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Finset.Image
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic
open scoped BigOperators
namespace CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A] {j : ℕ}
abbrev Tuple (A : Type*) (j : ℕ) := Fin j→A
def support (t : Tuple A j) : Finset A := Finset.univ.image t
def usedOthers (t : Tuple A j) (i : Fin j) : Finset A :=
  (Finset.univ.erase i).image t
def replace (t : Tuple A j) (i : Fin j) (x : A) : Tuple A j := Function.update t i x
omit [Fintype A] in
theorem support_card (t : Tuple A j) (ht : Function.Injective t) : (support t).card=j := by
  unfold support
  rw [Finset.card_image_of_injective _ ht]
  simp
omit [Fintype A] in
theorem usedOthers_eq (t : Tuple A j) (ht : Function.Injective t) (i : Fin j) :
    usedOthers t i=(support t).erase (t i) := by
  ext x
  constructor
  · intro hx
    obtain ⟨k,hk,he⟩ := Finset.mem_image.mp hx
    have hki := (Finset.mem_erase.mp hk).1
    exact Finset.mem_erase.mpr ⟨fun h=>hki (ht (he.trans h)),Finset.mem_image.mpr ⟨k,Finset.mem_univ _,he⟩⟩
  · intro hx
    obtain ⟨hne,hin⟩ := Finset.mem_erase.mp hx
    obtain ⟨k,hk,he⟩ := Finset.mem_image.mp hin
    have hki : k≠i := fun h=>hne (by rw [←he,h])
    exact Finset.mem_image.mpr ⟨k,Finset.mem_erase.mpr ⟨hki,Finset.mem_univ _⟩,he⟩
omit [Fintype A] in
theorem replace_injective_iff (t : Tuple A j) (ht : Function.Injective t) (i : Fin j) (x : A) :
    Function.Injective (replace t i x) ↔ x∉usedOthers t i := by
  constructor
  · intro hi hm
    obtain ⟨k,hk,he⟩ := Finset.mem_image.mp hm
    have hki := (Finset.mem_erase.mp hk).1
    have h : replace t i x k=replace t i x i := by simp [replace,Function.update_of_ne hki,he]
    exact hki (hi h)
  · intro hx k l h
    by_cases hk : k=i
    · subst k
      by_cases hl : l=i
      · exact hl.symm
      · exfalso
        apply hx
        exact Finset.mem_image.mpr ⟨l,Finset.mem_erase.mpr ⟨hl,Finset.mem_univ _⟩,by simpa [replace,hl] using h.symm⟩
    · by_cases hl : l=i
      · subst l
        exfalso
        apply hx
        exact Finset.mem_image.mpr ⟨k,Finset.mem_erase.mpr ⟨hk,Finset.mem_univ _⟩,by simpa [replace,hk] using h⟩
      · apply ht
        simpa [replace,hk,hl] using h
omit [Fintype A] in
theorem support_replace (t : Tuple A j) (i : Fin j) (x : A) :
    support (replace t i x)=insert x (usedOthers t i) := by
  ext a
  constructor
  · intro ha
    obtain ⟨k,hk,he⟩ := Finset.mem_image.mp ha
    by_cases h : k=i
    · subst k
      exact Finset.mem_insert.mpr (Or.inl (by simpa [replace] using he.symm))
    · exact Finset.mem_insert.mpr (Or.inr (Finset.mem_image.mpr ⟨k,Finset.mem_erase.mpr ⟨h,Finset.mem_univ _⟩,by simpa [replace,h] using he⟩))
  · intro ha
    rcases Finset.mem_insert.mp ha with h|h
    · subst a
      exact Finset.mem_image.mpr ⟨i,Finset.mem_univ _,by simp [replace]⟩
    · obtain ⟨k,hk,he⟩ := Finset.mem_image.mp h
      exact Finset.mem_image.mpr ⟨k,Finset.mem_univ _,by simpa [replace,(Finset.mem_erase.mp hk).1] using he⟩
def deficit (E : Finset A) (t : Tuple A j) : ℕ := ((support t)∩E).card
omit [Fintype A] in
theorem deficit_le (E : Finset A) (t : Tuple A j) : deficit E t≤E.card := Finset.card_le_card (Finset.inter_subset_right)
omit [Fintype A] in
theorem used_E_card (E : Finset A) (t : Tuple A j) (ht : Function.Injective t)
    (i : Fin j) (hi : t i∈E) :
    ((usedOthers t i)∩E).card=deficit E t-1 := by
  rw [usedOthers_eq t ht]
  have hmem : t i∈support t∩E := Finset.mem_inter.mpr ⟨Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩,hi⟩
  have he : (support t).erase (t i)∩E=(support t∩E).erase (t i) := by ext a; simp
  rw [he,Finset.card_erase_of_mem hmem]
  rfl
omit [Fintype A] in
theorem deficit_replace_outside (E : Finset A) (t : Tuple A j) (ht : Function.Injective t)
    (i : Fin j) (hi : t i∈E) (x : A) (hx : x∉E) :
    deficit E (replace t i x)=deficit E t-1 := by
  unfold deficit
  rw [support_replace]
  have he : (insert x (usedOthers t i))∩E=(usedOthers t i)∩E := by ext a; simp; aesop
  rw [he]
  exact used_E_card E t ht i hi
omit [Fintype A] [DecidableEq A] in
theorem replace_self (t : Tuple A j) (i : Fin j) : replace t i (t i)=t := Function.update_eq_self _ _
omit [Fintype A] in
theorem support_usedOthers_card (t : Tuple A j) (ht : Function.Injective t) (i : Fin j) :
    (usedOthers t i).card=j-1 := by
  have hmem : t i∈support t := Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩
  rw [usedOthers_eq t ht,Finset.card_erase_of_mem hmem,support_card t ht]
def admissibleIn (E : Finset A) (t : Tuple A j) (i : Fin j) : Finset A :=
  E\usedOthers t i
omit [Fintype A] in
theorem admissibleIn_card (E : Finset A) (t : Tuple A j) (ht : Function.Injective t)
    (i : Fin j) (hi : t i∈E) :
    (admissibleIn E t i).card=E.card-(deficit E t-1) := by
  unfold admissibleIn
  rw [Finset.card_sdiff,used_E_card E t ht i hi]
theorem admissibleOutside_card (E : Finset A) (t : Tuple A j) (ht : Function.Injective t)
    (i : Fin j) (hi : t i∈E) :
    (admissibleIn Eᶜ t i).card=Eᶜ.card-(j-deficit E t) := by
  have hc : ((usedOthers t i)∩Eᶜ).card=j-deficit E t := by
    have hh : ((usedOthers t i)∩E).card+((usedOthers t i)∩Eᶜ).card=(usedOthers t i).card := by
      rw [←Finset.card_union_of_disjoint]
      · congr 1
        ext a
        simp
        tauto
      · exact Finset.disjoint_left.mpr (fun a ha hb=>(Finset.mem_compl.mp (Finset.mem_inter.mp hb).2) (Finset.mem_inter.mp ha).2)
    rw [used_E_card E t ht i hi,support_usedOthers_card t ht i] at hh
    have hd : 0<deficit E t := Finset.card_pos.mpr ⟨t i,Finset.mem_inter.mpr ⟨Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩,hi⟩⟩
    omega
  unfold admissibleIn
  rw [Finset.card_sdiff,hc]
end CaputoTuple

#print axioms CaputoTuple.Tuple
#print axioms CaputoTuple.support
#print axioms CaputoTuple.usedOthers
#print axioms CaputoTuple.replace
#print axioms CaputoTuple.support_card
#print axioms CaputoTuple.usedOthers_eq
#print axioms CaputoTuple.replace_injective_iff
#print axioms CaputoTuple.support_replace
#print axioms CaputoTuple.deficit
#print axioms CaputoTuple.deficit_le
#print axioms CaputoTuple.used_E_card
#print axioms CaputoTuple.deficit_replace_outside
#print axioms CaputoTuple.replace_self
#print axioms CaputoTuple.support_usedOthers_card
#print axioms CaputoTuple.admissibleIn
#print axioms CaputoTuple.admissibleIn_card
#print axioms CaputoTuple.admissibleOutside_card
