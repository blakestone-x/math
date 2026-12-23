import Mathlib
/-! Exact numerical and algebraic soundness lemmas for the finite-tail
    exclusion at p=1/16. Kernel estimates and global residual-gap
    statements are explicit hypotheses, not asserted by this file. -/
noncomputable section
open Finset
open scoped BigOperators

namespace RiisP16Tail

def u (z o : Nat) : Real := (1/16:Real)^o*(15/16:Real)^z

theorem u_factor (z o : Nat) : u z o = (15/16:Real)^(z+o)*(1/15:Real)^o := by
  unfold u
  rw [pow_add, mul_assoc,← mul_pow]
  norm_num
  ring

theorem u_monotone (z o z' o' : Nat) (hn : z+o ≤ z'+o') (ho : o ≤ o') :
    u z' o' ≤ u z o := by
  rw [u_factor,u_factor]
  exact mul_le_mul (pow_le_pow_of_le_one (by norm_num) (by norm_num) hn)
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) ho)
    (pow_nonneg (by norm_num) _) (pow_nonneg (by norm_num) _)

theorem nq_step (n : Nat) (hn : 15 ≤ n) :
    ((n+1:Nat):Real)*(15/16:Real)^(n+1) ≤ (n:Real)*(15/16:Real)^n := by
  rw [pow_succ]
  push_cast
  have H : ((n:Real)+1)*(15/16:Real)≤ n := by
    have H : (15:Real) ≤ n := by exact_mod_cast hn
    linarith
  calc
    _ = (((n:Real)+1)*(15/16:Real))*(15/16:Real)^n := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right H (pow_nonneg (by norm_num) _)

theorem nq_antitone (n m : Nat) (h : 15 ≤ n) (hnm : n ≤ m) :
    (m:Real)*(15/16:Real)^m ≤ (n:Real)*(15/16:Real)^n := by
  induction hnm with
  | refl => rfl
  | @step m hm ih =>
    exact (nq_step m (h.trans hm)).trans ih

theorem nu_monotone (z o z' o' : Nat) (h15 : 15 ≤ z+o)
    (hn : z+o ≤ z'+o') (ho : o ≤ o') :
    ((z'+o':Nat):Real)*u z' o' ≤ ((z+o:Nat):Real)*u z o := by
  rw [u_factor,u_factor,← mul_assoc,← mul_assoc]
  exact mul_le_mul (nq_antitone (z+o) (z'+o') h15 hn)
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) ho)
    (pow_nonneg (by norm_num) _) (mul_nonneg (by positivity) (pow_nonneg (by norm_num) _))

/-- The sharpened exact length cutoff from the 56-bit probability condition,
    not an assertion that the 56-bit analytic theorem itself has been proved. -/
theorem length_434_cutoff (z o : Nat) (hn : 434 ≤ z+o) (ho : 4 ≤ o) :
    u z o ≤ (1:Real)/2^56 := by
  calc
    _ ≤ u 430 4 := u_monotone 430 4 z o (by omega) ho
    _ ≤ _ := by norm_num [u]

theorem length_616_cutoff (z o : Nat) (hn : 616 ≤ z+o) :
    u z o ≤ (1:Real)/2^56 := by
  calc
    _ ≤ u 616 0 := u_monotone 616 0 z o (by omega) (by omega)
    _ ≤ _ := by norm_num [u]

/-- Exact maximum probability and n*probability over future common
    supercompositions. This is the mathematical guarantee behind b(C). -/
theorem parent_bound (Z O z o : Nat)
    (hz : Z ≤ z) (ho : O ≤ o) (hz1 : 1 ≤ z) (ho4 : 4 ≤ o) (hn16 : 16 ≤ z+o) :
    let o0 := max O 4
    let z0 := max (max Z 1) (16-o0)
    u z o ≤ u z0 o0 ∧ ((z+o:Nat):Real)*u z o ≤ ((z0+o0:Nat):Real)*u z0 o0 := by
  dsimp
  have ho0 : max O 4 ≤ o := max_le ho ho4
  have hn0 : max (max Z 1) (16-max O 4)+max O 4 ≤ z+o := by omega
  have h15 : 15 ≤ max (max Z 1) (16-max O 4)+max O 4 := by omega
  exact ⟨u_monotone _ _ _ _ hn0 ho0, nu_monotone _ _ _ _ h15 hn0 ho0⟩

