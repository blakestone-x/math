import TieAveraging

/-! The normalized pair trace modulo eight and the stronger first-exponent
trace needed for the equality residual. -/
namespace WiesnerTie
open WiesnerAveraging WiesnerCompletion WiesnerPowerSums WiesnerReciprocalSums
     WiesnerWeightedPower WiesnerTraceBase WiesnerCompletedTrace WiesnerPairPropagation
     WiesnerConditionalOrder WiesnerNormalizedL WiesnerRankOne
set_option maxHeartbeats 1000000
set_option maxRecDepth 2000
local notation "ev" => WSeries.evaluate

def exponent (m : Nat) : Nat := 1+2^m

theorem exponent_odd (m : Nat) (hm : 1≤m) : isOdd (exponent m) := by
  have hh : 2∣2^m := Nat.pow_dvd_pow 2 hm
  have he := Nat.dvd_iff_mod_eq_zero.mp hh
  unfold isOdd exponent
  omega

def tracePrec (q m : Nat) : Nat := 2*q+m-1

theorem pair_zero (q m : Nat) (hq : 4≤q) (hm : 1≤m) (a : OddTest) :
    (pairQ q (exponent m) 1 a.eval).res (tracePrec q m)=0 := by
  have h := (pair_propagates exact_trace_base exact_pair_base q 1 m 1 hq
    (by unfold isOdd; decide) hm (by unfold isOdd; decide)).1 a.series a.odd
  simpa only [Nat.mul_one,exponent,tracePrec] using h

def C (q m : Nat) (hq : 4≤q) (hm : 1≤m) (a : OddTest) : Z2 :=
  Z2.divPow (tracePrec q m) (pairQ q (exponent m) 1 a.eval) (pair_zero q m hq hm a)

theorem C_res (q m : Nat) (hq : 4≤q) (hm : 1≤m) (a : OddTest) (k : Nat) :
    (C q m hq hm a).res k =
      (pairQ q (exponent m) 1 a.eval).res (tracePrec q m+k)/modulus (tracePrec q m) := rfl

theorem C_mul (q m : Nat) (hq : 4≤q) (hm : 1≤m) (a : OddTest) :
    Z2.ofInt (modulus (tracePrec q m))*C q m hq hm a=pairQ q (exponent m) 1 a.eval :=
  Z2.mul_divPow _ _ _

private theorem eq_of_sub_res_zero (x y : Z2) (p : Nat) (h : (x-y).res p=0) :
    x.res p=y.res p := by
  change ((x.res p-y.res p)%modulus p)=0 at h
  have he := congr_residue (Int.dvd_iff_emod_eq_zero.mpr h)
  rwa [x.canonical,y.canonical] at he

/-- Raw pair trace of an odd series in W(h), with the normalized integral
precision and the full h extra bits combined. -/
theorem pair_deep (q m : Nat) (hq : 4≤q) (hm : 1≤m) {h : Nat}
    (a : WSeries h) (ha : WSeries.OddComplete a) :
    (pairQ q (exponent m) 1 (ev a)).res (h+tracePrec q m)=0 :=
  residue_deep_pair _ _ _ _ _ (fun b hb=>pair_zero q m hq hm ⟨b,hb⟩) a ha

theorem C_mod_of_diff (q m : Nat) (hq : 4≤q) (hm : 1≤m)
    (a b : OddTest) {h k : Nat} (hk : k≤h) (R : WSeries h)
    (hR : WSeries.OddComplete R) (hx : ∀ t, a.eval t-b.eval t=ev R t) :
    (C q m hq hm a).res k=(C q m hq hm b).res k := by
  have hEq : a.eval=(fun t=>b.eval t+ev R t) := by
    funext t
    have he := hx t
    grind only
  have hp (t : OddTest) :
      (pairQ q (exponent m) 1 t.eval).res (tracePrec q m+k)=
        modulus (tracePrec q m)*(C q m hq hm t).res k := by
    rw [← C_mul q m hq hm t]
    exact Z2.mul_power_res _ _ _
  have heq : (pairQ q (exponent m) 1 a.eval).res (tracePrec q m+k)=
      (pairQ q (exponent m) 1 b.eval).res (tracePrec q m+k) := by
    rw [hEq,pairQ_add,res_add_of_zero
      (Z2.vanishes_lower (by omega) (pair_deep q m hq hm R hR))]
  rw [hp a,hp b] at heq
  exact Int.eq_of_mul_eq_mul_left (modulus_ne _) heq

