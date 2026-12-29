import Mathlib.Tactic
namespace BroomBoundary
open Finset

def difference (w : ℕ → ℤ) (r : ℕ) : ℤ := w (r+1)-w r

def weight (n r : ℕ) : ℤ := ∏ i ∈ range n, ((r:ℤ)+(i:ℤ)+1)

theorem weight_zero (r : ℕ) : weight 0 r = 1 := by simp [weight]
theorem weight_succ (n r : ℕ) :
    weight (n+1) r = weight n r * ((r:ℤ)+(n:ℤ)+1) := by
  simp [weight,Finset.prod_range_succ]

theorem weight_pos (n r : ℕ) : 0 < weight n r := by
  unfold weight
  apply Finset.prod_pos
  intro i hi
  positivity

theorem weight_diff_succ (n r : ℕ) :
    difference (weight (n+1)) r =
      ((r:ℤ)+(n:ℤ)+2)*difference (weight n) r + weight n r := by
  simp only [difference,weight_succ,Nat.cast_add,Nat.cast_one]
  ring

theorem weight_diff_nonneg (n r : ℕ) : 0 ≤ difference (weight n) r := by
  induction n with
  | zero => simp [difference,weight_zero]
  | succ n ih =>
    rw [weight_diff_succ]
    have hw := weight_pos n r
    positivity

theorem weight_diff_pos (n r : ℕ) (hn : 0 < n) :
    0 < difference (weight n) r := by
  cases n with
  | zero => omega
  | succ n =>
    rw [weight_diff_succ]
    have h := weight_diff_nonneg n r
    have hw := weight_pos n r
    positivity

theorem weight_second_succ (n r : ℕ) :
    difference (weight (n+1)) (r+1) - difference (weight (n+1)) r =
      ((r:ℤ)+(n:ℤ)+3) *
        (difference (weight n) (r+1) - difference (weight n) r) +
      2 * difference (weight n) r := by
  rw [weight_diff_succ n (r+1),weight_diff_succ n r]
  push_cast
  unfold difference
  ring

theorem weight_convex (n r : ℕ) :
    difference (weight n) r ≤ difference (weight n) (r+1) := by
  induction n with
  | zero => simp [difference,weight_zero]
  | succ n ih =>
    have h1 : 0 ≤ difference (weight n) (r+1) - difference (weight n) r := by omega
    have h2 := weight_diff_nonneg n r
    have h3 : 0 ≤ ((r:ℤ)+(n:ℤ)+3) *
        (difference (weight n) (r+1)-difference (weight n) r) := by positivity
    have he := weight_second_succ n r
    omega

theorem weight_ratio (n r : ℕ) :
    ((r:ℤ)+1)*weight n (r+1) = ((r:ℤ)+(n:ℤ)+1)*weight n r := by
  induction n with
  | zero => simp [weight_zero]
  | succ n ih =>
    simp only [weight_succ,Nat.cast_add,Nat.cast_one]
    rw [← mul_assoc,ih]
    ring

theorem weight_slope (n : ℕ) :
    3*difference (weight n) 2 = (n:ℤ)*weight n 2 := by
  have h := weight_ratio n 2
  norm_num at h
  unfold difference
  linarith

def oddCoeff (w : ℕ → ℤ) (m : ℕ) : ℤ :=
  ∑ k ∈ range (2*m), (-1:ℤ)^k * w (k+2)

def alt (w : ℕ → ℤ) (m : ℕ) : ℤ :=
  ∑ k ∈ range (2*m+1), (-1:ℤ)^k * w (k+2)

def evenCoeff (w : ℕ → ℤ) (m : ℕ) : ℤ :=
  ∑ k ∈ range (2*m+1), (-1:ℤ)^k * w (k+2) * (2*(m:ℤ)-(k:ℤ)-1)

theorem sign_even (m : ℕ) : (-1:ℤ)^(2*m) = 1 := by
  rw [pow_mul]
  norm_num
theorem sign_odd (m : ℕ) : (-1:ℤ)^(2*m+1) = -1 := by
  rw [pow_succ,sign_even]
  norm_num
theorem sign_next_even (m : ℕ) : (-1:ℤ)^(2*m+2) = 1 := by
  have h : 2*m+2=2*(m+1) := by omega
  rw [h,sign_even]

theorem odd_rec (w : ℕ → ℤ) (m : ℕ) :
    oddCoeff w (m+1) = oddCoeff w m + w (2*m+2) - w (2*m+3) := by
  unfold oddCoeff
  have h : 2*(m+1)=2*m+1+1 := by omega
  rw [h,Finset.sum_range_succ,Finset.sum_range_succ,sign_even,sign_odd]
  have he : 2*m+1+2=2*m+3 := by omega
  rw [he]
  ring

