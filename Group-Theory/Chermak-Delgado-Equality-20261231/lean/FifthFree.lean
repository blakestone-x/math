import ZClass
open Subgroup
namespace CD
noncomputable section

def FifthFree (G : Type) := ∀ p : ℕ, p.Prime → ¬ p^5 ∣ Nat.card G

theorem prime_up_to_fourth {G : Type} [Group G] [Finite G] {p a : ℕ} (hp : p.Prime)
    (size : Nat.card G = p^a) (free : FifthFree G) (nq : ¬Quaternion G) : Bound G := by
  haveI := Fact.mk hp
  have h : a ≤ 4 := by
    by_contra! he
    exact free p hp ((pow_dvd_pow p (show 5 ≤ a by omega)).trans size.symm.dvd)
  interval_cases a
  · haveI := (Nat.card_eq_one_iff_unique.mp (show Nat.card G = 1 by simpa using size)).1
    exact (cyclic_count G).ge
  · haveI : IsCyclic G := isCyclic_of_prime_card (p := p) (by simpa using size)
    exact (cyclic_count G).ge
  · haveI : IsMulCommutative G := ⟨⟨IsPGroup.commutative_of_card_eq_prime_sq size⟩⟩
    exact abelian_classification.1
  · exact prime_cube hp size nq
  exact prime_fourth hp size

/-- Question 1 for all finite nilpotent groups whose order has no prime fifth power. -/
theorem nilpotent_fifth_free (G : Type) [Group G] [Finite G] [Group.IsNilpotent G]
    (free : FifthFree G) (nq : ¬Quaternion G) : Bound G := by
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
    have fb : FifthFree B := fun r hr d =>
      free r hr (prod.symm ▸ dvd_mul_of_dvd_right d (Nat.card A))
    have fa : FifthFree A := fun r hr d =>
      free r hr (prod.symm ▸ dvd_mul_of_dvd_left d (Nat.card B))
    by_cases eb : Nat.card B = 1
    · rw [eb,mul_one,ca] at prod
      exact prime_up_to_fourth hp prod free nq
    have hb := ih (Nat.card B) (sm.trans_eq hn) B fb (fun q => odd (quat_even q)) rfl
    unfold Bound
    rw [← target_iso e,← delta_iso e]
    by_cases qa : Quaternion A
    · have pos := Nat.card_pos (α := B)
      exact q_prod_bound cp qa (by omega) hb
    exact prod_bound cp (prime_up_to_fourth hp ca fa qa) hb

def Residual (X : Type) [Group X] [Finite X] :=
  Narrow X ∧ ¬ IsZGroup X ∧ (Group.IsNilpotent X → ¬FifthFree X) ∧
    ∀ p a : ℕ, p.Prime → 2 ≤ a → Nat.card X = p^(a+2) →
      ∀ A : Subgroup X, IsCyclic A → Nat.card A ≠ p^(a+1)

theorem residual_question_one :
    (∀ (X : Type) [Group X] [Finite X], ¬Quaternion X → Bound X) ↔
    (∀ (X : Type) [Group X] [Finite X], Residual X → Bound X) := by
  rw [refined_reduction]
  constructor
  · exact fun h X _ _ hx => h X hx.1
  intro h X _ _ hx
  by_contra bad
  apply bad
  exact h X ⟨hx,fun _ => bad (z_bound X),
    fun _ free => bad (nilpotent_fifth_free X free hx.1.1),
    fun _ _ hp hi sz _ _ ca => bad (cyclic_index_prime hp sz hi ca)⟩
end
end CD
