import ETP3.Power
open scoped BigOperators
namespace ETP3
noncomputable section
open Classical
/-- Any large prime of an anchor in a nontrivial power product must occur twice. -/
theorem large_prime_square {S : Finset ℕ} {m a t p : ℕ}
    (hm : 2≤m) (ha : 0<a) (hs : PowerAnchor S m a)
    (hinterval : ∀ j ∈ S, j ≤ a+t) (hp : p.Prime) (hpa : p ∣ a) (hlt : t<p) :
    p^2 ∣ a := by
  obtain ⟨U,hU,haU,_,hmin,hpow⟩ := hs
  have hpos : ∀ i ∈ U, i ≠ 0 := fun i hi => by have := hmin i hi; omega
  have hprod : (∏ i ∈ U,i) ≠ 0 := Finset.prod_ne_zero_iff.mpr hpos
  have hdiv := (isPower_iff_factorization_dvd hprod (by omega)).1 hpow p
  rw [Nat.factorization_prod_apply hpos, Finset.sum_eq_single a] at hdiv
  · have hval := hp.factorization_pos_of_dvd (by omega : a≠0) hpa
    obtain ⟨k,hk⟩ := hdiv
    have hkpos : 0<k := by
      by_contra! hh
      have hk0 : k=0 := by omega
      rw [hk0, mul_zero] at hk
      omega
    exact (hp.pow_dvd_iff_le_factorization (by omega : a≠0)).2 (by nlinarith)
  · intro j hj hne
    apply Nat.factorization_eq_zero_of_not_dvd
    intro hpj
    have hpd : p ∣ j-a := Nat.dvd_sub hpj hpa
    have hjgt : a<j := lt_of_le_of_ne (hmin j hj) (Ne.symm hne)
    have hgap : j-a ≤ t := by have := hinterval j (hU hj); omega
    have hle := Nat.le_of_dvd (by omega : 0<j-a) hpd
    omega
  · exact fun h => (h haU).elim
/-- Exact finite smoothness-or-large-square alternative, uniform in the modulus. -/
theorem anchor_smooth_or_large_square {S : Finset ℕ} {m a t y : ℕ}
    (hm : 2≤m) (ha : 0<a) (hs : PowerAnchor S m a)
    (hinterval : ∀ j ∈ S, j ≤ a+t) (hyt : t≤y) :
    (∀ p ∈ a.primeFactors, p≤y) ∨ ∃ p, y<p ∧ p.Prime ∧ p^2∣a := by
  by_cases h : ∀ p ∈ a.primeFactors,p≤y
  · exact Or.inl h
  · push Not at h
    obtain ⟨p,hp,hpy⟩ := h
    have hprime := (Nat.mem_primeFactors.mp hp).1
    have hdiv := (Nat.mem_primeFactors.mp hp).2.1
    exact Or.inr ⟨p,hpy,hprime,large_prime_square hm ha hs hinterval hprime hdiv (lt_of_le_of_lt hyt hpy)⟩
/-- Literal finite exceptional set and its uniform union-bound count. -/
def LargeSquare (X y : ℕ) : Finset ℕ := (Finset.Icc 1 X).filter fun n =>
  ∃ p, y<p ∧ p.Prime ∧ p^2∣n
theorem largeSquare_card (X y : ℕ) :
    (LargeSquare X y).card ≤ ∑ p ∈ Finset.Icc (y+1) X, X / p^2 := by
  have hsub : LargeSquare X y ⊆ (Finset.Icc (y+1) X).biUnion
      (fun p => (Finset.range (X+1)).filter (fun n => n≠0 ∧ p^2∣n)) := by
    intro n hn
    obtain ⟨hnX,p,hpy,hp,hdiv⟩ := Finset.mem_filter.mp hn
    have hnI := Finset.mem_Icc.mp hnX
    have hpX : p≤X := by
      have hp2 := Nat.le_of_dvd (show 0<n by omega) hdiv
      have hp1 := hp.two_le
      nlinarith
    exact Finset.mem_biUnion.mpr ⟨p,Finset.mem_Icc.mpr ⟨by omega,hpX⟩,
      Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),by omega,hdiv⟩⟩
  apply (Finset.card_le_card hsub).trans
  exact Finset.card_biUnion_le.trans (Finset.sum_le_sum fun p _ => (Nat.card_multiples' X (p^2)).le)
end
end ETP3

#print axioms ETP3.large_prime_square
#print axioms ETP3.anchor_smooth_or_large_square
#print axioms ETP3.LargeSquare
#print axioms ETP3.largeSquare_card