theorem tail_constant (W : Real) (hW : 56 ≤ W) :
    704*W*Real.exp (-W*Real.log 2) < (1:Real)/2^40 := by
  have hlog : (1/2:Real) ≤ Real.log 2 := by
    have H := Real.log_le_sub_one_of_pos (show 0 <(1/2:Real) by norm_num)
    rw [Real.log_div (by norm_num) (by norm_num),Real.log_one] at H
    linarith
  have hprod : W/56 ≤ 1+(W-56)*Real.log 2 := by
    have H := mul_nonneg (sub_nonneg.mpr hW) (show 0 ≤ Real.log 2-1/56 by linarith)
    nlinarith
  have hex := hprod.trans (by simpa [add_comm] using Real.add_one_le_exp ((W-56)*Real.log 2))
  have H := mul_le_mul_of_nonneg_right hex (Real.exp_pos (-W*Real.log 2)).le
  rw [← Real.exp_add] at H
  have heq : (W-56)*Real.log 2 + -W*Real.log 2 = -(56:Real)*Real.log 2 := by ring
  rw [heq] at H
  have he56 : Real.exp (-(56:Real)*Real.log 2) = (1:Real)/2^56 := by
    rw [neg_mul,Real.exp_neg,show (56:Real)=(56:Nat) by norm_num,Real.exp_nat_mul,Real.exp_log (by norm_num)]
    ring
  rw [he56] at H
  calc
    _ ≤ 704*56*((1:Real)/2^56) := by linarith
    _ < _ := by norm_num

theorem sign_of_error {x y e : Real} (h : |x-y| ≤ e) (hy : e < |y|) :
    (0 < x ↔ 0 < y) ∧ (x < 0 ↔ y < 0) := by
  rw [abs_le] at h
  by_cases H : 0 ≤ y
  · rw [abs_of_nonneg H] at hy
    constructor <;> constructor <;> intro h' <;> linarith
  · rw [abs_of_nonpos (by linarith : y ≤ 0)] at hy
    constructor <;> constructor <;> intro h' <;> linarith

theorem strict_tail_from_gap {W n prob S H V F G : Real}
    (hW : 56 ≤ W) (hn0 : 0 ≤ n) (hn : n ≤ 11*W)
    (hu : prob=Real.exp (-W*Real.log 2)) (hH : 0 < H) (hS0 : 0 ≤ S) (hS : S ≤ 32*H)
    (hG : 0 < G) (hgap : H/2^40 < |V|)
    (herror : |F/G-V| ≤ 2*n*prob*S) :
    (0 < F ↔ 0 < V) ∧ (F < 0 ↔ V < 0) := by
  have hprob : 0 ≤ prob := by rw [hu]; positivity
  have hbound : 2*n*prob*S ≤ 704*W*prob*H := by
    have H1 : n*S ≤ (11*W)*(32*H) := mul_le_mul hn hS hS0 (by linarith)
    have H2 := mul_le_mul_of_nonneg_right H1 hprob
    nlinarith
  have H1 := mul_lt_mul_of_pos_right (tail_constant W hW) hH
  have H2 : 704*W*prob*H < H/2^40 := by rw [hu]; linarith
  have HS := sign_of_error herror (hbound.trans_lt (H2.trans hgap))
  simpa [div_pos_iff,div_lt_iff₀ hG,hG,show ¬G < 0 by linarith] using HS

end RiisP16Tail
#print axioms RiisP16Tail.length_434_cutoff
#print axioms RiisP16Tail.parent_bound
#print axioms RiisP16Tail.strict_tail_from_gap

