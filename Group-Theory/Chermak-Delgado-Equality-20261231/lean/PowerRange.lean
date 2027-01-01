import SquareMax
open Subgroup
namespace CD
noncomputable section

/-- Different primes may use different sufficient conditions. -/
def PowerRange (G : Type) [Group G] :=
  ∀ p : ℕ, p.Prime → p^5 ∣ Nat.card G →
    ∀ x : G, (∃ j : ℕ, x^(p^j) = 1) → x^(p^2) = 1

theorem power_range_inherit {G A : Type} [Group G] [Group A]
    (h : PowerRange G) (f : A →* G) (hf : Function.Injective f)
    (dvd : Nat.card A ∣ Nat.card G) : PowerRange A := by
  rintro p hp d x ⟨i,hi⟩
  apply hf
  rw [map_pow,map_one]
  exact h p hp (d.trans dvd) _ ⟨i,by rw [← map_pow,hi,map_one]⟩

theorem power_range_bound {G : Type} [Group G] [Finite G] {p a : ℕ} (hp : p.Prime)
    (sz : Nat.card G = p^a) (h : PowerRange G) (nq : ¬Quaternion G) : Bound G := by
  by_cases ge : 5 ≤ a
  · apply square_exponent hp sz nq
    intro x
    exact h p hp ((pow_dvd_pow p ge).trans sz.symm.dvd) x
      ⟨a,by rw [← sz]; exact pow_card_eq_one'⟩
  apply prime_up_to_fourth hp sz _ nq
  intro q hq dv
  have eq := (Nat.prime_dvd_prime_iff_eq hq hp).mp (hq.dvd_of_dvd_pow
    ((dvd_pow_self q (show 5 ≠ 0 by decide)).trans (dv.trans sz.dvd)))
  subst q
  exact ge ((Nat.pow_le_pow_iff_right hp.one_lt).mp
    (Nat.le_of_dvd (pow_pos hp.pos _) (dv.trans sz.dvd)))

theorem nilpotent_power_range (G : Type) [Group G] [Finite G] [Group.IsNilpotent G]
    (free : PowerRange G) (nq : ¬Quaternion G) : Bound G := by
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
    have fb : PowerRange B := power_range_inherit free
      (e.toMonoidHom.comp (MonoidHom.inr A B))
      (e.injective.comp (fun _ _ he => congrArg Prod.snd he))
      (prod.symm ▸ dvd_mul_left _ _)
    have fa : PowerRange A := power_range_inherit free
      (e.toMonoidHom.comp (MonoidHom.inl A B))
      (e.injective.comp (fun _ _ he => congrArg Prod.fst he))
      (prod.symm ▸ dvd_mul_right _ _)
    by_cases eb : Nat.card B = 1
    · rw [eb,mul_one,ca] at prod
      exact power_range_bound hp prod free nq
    have hb := ih (Nat.card B) (sm.trans_eq hn) B fb (fun q => odd (quat_even q)) rfl
    unfold Bound
    rw [← target_iso e,← delta_iso e]
    by_cases qa : Quaternion A
    · have pos := Nat.card_pos (α := B)
      exact q_prod_bound cp qa (by omega) hb
    exact prod_bound cp (power_range_bound hp ca fa qa) hb

def LargeResidual (G : Type) [Group G] [Finite G] :=
  Residual G ∧ ∀ p a : ℕ, p.Prime → Nat.card G = p^a →
    ∃ X : Subgroup G, IsCyclic X ∧ Maximal X ∧ p^2 < Nat.card X

theorem large_residual_question_one :
    (∀ (G : Type) [Group G] [Finite G], ¬Quaternion G → Bound G) ↔
    (∀ (G : Type) [Group G] [Finite G], LargeResidual G → Bound G) := by
  rw [residual_question_one]
  constructor
  · exact fun h G _ _ hr => h G hr.1
  intro h G _ _ hr
  by_contra bad
  apply bad
  apply h
  refine ⟨hr,?_⟩
  intro p a hp sz
  by_contra! low
  exact bad (square_max_bound hp sz hr.1.1.1 low)

end
end CD
