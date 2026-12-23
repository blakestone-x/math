import Bundle
import Scale

/-! Affine directions for arbitrary input parity. With each difference
dividing both slopes, the horizontal and vertical moduli may have
opposite parity. This adapts Transfer.solve and Transfer.bundle. -/
namespace Descent
open Transfer Finset
set_option maxHeartbeats 1200000

def Directions (n B : ℕ) (f : ℕ → ℕ) : Prop :=
  (∀ i < n, f i < B) ∧
  ∀ i < n, ∀ j < n, i ≠ j → f i ≠ f j ∧ (f i : ℤ) - f j ∣ (f j : ℤ)

theorem directions (n : ℕ) : ∃ B : ℕ, ∃ f, Directions n B f := by
  induction n with
  | zero => exact ⟨1, fun _ => 0, by constructor <;> intros <;> omega⟩
  | succ n ih =>
    obtain ⟨B,f,lt,prop⟩ := ih
    let g : ℕ → ℕ := fun i => match i with
      | 0 => 0
      | j+1 => B.factorial + f j
    have pos := Nat.factorial_pos B
    refine ⟨B.factorial+B+1,g,?_,?_⟩
    · rintro (_|i) h
      · simp [g]
      have := lt i (by omega)
      simp only [g]
      omega
    · rintro (_|i) hi (_|j) hj h
      · exact False.elim (h rfl)
      · refine ⟨by simp only [g];omega,?_⟩
        rw [show g 0=0 from rfl,Nat.cast_zero,zero_sub,neg_dvd]
      · exact ⟨by simp only [g];omega, dvd_zero _⟩
      have a := lt i (by omega)
      have b := lt j (by omega)
      obtain ⟨ne,dv⟩ := prop i (by omega) j (by omega) (by omega)
      have big : (f i:ℤ)-f j ∣ (B.factorial:ℤ) := by
        rw [← Int.natAbs_dvd_natAbs,Int.natAbs_natCast]
        exact Nat.dvd_factorial (by omega) (by omega)
      simp only [g,Nat.cast_add,add_sub_add_left_eq_sub]
      exact ⟨by omega,dvd_add big dv⟩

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
    (hd : i-j ∣ j) (hc : IsCoprime (i-j) p)
    (hh : p + 2*(n*(p-q)) ≤ 2*H) (s z : ℤ) :
    ∃ x y : ℤ, |x| ≤ H ∧ |y| ≤ H ∧ q ∣ x+y-s ∧ p ∣ i*x+j*y-z := by
  obtain ⟨a,b,hab⟩ := hc
  obtain ⟨c,hc⟩ := hd
  obtain ⟨m,l,hm,hl⟩ := centeredDigit s q hq
  obtain ⟨x,t,hx,ht⟩ := centeredDigit (a*(z-j*m)) p hp
  have hy : 2* |m-x| ≤ p+q := by linarith [abs_sub m x]
  obtain ⟨k,hk,hky⟩ := carryDigit (m-x) p q hq hy
  let w := c*(q-p)*k
  have hmod : (i-j)*w = j*(q-p)*k := by
    unfold w
    linear_combination -(q-p)*k*hc
  have hc' : |c| ≤ n := by
    calc
      |c| ≤ |i-j| * |c| := le_mul_of_one_le_left (abs_nonneg c)
        (Int.one_le_abs (sub_ne_zero.mpr hne))
      _ = |j| := by rw [← abs_mul, ← hc]
      _ ≤ n := hj
  have hw : |w| ≤ n*(p-q) := by
    unfold w
    rw [abs_mul,abs_mul,abs_sub_comm q p,abs_of_nonneg (by omega : 0 ≤ p-q)]
    exact (mul_le_of_le_one_right (by have := abs_nonneg c; exact mul_nonneg this (by omega)) hk).trans
      (mul_le_mul_of_nonneg_right hc' (by omega))
  have ha : |p-q| = p-q := abs_of_nonneg (by omega)
  refine ⟨x+w, (m-x-q*k)-w, ?_, ?_, ⟨l-k,?_⟩, ⟨(i-j)*t-b*(z-j*m)-j*k,?_⟩⟩
  · linarith [abs_add_le x w]
  · linarith [abs_sub (m-x-q*k) w]
  · linear_combination hl
  · linear_combination (i-j)*ht + (z-j*m)*hab + hmod

theorem solveAny (n q L i j : ℕ) (hq : 0 < q) (hpos : 0 < L) (hL : n.factorial.Coprime (q+L))
    (hdiv : (i:ℤ)-j ∣ (j:ℤ)) (hi : i < n) (hj : j < n) (hn : i ≠ j)
    (s : ZMod q) (z : ZMod (q+L)) :
    ∃ x y : ℤ, |x| ≤ height n q L ∧ |y| ≤ height n q L ∧
      (x : ZMod q) + y = s ∧
      (↑((i:ℤ)*x) : ZMod (q+L)) + ↑((j:ℤ)*y) = z := by
  have hd : ((i:ℤ)-j).natAbs ∣ n.factorial := by
    exact Nat.dvd_factorial (by omega) (by omega)
  have hc : IsCoprime ((i:ℤ)-j) (↑(q+L) : ℤ) := by
    rw [Int.isCoprime_iff_nat_coprime, Int.natAbs_natCast]
    exact hL.of_dvd_left hd
  obtain ⟨s,rfl⟩ := ZMod.intCast_surjective s
  obtain ⟨z,rfl⟩ := ZMod.intCast_surjective z
  obtain ⟨x,y,hx,hy,hs,hz⟩ := linePair (↑(q+L)) q i j (height n q L) n
    (by omega) (by omega) (by omega) (by rw [abs_of_nonneg (by omega)]; omega) (by omega) hdiv hc
    (by unfold height; rw [Nat.cast_add,add_sub_cancel_left,add_mul,one_mul]; omega) s z
  refine ⟨x,y,hx,hy,?_,?_⟩
  · rw [← Int.cast_add, ZMod.intCast_eq_intCast_iff_dvd_sub,← neg_sub]
    exact dvd_neg.mpr hs
  · rw [← Int.cast_add, ZMod.intCast_eq_intCast_iff_dvd_sub,← neg_sub]
    exact dvd_neg.mpr hz

end Descent
