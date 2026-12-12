import CompletedPairPropagation

/-! Exact valuation propagation through G. Only the q=4 completed trace
basis, left explicit as two premises, is not established by this file. -/
namespace WiesnerConditionalOrder
open WiesnerCompletion WiesnerConvolution WiesnerExponential WiesnerCompletedTrace
     WiesnerWeightedPower WiesnerNormalizedL WiesnerOrdinaryKernel WiesnerNormalizedG
     WiesnerRankOne WiesnerPairPropagation WiesnerSmallRows
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

private theorem odd_sum (s e n : Nat) (hs : isOdd s) (he : 1≤e) : isOdd (s+2^e*n) := by
  have hb : 2∣2^e*n := by
    refine Nat.dvd_trans ?_ (Nat.dvd_mul_right _ _)
    rw [show e=(e-1)+1 by omega,Nat.pow_succ]
    exact Nat.dvd_mul_left _ _
  have hc := Nat.dvd_iff_mod_eq_zero.mp hb
  unfold isOdd at *
  omega

theorem traceQ_normalizedG (q r : Nat) (hq : 2≤q) (hr : isOdd r) {h : Nat} (G : WSeries h)
    (hG : ∀ t, (2:Z2)*(childN q*ev G t)=rawG q hq r t-rawG q hq r (-1-t)) :
    Z2.ofInt (franel q r)=childN q*traceQ (q-1) r (ev G) := by
  unfold isOdd at hr
  obtain ⟨a,rfl⟩ : ∃ a, r=2*a+1 := ⟨r/2,by omega⟩
  exact normalizedG_trace q a hq G hG

theorem franel_difference_normalized (q s e n : Nat) (hq : 2≤q) (hs : isOdd s) (he : 1≤e) :
    ∃ G : WSeries 0, ∃ B : WSeries (q-2), ∃ E : WSeries e,
      WSeries.OddComplete G ∧ WSeries.OddComplete B ∧ WSeries.OddComplete E ∧
      (∀ t, ev G t=Z2.ofInt (s+2^e*n : Nat)*ev invLine t+ev B t) ∧
      Z2.ofInt (franel q (s+2^e*n))-Z2.ofInt (franel q s)=
      childN q*(pairQ (q-1) (s+2^e*n) s (ev G)+traceQ (q-1) s (ev E)) := by
  let r := s+2^e*n
  have hr : isOdd r := odd_sum _ _ _ hs he
  obtain ⟨G,B,hG,hB,hGB,hGt⟩ := normalizedG_exists q r hq
  obtain ⟨M,_,_,_,_,hMt⟩ := normalizedG_exists q s hq
  obtain ⟨E,_,hE,_,hEt⟩ := normalizedG_difference q s e n hq
  have heval (t : Int) : ev E t=ev G t-ev M t := by
    apply Z2.mul_power_cancel q
    apply Z2.mul_power_cancel 1
    change (2:Z2)*(childN q*ev E t)=2*(childN q*(ev G t-ev M t))
    rw [show (2:Z2)*(childN q*(ev G t-ev M t))=
      2*(childN q*ev G t)-2*(childN q*ev M t) by grind only,hEt,hGt,hMt]
    grind only
  have hTr := traceQ_normalizedG q r hq hr G hGt
  have hTs := traceQ_normalizedG q s hq hs M hMt
  have hc : traceQ (q-1) s (ev E)=traceQ (q-1) s (ev G)-traceQ (q-1) s (ev M) := by
    rw [show ev E = (fun t=>ev G t-ev M t) from funext heval,traceQ_sub]
  refine ⟨G,B,E,hG,hB,hE,hGB,?_⟩
  change Z2.ofInt (franel q r)-Z2.ofInt (franel q s)=
    childN q*(pairQ (q-1) r s (ev G)+traceQ (q-1) s (ev E))
  rw [hTr,hTs,hc,pairQ]
  grind only

