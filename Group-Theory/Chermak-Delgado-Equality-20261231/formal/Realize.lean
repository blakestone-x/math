import EvenFamily
import Example10
import Residue26
import Example58
import Example122
import Example250
open CD Subgroup
namespace Spectrum
open Census
theorem one : Occurs 1 small := by
  refine ⟨Q,inferInstance,inferInstance,?_,Eight.delta_Q,?_⟩
  · intro _
    have h := abelian_good Q
    rw [Eight.good_Q] at h
    contradiction
  intro q hq dv
  rw [Eight.card_Q] at dv
  exact Or.inl ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).mp
    (hq.dvd_of_dvd_pow (show q ∣ 2^3 from dv)))

theorem powers {k u : ℕ} (lo : 4 ≤ k) (eq : k+6 = 2^u) : NilValue k := by
  by_cases large : 9 ≤ u
  · have d : 512 ∣ k+6 := eq.symm ▸ Nat.pow_dvd_pow 2 large
    obtain ⟨a,ha⟩ := d
    exact block (by omega : 0 < a) ha
  have l : 4 ≤ u := by
    by_contra! h
    have lt := Nat.pow_le_pow_right (by decide : 0 < 2) (show u ≤ 3 by omega)
    omega
  haveI : Fact (9 ∣ 9) := ⟨dvd_refl _⟩
  interval_cases u <;> norm_num at eq
  · letI := Example10.structureTable
    exact (show k = 10 by omega).symm ▸ nil_power Nat.prime_two (.inl rfl)
      (show Nat.card Example10.T = 2^4 from cardLetter _) Example10.noncomm Example10.deficit
  · exact (show k = 26 by omega).symm ▸ nil_power (by decide : Nat.Prime 3) (.inr rfl)
      (show Nat.card Residue26.T = 3^6 by
        rw [show Nat.card Residue26.T = 9*9*Nat.card (Cyc 9) from twSize _,cardC]; decide)
      (by intro h; have t := abelian_good Residue26.T; rw [Residue26.maximizing] at t; contradiction)
      Residue26.deficit
  · letI := Example58.structureTable
    exact (show k = 58 by omega).symm ▸ nil_power Nat.prime_two (.inl rfl)
      (show Nat.card Example58.T = 2^6 from cardLetter _) Example58.noncomm Example58.deficit
  · letI := Example122.structureTable
    exact (show k = 122 by omega).symm ▸ nil_power Nat.prime_two (.inl rfl)
      (show Nat.card Example122.T = 2^6 from cardLetter _) Example122.noncomm Example122.deficit
  letI := Example250.structureTable
  exact (show k = 250 by omega).symm ▸ nil_power Nat.prime_two (.inl rfl)
      (show Nat.card Example250.T = 2^6 from cardLetter _) Example250.noncomm Example250.deficit

/-- Every even value at least four has a nilpotent witness on the same two primes. -/
theorem even_nilpotent (k : ℕ) (lo : 4 ≤ k) (ev : k % 2 = 0) : NilValue k := by
  obtain ⟨u,r,⟨t,ht⟩,eq⟩ := Nat.exists_eq_two_pow_mul_odd (by omega : k+6 ≠ 0)
  cases u with
  | zero => simp at eq; omega
  | succ u =>
    by_cases z : t = 0
    · rw [ht,z] at eq
      simp only [mul_zero,zero_add,mul_one] at eq
      exact powers lo eq
    by_cases o : t = 1
    · rw [ht,o] at eq
      have d : 3 ∣ k+6 := ⟨2^(u+1),by rw [eq]; ring⟩
      rw [show k = 3*(k/3) by omega]
      exact times_three _ (by omega)
    refine from_three (pow_pos (by decide : 0 < 2) u) (by omega : 0 < t-1) ?_
    rw [eq,pow_succ,ht,show 4*(t-1)+6 = 2*(2*t+1) by omega]
    ring

/-- All allowed nonabelian values, using no primes other than 2 and 3. -/
theorem realize (k : ℕ) (h : k = 1 ∨ 4 ≤ k) : Occurs k small := by
  rcases h with rfl|lo
  · exact one
  by_cases odd : k % 2 = 1
  · rw [show k = 2*((k-5)/2+1)+3 by omega]
    exact odd_family _
  exact (even_nilpotent k lo (by omega)).occurs

theorem fixed_suffices (π : ℕ → Prop) (p2 : π 2) (p3 : π 3)
    (k : ℕ) (hk : k = 1 ∨ 4 ≤ k) : Occurs k π := by
  obtain ⟨G,g,f,n,d,s⟩ := realize k hk
  refine ⟨G,g,f,n,d,?_⟩
  intro q hq dq
  rcases s q hq dq with rfl|rfl
  · exact p2
  exact p3

theorem question_five : ∀ k : ℕ, 4 ≤ k → ∃ (G : Type) (_ : Group G) (_ : Finite G),
    ¬IsMulCommutative G ∧ delta G = k := by
  intro k hk
  obtain ⟨G,g,f,n,d,_⟩ := realize k (.inr hk)
  exact ⟨G,g,f,n,d⟩

theorem printed_question_five : ∃ m : ℕ, 0 < m ∧ ∀ k : ℕ, m ≤ k →
    ∃ (G : Type) (_ : Group G) (_ : Finite G), ¬IsMulCommutative G ∧ delta G = m := by
  obtain ⟨G,g,f,n,d,_⟩ := one
  exact ⟨1,by decide,fun _ _ => ⟨G,g,f,n,d⟩⟩
end Spectrum
