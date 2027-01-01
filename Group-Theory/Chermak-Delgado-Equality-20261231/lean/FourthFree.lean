import PrimeCube
open Subgroup
namespace CD
noncomputable section

def FourthFree (G : Type) := ∀ p : ℕ, p.Prime → ¬ p^4 ∣ Nat.card G

theorem prime_small {G : Type} [Group G] [Finite G] {p a : ℕ} (hp : p.Prime)
    (size : Nat.card G = p^a) (free : FourthFree G) (nq : ¬Quaternion G) : Bound G := by
  haveI := Fact.mk hp
  have h : a ≤ 3 := by
    by_contra! he
    exact free p hp ((pow_dvd_pow p (show 4 ≤ a by omega)).trans size.symm.dvd)
  interval_cases a
  · haveI := (Nat.card_eq_one_iff_unique.mp (show Nat.card G = 1 by simpa using size)).1
    exact (cyclic_count G).ge
  · haveI : IsCyclic G := isCyclic_of_prime_card (p := p) (by simpa using size)
    exact (cyclic_count G).ge
  · haveI : IsMulCommutative G := ⟨⟨IsPGroup.commutative_of_card_eq_prime_sq size⟩⟩
    exact abelian_classification.1
  exact prime_cube hp size nq

/-- Question 1 for all finite nilpotent groups whose order has no prime fourth power. -/
theorem nilpotent_fourth_free (G : Type) [Group G] [Finite G] [Group.IsNilpotent G]
    (free : FourthFree G) (nq : ¬Quaternion G) : Bound G := by
  generalize hn : Nat.card G = n
  induction n using Nat.strong_induction_on generalizing G with
  | h n ih =>
    by_cases one : Nat.card G = 1
    · haveI := (Nat.card_eq_one_iff_unique.mp one).1
      exact (cyclic_count G).ge
    have pick : ∃ p : ℕ, p.Prime ∧ p ∣ Nat.card G ∧ (2 ∣ Nat.card G → p = 2) := by
      by_cases ev : 2 ∣ Nat.card G
      · exact ⟨2,Nat.prime_two,ev,fun _ => rfl⟩
      exact ⟨_,Nat.minFac_prime one,Nat.minFac_dvd _,fun h => (ev h).elim⟩
    obtain ⟨p,hp,dv,binary⟩ := pick
    obtain ⟨A,B,_,_,_,_,_,⟨e⟩,⟨a,ca⟩,da,cp,sm⟩ := split G p hp dv
    have prod : Nat.card G = Nat.card A * Nat.card B :=
      (Nat.card_congr e.symm.toEquiv).trans (Nat.card_prod _ _)
    have odd : ¬2 ∣ Nat.card B := by
      intro h
      have eq := binary (prod.symm ▸ dvd_mul_of_dvd_right h (Nat.card A))
      exact Nat.prime_two.coprime_iff_not_dvd.mp (cp.of_dvd_left (eq ▸ da : 2 ∣ Nat.card A)) h
    have fb : FourthFree B := fun r hr d =>
      free r hr (prod.symm ▸ dvd_mul_of_dvd_right d (Nat.card A))
    have fa : FourthFree A := fun r hr d =>
      free r hr (prod.symm ▸ dvd_mul_of_dvd_left d (Nat.card B))
    by_cases eb : Nat.card B = 1
    · rw [eb,mul_one,ca] at prod
      exact prime_small hp prod free nq
    have hb := ih (Nat.card B) (sm.trans_eq hn) B fb (fun q => odd (quat_even q)) rfl
    unfold Bound
    rw [← target_iso e,← delta_iso e]
    by_cases qa : Quaternion A
    · have pos := Nat.card_pos (α := B)
      exact q_prod_bound cp qa (by omega) hb
    exact prod_bound cp (prime_small hp ca fa qa) hb

/-- After eliminating prime cubes and their nilpotent products. -/
theorem reduced_question_one :
    (∀ (X : Type) [Group X] [Finite X], ¬Quaternion X → Bound X) ↔
    (∀ (X : Type) [Group X] [Finite X], Narrow X →
      (Group.IsNilpotent X → ¬FourthFree X) → Bound X) := by
  rw [refined_reduction]
  constructor
  · exact fun h X _ _ hx _ => h X hx
  intro h X _ _ hx
  by_contra bad
  apply bad
  apply h X hx
  exact fun _ free => bad (nilpotent_fourth_free X free hx.1.1)
end
end CD
