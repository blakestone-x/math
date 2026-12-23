import Mathlib.RingTheory.Int.Basic
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Two centered slopes. We use the digit centering from Lewis.OrdPair,
then correct the carry without disturbing either congruence. -/
namespace Transfer

private theorem centeredDigit (s r : ℤ) (hr : 0 < r) :
    ∃ x k : ℤ, 2* |x| ≤ r ∧ x = s + r*k := by
  have h := Int.emod_add_mul_ediv s r
  have h₀ := Int.emod_nonneg s hr.ne'
  have h₁ := Int.emod_lt_of_pos s hr
  by_cases hm : 2*(s%r) ≤ r
  · refine ⟨s%r, -(s/r), ?_, ?_⟩
    · rw [abs_of_nonneg h₀]
      exact hm
    · linear_combination h
  · refine ⟨s%r-r, -(s/r)-1, ?_, ?_⟩
    · rw [abs_of_neg (by omega : s%r-r < 0)]
      omega
    · linear_combination h

private theorem carryDigit (y p r : ℤ) (hr : 0 < r) (hh : 2* |y| ≤ p+r) :
    ∃ k : ℤ, |k| ≤ 1 ∧ 2* |y-r*k| ≤ r+|p-r| := by
  have hm := le_abs_self y
  have hn := neg_le_abs y
  have hp := le_abs_self (p-r)
  have hz := abs_nonneg (p-r)
  by_cases h : r < 2*y
  · refine ⟨1, by decide, ?_⟩
    rw [mul_one, abs_eq_max_neg]
    omega
  by_cases h' : 2*y < -r
  · refine ⟨-1, by decide, ?_⟩
    rw [mul_neg_one, abs_eq_max_neg]
    omega
  · refine ⟨0, by decide, ?_⟩
    rw [mul_zero, abs_eq_max_neg]
    omega

private theorem linePair (p q i j H n : ℤ) (hp : 0 < p) (hq : 0 < q) (hle : q ≤ p)
    (hj : |j| ≤ n) (hne : i ≠ j)
    (hd : i-j ∣ p-q) (hc : IsCoprime (i-j) p)
    (hh : p + 2*(n*(p-q)) ≤ 2*H) (s z : ℤ) :
    ∃ x y : ℤ, |x| ≤ H ∧ |y| ≤ H ∧ q ∣ x+y-s ∧ p ∣ i*x+j*y-z := by
  obtain ⟨a,b,hab⟩ := hc
  obtain ⟨c,hc⟩ := hd
  obtain ⟨m,l,hm,hl⟩ := centeredDigit s q hq
  obtain ⟨x,t,hx,ht⟩ := centeredDigit (a*(z-j*m)) p hp
  have hy : 2* |m-x| ≤ p+q := by linarith [abs_sub m x]
  obtain ⟨k,hk,hky⟩ := carryDigit (m-x) p q hq hy
  let w := -j*c*k
  have hmod : (i-j)*w = j*(q-p)*k := by
    unfold w
    linear_combination j*k*hc
  have hc' : |c| ≤ p-q := by
    calc
      |c| ≤ |i-j| * |c| := le_mul_of_one_le_left (abs_nonneg c)
        (Int.one_le_abs (sub_ne_zero.mpr hne))
      _ = p-q := by rw [← abs_mul, ← hc, abs_of_nonneg (by omega)]
  have hw : |w| ≤ n*(p-q) := by
    unfold w
    rw [abs_mul, abs_mul, abs_neg]
    exact (mul_le_of_le_one_right (by positivity) hk).trans
      (mul_le_mul hj hc' (abs_nonneg _) ((abs_nonneg _).trans hj))
  have ha : |p-q| = p-q := abs_of_nonneg (by omega)
  refine ⟨x+w, (m-x-q*k)-w, ?_, ?_, ⟨l-k,?_⟩, ⟨(i-j)*t-b*(z-j*m)-j*k,?_⟩⟩
  · linarith [abs_add_le x w]
  · linarith [abs_sub (m-x-q*k) w]
  · linear_combination hl
  · linear_combination (i-j)*ht + (z-j*m)*hab + hmod

def height (n q L : ℕ) : ℤ := (q : ℤ)/2 + (n+1:ℤ)*L

theorem solve (n q L i j : ℕ) (hq : 0 < q) (hpos : 0 < L) (hL : n.factorial ∣ L)
    (hp : L.Coprime (q+L)) (hi : i < n) (hj : j < n) (hn : i ≠ j)
    (s : ZMod q) (z : ZMod (q+L)) :
    ∃ x y : ℤ, |x| ≤ height n q L ∧ |y| ≤ height n q L ∧
      (x : ZMod q) + y = s ∧
      (↑((i:ℤ)*x) : ZMod (q+L)) + ↑((j:ℤ)*y) = z := by
  have hd : ((i:ℤ)-j).natAbs ∣ L := by
    apply dvd_trans _ hL
    exact Nat.dvd_factorial (by omega) (by omega)
  have hc : IsCoprime ((i:ℤ)-j) (↑(q+L) : ℤ) := by
    rw [Int.isCoprime_iff_nat_coprime, Int.natAbs_natCast]
    exact hp.of_dvd_left hd
  have hdd : (i:ℤ)-j ∣ (↑(q+L) : ℤ) - q := by
    rw [Nat.cast_add,add_sub_cancel_left,← Int.natAbs_dvd_natAbs,Int.natAbs_natCast]
    exact hd
  obtain ⟨s,rfl⟩ := ZMod.intCast_surjective s
  obtain ⟨z,rfl⟩ := ZMod.intCast_surjective z
  obtain ⟨x,y,hx,hy,hs,hz⟩ := linePair (↑(q+L)) q i j (height n q L) n
    (by omega) (by omega) (by omega) (by rw [abs_of_nonneg (by omega)]; omega) (by omega) hdd hc
    (by unfold height; rw [Nat.cast_add,add_sub_cancel_left,add_mul,one_mul]; omega) s z
  refine ⟨x,y,hx,hy,?_,?_⟩
  · rw [← Int.cast_add, ZMod.intCast_eq_intCast_iff_dvd_sub,← neg_sub]
    exact dvd_neg.mpr hs
  · rw [← Int.cast_add, ZMod.intCast_eq_intCast_iff_dvd_sub,← neg_sub]
    exact dvd_neg.mpr hz

#print axioms solve
end Transfer