theorem alt_rec (w : ℕ → ℤ) (m : ℕ) :
    alt w (m+1) = alt w m - w (2*m+3) + w (2*m+4) := by
  unfold alt
  have h : 2*(m+1)+1=2*m+1+1+1 := by omega
  rw [h,Finset.sum_range_succ,Finset.sum_range_succ,sign_odd,show 2*m+1+1=2*m+2 by omega,sign_next_even]
  have he : 2*m+1+2=2*m+3 := by omega
  have he' : 2*m+2+2=2*m+4 := by omega
  rw [he,he']
  ring

theorem even_rec (w : ℕ → ℤ) (m : ℕ) :
    evenCoeff w (m+1) = evenCoeff w m + 2*alt w m - w (2*m+4) := by
  unfold evenCoeff alt
  have h : 2*(m+1)+1=2*m+1+1+1 := by omega
  rw [h,Finset.sum_range_succ,Finset.sum_range_succ,sign_odd,show 2*m+1+1=2*m+2 by omega,sign_next_even]
  have he : 2*m+1+2=2*m+3 := by omega
  have he' : 2*m+2+2=2*m+4 := by omega
  rw [he,he']
  have hsum :
      (∑ k ∈ range (2*m+1), (-1:ℤ)^k * w (k+2) * (2*((m+1:ℕ):ℤ)-(k:ℤ)-1)) =
      (∑ k ∈ range (2*m+1), (-1:ℤ)^k * w (k+2) * (2*(m:ℤ)-(k:ℤ)-1)) +
        2*(∑ k ∈ range (2*m+1), (-1:ℤ)^k * w (k+2)) := by
    rw [Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro k hk
    push_cast
    ring
  rw [hsum]
  push_cast
  ring

theorem odd_negative (w : ℕ → ℤ) (hinc : ∀ r, w r < w (r+1)) (m : ℕ) :
    0 < m → oddCoeff w m < 0 := by
  induction m with
  | zero => omega
  | succ m ih =>
    intro hm
    rw [odd_rec]
    have h := hinc (2*m+2)
    rw [show 2*m+2+1=2*m+3 by omega] at h
    cases m with
    | zero => simp [oddCoeff] at *; omega
    | succ n => have hneg := ih (by omega); omega

theorem alt_bound (w : ℕ → ℤ) (hconv : ∀ r, difference w r ≤ difference w (r+1)) (m : ℕ) :
    2*alt w m ≤ w (2*m+3) + w 2 - difference w 2 := by
  induction m with
  | zero => simp [alt,difference]; omega
  | succ m ih =>
    rw [alt_rec]
    have hc := hconv (2*m+3)
    unfold difference at hc
    rw [show 2*m+3+1+1=2*m+5 by omega, show 2*m+3+1=2*m+4 by omega] at hc
    have h1 : 2*(m+1)+3=2*m+5 := by omega
    rw [h1]
    omega

theorem even_negative (w : ℕ → ℤ) (hpos : 0 < w 2)
    (hconv : ∀ r, difference w r ≤ difference w (r+1))
    (hslope : 3*difference w 2 ≥ 2*w 2) (m : ℕ) :
    evenCoeff w m < 0 := by
  have hmono : Monotone (difference w) := monotone_nat_of_le_succ hconv
  induction m with
  | zero => simp [evenCoeff]; omega
  | succ m ih =>
    rw [even_rec]
    have hb := alt_bound w hconv m
    have hd := hmono (show 2 ≤ 2*m+3 by omega)
    unfold difference at hd hslope hb
    rw [show 2*m+3+1=2*m+4 by omega] at hd
    omega

theorem odd_weight_negative (L m : ℕ) (hL : 2 ≤ L) (hm : 0 < m) :
    oddCoeff (weight (L-1)) m < 0 :=
  odd_negative _ (fun r => by have h := weight_diff_pos (L-1) r (by omega); unfold difference at h; omega) m hm

theorem even_weight_negative (L m : ℕ) (hL : 3 ≤ L) :
    evenCoeff (weight (L-1)) m < 0 := by
  apply even_negative _ (weight_pos _ _) (weight_convex _) _
  have he := weight_slope (L-1)
  have hpos := weight_pos (L-1) 2
  have hn : (2:ℤ) ≤ ((L-1:ℕ):ℤ) := by omega
  nlinarith

theorem weight_mul_factorial (n r : ℕ) :
    weight n r * (r.factorial:ℤ) = ((r+n).factorial:ℤ) := by
  induction n with
  | zero => simp [weight_zero]
  | succ n ih =>
    rw [weight_succ,show r+(n+1)=(r+n)+1 by omega,Nat.factorial_succ]
    push_cast
    rw [← ih]
    ring

theorem weight_factorial (n r : ℕ) :
    weight n r = (((r+n).factorial/r.factorial : ℕ):ℤ) := by
  have hd : r.factorial ∣ (r+n).factorial := Nat.factorial_dvd_factorial (by omega)
  have hz : (r.factorial:ℤ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero r
  apply mul_right_cancel₀ hz
  rw [weight_mul_factorial,← Nat.cast_mul, Nat.div_mul_cancel hd]

def signCharacter (k : ℕ) : ℤ := (-1)^k

def nearSignCharacter (b k : ℕ) : ℤ :=
  if k=0 then (b:ℤ)-1 else (-1:ℤ)^k * ((b:ℤ)-(k:ℤ)-2)

theorem odd_character_sum (w : ℕ → ℤ) (m : ℕ) :
    w 1 - (∑ k ∈ range (2*m+1), w (k+1)*signCharacter k) = oddCoeff w m := by
  rw [Finset.sum_range_succ']
  simp only [signCharacter,pow_zero,mul_one,zero_add]
  unfold oddCoeff
  have he : (∑ k ∈ range (2*m), w (k+1+1)*(-1:ℤ)^(k+1)) =
      -(∑ k ∈ range (2*m), (-1:ℤ)^k*w (k+2)) := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro k hk
    rw [pow_succ]
    ring
  rw [he]
  ring

theorem even_character_sum (w : ℕ → ℤ) (m : ℕ) :
    w 1 * (2*(m:ℤ)+1) -
      (∑ k ∈ range (2*m+2), w (k+1)*nearSignCharacter (2*m+2) k) =
      evenCoeff w m := by
  rw [show 2*m+2=(2*m+1)+1 by omega,Finset.sum_range_succ']
  simp only [nearSignCharacter,if_neg (Nat.succ_ne_zero _),zero_add]
  unfold evenCoeff
  have he : (∑ k ∈ range (2*m+1),
      w (k+1+1) * (if k+1=0 then (((2*m+1+1:ℕ):ℤ)-1)
        else (-1:ℤ)^(k+1)*(((2*m+1+1:ℕ):ℤ)-((k+1:ℕ):ℤ)-2))) =
      -(∑ k ∈ range (2*m+1), (-1:ℤ)^k*w (k+2)*(2*(m:ℤ)-(k:ℤ)-1)) := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro k hk
    rw [if_neg (by omega),pow_succ]
    push_cast
    ring
  push_cast at he ⊢
  rw [he]
  ring

def sourceWeight (L r : ℕ) : ℤ := (((r+L-1).factorial/r.factorial : ℕ):ℤ)

theorem sourceWeight_eq (L r : ℕ) (hL : 1 ≤ L) :
    sourceWeight L r = weight (L-1) r := by
  rw [weight_factorial,sourceWeight,show r+L-1=r+(L-1) by omega]

theorem weight_one (L : ℕ) (hL : 1 ≤ L) :
    weight (L-1) 1 = (L.factorial:ℤ) := by
  rw [weight_factorial,show 1+(L-1)=L by omega]
  simp

theorem odd_boundary_exact (L m : ℕ) (hL : 2 ≤ L) (hm : 0 < m) :
    (L.factorial:ℤ) -
      (∑ k ∈ range (2*m+1), sourceWeight L (k+1)*signCharacter k) < 0 := by
  simp_rw [sourceWeight_eq L _ (by omega)]
  rw [← weight_one L (by omega),odd_character_sum]
  exact odd_weight_negative L m hL hm

theorem even_boundary_exact (L m : ℕ) (hL : 3 ≤ L) :
    (L.factorial:ℤ)*(2*(m:ℤ)+1) -
      (∑ k ∈ range (2*m+2), sourceWeight L (k+1)*nearSignCharacter (2*m+2) k) < 0 := by
  simp_rw [sourceWeight_eq L _ (by omega)]
  rw [← weight_one L (by omega),even_character_sum]
  exact even_weight_negative L m hL

#print axioms weight_zero
#print axioms weight_succ
#print axioms weight_pos
#print axioms weight_diff_succ
#print axioms weight_diff_nonneg
#print axioms weight_diff_pos
#print axioms weight_second_succ
#print axioms weight_convex
#print axioms weight_ratio
#print axioms weight_slope
#print axioms sign_even
#print axioms sign_odd
#print axioms sign_next_even
#print axioms odd_rec
#print axioms alt_rec
#print axioms even_rec
#print axioms odd_negative
#print axioms alt_bound
#print axioms even_negative
#print axioms odd_weight_negative
#print axioms even_weight_negative
#print axioms weight_mul_factorial
#print axioms weight_factorial
#print axioms odd_character_sum
#print axioms even_character_sum
#print axioms sourceWeight_eq
#print axioms weight_one
#print axioms odd_boundary_exact
#print axioms even_boundary_exact
end BroomBoundary
