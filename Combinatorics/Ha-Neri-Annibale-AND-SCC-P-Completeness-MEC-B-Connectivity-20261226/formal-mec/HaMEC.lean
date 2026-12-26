import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Basic
import Mathlib.Logic.Relation

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace HaMEC

variable {V : Type*} [DecidableEq V]

def StepWithin (R : V → V → Prop) (S : Finset V) (a b : V) : Prop :=
  a ∈ S ∧ b ∈ S ∧ R a b

def Strong (R : V → V → Prop) (S : Finset V) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, Relation.ReflTransGen (StepWithin R S) a b

def Nontrivial (S : Finset V) : Prop :=
  ∃ a ∈ S, ∃ b ∈ S, a ≠ b

def Reverse (R : V → V → Prop) (a b : V) : Prop := R b a

def TotalReverse (R : V → V → Prop) (a b : V) : Prop :=
  R b a ∨ (a = b ∧ ∀ c, ¬ R c a)

def TailClosed (R : V → V → Prop) (W : V → Prop) (S : Finset V) : Prop :=
  ∀ a ∈ S, W a → ∀ b, R b a → b ∈ S

def RandomClosed (R : V → V → Prop) (W : V → Prop) (S : Finset V) : Prop :=
  ∀ a ∈ S, W a → ∀ b, TotalReverse R a b → b ∈ S

def InternalMove (R : V → V → Prop) (S : Finset V) : Prop :=
  ∀ a ∈ S, ∃ b ∈ S, TotalReverse R a b

def ANDStrong (R : V → V → Prop) (W : V → Prop) (S : Finset V) : Prop :=
  (∃ a, S = {a}) ∨ (Nontrivial S ∧ Strong R S ∧ TailClosed R W S)

def EndComponent (R : V → V → Prop) (W : V → Prop) (S : Finset V) : Prop :=
  S.Nonempty ∧ Strong (TotalReverse R) S ∧ RandomClosed R W S ∧ InternalMove R S

def ANDComponent (R : V → V → Prop) (W : V → Prop) (S : Finset V) : Prop :=
  ANDStrong R W S ∧ ∀ T, ANDStrong R W T → S ⊆ T → T ⊆ S

def MEC (R : V → V → Prop) (W : V → Prop) (S : Finset V) : Prop :=
  EndComponent R W S ∧ ∀ T, EndComponent R W T → S ⊆ T → T ⊆ S

theorem reverse_path (R : V → V → Prop) (S : Finset V) {a b : V}
    (h : Relation.ReflTransGen (StepWithin R S) a b) :
    Relation.ReflTransGen (StepWithin (Reverse R) S) b a := by
  induction h with
  | refl => exact .refl
  | tail _ hstep ih =>
    exact (Relation.ReflTransGen.single ⟨hstep.2.1, hstep.1, hstep.2.2⟩).trans ih

theorem reverse_strong (R : V → V → Prop) (S : Finset V) :
    Strong R S ↔ Strong (Reverse R) S := by
  constructor
  · intro h a ha b hb
    exact reverse_path R S (h b hb a ha)
  · intro h a ha b hb
    exact reverse_path (Reverse R) S (h b hb a ha)

theorem total_path_of_reverse (R : V → V → Prop) (S : Finset V) {a b : V}
    (h : Relation.ReflTransGen (StepWithin (Reverse R) S) a b) :
    Relation.ReflTransGen (StepWithin (TotalReverse R) S) a b := by
  induction h with
  | refl => exact .refl
  | tail _ hstep ih =>
    exact ih.tail ⟨hstep.1, hstep.2.1, Or.inl hstep.2.2⟩

theorem reverse_path_of_total (R : V → V → Prop) (S : Finset V) {a b : V}
    (h : Relation.ReflTransGen (StepWithin (TotalReverse R) S) a b) :
    Relation.ReflTransGen (StepWithin (Reverse R) S) a b := by
  induction h with
  | refl => exact .refl
  | tail _ hstep ih =>
    rcases hstep.2.2 with hr | ⟨he, _⟩
    · exact ih.tail ⟨hstep.1,hstep.2.1, hr⟩
    · rwa [← he]

theorem total_reverse_strong (R : V → V → Prop) (S : Finset V) :
    Strong R S ↔ Strong (TotalReverse R) S := by
  rw [reverse_strong R S]
  constructor
  · intro h a ha b hb
    exact total_path_of_reverse R S (h a ha b hb)
  · intro h a ha b hb
    exact reverse_path_of_total R S (h a ha b hb)

