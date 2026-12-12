import TieFiniteCertificate
import TieExponentStability

/-! The original binary equality residual, without a conditional base,
and the complete valuation at the exponents 2^m+1. -/
namespace WiesnerTie
open WiesnerCompletion WiesnerSmallRows WiesnerPairPropagation WiesnerAllRowExponentPair
set_option maxHeartbeats 1200000
set_option maxRecDepth 6000
local notation "M2" => WiesnerCompletion.modulus

private theorem pow2_ge_three (q : Nat) (hq : 3≤q) : 3*q-1≤2^q := by
  induction q using Nat.strongRecOn with
  | ind q ih =>
    by_cases he : q=3
    · subst q
      decide
    have h := ih (q-1) (by omega) (by omega)
    conv => rhs; rw [show q=(q-1)+1 by omega,Nat.pow_succ]
    omega

private theorem pow2_ge_ten (q : Nat) (hq : 10≤q) : 3*q+9≤2^q := by
  induction q using Nat.strongRecOn with
  | ind q ih =>
    by_cases he : q=10
    · subst q
      decide
    have h := ih (q-1) (by omega) (by omega)
    conv => rhs; rw [show q=(q-1)+1 by omega,Nat.pow_succ]
    omega

theorem tieIndex_pos (q : Nat) (hq : 3≤q) : 1≤tieIndex q := by
  have h := pow2_ge_three q hq
  unfold tieIndex
  omega

theorem tieIndex_ge_eleven (q : Nat) (hq : 10≤q) : 11≤tieIndex q := by
  have h := pow2_ge_ten q hq
  unfold tieIndex
  omega

theorem tieIndex_precision (q : Nat) (hq : 3≤q) :
    unitPrec q (tieIndex q)=2^q-1 := by
  have h := pow2_ge_three q hq
  unfold unitPrec tieIndex
  omega

/-- The actual odd unit is exactly 3 modulo 8 in every positive tie row. -/
theorem tie_unit (q : Nat) (hq : 3≤q) :
    (incrementUnit q (tieIndex q) (by omega) (tieIndex_pos q hq)).res 3=3 := by
  by_cases he : q≤10
  · exact tie_unit_finite q hq he (tieIndex_pos q hq)
  have h1 := incrementUnit_large_reduce q (tieIndex q) (by omega)
    (by have h := tieIndex_ge_eleven q (by omega); omega)
  have h2 := C6_stable (tieIndex q) (tieIndex_ge_eleven q (by omega)) (reciprocalTest.iter 3)
  have h3 := incrementUnit_large_reduce 10 (tieIndex 10) (by decide) (by decide)
  have h4 := C6_stable (tieIndex 10) (by decide) (reciprocalTest.iter 3)
  have h5 := tie_unit_finite 10 (by decide) (by decide) (by decide)
  exact h1.trans (h2.trans (h4.symm.trans (h3.symm.trans h5)))

private theorem sum_zip_add (xs ys : List Nat) (h : xs.length=ys.length) :
    (List.zipWith (·+·) xs ys).sum=xs.sum+ys.sum := by
  induction xs generalizing ys with
  | nil => cases ys with | nil => rfl | cons z w => simp at h
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have he : xs.length=ys.length := by simpa using h
      simp only [List.zipWith_cons_cons,List.sum_cons,ih ys he]
      omega

theorem pascal_sum (n : Nat) : (pascal n).sum=2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pascal,sum_zip_add,Nat.pow_succ]
    · simp only [List.sum_cons,Nat.zero_add,List.sum_append_nat,List.sum_cons,List.sum_nil,
        Nat.add_zero,ih]
      omega
    · simp [Nat.add_comm]

