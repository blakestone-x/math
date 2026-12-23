import Mathlib
import RiisSparseUnscaledFormal
import RiisP16SparseFormal
noncomputable section
namespace RiisThreeLeadingGap
open RiisLowCountMeans RiisSparseUnscaled
set_option maxHeartbeats 2000000

theorem term_nonneg (s : Option Nat) : 0 ≤ term s := by
  cases s with
  | none => exact le_rfl
  | some v => exact pow_nonneg beta_pos.le _

theorem exponent_shift (a M k : Nat) (H : a+k ≤ M) :
    beta^a ≤ RiisP16Sparse.q^k*beta^M := by
  have E:=pow_le_pow_right₀ beta_ge_one H
  rw [pow_add] at E
  rw [←beta_inv,inv_pow,mul_comm,←div_eq_mul_inv]
  exact (le_div_iff₀ (pow_pos beta_pos k)).2 E

theorem leading_gap (a b : Nat) (H : a≠b) :
    (1-RiisP16Sparse.q)*beta^(max a b) ≤ |beta^b-beta^a| := by
  rcases lt_or_gt_of_ne H with h|h
  · have E:=exponent_shift a b 1 (by omega)
    rw [pow_one] at E
    rw [max_eq_right h.le]
    exact (show (1-RiisP16Sparse.q)*beta^b ≤ beta^b-beta^a by linarith).trans (le_abs_self _)
  · have E:=exponent_shift b a 1 (by omega)
    rw [pow_one] at E
    rw [max_eq_left h.le]
    exact (show (1-RiisP16Sparse.q)*beta^a≤ -(beta^b-beta^a) by linarith).trans (neg_le_abs _)

theorem lower_abs_bound (tA tB : Nat) (sA sB : Option Nat) {X : Real}
    (hTA : beta^tA ≤ X) (hTB : beta^tB ≤ X) (hSA : term sA ≤ X) (hSB : term sB ≤ X) :
    |16*(beta^tB-beta^tA+term sB-term sA)|≤64*X := by
  have h0:=term_nonneg sA
  have h1:=term_nonneg sB
  have h2:=pow_nonneg beta_pos.le tA
  have h3:=pow_nonneg beta_pos.le tB
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem abs_reverse (L U : Real) : |L|≤|U+L|+|U| := by
  calc
    |L|=|(U+L)+(-U)| := by congr 1;ring
    _ ≤ |U+L|+|-U| := abs_add_le _ _
    _ = _ := by rw [abs_neg]

theorem both_leading_gap (tA tB u v a b : Nat)
    (ha : a≠b) (htA : tA+64 ≤ max a b) (htB : tB+64 ≤ max a b)
    (hsA : u+64 ≤ max a b) (hsB : v+64 ≤ max a b) :
    8*beta^(max a b)<
      |16*(beta^tB-beta^tA+term (some v)-term (some u))+256*(term (some b)-term (some a))| := by
  let M:=max a b
  let L:=256*(beta^b-beta^a)
  let U:=16*(beta^tB-beta^tA+beta^v-beta^u)
  have Hlead:=leading_gap a b ha
  have H16 : 16*beta^M ≤ |L| := by
    unfold L
    rw [abs_mul,abs_of_nonneg (by norm_num : (0:Real) ≤ 256)]
    have E:=mul_le_mul_of_nonneg_left Hlead (by norm_num : (0:Real) ≤ 256)
    change 256*((1-RiisP16Sparse.q)*beta^M)≤_ at E
    norm_num [RiisP16Sparse.q] at E
    linarith
  have HU:=lower_abs_bound tA tB (some u) (some v) (exponent_shift tA M 64 htA) (exponent_shift tB M 64 htB)
    (exponent_shift u M 64 hsA) (exponent_shift v M 64 hsB)
  change |U|≤64*(RiisP16Sparse.q^64*beta^M) at HU
  have Hq : 64*(RiisP16Sparse.q^64) < 8 := by norm_num [RiisP16Sparse.q]
  have HU8 : |U|<8*beta^M := by
    have E:=mul_lt_mul_of_pos_right Hq (pow_pos beta_pos M)
    linarith
  have Hrev:=abs_reverse L U
  change 8*beta^M < |U+L|
  linarith

theorem one_leading_gap (tA tB : Nat) (sA sB rA rB : Option Nat) (M : Nat)
    (htA : tA ≤ M) (htB : tB ≤ M) (hsA : bounded M sA) (hsB : bounded M sB)
    (H : (rA=none ∧ rB=some M) ∨ (rA=some M ∧ rB=none)) :
    8*beta^M<
      |16*(beta^tB-beta^tA+term sB-term sA)+256*(term rB-term rA)| := by
  let L:=256*(term rB-term rA)
  let U:=16*(beta^tB-beta^tA+term sB-term sA)
  have Hlead : |L|=256*beta^M := by
    have hpos : (0:Real) ≤ 256*beta^M := mul_nonneg (by norm_num) (pow_nonneg beta_pos.le _)
    rcases H with ⟨HA,HB⟩|⟨HA,HB⟩
    · unfold L
      rw [HA,HB]
      simp only [term,sub_zero,abs_of_nonneg hpos]
    · unfold L
      rw [HA,HB]
      simp only [term,zero_sub,←neg_mul_eq_mul_neg,abs_neg,abs_of_nonneg hpos]
  have HU : |U|≤64*beta^M:=lower_abs_bound _ _ _ _ (pow_le_pow_right₀ beta_ge_one htA) (pow_le_pow_right₀ beta_ge_one htB) (term_bounded _ _ hsA) (term_bounded _ _ hsB)
  have Hrev:=abs_reverse L U
  have Hpos:=pow_pos beta_pos M
  change 8*beta^M < |U+L|
  linarith

end RiisThreeLeadingGap
#print axioms RiisThreeLeadingGap.both_leading_gap
#print axioms RiisThreeLeadingGap.one_leading_gap

