import TieTrace

/-! The exact normalized Franel increment and its transfer to the
stabilized alternating trace. -/
namespace WiesnerTie
open WiesnerCompletion WiesnerSmallRows WiesnerWeightedPower WiesnerCompletedTrace
     WiesnerPairPropagation WiesnerConditionalOrder WiesnerNormalizedG WiesnerOrdinaryKernel
     WiesnerAllRowExponentPair
set_option maxHeartbeats 1000000
set_option maxRecDepth 2000
local notation "ev" => WSeries.evaluate

def unitPrec (q m : Nat) : Nat := 3*q+m-3

def increment (q m : Nat) : Z2 :=
  Z2.ofInt (franel q (exponent m))-Z2.ofInt (franel q 1)

theorem increment_cast (q m : Nat) :
    increment q m=Z2.ofInt (franel q (exponent m)-franel q 1 : Nat) := by
  unfold increment
  rw [← Z2.cast_sub,← Int.ofNat_sub (franel_mono q (exponent m) 1 (by decide) (by unfold exponent; exact Nat.le_add_right _ _))]

theorem increment_exact_order (q m : Nat) (hq : 2≤q) (hm : 1≤m) :
    ExactTwoOrder (franel q (exponent m)-franel q 1) (unitPrec q m) := by
  have h : exponent m-1=2^m*1 := by unfold exponent; omega
  have horder := h ▸ exact_pow_mul_odd m 1 (by decide)
  have hh := exponent_pair_order q (exponent m) 1 m hq
    (by unfold exponent; have := Nat.two_pow_pos m; omega)
    (exponent_odd m hm) (by decide) horder
  unfold unitPrec
  rwa [show 3*q+m-3=3*q-3+m by omega]

theorem increment_zero (q m : Nat) (hq : 2≤q) (hm : 1≤m) :
    (increment q m).res (unitPrec q m)=0 := by
  rw [increment_cast,Z2.ofInt_res]
  have h := (increment_exact_order q m hq hm).1
  obtain ⟨c,hc⟩ := h
  apply Int.emod_eq_zero_of_dvd
  refine ⟨c,?_⟩
  have he := congrArg (fun n : Nat=>(n:Int)) hc
  simpa only [WiesnerCompletion.modulus,Int.natCast_mul,Int.natCast_pow] using he

def incrementUnit (q m : Nat) (hq : 2≤q) (hm : 1≤m) : Z2 :=
  Z2.divPow (unitPrec q m) (increment q m) (increment_zero q m hq hm)

theorem incrementUnit_mul (q m : Nat) (hq : 2≤q) (hm : 1≤m) :
    Z2.ofInt (WiesnerCompletion.modulus (unitPrec q m))*incrementUnit q m hq hm=
      increment q m := Z2.mul_divPow _ _ _

def reciprocalTest : OddTest := ⟨invLine,invLine_odd⟩

/-- From q≥6 and m≥3, the normalized ordinary increment mod eight
equals the actual normalized alternating trace on the reciprocal line. -/
theorem incrementUnit_to_trace (q m : Nat) (hq : 6≤q) (hm : 3≤m) :
    (incrementUnit q m (by omega) (by omega)).res 3 =
      (C (q-1) m (by omega) (by omega) reciprocalTest).res 3 := by
  obtain ⟨G,B,E,hG,hB,hE,hGB,hF⟩ := franel_difference_normalized q 1 m 1 (by omega)
    (by unfold isOdd; decide) (by omega)
  simp only [Nat.mul_one] at hGB hF
  change increment q m=childN q*(pairQ (q-1) (exponent m) 1 (ev G)+
    traceQ (q-1) 1 (ev E)) at hF
  let R : WSeries 3 := WSeries.add 3
    (WSeries.weaken (by omega) (WSeries.raise m invLine)) (WSeries.weaken (by omega) B)
  have hR : WSeries.OddComplete R :=
    odd_add (WSeries.raise_odd m _ invLine_odd) hB
  have hR_eq (t : Int) : (OddTest.mk G hG).eval t-reciprocalTest.eval t=ev R t := by
    change ev G t-ev invLine t=ev R t
    dsimp only [R]
    rw [WSeries.evaluate_addRing,WSeries.evaluate_weaken,WSeries.evaluate_weaken,WSeries.evaluate_raise,hGB]
    have h : Z2.ofInt (1+2^m : Nat)=(1:Z2)+Z2.ofInt (WiesnerCompletion.modulus m) := by
      rw [Int.natCast_add,Int.natCast_pow,Z2.cast_add]
      rfl
    rw [h]
    change (1+Z2.ofInt (WiesnerCompletion.modulus m))*ev invLine t+ev B t-ev invLine t=
      Z2.ofInt (WiesnerCompletion.modulus m)*ev invLine t+ev B t
    grind only
  have hreduce := C_mod_of_diff (q-1) m (by omega) (by omega) ⟨G,hG⟩ reciprocalTest
    (by decide : 3≤3) R hR hR_eq
  have hE0 := first_trace_deep (q-1) (by omega) E hE
  have hE0 := Z2.vanishes_lower (by unfold tracePrec; omega :
    tracePrec (q-1) m+3≤m+(2*(q-1)+2)) hE0
  have hP : unitPrec q m=q+tracePrec (q-1) m := by unfold unitPrec tracePrec; omega
  have hFmul := incrementUnit_mul q m (by omega) (by omega)
  have hu : (increment q m).res (unitPrec q m+3)=
      WiesnerCompletion.modulus (unitPrec q m)*(incrementUnit q m (by omega) (by omega)).res 3 := by
    rw [← hFmul]
    exact Z2.mul_power_res _ _ _
  have hCmul := C_mul (q-1) m (by omega) (by omega) ⟨G,hG⟩
  have hC : (pairQ (q-1) (exponent m) 1 (ev G)).res (tracePrec (q-1) m+3)=
      WiesnerCompletion.modulus (tracePrec (q-1) m)*(C (q-1) m (by omega) (by omega) ⟨G,hG⟩).res 3 := by
    change (pairQ (q-1) (exponent m) 1 (OddTest.mk G hG).eval).res _=_
    rw [← hCmul]
    exact Z2.mul_power_res _ _ _
  have heq : (increment q m).res (unitPrec q m+3) =
      WiesnerCompletion.modulus q*(pairQ (q-1) (exponent m) 1 (ev G)).res (tracePrec (q-1) m+3) := by
    rw [hF,hP,show q+tracePrec (q-1) m+3=q+(tracePrec (q-1) m+3) by omega]
    change (Z2.mul (Z2.ofInt (WiesnerCompletion.modulus q)) _).res _=_
    rw [Z2.mul_power_res,res_add_of_zero hE0]
  rw [hu,hC,← Int.mul_assoc,← modulus_add,← hP] at heq
  exact (Int.eq_of_mul_eq_mul_left (modulus_ne _) heq).trans hreduce

theorem incrementUnit_large_reduce (q m : Nat) (hq : 10≤q) (hm : 3≤m) :
    (incrementUnit q m (by omega) (by omega)).res 3 =
      (C 6 m (by decide) (by omega) (reciprocalTest.iter 3)).res 3 := by
  have h1 := incrementUnit_to_trace q m (by omega) hm
  have h2 := C_reduce_to_6 (q-1) m (by omega) (by omega) reciprocalTest
  have h3 := C_iter_stable 6 m (by decide) (by omega) reciprocalTest (q-1-6) (by omega)
  exact h1.trans (h2.trans h3)

#print axioms increment_exact_order
#print axioms incrementUnit_to_trace
#print axioms incrementUnit_large_reduce

end WiesnerTie