theorem closure_iff (R : V → V → Prop) (W : V → Prop) (S : Finset V) :
    TailClosed R W S ↔ RandomClosed R W S := by
  constructor
  · intro h a ha hw b hb
    rcases hb with hR | ⟨he, _⟩
    · exact h a ha hw b hR
    · rwa [← he]
  · intro h a ha hw b hb
    exact h a ha hw b (Or.inl hb)

theorem nontrivial_other (S : Finset V) (h : Nontrivial S) (a : V) :
    ∃ b ∈ S, a ≠ b := by
  obtain ⟨x, hx, y, hy, hxy⟩ := h
  by_cases he : a = x
  · exact ⟨y, hy, he ▸ hxy⟩
  · exact ⟨x, hx, he⟩

theorem path_has_first {R : V → V → Prop} {a b : V}
    (h : Relation.ReflTransGen R a b) (hne : a ≠ b) :
    ∃ c, R a c := by
  induction h with
  | refl => exact False.elim (hne rfl)
  | @tail b c hab hbc ih =>
    by_cases he : a = b
    · exact ⟨c, he ▸ hbc⟩
    · exact ih he

theorem nontrivial_internal_move (R : V → V → Prop) (S : Finset V)
    (hne : Nontrivial S) (h : Strong (TotalReverse R) S) :
    InternalMove R S := by
  intro a ha
  obtain ⟨b, hb, hab⟩ := nontrivial_other S hne a
  obtain ⟨c, hc⟩ := path_has_first (h a ha b hb) hab
  exact ⟨c, hc.2.1, hc.2.2⟩

theorem nontrivial_not_singleton (S : Finset V) (h : Nontrivial S) (a : V) :
    S ≠ {a} := by
  intro he
  obtain ⟨x, hx, y, hy, hxy⟩ := h
  rw [he, Finset.mem_singleton] at hx hy
  exact hxy (hx.trans hy.symm)

theorem nontrivial_and_iff_ec (R : V → V → Prop) (W : V → Prop)
    (S : Finset V) (hne : Nontrivial S) :
    ANDStrong R W S ↔ EndComponent R W S := by
  constructor
  · intro h
    rcases h with ⟨a, ha⟩ | ⟨_, hs, hc⟩
    · exact False.elim (nontrivial_not_singleton S hne a ha)
    · have hrev := (total_reverse_strong R S).1 hs
      have hmove := nontrivial_internal_move R S hne hrev
      obtain ⟨a, ha, _, _, _⟩ := hne
      exact ⟨⟨a, ha⟩, hrev, (closure_iff R W S).1 hc, hmove⟩
  · intro h
    exact Or.inr ⟨hne, (total_reverse_strong R S).2 h.2.1, (closure_iff R W S).2 h.2.2.1⟩

theorem nontrivial_mono {S T : Finset V} (h : Nontrivial S) (hst : S ⊆ T) :
    Nontrivial T := by
  obtain ⟨a, ha, b, hb, hab⟩ := h
  exact ⟨a, hst ha, b, hst hb, hab⟩

theorem nontrivial_components_iff (R : V → V → Prop) (W : V → Prop)
    (S : Finset V) (hne : Nontrivial S) :
    ANDComponent R W S ↔ MEC R W S := by
  constructor
  · rintro ⟨hs, hmax⟩
    refine ⟨(nontrivial_and_iff_ec R W S hne).1 hs, ?_⟩
    intro T ht hst
    exact hmax T ((nontrivial_and_iff_ec R W T (nontrivial_mono hne hst)).2 ht) hst
  · rintro ⟨hs, hmax⟩
    refine ⟨(nontrivial_and_iff_ec R W S hne).2 hs, ?_⟩
    intro T ht hst
    exact hmax T ((nontrivial_and_iff_ec R W T (nontrivial_mono hne hst)).1 ht) hst

theorem singleton_and_iff_no_nontrivial (R : V → V → Prop) (W : V → Prop) (a : V) :
    ANDComponent R W {a} ↔ ¬ ∃ T, a ∈ T ∧ Nontrivial T ∧ EndComponent R W T := by
  constructor
  · rintro ⟨_, hmax⟩ ⟨T, ha, hnt, hec⟩
    have hst : ({a} : Finset V) ⊆ T := by simpa using ha
    have hts := hmax T ((nontrivial_and_iff_ec R W T hnt).2 hec) hst
    exact nontrivial_not_singleton T hnt a (Finset.Subset.antisymm hts hst)
  · intro h
    refine ⟨Or.inl ⟨a, rfl⟩, ?_⟩
    intro T ht hst
    have ha : a ∈ T := hst (Finset.mem_singleton_self a)
    rcases ht with ⟨b, rfl⟩ | ⟨hnt, hs, hc⟩
    · have he : a = b := Finset.mem_singleton.mp ha
      simp [he]
    · exact False.elim (h ⟨T, ha, hnt, (nontrivial_and_iff_ec R W T hnt).1 (Or.inr ⟨hnt, hs, hc⟩)⟩)

