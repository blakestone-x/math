import Mathlib
import RiisUnequalFormal
/-! Equal genuine border profiles give identical independent Bernoulli first-hit
    distributions, and hence identical race scores against every word, not
    merely an equivalent finite residual calculation. -/
noncomputable section
open Finset
open scoped BigOperators

namespace RiisProfile
open RiisUnequal

def ones (w : Bits) (m : Nat) : Nat := ∑ j ∈ range m, if w j then 1 else 0

theorem ones_le (w : Bits) (m : Nat) : ones w m ≤ m := by
  unfold ones
  calc
    _ ≤ ∑ j ∈ range m, (1:Nat) := by
      apply sum_le_sum
      intro j hj
      split <;> omega
    _ = m := by simp

theorem coin_ones (p : Real) (w : Bits) (m : Nat) :
    coin p w m = p^(ones w m)*(1-p)^(m-ones w m) := by
  induction m with
  | zero => simp [coin,ones]
  | succ m ih =>
    have H := ones_le w m
    unfold coin ones at *
    rw [prod_range_succ, sum_range_succ,← Nat.succ_eq_add_one,ih]
    cases hw : w m
    · simp only [hw,Bool.false_eq_true,if_false,add_zero]
      rw [show m+1-(∑ j ∈ range m, if w j then 1 else 0) =
          m-(∑ j ∈ range m, if w j then 1 else 0)+1 by omega,pow_succ]
      ring
    · simp only [hw,if_true]
      rw [show m+1-((∑ j ∈ range m, if w j then 1 else 0)+1) =
          m-(∑ j ∈ range m, if w j then 1 else 0) by omega,pow_succ]
      ring

theorem coin_pos {p : Real} (hp : 0<p) (hq : p<1) (w : Bits) (m : Nat) :
    0 < coin p w m := by
  rw [coin_ones]
  exact mul_pos (pow_pos hp _) (pow_pos (sub_pos.mpr hq) _)

theorem coin_split (p : Real) (w : Bits) (a b : Nat) :
    coin p w (a+b) = coin p w a * coin p (fun i => w (a+i)) b := by
  unfold coin
  rw [prod_range_add]

/-- Same border lengths and numbers of ones in each nonempty border. -/
def sameProfile (a b : Bits) (m : Nat) : Prop :=
  ∀ l, l ≤ m → 0 < l →
    (overlap a m (m-l) ↔ overlap b m (m-l)) ∧
    (overlap a m (m-l) → ones a l=ones b l)

theorem full_overlap (a : Bits) (m : Nat) : overlap a m 0 := by
  simp [overlap]

theorem profile_coin_eq {p : Real} {a b : Bits} {m : Nat} (h : sameProfile a b m) :
    coin p a m = coin p b m := by
  by_cases hm : m=0
  · subst m; simp [coin]
  · have H := (h m le_rfl (by omega)).2
    rw [Nat.sub_self] at H
    rw [coin_ones,coin_ones,H (full_overlap a m)]

theorem profile_ret_eq {p : Real} (hp : 0<p) (hq : p<1) {a b : Bits} {m : Nat}
    (h : sameProfile a b m) (d : Nat) : ret p a m d = ret p b m d := by
  have hcoin : coin p a m = coin p b m := profile_coin_eq h
  by_cases hd : m ≤ d
  · rw [ret_memory p a m d hd,ret_memory p b m d hd,hcoin]
  · have hdm : d ≤ m := by omega
    rw [ret_short p a m d hdm,ret_short p b m d hdm]
    let l := m-d
    have hl : l ≤ m := by dsimp [l]; omega
    have hl0 : 0<l := by dsimp [l]; omega
    have hdl : m-l=d := by dsimp [l]; omega
    have he := h l hl hl0
    rw [hdl] at he
    by_cases hoa : overlap a m d
    · have hob := he.1.mp hoa
      rw [if_pos hoa,if_pos hob]
      have hcpre : coin p a l = coin p b l := by
        rw [coin_ones,coin_ones,he.2 hoa]
      have hca := coin_split p a l d
      have hcb := coin_split p b l d
      have hld : l+d=m := by dsimp [l]; omega
      rw [hld,hcoin,hcpre] at hca
      rw [hld] at hcb
      have hmul := hca.symm.trans hcb
      exact mul_left_cancel₀ (ne_of_gt (coin_pos hp hq b l)) hmul
    · rw [if_neg hoa,if_neg (mt he.1.mpr hoa)]

theorem profile_mass_eq {p : Real} (hp : 0<p) (hq : p<1) {a b : Bits} {m : Nat}
    (h : sameProfile a b m) : mass p a m = mass p b m := by
  have hcoin : coin p a m = coin p b m := profile_coin_eq h
  have Hr (d : Nat) := profile_ret_eq hp hq h d
  have h0 : ret p b m 0=1 := by
    rw [ret_short p b m 0 (by omega),if_pos (full_overlap b m)]
    simp [coin]
  funext t
  induction t using Nat.strong_induction_on with
  | h t ih =>
    have Ha := mass_renewal p a m t
    have Hb := mass_renewal p b m t
    rw [sum_range_succ'] at Ha Hb
    simp only [Nat.sub_zero] at Ha Hb
    rw [Hr,hcoin,h0,one_mul] at Ha
    rw [h0,one_mul] at Hb
    have Hsum :
        (∑ d ∈ range t, ret p a m (d+1)*mass p a m (t-(d+1))) =
        ∑ d ∈ range t, ret p b m (d+1)*mass p b m (t-(d+1)) := by
      apply sum_congr rfl
      intro d hd
      rw [Hr,ih _ (by have H:= mem_range.mp hd; omega)]
    rw [Hsum] at Ha
    linarith

theorem profile_race_left {p : Real} (hp : 0<p) (hq : p<1) {a b : Bits} {m : Nat}
    (h : sameProfile a b m) (c : Bits) (n : Nat) :
    W p m n a c = W p m n b c := by
  unfold W
  rw [profile_mass_eq hp hq h]

theorem profile_race_right {p : Real} (hp : 0<p) (hq : p<1) {a b : Bits} {m : Nat}
    (h : sameProfile a b m) (c : Bits) (n : Nat) :
    W p n m c a = W p n m c b := by
  unfold W
  rw [profile_mass_eq hp hq h]

end RiisProfile
#print axioms RiisProfile.profile_mass_eq
#print axioms RiisProfile.profile_race_left
#print axioms RiisProfile.profile_race_right
