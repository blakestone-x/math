import Tolerance
import Mathlib.Data.Finset.Max

namespace TverbergD5
open Finset
open scoped BigOperators

def PartialIncreasing {n : ℕ} (S : Finset (Fin n)) (p : Fin n → ℝ) :=
  ∀ i ∈ S, ∀ j ∈ S, i < j → p i < p j

theorem slot_value {n : ℕ} (S : Finset (Fin n)) (p : Fin n → ℝ) (h : PartialIncreasing S p)
    (i : Fin n) : ∃ v : ℝ,
    (∀ j ∈ S, j < i → p j < v) ∧ (∀ j ∈ S, i < j → v < p j) := by
  classical
  let L := (S.filter (fun j => j < i)).image p
  let U := (S.filter (fun j => i < j)).image p
  have hl (j : Fin n) (hj : j ∈ S) (hji : j < i) : p j ∈ L := mem_image.mpr ⟨j,mem_filter.mpr ⟨hj,hji⟩,rfl⟩
  have hu (j : Fin n) (hj : j ∈ S) (hij : i < j) : p j ∈ U := mem_image.mpr ⟨j,mem_filter.mpr ⟨hj,hij⟩,rfl⟩
  by_cases hL : L.Nonempty
  · by_cases hU : U.Nonempty
    · have hlt : L.max' hL < U.min' hU := by
        obtain ⟨j,hj,hj'⟩ := mem_image.mp (max'_mem L hL)
        obtain ⟨k,hk,hk'⟩ := mem_image.mp (min'_mem U hU)
        rw [←hj',←hk']
        exact h j (mem_filter.mp hj).1 k (mem_filter.mp hk).1 ((mem_filter.mp hj).2.trans (mem_filter.mp hk).2)
      refine ⟨(L.max' hL+U.min' hU)/2,?_,?_⟩
      · intro j hj hji
        have := L.le_max' _ (hl j hj hji)
        linarith
      · intro j hj hij
        have := U.min'_le _ (hu j hj hij)
        linarith
    · refine ⟨L.max' hL+1,?_,?_⟩
      · intro j hj hji
        have := L.le_max' _ (hl j hj hji)
        linarith
      · intro j hj hij
        exact (hU ⟨_,hu j hj hij⟩).elim
  · by_cases hU : U.Nonempty
    · refine ⟨U.min' hU-1,?_,?_⟩
      · intro j hj hji
        exact (hL ⟨_,hl j hj hji⟩).elim
      · intro j hj hij
        have := U.min'_le _ (hu j hj hij)
        linarith
    · exact ⟨0,fun j hj hji => (hL ⟨_,hl j hj hji⟩).elim,fun j hj hij => (hU ⟨_,hu j hj hij⟩).elim⟩

theorem extend_partial {n : ℕ} (S : Finset (Fin n)) (p : Fin n → ℝ) (h : PartialIncreasing S p) :
    ∃ f : Fin n → ℝ, StrictMono f ∧ ∀ i ∈ S, f i = p i := by
  classical
  by_cases hS : S = univ
  · refine ⟨p,?_,fun _ _ => rfl⟩
    intro i j hij
    exact h i (by simp [hS]) j (by simp [hS]) hij
  · have he : ∃ i, i ∉ S := by
      by_contra hn
      push Not at hn
      exact hS (eq_univ_of_forall hn)
    obtain ⟨i,hi⟩ := he
    obtain ⟨v,hl,hu⟩ := slot_value S p h i
    let p' := Function.update p i v
    have h' : PartialIncreasing (insert i S) p' := by
      intro j hj k hk hjk
      rcases mem_insert.mp hj with hj'|hj' <;> rcases mem_insert.mp hk with hk'|hk'
      · subst j; subst k; omega
      · subst j
        have hki : k ≠ i := ne_of_gt hjk
        simpa [p',Function.update_of_ne hki] using hu k hk' hjk
      · subst k
        have hji : j ≠ i := ne_of_lt hjk
        simpa [p',Function.update_of_ne hji] using hl j hj' hjk
      · have hji : j ≠ i := fun he => hi (he ▸ hj')
        have hki : k ≠ i := fun he => hi (he ▸ hk')
        simpa [p',Function.update_of_ne hji,Function.update_of_ne hki] using h j hj' k hk' hjk
    obtain ⟨f,hf,hfp⟩ := extend_partial (insert i S) p' h'
    refine ⟨f,hf,?_⟩
    intro j hj
    have hji : j ≠ i := fun he => hi (he ▸ hj)
    simpa [p',Function.update_of_ne hji] using hfp j (mem_insert_of_mem hj)
termination_by n-S.card
decreasing_by
  rw [card_insert_of_notMem hi]
  have hlt : S.card < n := by
    have := card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨subset_univ S,hS⟩)
    simpa using this
  omega

theorem ordered_embedding_extension {m n : ℕ} (e : Fin m → Fin n) (he : StrictMono e)
    (p : Fin m → ℝ) (hp : StrictMono p) :
    ∃ f : Fin n → ℝ, StrictMono f ∧ ∀ i, f (e i) = p i := by
  classical
  let S := univ.image e
  let p' : Fin n → ℝ := fun j => if h : ∃ i, e i = j then p (Classical.choose h) else 0
  have hp' (i : Fin m) : p' (e i) = p i := by
    unfold p'
    rw [dif_pos (show ∃ k, e k = e i from ⟨i,rfl⟩)]
    congr 1
    apply he.injective
    exact Classical.choose_spec (show ∃ k, e k = e i from ⟨i,rfl⟩)
  have hS : PartialIncreasing S p' := by
    intro i hi j hj hij
    obtain ⟨x,_,rfl⟩ := mem_image.mp hi
    obtain ⟨y,_,rfl⟩ := mem_image.mp hj
    rw [hp',hp']
    exact hp (he.lt_iff_lt.mp hij)
  obtain ⟨f,hf,h⟩ := extend_partial S p' hS
  exact ⟨f,hf,fun i => (h _ (mem_image_of_mem _ (mem_univ i))).trans (hp' i)⟩

#print axioms PartialIncreasing
#print axioms slot_value
#print axioms extend_partial
#print axioms ordered_embedding_extension

end TverbergD5
