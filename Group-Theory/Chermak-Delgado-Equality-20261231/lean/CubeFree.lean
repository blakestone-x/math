import Outside
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {p q : ℕ}
def CubeFreeOrder (G : Type) := ∀ r : ℕ, r.Prime → ¬ r^3 ∣ Nat.card G

omit [Finite G] in
theorem cubefree_local (free : CubeFreeOrder G) : LocalGap G := by
  intro Y _ _ f hf r a hr hc na
  haveI := Fact.mk hr
  have le : a ≤ 2 := by
    by_contra! h
    have hd : Nat.card Y ∣ Nat.card G := by
      have he : Nat.card f.range = Nat.card Y := Nat.card_range_of_injective hf
      rw [← he]
      exact f.range.card_subgroup_dvd_card
    exact free r hr ((pow_dvd_pow r (show 3 ≤ a by omega)).trans (hc ▸ hd))
  apply (na _).elim
  interval_cases a
  · haveI := (Nat.card_eq_one_iff_unique.mp (show Nat.card Y = 1 by simpa using hc)).1
    exact ⟨⟨fun _ _ => Subsingleton.elim _ _⟩⟩
  · haveI : IsCyclic Y := isCyclic_of_prime_card (p := r) (by simpa using hc)
    exact ⟨IsCyclic.commutative⟩
  exact ⟨⟨IsPGroup.commutative_of_card_eq_prime_sq hc⟩⟩

theorem cubefree_classification [Group.IsNilpotent G] (free : CubeFreeOrder G) :
    Bound G ∧ (delta G + 1 = target G ↔ IsCyclic G) := by
  have nq : ¬Quaternion G := by
    rintro ⟨e⟩
    apply free 2 Nat.prime_two
    rw [Nat.card_congr e.toEquiv,Eight.card_Q]
    decide
  have np : ¬Pair G := by
    rintro ⟨Y,_,_,_,_,⟨e⟩⟩
    apply free 2 Nat.prime_two
    rw [Nat.card_congr e.toEquiv,Nat.card_prod,Eight.card_Q]
    exact dvd_mul_of_dvd_left (by decide) _
  simpa only [np,or_false] using nilpotent_of_local (cubefree_local free) nq

theorem distinct_cp (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q) : p.Coprime q :=
  hp.coprime_iff_not_dvd.mpr (fun h => ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp h))

omit [Finite G] [Group G] in
theorem square_times_prime_free (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (size : Nat.card G = p^2*q) : CubeFreeOrder G := by
  intro r hr hd
  rw [size] at hd
  by_cases rp : r = p
  · subst r
    have d := ((distinct_cp hp hq ne).pow_left 3).dvd_of_dvd_mul_right hd
    exact (not_le.mpr (pow_lt_pow_right₀ hp.one_lt (show 2 < 3 by decide)))
      (Nat.le_of_dvd (pow_pos hp.pos _) d)
  have d := (((distinct_cp hr hp rp).pow_right 2).pow_left 3).dvd_of_dvd_mul_left hd
  have eq := (Nat.prime_dvd_prime_iff_eq hr hq).mp
    ((show r ∣ r^3 by exact dvd_pow_self r (by decide)).trans d)
  subst r
  have lt : q < q^3 := by simpa using pow_lt_pow_right₀ hq.one_lt (show 1 < 3 by decide)
  exact (not_le.mpr lt) (Nat.le_of_dvd hq.pos d)
end
end CD