theorem singleton_mec_is_and (R : V → V → Prop) (W : V → Prop) (a : V)
    (h : MEC R W {a}) : ANDComponent R W {a} := by
  apply (singleton_and_iff_no_nontrivial R W a).2
  rintro ⟨T, ha, hnt, hec⟩
  have hst : ({a} : Finset V) ⊆ T := by simpa using ha
  exact nontrivial_not_singleton T hnt a (Finset.Subset.antisymm (h.2 T hec hst) hst)

theorem exists_mec_containing [Fintype V] (R : V → V → Prop) (W : V → Prop)
    (S : Finset V) (hS : EndComponent R W S) :
    ∃ T, MEC R W T ∧ S ⊆ T := by
  classical
  let C : Finset (Finset V) := (Finset.univ : Finset V).powerset.filter
    (fun T => EndComponent R W T ∧ S ⊆ T)
  have hCS : S ∈ C := by
    simp [C, hS]
  obtain ⟨T, hT, hmax⟩ := Finset.exists_max_image C Finset.card ⟨S, hCS⟩
  have ht : EndComponent R W T ∧ S ⊆ T := by
    simpa [C] using hT
  refine ⟨T, ⟨ht.1, ?_⟩, ht.2⟩
  intro U hU htU
  have hsU : S ⊆ U := fun _ hx => htU (ht.2 hx)
  have hCU : U ∈ C := by simp [C, hU, hsU]
  have he : T = U := Finset.eq_of_subset_of_card_le htU (hmax U hCU)
  exact he ▸ (fun _ h => h)

theorem singleton_leftover_is_and [Fintype V] (R : V → V → Prop)
    (W : V → Prop) (a : V) (h : ¬ ∃ S, MEC R W S ∧ a ∈ S) :
    ANDComponent R W {a} := by
  apply (singleton_and_iff_no_nontrivial R W a).2
  rintro ⟨T, ha, _, ht⟩
  obtain ⟨U, hu, htu⟩ := exists_mec_containing R W T ht
  exact h ⟨U, hu, htu ha⟩

theorem and_components_iff_mec_or_leftover [Fintype V] (R : V → V → Prop)
    (W : V → Prop) (S : Finset V) :
    ANDComponent R W S ↔ MEC R W S ∨
      (∃ a, S = {a} ∧ ¬ ∃ T, MEC R W T ∧ a ∈ T) := by
  classical
  constructor
  · rintro h
    rcases h.1 with ⟨a, rfl⟩ | ⟨hnt, _, _⟩
    · by_cases hex : ∃ T, MEC R W T ∧ a ∈ T
      · left
        obtain ⟨T, ht, ha⟩ := hex
        have hst : ({a} : Finset V) ⊆ T := by simpa using ha
        have hts : T ⊆ ({a} : Finset V) := by
          intro x hx
          by_contra hnot
          have hxa : x ≠ a := fun he => hnot (Finset.mem_singleton.mpr he)
          have hnt : Nontrivial T := ⟨x, hx, a, ha, hxa⟩
          exact (singleton_and_iff_no_nontrivial R W a).1 h ⟨T, ha, hnt, ht.1⟩
        have he := Finset.Subset.antisymm hts hst
        rwa [he] at ht
      · exact Or.inr ⟨a, rfl, hex⟩
    · exact Or.inl ((nontrivial_components_iff R W S hnt).1 h)
  · rintro (h | ⟨a, rfl, h⟩)
    · by_cases hne : Nontrivial S
      · exact (nontrivial_components_iff R W S hne).2 h
      · obtain ⟨a, ha⟩ := h.1.1
        have he : S = {a} := by
          apply Finset.Subset.antisymm
          · intro b hb
            apply Finset.mem_singleton.mpr
            by_contra hba
            exact hne ⟨b, hb, a, ha, hba⟩
          · simpa using ha
        subst S
        exact singleton_mec_is_and R W a h
    · exact singleton_leftover_is_and R W a h

#print axioms exists_mec_containing
#print axioms singleton_leftover_is_and
#print axioms and_components_iff_mec_or_leftover
#print axioms total_reverse_strong
#print axioms closure_iff
#print axioms nontrivial_internal_move
#print axioms nontrivial_and_iff_ec
#print axioms nontrivial_components_iff
#print axioms singleton_and_iff_no_nontrivial
#print axioms singleton_mec_is_and
end HaMEC
