import Davies.Cardinal
open Equiv Equiv.Perm
namespace Davies
noncomputable section
set_option linter.unusedSectionVars false
variable {Q : Type*} [Fintype Q] [DecidableEq Q]
def merged (b : Perm Q) (m : Q → Q) : Prop := ∃ x, m x = m (b x)
def cyclicMonoid (a b : Perm Q) (m : Q → Q) : Prop :=
  merged b m ∨ ∃ i : ℤ, m = ⇑(a ^ i)
def stepProper {D : Type*} (b : Perm Q) (g : Q → D) : Prop := ∀ x, g x ≠ g (b x)
theorem cyclic_orbit_iff {D : Type*} (a b : Perm Q) (τ g : Q → D)
    (hτ : Function.Surjective τ) :
    (∃ m, cyclicMonoid a b m ∧ τ ∘ m = g) ↔
      (¬ stepProper b g) ∨ ∃ i : ℤ, g = τ ∘ (a ^ i : Perm Q) := by
  constructor
  · rintro ⟨m, hm, rfl⟩
    rcases hm with ⟨x,hx⟩ | ⟨i,rfl⟩
    · exact Or.inl (fun h => h x (congrArg τ hx))
    · exact Or.inr ⟨i,rfl⟩
  · rintro (hg | ⟨i,rfl⟩)
    · unfold stepProper at hg
      push Not at hg
      obtain ⟨x,hx⟩ := hg
      obtain ⟨r,hr⟩ := hτ.hasRightInverse
      refine ⟨r ∘ g, Or.inl ⟨x,congrArg r hx⟩, ?_⟩
      ext y
      exact hr (g y)
    · exact ⟨_,Or.inr ⟨i,rfl⟩,rfl⟩
theorem proper_translation_iff {D : Type*} (a : Perm Q) (d i : ℤ) (g : Q → D) :
    stepProper (a ^ d) (g ∘ (a ^ i : Perm Q)) ↔ stepProper (a ^ d) g := by
  constructor
  · intro h x
    obtain ⟨y,hy⟩ := (a ^ i).surjective x
    simpa [Function.comp_def, ← pow_comm_apply a d i,hy] using h y
  · intro h x
    simpa [Function.comp_def,pow_comm_apply a d i] using h ((a ^ i) x)
theorem merged_comp (b : Perm Q) (m f : Q → Q) (h : merged b m) : merged b (f ∘ m) := by
  obtain ⟨x,hx⟩ := h
  exact ⟨x,congrArg f hx⟩
theorem merged_translation (a : Perm Q) (d i : ℤ) (m : Q → Q) (h : merged (a ^ d) m) :
    merged (a ^ d) (m ∘ (a ^ i : Perm Q)) := by
  obtain ⟨x,hx⟩ := h
  obtain ⟨y,hy⟩ := (a ^ i).surjective x
  exact ⟨y,by simpa [Function.comp_def, ← pow_comm_apply a d i,hy] using hx⟩
theorem cyclic_closed (a : Perm Q) (d : ℤ) (m f : Q → Q)
    (hm : cyclicMonoid a (a ^ d) m) (hf : cyclicMonoid a (a ^ d) f) :
    cyclicMonoid a (a ^ d) (f ∘ m) := by
  rcases hm with hm | ⟨i,rfl⟩
  · exact Or.inl (merged_comp _ _ _ hm)
  rcases hf with hf | ⟨j,rfl⟩
  · exact Or.inl (merged_translation a d i f hf)
  · exact Or.inr ⟨j+i,by rw [zpow_add]; rfl⟩
end
end Davies

namespace Davies
noncomputable section
open Equiv Equiv.Perm
variable {Q D : Type*} [Fintype Q] [DecidableEq Q] [Fintype D] [DecidableEq D]
instance (b : Perm Q) (g : Q → D) : Decidable (stepProper b g) := inferInstanceAs (Decidable (∀ x, g x ≠ g (b x)))
def translations (a : Perm Q) (τ : Q → D) : Finset (Q → D) := by
  classical
  exact Finset.univ.filter (fun g => ∃ i : ℤ, g = τ ∘ (a ^ i : Perm Q))
def properColors (b : Perm Q) : Finset (Q → D) := by
  classical
  exact Finset.univ.filter (stepProper b)
def cyclicColors (a b : Perm Q) (τ : Q → D) : Finset (Q → D) := by
  classical
  exact Finset.univ.filter (fun g => ∃ m, cyclicMonoid a b m ∧ τ ∘ m = g)
theorem cyclicColors_eq (a : Perm Q) (d : ℤ) (τ : Q → D)
    (hτ : Function.Surjective τ) :
    cyclicColors a (a ^ d) τ =
      (Finset.univ \ properColors (a ^ d)) ∪
        (if stepProper (a ^ d) τ then translations a τ else ∅) := by
  classical
  ext g
  simp only [cyclicColors,Finset.mem_filter,Finset.mem_univ,true_and,cyclic_orbit_iff a _ τ g hτ,
    Finset.mem_union,Finset.mem_sdiff,properColors]
  by_cases h : stepProper (a ^ d) τ
  · simp [h,translations]
  · simp only [h,if_false,Finset.notMem_empty,or_false]
    constructor
    · rintro (hg | ⟨i,rfl⟩)
      · exact hg
      · exact fun hp => h ((proper_translation_iff a d i τ).1 hp)
    · exact Or.inl
theorem cyclicColors_card (a : Perm Q) (d : ℤ) (τ : Q → D)
    (hτ : Function.Surjective τ) :
    (cyclicColors a (a ^ d) τ).card =
      Fintype.card D ^ Fintype.card Q - (properColors (D := D) (a ^ d)).card +
      (if stepProper (a ^ d) τ then (translations a τ).card else 0) := by
  classical
  rw [cyclicColors_eq a d τ hτ]
  have hdis :
      Disjoint (Finset.univ \ properColors (D := D) (a ^ d))
        (if stepProper (a ^ d) τ then translations a τ else ∅) := by
    rw [Finset.disjoint_left]
    intro g hg hh
    have hnp : ¬ stepProper (a ^ d) g := by simpa [properColors] using hg
    by_cases hp : stepProper (a ^ d) τ
    · simp [hp, translations] at hh
      obtain ⟨i,rfl⟩ := hh
      exact hnp ((proper_translation_iff a d i τ).2 hp)
    · simp [hp] at hh
  rw [Finset.card_union_of_disjoint hdis,Finset.card_sdiff]
  by_cases hp : stepProper (a ^ d) τ <;> simp [hp]
end
end Davies

#print axioms Davies.merged
#print axioms Davies.cyclicMonoid
#print axioms Davies.stepProper
#print axioms Davies.cyclic_orbit_iff
#print axioms Davies.proper_translation_iff
#print axioms Davies.merged_comp
#print axioms Davies.merged_translation
#print axioms Davies.cyclic_closed
#print axioms Davies.translations
#print axioms Davies.properColors
#print axioms Davies.cyclicColors
#print axioms Davies.cyclicColors_eq
#print axioms Davies.cyclicColors_card