/-- The normalized trace against iterated averaging has stabilized mod 8
from the third iterate onward, uniformly in row and exponent. -/
theorem C_iter_stable (q m : Nat) (hq : 4≤q) (hm : 1≤m)
    (a : OddTest) (j : Nat) (hj : 3≤j) :
    (C q m hq hm (a.iter j)).res 3=(C q m hq hm (a.iter 3)).res 3 := by
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases he : j=3
    · rw [he]
    obtain ⟨R,hR,h⟩ := iter_consecutive a (j-1)
    have hJ : j-1+1=j := by omega
    rw [hJ] at h
    rw [C_mod_of_diff q m hq hm _ _ (by omega : 3≤j-1) R hR h]
    exact ih (j-1) (by omega) (by omega)

private theorem trace4_one (g : Int→Z2) : traceQ 4 1 g=rowZ (fun a=>(a:Int)) g := by
  unfold traceQ trace rowZ
  congr 1
  funext j
  change (-1:Z2)^j*(Z2.ofInt (rowBin j))^1*g (rowT j)=_
  have h (x : Z2) : x^1=x := Z2.one_mul _
  have hsign : (-1:Z2)^j=Z2.ofInt ((-1:Int)^j) := by
    change zpow (Z2.neg (Z2.ofInt 1)) j=_
    rw [← Z2.ofInt_neg]
    exact WiesnerScalarBlock.zpow_ofInt _ _
  rw [h,hsign,Z2.cast_mul]

private theorem trace4_first_even (a : WSeries 0) :
    (traceQ 4 1 (ev a)).res 9=0 := by
  rw [trace4_one]
  apply rowZ_from_moments
  intro d hd
  have hc : ((List.range 18).all (fun i=>decide
      (weightedMoment (fun a=>(a:Int)) i % 512=0)))=true := by decide
  exact Int.dvd_iff_emod_eq_zero.mpr
    (of_decide_eq_true (List.all_eq_true.mp hc d (List.mem_range.mpr hd)))

private theorem trace4_line_zero : traceQ 4 1 (ev line)=0 := by
  rw [trace4_one]
  unfold rowZ
  simp only [evaluate_line]
  have h (j : Nat) : Z2.ofInt ((-1:Int)^j*(rowBin j:Int))*Z2.ofInt (1+2*rowT j)=
      Z2.ofInt ((-1:Int)^j*(rowBin j:Int)*(1+2*rowT j)) := Z2.mul_ofInt _ _
  simp only [h]
  have zsum_int (n : Nat) (f : Nat→Int) : zsum (fun j=>Z2.ofInt (f j)) n=Z2.ofInt (sum n f) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [zsum,ih,ofInt_add]; rfl
  rw [zsum_int,show sum 16 (fun j=>(-1:Int)^j*(rowBin j:Int)*(1+2*rowT j))=0 by decide]
  rfl

/-- After dividing the first-power trace by 4^q, two dyadic factors
remain for q≥5. No bound on the coefficients of the test other than W(0)
and centered oddness is needed. -/
theorem first_trace_strong (q : Nat) (hq : 5≤q) (a : OddTest) :
    (traceQ q 1 a.eval).res (2*q+2)=0 := by
  induction q using Nat.strongRecOn generalizing a with
  | ind q ih =>
    obtain ⟨L,B,hL,hB,hLB,hLt⟩ := normalizedL_exists q 1 (by omega) a.series a.odd
    have he := traceQ_normalized q 1 (by omega) (by unfold isOdd; decide) a.series L hLt
    change (traceQ q 1 (ev a.series)).res (2*q+2)=0
    rw [he,show 2*q+2=2+(2*(q-1)+2) by omega]
    change (Z2.mul (Z2.ofInt (modulus 2)) _).res (2+(2*(q-1)+2))=0
    rw [Z2.mul_power_res]
    by_cases h5 : q=5
    · subst q
      obtain ⟨z,R,hR,hr⟩ := average_rank_at a.series a.odd
      have hEq : ev L = (fun t=>(z*ev line t+ev R t)+ev B t) := by
        funext t
        rw [hLB,hr]
      rw [hEq,traceQ_add,traceQ_add,traceQ_scale,trace4_line_zero]
      have hb := residue_deep_trace 4 1 9 (0+5-4) (fun g _=>trace4_first_even g) B hB
      have hrz := residue_deep_trace 4 1 9 (0+1) (fun g _=>trace4_first_even g) R hR
      have hq0 : 2*(5-1)+2=10 := by decide
      rw [hq0,res_add_of_zero hb,res_add_of_zero hrz]
      have hz : z*(0:Z2)=0 := WiesnerReciprocalSums.mul_zero z
      rw [hz]
      change modulus 2*(0%modulus 10)=0
      rw [Int.zero_emod,Int.mul_zero]
    · have h := ih (q-1) (by omega) (by omega) ⟨L,hL⟩
      change (traceQ (q-1) 1 (ev L)).res (2*(q-1)+2)=0 at h
      rw [h,Int.mul_zero]

