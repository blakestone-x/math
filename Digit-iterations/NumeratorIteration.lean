import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Ring

namespace DecimalIteration

/-- Decimal digit appended to an integer numerator prefix `x` with denominator `b`.
If the current numerator is `x / 10^n`, scaling its quotient by `10^(n+1)` gives `10*x/b`. -/
def numeratorOutput (b x : ℕ) : ℕ := (10 * x / b) % 10

/-- The literal scaled integer numerator after `n` steps. -/
def numeratorPrefix (a b : ℕ) : ℕ → ℕ
  | 0 => a
  | n + 1 => let x := numeratorPrefix a b n; 10 * x + numeratorOutput b x

private theorem output_mod (x b : ℕ) (hb : 0 < b) :
    numeratorOutput b x = 10 * (x % b) / b := by
  have h : 10 * x = 10 * (x % b) + b * (10 * (x / b)) := by
    calc
      10 * x = 10 * (x % b + b * (x / b)) := by rw [Nat.mod_add_div]
      _ = _ := by ring
  have hx : 10 * (x % b) / b < 10 := (Nat.div_lt_iff_lt_mul hb).mpr
    (Nat.mul_lt_mul_of_pos_left (Nat.mod_lt x hb) (by decide))
  simp [numeratorOutput, h, Nat.add_mul_div_left _ _ hb, Nat.mod_eq_of_lt hx]

private theorem same_future (a b i j : ℕ) (hb : 0 < b)
    (h : numeratorPrefix a b i % b = numeratorPrefix a b j % b) :
    ∀ n, numeratorPrefix a b (i+n) % b = numeratorPrefix a b (j+n) % b := by
  intro n
  induction n with
  | zero => exact h
  | succ n ih =>
    change (10 * numeratorPrefix a b (i+n) + numeratorOutput b _) % b =
      (10 * numeratorPrefix a b (j+n) + numeratorOutput b _) % b
    simp only [output_mod _ _ hb]
    rw [Nat.add_mod, Nat.add_mod (10 * numeratorPrefix a b (j+n)),
      Nat.mul_mod 10 (numeratorPrefix a b (i+n)), Nat.mul_mod 10 (numeratorPrefix a b (j+n)), ih]
    rw [show numeratorPrefix a b (i.add n) % b = numeratorPrefix a b (j.add n) % b from ih]

/-- For every starting numerator and every positive denominator, the stream of appended digits
is eventually periodic with preperiod plus period at most the initial denominator. -/
theorem numerator_periodic (a b : ℕ) (hb : 0 < b) :
    ∃ pre period : ℕ, 0 < period ∧ pre + period ≤ b ∧ ∀ n : ℕ,
      numeratorOutput b (numeratorPrefix a b (pre+n)) =
        numeratorOutput b (numeratorPrefix a b (pre+period+n)) := by
  let f := fun n => numeratorPrefix a b n % b
  obtain ⟨u, hu, v, hv, hne, h⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (f := f) (s := Finset.range (b+1)) (t := Finset.range b) (by simp)
    (fun n _ => Finset.mem_range.mpr (Nat.mod_lt _ hb))
  have he : ∃ i j : ℕ, i < j ∧ j ≤ b ∧ f i = f j := by
    simp only [Finset.mem_range] at hu hv
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact ⟨u,v,hlt,by omega,h⟩
    · exact ⟨v,u,hgt,by omega,h.symm⟩
  obtain ⟨i,j,hij,hj,heq⟩ := he
  refine ⟨i,j-i,by omega,by omega,?_⟩
  intro n
  rw [show i + (j-i) = j by omega, output_mod _ _ hb, output_mod _ _ hb,
    same_future a b i j hb heq n]

end DecimalIteration
