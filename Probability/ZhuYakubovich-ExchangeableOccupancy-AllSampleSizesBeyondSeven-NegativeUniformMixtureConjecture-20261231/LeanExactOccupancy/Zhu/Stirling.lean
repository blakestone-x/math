import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic
namespace Zhu
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def S : ℕ→ℕ→ℕ
  | 0,0 => 1
  | 0,_+1 => 0
  | _+1,0 => 0
  | n+1,r+1 => (r+1)*S n (r+1)+S n r

theorem S_zero_succ (r : ℕ) : S 0 (r+1)=0 := rfl
theorem S_succ_zero (n : ℕ) : S (n+1) 0=0 := rfl
theorem S_step (n r : ℕ) : S (n+1) (r+1) = (r+1)*S n (r+1)+S n r := rfl

theorem S_one (n : ℕ) : S (n+1) 1=1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [S_step,ih,S_succ_zero]

theorem S_pos (n r : ℕ) (hr : 0<r) (hn : r≤n) : 0<S n r := by
  induction n generalizing r with
  | zero => omega
  | succ n ih =>
    obtain ⟨r,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hr.ne'
    by_cases he : r=0
    · subst r; rw [S_one]; omega
    · rw [S_step]
      have H := ih r (Nat.pos_of_ne_zero he) (by omega)
      omega

theorem S_two (n : ℕ) : (S (n+1) 2 : ℚ) = (2^(n+1)-2)/2 := by
  induction n with
  | zero => norm_num [S]
  | succ n ih => rw [S_step,Nat.cast_add,Nat.cast_mul,S_one,ih,pow_succ]; norm_num; ring

theorem S_three (n : ℕ) : (S (n+1) 3 : ℚ) = (3^(n+1)-3*2^(n+1)+3)/6 := by
  induction n with
  | zero => norm_num [S]
  | succ n ih => rw [S_step,Nat.cast_add,Nat.cast_mul,ih,S_two,pow_succ,pow_succ]; norm_num; ring

theorem S_four (n : ℕ) : (S (n+1) 4 : ℚ) = (4^(n+1)-4*3^(n+1)+6*2^(n+1)-4)/24 := by
  induction n with
  | zero => norm_num [S]
  | succ n ih => rw [S_step,Nat.cast_add,Nat.cast_mul,ih,S_three,pow_succ,pow_succ,pow_succ]; norm_num; ring

theorem S_two_upper (n : ℕ) : (S (n+1) 2 : ℚ) ≤ 2^(n+1)/2 := by rw [S_two]; linarith

theorem S_four_upper (n : ℕ) : (S (n+1) 4 : ℚ) ≤ 4^(n+1)/24 := by
  rw [S_four]
  have H : (6:ℚ)*2^(n+1) ≤ 4*3^(n+1) := by
    have h : (2:ℚ)^n ≤ 3^n := pow_le_pow_left₀ (by norm_num) (by norm_num) _
    rw [pow_succ,pow_succ]
    nlinarith
  linarith

theorem product_growth (n : ℕ) : (9:ℚ)*(S n 3 : ℚ)*(S (n+1) 3 : ℚ) ≤ (S (n+1) 3 : ℚ)*(S (n+2) 3 : ℚ) := by
  have h₁ : (3:ℚ)*(S n 3 : ℚ)≤S (n+1) 3 := by rw [S_step,Nat.cast_add,Nat.cast_mul]; push_cast; exact le_add_of_nonneg_right (by positivity)
  have h₂ : (3:ℚ)*(S (n+1) 3 : ℚ)≤S (n+2) 3 := by rw [S_step (n+1) 2,Nat.cast_add,Nat.cast_mul]; push_cast; exact le_add_of_nonneg_right (by positivity)
  have H := mul_le_mul h₁ h₂ (by positivity) (by positivity)
  nlinarith

theorem strong_product (t : ℕ) :
    (3:ℚ)*((4:ℚ)^(t+12)/24)*((2:ℚ)^(t+11)/2) < (S (t+11) 3 : ℚ)*(S (t+12) 3 : ℚ) := by
  induction t with
  | zero => norm_num [S]
  | succ t ih =>
    have H : (3:ℚ)*((4:ℚ)^(t+12)/24)*((2:ℚ)^(t+11)/2) ≥ 0 := by positivity
    have hg := product_growth (t+11)
    have he : (t+1+12)=(t+12)+1 := by omega
    have he' : (t+1+11)=(t+11)+1 := by omega
    rw [he,he',pow_succ (4:ℚ) (t+12),pow_succ (2:ℚ) (t+11)]
    change (9:ℚ)*(S (t+11) 3 : ℚ)*(S (t+12) 3 : ℚ) ≤ (S (t+12) 3 : ℚ)*(S (t+13) 3 : ℚ) at hg
    change (3:ℚ)*(4^(t+12)*4/24)*(2^(t+11)*2/2) < (S (t+12) 3 : ℚ)*(S (t+13) 3 : ℚ)
    nlinarith

theorem stirling_strong (n : ℕ) (hn : 12≤n) :
    (3:ℚ)*(S n 4 : ℚ)*(S (n-1) 2 : ℚ) < (S (n-1) 3 : ℚ)*(S n 3 : ℚ) := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le' hn
  have he : t+12-1=t+11 := by omega
  rw [he]
  have H₁ := S_four_upper (t+11)
  have H₂ := S_two_upper (t+10)
  have H := mul_le_mul H₁ H₂ (by positivity) (by positivity)
  refine lt_of_le_of_lt ?_ (strong_product t)
  nlinarith

noncomputable def B (n : ℕ) : ℚ := -3*(S (n-1) 1 : ℚ)/S n 2+3*(S (n-1) 2 : ℚ)/S n 3-(S (n-1) 3 : ℚ)/S n 4

theorem B_negative (n : ℕ) (hn : 8≤n) : B n<0 := by
  by_cases ht : n<12
  · interval_cases n <;> norm_num [B,S]
  · have h12 : 12≤n := by omega
    have h2 : (0:ℚ)<S n 2 := by exact_mod_cast S_pos n 2 (by omega) (by omega)
    have h3 : (0:ℚ)<S n 3 := by exact_mod_cast S_pos n 3 (by omega) (by omega)
    have h4 : (0:ℚ)<S n 4 := by exact_mod_cast S_pos n 4 (by omega) (by omega)
    have h1 : (0:ℚ)<S (n-1) 1 := by exact_mod_cast S_pos (n-1) 1 (by omega) (by omega)
    have H := stirling_strong n h12
    have hrat : (3:ℚ)*(S (n-1) 2 : ℚ)/S n 3 < (S (n-1) 3 : ℚ)/S n 4 := (div_lt_div_iff₀ h3 h4).mpr (by nlinarith)
    unfold B
    have hneg : -3*(S (n-1) 1 : ℚ)/S n 2<0 := div_neg_of_neg_of_pos (by nlinarith) h2
    linarith

end Zhu

#print axioms Zhu.S
#print axioms Zhu.S_zero_succ
#print axioms Zhu.S_succ_zero
#print axioms Zhu.S_step
#print axioms Zhu.S_one
#print axioms Zhu.S_pos
#print axioms Zhu.S_two
#print axioms Zhu.S_three
#print axioms Zhu.S_four
#print axioms Zhu.S_two_upper
#print axioms Zhu.S_four_upper
#print axioms Zhu.product_growth
#print axioms Zhu.strong_product
#print axioms Zhu.stirling_strong
#print axioms Zhu.B
#print axioms Zhu.B_negative