theorem first_trace_deep (q : Nat) (hq : 5≤q) {h : Nat} (a : WSeries h) (ha : WSeries.OddComplete a) :
    (traceQ q 1 (ev a)).res (h+(2*q+2))=0 :=
  residue_deep_trace q 1 _ _ (fun b hb=>first_trace_strong q hq ⟨b,hb⟩) a ha

/-- For q≥7, the q-to-q−1 normalized trace modulo eight is exactly
the plain averaging transfer. The discarded L and mixed terms are
shown to vanish in the actual completed trace. -/
theorem C_step_mod8 (q m : Nat) (hq : 7≤q) (hm : 1≤m) (a : OddTest) :
    (C q m (by omega) hm a).res 3=(C (q-1) m (by omega) hm a.avg).res 3 := by
  obtain ⟨L,B,E,hL,hB,hE,havg,hp⟩ := pairQ_normalized q 1 m 1 (by omega)
    (by unfold isOdd; decide) hm a.series a.odd
  simp only [Nat.mul_one] at hp
  change pairQ q (exponent m) 1 (ev a.series)=
    4*(pairQ (q-1) (exponent m) 1 (ev L)+traceQ (q-1) 1 (ev E)) at hp
  have hB_eq : ∀ t, (OddTest.mk L hL).eval t-a.avg.eval t=ev B t := by
    intro t
    change ev L t-ev (WSeries.averageAt a.series a.odd) t=ev B t
    rw [havg]
    grind only
  have hB_eq := C_mod_of_diff (q-1) m (by omega) hm ⟨L,hL⟩ a.avg
    (by omega : 3≤q-4) B hB hB_eq
  have hE0 := residue_deep_trace (q-1) 1 (2*(q-1)) (q-4+m)
    (fun g hg=>trace_integral_all exact_trace_base _ (by omega) _ (by unfold isOdd; decide) g hg) E hE
  have hE0 := Z2.vanishes_lower (by unfold tracePrec; omega :
    tracePrec (q-1) m+3≤(q-4+m)+2*(q-1)) hE0
  have hP : tracePrec q m=2+tracePrec (q-1) m := by unfold tracePrec; omega
  have hCq := C_mul q m (by omega) hm a
  have hCp := C_mul (q-1) m (by omega) hm ⟨L,hL⟩
  have hw : (pairQ q (exponent m) 1 a.eval).res (tracePrec q m+3)=
      modulus (tracePrec q m)*(C q m (by omega) hm a).res 3 := by
    rw [← hCq]
    exact Z2.mul_power_res _ _ _
  have hu : (pairQ (q-1) (exponent m) 1 (ev L)).res (tracePrec (q-1) m+3)=
      modulus (tracePrec (q-1) m)*(C (q-1) m (by omega) hm ⟨L,hL⟩).res 3 := by
    change (pairQ (q-1) (exponent m) 1 (OddTest.mk L hL).eval).res _=_
    rw [← hCp]
    exact Z2.mul_power_res _ _ _
  have hraw : (pairQ q (exponent m) 1 a.eval).res (tracePrec q m+3)=
      modulus 2*(pairQ (q-1) (exponent m) 1 (ev L)).res (tracePrec (q-1) m+3) := by
    change (pairQ q (exponent m) 1 (ev a.series)).res _=_
    rw [hp,hP,show 2+tracePrec (q-1) m+3=2+(tracePrec (q-1) m+3) by omega]
    change (Z2.mul (Z2.ofInt (modulus 2)) _).res _=_
    rw [Z2.mul_power_res,res_add_of_zero hE0]
  rw [hw,hu,← Int.mul_assoc,← modulus_add,← hP] at hraw
  exact (Int.eq_of_mul_eq_mul_left (modulus_ne _) hraw).trans hB_eq

theorem C_reduce_to_6 (q m : Nat) (hq : 6≤q) (hm : 1≤m) (a : OddTest) :
    (C q m (by omega) hm a).res 3=(C 6 m (by decide) hm (a.iter (q-6))).res 3 := by
  induction q using Nat.strongRecOn generalizing a with
  | ind q ih =>
    by_cases h6 : q=6
    · subst q
      rw [show 6-6=0 by decide,OddTest.iter]
    have h := C_step_mod8 q m (by omega) hm a
    have hp := ih (q-1) (by omega) (by omega) a.avg
    have hIter (n : Nat) : a.avg.iter n=a.iter (n+1) := by
      induction n with
      | zero => rfl
      | succ n ih => change (a.avg.iter n).avg=(a.iter (n+1)).avg; rw [ih]
    rw [hIter,show q-1-6+1=q-6 by omega] at hp
    exact h.trans hp

#print axioms C_mod_of_diff
#print axioms first_trace_strong
#print axioms C_reduce_to_6

end WiesnerTie