theorem franel_one (q : Nat) : franel q 1=2^(2^q-1) := by
  unfold franel full
  simp only [Nat.pow_one,List.map_id_fun']
  exact pascal_sum _

/-- The exact binary equality valuation for every q≥3. The endpoint
certifies the actual natural Pascal Franel sum. -/
theorem equality_tie_order (q : Nat) (hq : 3≤q) :
    ExactTwoOrder (franel q (exponent (tieIndex q))) (2^q+1) := by
  let E := 2^q-1
  let U := incrementUnit q (tieIndex q) (by omega) (tieIndex_pos q hq)
  have hu : U.res 3=3 := tie_unit q hq
  have h1 : Z2.ofInt (franel q 1)=Z2.ofInt (M2 E) := by
    rw [franel_one,Int.natCast_pow]
    rfl
  have hm := incrementUnit_mul q (tieIndex q) (by omega) (tieIndex_pos q hq)
  change Z2.ofInt (M2 (unitPrec q (tieIndex q)))*U=
    Z2.ofInt (franel q (exponent (tieIndex q)))-Z2.ofInt (franel q 1) at hm
  rw [tieIndex_precision q hq,h1] at hm
  have hF : Z2.ofInt (franel q (exponent (tieIndex q)))=Z2.ofInt (M2 E)*(1+U) := by
    change Z2.ofInt (M2 E)*U=_ at hm
    grind only
  have hu4 : ((1:Z2)+U).res 3=4 := by
    change (Z2.add (Z2.ofInt 1) U).res 3=4
    rw [Z2.add_res,Z2.ofInt_res,hu]
    decide
  have hR := congrArg (fun z : Z2=>z.res (E+3)) hF
  change (Z2.ofInt (franel q (exponent (tieIndex q)))).res (E+3)=
    (Z2.mul (Z2.ofInt (M2 E)) (1+U)).res (E+3) at hR
  rw [Z2.mul_power_res,hu4,show (4:Int)=M2 2 by decide,← modulus_add,Z2.ofInt_res] at hR
  have he : E+2=2^q+1 := by have h := Nat.two_pow_pos q; unfold E; omega
  have hp : E+3=(2^q+1)+1 := by omega
  rw [he,hp] at hR
  unfold WiesnerCompletion.modulus at hR
  have hcast (k : Nat) : (2:Int)^k=((2^k:Nat):Int) := (Int.natCast_pow 2 k).symm
  rw [hcast,hcast,← Int.natCast_emod] at hR
  exact exact_order_of_mod (Int.ofNat_inj.mp hR)

private theorem exact_order_midpoint (n k : Nat) (h : ExactTwoOrder n k) :
    n%2^(k+1)=2^k := by
  obtain ⟨c,hc⟩ := h.1
  have ho : c%2=1 := by
    by_cases he : c%2=1
    · exact he
    · have hd : c=2*(c/2) := by omega
      exfalso
      apply h.2
      refine ⟨c/2,?_⟩
      rw [hc,hd,Nat.pow_succ]
      grind only
  rw [hc,Nat.pow_succ,Nat.mul_mod_mul_left,ho,Nat.mul_one]

/-- The complete non-tie and tie valuation for the original binary
exponents on all dyadic rows q≥2. -/
theorem original_binary_order (q m : Nat) (hq : 2≤q) (hm : 1≤m) :
    ExactTwoOrder (franel q (exponent m))
      (if 2^q-1=unitPrec q m then 2^q+1 else min (2^q-1) (unitPrec q m)) := by
  let e := 2^q-1
  let a := unitPrec q m
  by_cases ht : e=a
  · have hq3 : 3≤q := by
      by_cases he : q=2
      · subst q
        change 3=3*2+m-3 at ht
        omega
      · omega
    have he : m=tieIndex q := by unfold e a unitPrec tieIndex at *; omega
    rw [if_pos ht,he]
    exact equality_tie_order q hq3
  have hx := increment_exact_order q m hq hm
  let F := franel q (exponent m)
  let D := F-franel q 1
  have hx : ExactTwoOrder D a := hx
  have hFr : F=franel q 1+D := by
    have hle := franel_mono q (exponent m) 1 (by decide) (by unfold exponent; exact Nat.le_add_right _ _)
    unfold D F
    omega
  have h1 : franel q 1=2^e := franel_one q
  rw [if_neg ht]
  change ExactTwoOrder F (min e a)
  by_cases ha : a<e
  · rw [Nat.min_eq_right (by omega)]
    apply exact_order_of_mod
    have hz : 2^(a+1)∣2^e := Nat.pow_dvd_pow 2 (by omega)
    rw [hFr,h1,Nat.add_mod,Nat.mod_eq_zero_of_dvd hz,Nat.zero_add,Nat.mod_mod,
      exact_order_midpoint D a hx]
  · rw [Nat.min_eq_left (by omega)]
    apply exact_order_of_mod
    have hd : 2^(e+1)∣D := Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hx.1
    have he : 2^e<2^(e+1) := by rw [Nat.pow_succ]; have h := Nat.two_pow_pos e; omega
    rw [hFr,h1,Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,Nat.add_zero,Nat.mod_mod,
      Nat.mod_eq_of_lt he]

theorem original_row_one (m : Nat) : ExactTwoOrder (franel 1 (exponent m)) 1 := by
  have h : franel 1 (exponent m)=2 := by
    unfold franel full
    change (([1,1] : List Nat).map (·^exponent m)).sum=2
    simp
  rw [h]
  exact exact_order_of_mod (by decide)

#print axioms tie_unit
#print axioms equality_tie_order
#print axioms original_binary_order
#print axioms original_row_one

end WiesnerTie
