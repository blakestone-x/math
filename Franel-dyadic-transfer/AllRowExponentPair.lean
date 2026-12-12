import ExactTraceBase

/-!
Unconditional exact dyadic order of differences of binomial-power sums on
every row 2^q-1, q≥2, for every distinct positive odd exponent pair.
-/
namespace WiesnerAllRowExponentPair
open WiesnerCompletion WiesnerSmallRows WiesnerPairPropagation WiesnerConditionalOrder WiesnerTraceBase
set_option maxHeartbeats 1000000

private theorem sum_pow_mono (l : List Nat) (r s : Nat) (hs : 0<s) (hr : s≤r) :
    (l.map (·^s)).sum≤(l.map (·^r)).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons]
    apply Nat.add_le_add _ ih
    by_cases h : a=0
    · subst a
      rw [Nat.zero_pow (by omega),Nat.zero_pow (by omega)]
      exact Nat.le_refl _
    · exact Nat.pow_le_pow_right (by omega) hr

theorem franel_mono (q r s : Nat) (hs : 0<s) (hr : s≤r) : franel q s≤franel q r :=
  sum_pow_mono (full q) r s hs hr

private theorem large_row_separated (q s e n : Nat) (hq : 6≤q)
    (hs : isOdd s) (he : 1≤e) (hn : isOdd n) :
    ExactTwoOrder (franel q (s+2^e*n)-franel q s) (3*q-3+e) := by
  have hres := franel_residue_of_trace_base exact_trace_base exact_pair_base q s e n hq hs he hn
  let r := s+2^e*n
  have hmono : franel q s≤franel q r := franel_mono q r s (by unfold isOdd at hs; omega) (by dsimp [r]; omega)
  let d := franel q r-franel q s
  have hd : Z2.ofInt (franel q r)-Z2.ofInt (franel q s)=Z2.ofInt d := by
    rw [← Z2.cast_sub,← Int.ofNat_sub hmono]
  change (Z2.ofInt (franel q r)-Z2.ofInt (franel q s)).res (3*q+e-2)=_ at hres
  rw [hd,Z2.ofInt_res] at hres
  have ht : 3*q+e-3=3*q-3+e := by omega
  have hp : 3*q+e-2=(3*q-3+e)+1 := by omega
  rw [hp,ht] at hres
  unfold WiesnerCompletion.modulus at hres
  have hp0 (x : Nat) : (2:Int)^x=((2^x:Nat):Int) := (Int.natCast_pow (2:Nat) x).symm
  rw [hp0,hp0,← Int.natCast_emod] at hres
  apply exact_order_of_mod
  exact Int.ofNat_inj.mp hres

/-- For every q≥2 and all unequal positive odd exponents r>s, the
difference of the actual Pascal-row Franel sums has exact dyadic order
3q−3 plus the exact dyadic order of the exponent difference. -/
theorem exponent_pair_order (q r s e : Nat) (hq : 2≤q) (hrs : s<r)
    (hr : r%2=1) (hs : s%2=1) (he : ExactTwoOrder (r-s) e) :
    ExactTwoOrder (franel q r-franel q s) (3*q-3+e) := by
  by_cases hsmall : q≤5
  · exact small_row_exponent_pair q r s e ⟨hq,hsmall⟩ hrs hr hs he
  · obtain ⟨k,n,hn,hN⟩ := odd_part (r-s) (by omega)
    have hh := exact_pow_mul_odd k n hn
    rw [← hN] at hh
    have hk := exact_order_unique he hh
    subst e
    have hk1 : 1≤k := by
      by_cases hz : k=0
      · rw [hz,Nat.pow_zero,Nat.one_mul] at hN
        omega
      · omega
    have hr' : r=s+2^k*n := by omega
    rw [hr']
    exact large_row_separated q s k n (by omega) hs hk1 hn

/-- Existential-order version, with no choice of exponent-difference order
required from the caller. -/
theorem exponent_pair_exists (q r s : Nat) (hq : 2≤q) (hrs : s<r)
    (hr : r%2=1) (hs : s%2=1) :
    ∃ e, ExactTwoOrder (r-s) e ∧ ExactTwoOrder (franel q r-franel q s) (3*q-3+e) := by
  obtain ⟨e,n,hn,he⟩ := odd_part (r-s) (by omega)
  have he' := exact_pow_mul_odd e n hn
  rw [← he] at he'
  exact ⟨e,he',exponent_pair_order q r s e hq hrs hr hs he'⟩

#print axioms exponent_pair_order
#print axioms exponent_pair_exists

end WiesnerAllRowExponentPair
