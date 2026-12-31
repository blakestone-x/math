import Avoid.Permutations

open scoped BigOperators
namespace AlmostAvoid
set_option linter.unusedSectionVars false
variable {V P : Type*} [Fintype V] [Fintype P] [DecidableEq V]

-- General successful deletion predicate; upward closure is exactly
-- hereditary avoidance.
variable (ok : P → Finset V → Prop)

noncomputable def witnesses (p : P) (t : ℕ) : Finset (Finset V) := by
  classical
  exact Finset.univ.filter fun D => D.card=t ∧ ok p D

theorem mem_witnesses {p : P} {t : ℕ} {D : Finset V} :
    D ∈ witnesses ok p t ↔ D.card=t ∧ ok p D := by
  classical
  simp [witnesses]

noncomputable def almost (t : ℕ) : Finset P := by
  classical
  exact Finset.univ.filter fun p => ∃ D : Finset V, D.card≤t ∧ ok p D

theorem mem_almost {p : P} {t : ℕ} :
    p ∈ almost ok t ↔ ∃ D : Finset V, D.card≤t ∧ ok p D := by
  classical
  simp [almost]

def Hereditary : Prop := ∀ p D E, D ⊆ E → ok p D → ok p E

theorem exact_extension (h : Hereditary ok) {p : P} {t : ℕ} (ht : t≤Fintype.card V)
    (hp : p ∈ almost ok t) : (witnesses ok p t).Nonempty := by
  obtain ⟨D,hcard,hd⟩ := (mem_almost ok).1 hp
  obtain ⟨E,hDE,_,he⟩ := Finset.exists_subsuperset_card_eq (Finset.subset_univ D) hcard
    (by simpa using ht)
  exact ⟨E,(mem_witnesses ok).2 ⟨he,h p D E hDE hd⟩⟩

theorem replace_deletion {D E : Finset V} (hDE : D ⊆ E)
    (hsmall : D.card < E.card) (hroom : E.card < Fintype.card V) :
    ∃ U : Finset V, D ⊆ U ∧ U.card=E.card ∧ U ≠ E := by
  obtain ⟨f,hf,hfD⟩ := Finset.exists_mem_notMem_of_card_lt_card hsmall
  obtain ⟨e,_,he⟩ := Finset.exists_mem_notMem_of_card_lt_card
    (s := E) (t := Finset.univ) (by simpa using hroom)
  let U := insert e (E.erase f)
  have he' : e ∉ E.erase f := fun hy => he (Finset.mem_of_mem_erase hy)
  refine ⟨U,?_,?_,?_⟩
  · intro x hx
    have hne : x ≠ f := fun h => hfD (h ▸ hx)
    exact Finset.mem_insert_of_mem (Finset.mem_erase.mpr ⟨hne,hDE hx⟩)
  · dsimp [U]
    rw [Finset.card_insert_of_notMem he',Finset.card_erase_of_mem hf]
    have H := Finset.card_pos.mpr ⟨f,hf⟩
    omega
  · intro h
    have H : e ∈ U := Finset.mem_insert_self _ _
    exact he (h ▸ H)

theorem unique_exact_means_unique_atMost (h : Hereditary ok) {p : P} {t : ℕ}
    (ht : t < Fintype.card V) (hcard : (witnesses ok p t).card=1) :
    ∃ E : Finset V, E.card=t ∧ ok p E ∧
      ∀ D : Finset V, D.card≤t → ok p D → D=E := by
  classical
  obtain ⟨E,hE⟩ := Finset.card_eq_one.mp hcard
  have he : E ∈ witnesses ok p t := by rw [hE]; simp
  obtain ⟨hec,heo⟩ := (mem_witnesses ok).1 he
  refine ⟨E,hec,heo,?_⟩
  intro D hc hd
  by_cases hEq : D.card=t
  · have H := (mem_witnesses ok).2 ⟨hEq,hd⟩
    rw [hE] at H
    simpa using H
  · obtain ⟨F,hDF,_,hf⟩ := Finset.exists_subsuperset_card_eq (Finset.subset_univ D) hc
      (by simpa using ht.le)
    have hFgood : F ∈ witnesses ok p t := (mem_witnesses ok).2 ⟨hf,h p D F hDF hd⟩
    have hfE : F=E := by rw [hE] at hFgood; simpa using hFgood
    obtain ⟨U,hDU,hu,hne⟩ := replace_deletion hDF (by omega) (by omega)
    have hUgood : U ∈ witnesses ok p t :=
      (mem_witnesses ok).2 ⟨hu.trans hf,h p D U hDU hd⟩
    have huE : U=E := by rw [hE] at hUgood; simpa using hUgood
    exact (hne (huE.trans hfE.symm)).elim

noncomputable def presentationCount (t : ℕ) : ℕ :=
  ∑ p ∈ almost ok t, (witnesses ok p t).card

noncomputable def badPermutations (t : ℕ) : Finset P := by
  classical
  exact (almost ok t).filter fun p => 2≤(witnesses ok p t).card

noncomputable def badPresentationCount (t : ℕ) : ℕ :=
  ∑ p ∈ badPermutations ok t, (witnesses ok p t).card

theorem fibre_deficit (h : Hereditary ok) {t : ℕ} (ht : t≤Fintype.card V) :
    (almost ok t).card ≤ presentationCount ok t ∧
    (badPermutations ok t).card ≤ presentationCount ok t-(almost ok t).card ∧
    badPresentationCount ok t ≤ 2*(presentationCount ok t-(almost ok t).card) := by
  classical
  have hf (p : P) (hp : p ∈ almost ok t) : 1 ≤ (witnesses ok p t).card :=
    Finset.card_pos.mpr (exact_extension ok h ht hp)
  have hdef : presentationCount ok t = (almost ok t).card +
      ∑ p ∈ almost ok t, ((witnesses ok p t).card-1) := by
    unfold presentationCount
    rw [Finset.card_eq_sum_ones,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro p hp
    have H := hf p hp
    omega
  have hbad : (badPermutations ok t).card ≤
      ∑ p ∈ almost ok t, ((witnesses ok p t).card-1) := by
    rw [badPermutations,Finset.card_filter]
    apply Finset.sum_le_sum
    intro p _
    split <;> omega
  have hbadP : badPresentationCount ok t ≤
      2*∑ p ∈ almost ok t, ((witnesses ok p t).card-1) := by
    rw [badPresentationCount,badPermutations,Finset.sum_filter,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro p _
    split <;> omega
  omega

-- Literal permutation deletion witnesses instantiate the generic transfer.
theorem unique_321_atMost {n t : ℕ} (ht : t<n) (π : Equiv.Perm (Fin n))
    (h : (witnesses (V := Fin n) (@Avoid321After n) π t).card=1) :
    ∃ E : Finset (Fin n), E.card=t ∧ Avoid321After π E ∧
      ∀ D : Finset (Fin n), D.card≤t → Avoid321After π D → D=E :=
  unique_exact_means_unique_atMost (V := Fin n) (P := Equiv.Perm (Fin n)) (@Avoid321After n) (fun _ _ _ h => avoid321_mono h)
    (by simpa using ht) h

end AlmostAvoid

#print axioms AlmostAvoid.mem_witnesses
#print axioms AlmostAvoid.mem_almost
#print axioms AlmostAvoid.exact_extension
#print axioms AlmostAvoid.replace_deletion
#print axioms AlmostAvoid.unique_exact_means_unique_atMost
#print axioms AlmostAvoid.fibre_deficit
#print axioms AlmostAvoid.unique_321_atMost