private theorem odd_mul_midpoint (r k : Nat) (hr : isOdd r) (x : Z2)
    (hx : x.res (k+1)=WiesnerCompletion.modulus k) : (Z2.ofInt r*x).res (k+1)=WiesnerCompletion.modulus k := by
  change (Z2.mul (Z2.ofInt r) x).res (k+1)=_
  rw [Z2.mul_res,Z2.ofInt_res,hx]
  have hp : WiesnerCompletion.modulus k % WiesnerCompletion.modulus (k+1)=WiesnerCompletion.modulus k := by
    apply Int.emod_eq_of_lt (Int.le_of_lt (modulus_pos k))
    rw [modulus_add]
    have hh := modulus_pos k
    change WiesnerCompletion.modulus k<WiesnerCompletion.modulus k*2
    omega
  have hmul := Int.mul_emod (r:Int) (WiesnerCompletion.modulus k) (WiesnerCompletion.modulus (k+1))
  rw [hp] at hmul
  rw [← hmul]
  conv => rhs; rw [← hp]
  apply congr_residue
  unfold isOdd at hr
  have hf : (r:Int)=2*((r:Int)/2)+1 := by omega
  rw [modulus_add]
  change WiesnerCompletion.modulus k*2∣(r:Int)*WiesnerCompletion.modulus k-WiesnerCompletion.modulus k
  refine ⟨(r:Int)/2,?_⟩
  calc
    _ = (2*((r:Int)/2)+1)*WiesnerCompletion.modulus k-WiesnerCompletion.modulus k := by
      congr 1
      congr 1
    _ = _ := by grind only

/-- All large-row residues follow from the explicitly stated trace base.
The output is the exact canonical midpoint at precision one above the
claimed valuation, not just a lower bound. -/
theorem franel_residue_of_trace_base (base : TraceBase) (pbase : PairBase)
    (q s e n : Nat) (hq : 6≤q) (hs : isOdd s) (he : 1≤e) (hn : isOdd n) :
    (Z2.ofInt (franel q (s+2^e*n))-Z2.ofInt (franel q s)).res (3*q+e-2)=
      WiesnerCompletion.modulus (3*q+e-3) := by
  obtain ⟨G,B,E,_,hB,hE,hGB,hF⟩ := franel_difference_normalized q s e n (by omega) hs he
  let r := s+2^e*n
  have hr : isOdd r := odd_sum s e n hs he
  have hBG : ev G = (fun t=>Z2.ofInt r*ev invLine t+ev B t) := funext hGB
  have hp := pair_propagates base pbase (q-1) s e n (by omega) hs he hn
  have hBz := residue_deep_pair (q-1) r s (2*(q-1)+e-1) (q-2) hp.1 B hB
  have hBz := Z2.vanishes_lower (by omega : 2*(q-1)+e≤(q-2)+(2*(q-1)+e-1)) hBz
  have hTr := fun g hg=>trace_integral_all base (q-1) (by omega) s hs g hg
  have hEz := residue_deep_trace (q-1) s (2*(q-1)) e hTr E hE
  have hEz := Z2.vanishes_lower (by omega : 2*(q-1)+e≤e+2*(q-1)) hEz
  have hP := pair_reciprocal_odd base pbase (q-1) s e n (by omega) hs he hn
  have hbit : (Z2.ofInt r*pairQ (q-1) r s (ev invLine)).res (2*(q-1)+e)=
      WiesnerCompletion.modulus (2*(q-1)+e-1) := by
    have hd : 2*(q-1)+e=(2*(q-1)+e-1)+1 := by omega
    rw [hd] at hP ⊢
    exact odd_mul_midpoint r _ hr _ hP
  rw [hF,hBG,pairQ_add,pairQ_scale,show 3*q+e-2=q+(2*(q-1)+e) by omega]
  change (Z2.mul (Z2.ofInt (WiesnerCompletion.modulus q)) _).res (q+(2*(q-1)+e))=_
  rw [Z2.mul_power_res,res_add_of_zero hEz,res_add_of_zero hBz,hbit,← modulus_add]
  congr 1
  omega

#print axioms franel_difference_normalized
#print axioms franel_residue_of_trace_base

end WiesnerConditionalOrder
