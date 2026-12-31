import Anisimov.Criterion
open Benso
namespace Anisimov
set_option linter.unusedSectionVars false
universe u v w
variable {V : Type u} {T : Type v} [Fintype V] [DecidableEq V] [DecidableEq T]
noncomputable section
def grammarOf (rules : Finset (V × List (V ⊕ T))) : Grammar V T :=
  fun A rhs => (A,rhs) ∈ rules
def varTests (P : Grammar V T) (S : V) : Finset (List T) := by
  classical
  exact (Finset.univ.filter (useful P S)).image (fun A => wrapWord P S A (repWord P A))
def ruleTests (P : Grammar V T) (S : V) (rules : Finset (V × List (V ⊕ T))) : Finset (List T) := by
  classical
  exact (rules.filter (fun r => useful P S r.1 ∧ rhsProductive P r.2)).image
    (fun r => wrapWord P S r.1 (rhsWord P r.2))
def tests (rules : Finset (V × List (V ⊕ T))) (S : V) : Finset (List T) := by
  classical
  let P := grammarOf rules
  exact if productive P S then {repWord P S} ∪ varTests P S ∪ ruleTests P S rules else ∅
theorem varTests_card (P : Grammar V T) (S : V) : (varTests P S).card ≤ Fintype.card V := by
  classical
  unfold varTests
  exact le_trans Finset.card_image_le (Finset.card_le_univ _)
theorem ruleTests_card (P : Grammar V T) (S : V) (rules : Finset (V × List (V ⊕ T))) :
    (ruleTests P S rules).card ≤ rules.card := by
  classical
  unfold ruleTests
  exact le_trans Finset.card_image_le (Finset.card_filter_le _ _)
theorem tests_card (rules : Finset (V × List (V ⊕ T))) (S : V) :
    (tests rules S).card ≤ 1 + Fintype.card V + rules.card := by
  classical
  unfold tests
  dsimp only
  split
  · have h1 := Finset.card_union_le ({repWord (grammarOf rules) S} ∪ varTests (grammarOf rules) S)
        (ruleTests (grammarOf rules) S rules)
    have h2 := Finset.card_union_le ({repWord (grammarOf rules) S}) (varTests (grammarOf rules) S)
    rw [Finset.card_singleton] at h2
    have h3 := varTests_card (grammarOf rules) S
    have h4 := ruleTests_card (grammarOf rules) S rules
    omega
  · simp
theorem tests_accepted (rules : Finset (V × List (V ⊕ T))) (S : V) :
    ∀ w ∈ tests rules S, w ∈ language (grammarOf rules) S := by
  classical
  intro w hw
  unfold tests at hw
  dsimp only at hw
  split at hw
  · rename_i h
    simp only [Finset.mem_union,Finset.mem_singleton] at hw
    rcases hw with (rfl | hv) | hr
    · exact ⟨representative (grammarOf rules) S,representative_symbol _ _,representative_valid _ _ h,rfl⟩
    · unfold varTests at hv
      obtain ⟨A,hA,rfl⟩ := Finset.mem_image.1 hv
      have hu := (Finset.mem_filter.1 hA).2
      exact wrapped_accepted _ S A hu _ (representative_symbol _ _) (representative_valid _ _ hu.1)
    · unfold ruleTests at hr
      obtain ⟨⟨A,rhs⟩,hmem,rfl⟩ := Finset.mem_image.1 hr
      obtain ⟨hp,hu,hprod⟩ := Finset.mem_filter.1 hmem
      obtain ⟨t,hsy,hv,hy⟩ := rhs_tree (grammarOf rules) A rhs hp hprod
      rw [← hy]
      exact wrapped_accepted _ S A hu t hsy hv
  · simp at hw
theorem tests_universal (rules : Finset (V × List (V ⊕ T))) (S : V) {G : Type w} [Group G]
    (φ : T → G) :
    identityLanguage (grammarOf rules) S φ ↔ ∀ w ∈ tests rules S, eval φ w = 1 := by
  classical
  constructor
  · intro h w hw; exact h _ (tests_accepted rules S w hw)
  · intro h
    let P := grammarOf rules
    by_cases hp : productive P S
    · apply sufficiency P S φ hp
      · apply h
        have ht : tests rules S = {repWord P S} ∪ varTests P S ∪ ruleTests P S rules := by
          unfold tests; exact if_pos hp
        simp [ht]
      · intro A rhs hr hu hprod
        have ht : tests rules S = {repWord P S} ∪ varTests P S ∪ ruleTests P S rules := by
          unfold tests; exact if_pos hp
        have h1 : wrapWord P S A (repWord P A) ∈ tests rules S := by
          rw [ht]
          apply Finset.mem_union_left
          apply Finset.mem_union_right
          exact Finset.mem_image.2 ⟨A,Finset.mem_filter.2 ⟨Finset.mem_univ _,hu⟩,rfl⟩
        have h2 : wrapWord P S A (rhsWord P rhs) ∈ tests rules S := by
          rw [ht]
          apply Finset.mem_union_right
          exact Finset.mem_image.2 ⟨(A,rhs),Finset.mem_filter.2 ⟨hr,hu,hprod⟩,rfl⟩
        have he := (h _ h1).trans (h _ h2).symm
        simp only [wrapWord,eval_append] at he
        exact sandwich_cancel _ _ _ _ he
    · exact (inclusion_iff_local P S φ).2 (Or.inl hp)
theorem universal_accepted_test_set (rules : Finset (V × List (V ⊕ T))) (S : V) :
    ∃ W : Finset (List T), W.card ≤ 1 + Fintype.card V + rules.card ∧
      (∀ w ∈ W, Derives (grammarOf rules) [Sum.inl S] (w.map Sum.inr)) ∧
      (∀ (G : Type w) [Group G] (φ : T → G),
        (∀ w, Derives (grammarOf rules) [Sum.inl S] (w.map Sum.inr) → eval φ w = 1) ↔
        ∀ w ∈ W, eval φ w = 1) := by
  refine ⟨tests rules S,tests_card rules S,?_,?_⟩
  · intro w hw
    exact (language_iff_derives _ _ _).1 (tests_accepted rules S w hw)
  · intro G inst φ
    simpa only [identityLanguage,language_iff_derives] using tests_universal rules S φ
end
end Anisimov

#print axioms Anisimov.grammarOf
#print axioms Anisimov.varTests
#print axioms Anisimov.ruleTests
#print axioms Anisimov.tests
#print axioms Anisimov.varTests_card
#print axioms Anisimov.ruleTests_card
#print axioms Anisimov.tests_card
#print axioms Anisimov.tests_accepted
#print axioms Anisimov.tests_universal
#print axioms Anisimov.universal_accepted_test_set
