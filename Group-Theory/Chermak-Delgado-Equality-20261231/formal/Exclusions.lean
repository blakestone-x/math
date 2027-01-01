import FourthLow
open CD Subgroup
namespace Spectrum
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G]

theorem small_order (na : ¬IsMulCommutative G) (nq : ¬ Quaternion G)
    (low : delta G ≤ 4) : ∃ p : ℕ, p.Prime ∧ Nat.card G = p^3 ∧ 3 ≤ delta G := by
  have bound : target G - 1 ≤ delta G := (divisor_bound_iff G).mpr nq
  have hi : 1 < Nat.card G := by
    have pos : 0 < Nat.card G := Nat.card_pos
    by_contra! h
    haveI := (Nat.card_eq_one_iff_unique.mp (show Nat.card G = 1 by omega)).1
    exact na ⟨⟨fun _ _ => Subsingleton.elim _ _⟩⟩
  obtain ⟨p,hp,dv⟩ := Nat.exists_prime_and_dvd hi.ne'
  obtain ⟨a,q,co,eq⟩ := Nat.exists_eq_pow_mul_and_not_dvd (by omega : Nat.card G ≠ 0) p hp.ne_one
  have ha : 0 < a := by
    by_contra! h
    rw [eq,show a = 0 by omega,pow_zero,one_mul] at dv
    exact co dv
  have cp := (hp.coprime_iff_not_dvd.mpr co).pow_left a
  have tau_eq : target G = (a+1) * tau q := by
    unfold target tau
    rw [eq,cp.card_divisors_mul]
    exact congrArg (· * tau q) (tau_prime_pow hp a)
  have q1 : q = 1 := by
    by_contra ne
    have hq : 1 < q := by
      have nz : q ≠ 0 := fun e => co (e.symm ▸ dvd_zero _)
      omega
    have tt := tau_at_least_two hq
    have up : (a+1) * tau q ≤ 5 := by omega
    have aa : a = 1 := by nlinarith
    have prime : q.Prime := by
      by_contra n
      have := tau_at_least_three hq n
      rw [aa] at up
      omega
    have pq : p ≠ q := fun e => co (e ▸ dvd_refl _)
    rw [aa,pow_one] at eq
    have pair : PQ G := by
      rcases lt_or_gt_of_ne pq with h|h
      · exact ⟨p,q,hp,prime,h,eq⟩
      exact ⟨q,p,prime,hp,h,eq.trans (mul_comm _ _)⟩
    have sg := pq_strict pair (fun _ => na ⟨IsCyclic.commutative⟩)
    rw [aa] at tau_eq
    omega
  rw [q1,mul_one] at eq
  unfold target at bound
  rw [eq,tau_prime_pow hp] at bound
  haveI := Fact.mk hp
  have up : a ≤ 4 := by omega
  interval_cases a
  · haveI : IsCyclic G := isCyclic_of_prime_card (p := p) (by simpa using eq)
    exact (na ⟨IsCyclic.commutative⟩).elim
  · exact (na ⟨⟨IsPGroup.commutative_of_card_eq_prime_sq eq⟩⟩).elim
  · exact ⟨p,hp,eq,by omega⟩
  have := fourth_low hp eq na
  omega

theorem low_cases (na : ¬IsMulCommutative G) (low : delta G ≤ 4) :
    (delta G = 1 ∧ Quaternion G ∧ Nat.card G = 8) ∨ (delta G = 4 ∧ Nat.card G = 27) := by
  by_cases h : Quaternion G
  · obtain ⟨e⟩ := h
    exact .inl ⟨(delta_iso e).trans Eight.delta_Q,⟨e⟩,(Nat.card_congr e.toEquiv).trans Eight.card_Q⟩
  obtain ⟨p,hp,size,high⟩ := small_order na h low
  obtain ⟨hd,h3⟩ := cube_low hp size na (by omega) low
  exact .inr ⟨hd,by rw [size,h3]; decide⟩

theorem allowed (na : ¬IsMulCommutative G) : delta G = 1 ∨ 4 ≤ delta G := by
  by_cases h : delta G ≤ 4
  · rcases low_cases na h with a|b
    · exact .inl a.1
    exact .inr b.1.ge
  omega

theorem needs (π : ℕ → Prop) (o : Occurs 1 π) (f : Occurs 4 π) : π 2 ∧ π 3 := by
  obtain ⟨A,gA,fA,a,d,s⟩ := o
  obtain ⟨B,gB,fB,b,e,t⟩ := f
  have ca := low_cases a (by omega)
  have cb := low_cases b (by omega)
  have a8 : Nat.card A = 8 := by rcases ca with h|h; exact h.2.2; omega
  have b27 : Nat.card B = 27 := by rcases cb with h|h; omega; exact h.2
  exact ⟨s 2 Nat.prime_two (by rw [a8]; decide),t 3 (by decide) (by rw [b27]; decide)⟩
end
end Spectrum
