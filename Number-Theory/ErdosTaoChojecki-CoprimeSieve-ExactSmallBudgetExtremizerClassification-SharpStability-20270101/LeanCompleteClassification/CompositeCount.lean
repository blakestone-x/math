import ExactDichotomy
open scoped BigOperators
open Finset
namespace Erdos783
noncomputable section
def primesBelowRoot (N:ℕ) : Finset ℕ :=
  (range (N+1)).filter (fun p => Nat.Prime p ∧ p*p≤N)
theorem largeComposite_card (A:Finset ℕ) (N:ℕ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b)
    (hp : ∀ a∈A, 2≤a ∧ a≤N) :
    (largeComposite A N).card ≤ (primesBelowRoot N).card := by
  apply card_le_card_of_injOn Nat.minFac
  · intro a ha
    have haA := (mem_filter.1 ha).1
    have hna := (mem_filter.1 ha).2.1
    have ha2 := (hp a haA).1
    have haN := (hp a haA).2
    have hprim := Nat.minFac_prime (by omega : a≠1)
    have hle := Nat.minFac_le (by omega : 0<a)
    have hsq := Nat.minFac_sq_le_self (by omega : 0<a) hna
    exact mem_filter.2 ⟨mem_range.2 (by omega),hprim,by simpa [pow_two] using hsq.trans haN⟩
  · intro a ha b hb H
    by_contra! hne
    have haA := (mem_filter.1 ha).1
    have hbA := (mem_filter.1 hb).1
    have hh := h a haA b hbA hne
    have hd : a.minFac ∣ Nat.gcd a b := Nat.dvd_gcd (Nat.minFac_dvd a) (H ▸ Nat.minFac_dvd b)
    rw [hh] at hd
    have hprime := Nat.minFac_prime (by have := (hp a haA).1; omega : a≠1)
    exact hprime.ne_one (Nat.dvd_one.1 hd)
theorem largeComposite_mass_bound (A:Finset ℕ) (N:ℕ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b)
    (hp : ∀ a∈A, 2≤a ∧ a≤N) (hN:0<N) :
    mass (largeComposite A N) ≤ ((primesBelowRoot N).card:ℝ)/Real.sqrt N := by
  have hcard := largeComposite_card A N h hp
  have hs : 0<Real.sqrt (N:ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hN)
  unfold mass
  calc
    _ ≤ ∑ a ∈ largeComposite A N, (Real.sqrt N)⁻¹ := by
      apply sum_le_sum
      intro a ha
      apply inv_anti₀ hs
      have hh : (N:ℝ)<(a:ℝ)^2 := by
        rw [pow_two]
        exact_mod_cast (mem_filter.1 ha).2.2
      nlinarith [Real.sq_sqrt (show 0≤(N:ℝ) by positivity), Real.sqrt_nonneg (N:ℝ)]
    _ ≤ _ := by
      rw [sum_const,nsmul_eq_mul,←div_eq_mul_inv]
      exact div_le_div_of_nonneg_right (by exact_mod_cast hcard) hs.le
end
end Erdos783

#print axioms Erdos783.primesBelowRoot
#print axioms Erdos783.largeComposite_card
#print axioms Erdos783.largeComposite_mass_bound
