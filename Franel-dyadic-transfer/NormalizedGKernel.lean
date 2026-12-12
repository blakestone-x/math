import OrdinaryKernelEstimate

/-! Full exact normalized G transfer and its uniform mixed-exponent bound. -/
namespace WiesnerNormalizedG
open WiesnerCompletion WiesnerConvolution WiesnerExponential WiesnerCenteredKernels
     WiesnerWeightedPower WiesnerCompletedTrace WiesnerNormalizedL WiesnerOrdinaryKernel
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

/-- The centered reciprocal 1/(1+2t). -/
def invLine : WSeries 0 := reciprocalAffineBase

private theorem inverse_affine (c t : Int) :
    Z2.ofInt (2*(t+c)+1)*ev (reciprocalAffine c) t=1 := by
  rw [evaluate_reciprocalAffine]
  exact WiesnerReciprocalSums.oddInv_exact _ _

private theorem inverse_line (t : Int) :
    Z2.ofInt (2*t+1)*ev invLine t=1 := by
  rw [invLine,evaluate_reciprocalAffineBase]
  exact WiesnerReciprocalSums.oddInv_exact _ _

theorem invLine_odd : WSeries.OddComplete invLine := by
  intro t
  have ha := inverse_line t
  have hb := inverse_line (-1-t)
  have he : Z2.ofInt (2*(-1-t)+1)= -(Z2.ofInt (2*t+1)) := by
    rw [show 2*(-1-t)+1 = -(2*t+1) by omega,Z2.ofInt_neg]
    rfl
  rw [he] at hb
  change ev invLine (-1-t)= -ev invLine t
  have hh := congrArg (fun x : Z2 => x*ev invLine (-1-t)) ha
  have hi := congrArg (fun x : Z2 => x*ev invLine t) hb
  grind only

private theorem center_twice (q : Nat) (hq : 2≤q) :
    Z2.ofInt (2*(childCenter q:Int))=childN (q-1) := by
  have h : 2*childCenter q=2^(q-1) := (centered_child_size q hq).symm
  have hh := congrArg (fun n : Nat => (n:Int)) h
  simp only [Int.natCast_mul,Int.natCast_pow] at hh
  exact congrArg Z2.ofInt hh

/-- Shifting the reciprocal changes it by W(q−1), since the shift in
the odd denominator is exactly 2^(q−1). -/
theorem affine_minus_invLine (q : Nat) (hq : 2≤q) :
    ∃ R : WSeries (q-1), ∀ t, ev (baseH q) t=ev invLine t+ev R t := by
  let R : WSeries (q-1) := WSeries.weaken (by omega)
    (boost (q-1) (WSeries.smul (0+0) (-1) (convolve (baseH q) invLine)))
  refine ⟨R,?_⟩
  intro t
  have ha : Z2.ofInt (2*(t+(childCenter q:Int))+1)*ev (baseH q) t=1 :=
    inverse_affine _ _
  have hb := inverse_line t
  have he : Z2.ofInt (2*(t+(childCenter q:Int))+1)=Z2.ofInt (2*t+1)+childN (q-1) := by
    rw [show 2*(t+(childCenter q:Int))+1=(2*t+1)+2*(childCenter q:Int) by omega,
      Z2.cast_add,center_twice q hq]
  rw [he] at ha
  dsimp only [R]
  rw [WSeries.evaluate_weaken,ev_boost,WSeries.evaluate_smul,evaluate_convolve]
  change ev (baseH q) t = ev invLine t+childN (q-1)*((-1)*(ev (baseH q) t*ev invLine t))
  have h1 := congrArg (fun x : Z2 => x*ev invLine t) ha
  have h2 := congrArg (fun x : Z2 => x*ev (baseH q) t) hb
  grind only

private theorem invLine_scalar_odd (a : Z2) (t : Int) :
    a*ev invLine t-a*ev invLine (-1-t)=(2:Z2)*(a*ev invLine t) := by
  have h := invLine_odd t
  change ev invLine (-1-t)= -ev invLine t at h
  rw [h]
  grind only

/-- The normalized G kernel equals r/(1+2t) plus an odd correction in
W(q−2). It is constructed from actual completed kernels for every q≥2. -/
theorem normalizedG_exists (q r : Nat) (hq : 2≤q) :
    ∃ G : WSeries 0, ∃ C : WSeries (q-2),
      WSeries.OddComplete G ∧ WSeries.OddComplete C ∧
      (∀ t, ev G t=Z2.ofInt r*ev invLine t+ev C t) ∧
      ∀ t, (2:Z2)*(childN q*ev G t)=rawG q hq r t-rawG q hq r (-1-t) := by
  obtain ⟨R,hR⟩ := rawG_leading q r hq
  obtain ⟨A,hA⟩ := affine_minus_invLine q hq
  let E := WSeries.add (q-1) (WSeries.smul _ (Z2.ofInt r) A) R
  let C : WSeries (q-2) := WSeries.weaken (by omega) (WSeries.projectAt E (by omega))
  let G := WSeries.add 0 (WSeries.smul 0 (Z2.ofInt r) invLine) (WSeries.toBase C)
  have he (t : Int) : rawG q hq r t=childN q*(Z2.ofInt r*ev invLine t+ev E t) := by
    rw [hR,hA]
    dsimp only [E]
    rw [WSeries.evaluate_addRing,WSeries.evaluate_smul]
    change childN q*(Z2.ofInt r*(ev invLine t+ev A t)+ev R t)=
      childN q*(Z2.ofInt r*ev invLine t+(Z2.ofInt r*ev A t+ev R t))
    grind only
  have hC : WSeries.OddComplete C := WSeries.projectAt_odd E (by omega)
  have hce (t : Int) : (2:Z2)*ev C t=ev E t-ev E (-1-t) := by
    dsimp only [C]
    rw [WSeries.evaluate_weaken,WSeries.evaluate_projectAt]
  have hG (t : Int) : ev G t=Z2.ofInt r*ev invLine t+ev C t := by
    dsimp only [G]
    rw [WSeries.evaluate_addRing,WSeries.evaluate_smul,WSeries.evaluate_toBase]
    rfl
  refine ⟨G,C,?_,hC,hG,?_⟩
  · intro t
    have hc := hC t
    have hi := invLine_odd t
    change ev C (-1-t)= -ev C t at hc
    change ev invLine (-1-t)= -ev invLine t at hi
    change ev G (-1-t)= -ev G t
    rw [hG,hG,hc,hi]
    grind only
  · intro t
    rw [hG,he,he]
    have hc := hce t
    have hi := invLine_scalar_odd (Z2.ofInt r) t
    grind only

/-- A normalized G difference lies in W(e), with a leading multiple of
the reciprocal line and a sharper correction in W(q+e−2). -/
theorem normalizedG_difference (q s e n : Nat) (hq : 2≤q) :
    ∃ G : WSeries e, ∃ R : WSeries (q+e-2), WSeries.OddComplete G ∧
      (∀ t, ev G t=Z2.ofInt (2^e*n : Nat)*ev invLine t+ev R t) ∧
      ∀ t, (2:Z2)*(childN q*ev G t)=
        (rawG q hq (s+2^e*n) t-rawG q hq s t)-
        (rawG q hq (s+2^e*n) (-1-t)-rawG q hq s (-1-t)) := by
  obtain ⟨R,hR⟩ := rawG_difference q s e n hq
  obtain ⟨A,hA⟩ := affine_minus_invLine q hq
  let J : WSeries (q+e-1) := WSeries.weaken (by omega)
    (boost e (WSeries.smul _ (Z2.ofInt n) A))
  let E := WSeries.add _ J R
  let C : WSeries (q+e-2) := WSeries.weaken (by omega) (WSeries.projectAt E (by omega))
  let I := WSeries.raise e (WSeries.smul 0 (Z2.ofInt n) invLine)
  let G := WSeries.add e I (WSeries.weaken (by omega) C)
  have hb := fun t => hR t
  have hc (x : Int) : Z2.ofInt (2^e*n : Nat)=childN e*Z2.ofInt n := by
    rw [Int.natCast_mul,Int.natCast_pow,Z2.cast_mul]
    rfl
  have hJ (t : Int) : ev J t=Z2.ofInt (2^e*n : Nat)*ev A t := by
    dsimp only [J]
    rw [WSeries.evaluate_weaken,ev_boost,WSeries.evaluate_smul,hc t]
    change childN e*(Z2.ofInt n*ev A t)=childN e*Z2.ofInt n*ev A t
    grind only
  have hE (t : Int) : rawG q hq (s+2^e*n) t-rawG q hq s t=
      childN q*(Z2.ofInt (2^e*n : Nat)*ev invLine t+ev E t) := by
    rw [hb,hA]
    dsimp only [E]
    rw [WSeries.evaluate_addRing,hJ]
    grind only
  have hC : WSeries.OddComplete C := WSeries.projectAt_odd E (by omega)
  have hce (t : Int) : (2:Z2)*ev C t=ev E t-ev E (-1-t) := by
    dsimp only [C]
    rw [WSeries.evaluate_weaken,WSeries.evaluate_projectAt]
  have hG (t : Int) : ev G t=Z2.ofInt (2^e*n : Nat)*ev invLine t+ev C t := by
    dsimp only [G,I]
    rw [WSeries.evaluate_addRing,WSeries.evaluate_weaken,WSeries.evaluate_raise,WSeries.evaluate_smul,hc t]
    change childN e*(Z2.ofInt n*ev invLine t)+ev C t=
      childN e*Z2.ofInt n*ev invLine t+ev C t
    grind only
  refine ⟨G,C,?_,hG,?_⟩
  · intro t
    have hh := hC t
    have hi := invLine_odd t
    change ev C (-1-t)= -ev C t at hh
    change ev invLine (-1-t)= -ev invLine t at hi
    change ev G (-1-t)= -ev G t
    rw [hG,hG,hh,hi]
    grind only
  · intro t
    rw [hG,hE,hE]
    have hi := invLine_scalar_odd (Z2.ofInt (2^e*n : Nat)) t
    have hh := hce t
    grind only

/-- The exact normalized G kernel gives the ordinary transfer for the
actual Franel numbers (not a separate power-sum definition). -/
theorem normalizedG_trace (q a : Nat) (hq : 2≤q) {h : Nat} (G : WSeries h)
    (hG : ∀ t, (2:Z2)*(childN q*ev G t)=rawG q hq (2*a+1) t-rawG q hq (2*a+1) (-1-t)) :
    Z2.ofInt (WiesnerSmallRows.franel q (2*a+1)) =
      childN q*trace (2^(q-1)) (2*a+1) (ev G) := by
  rw [← ordinary_eq_franel,ordinary_transfer2 q a hq]
  change trace (2^(q-1)) (2*a+1) (ordinaryKernel2 q (2*a+1) (childCenter q)) = _
  have hh : trace (2^(q-1)) (2*a+1) (ordinaryKernel2 q (2*a+1) (childCenter q)) =
      trace (2^(q-1)) (2*a+1) (rawG q hq (2*a+1)) := by
    apply trace_grid_congr
    intro j hj
    rw [ordinaryKernel2,rawG,fromCenter_grid q j hq,uValue_at_grid q j hq,dValue_at_grid q j hq]
  rw [hh,centered_child_size q hq]
  exact (trace_normalize (childCenter q) (2*a+1) (childN q) _ _ hG).symm

#print axioms invLine_odd
#print axioms normalizedG_exists
#print axioms normalizedG_difference
#print axioms normalizedG_trace

end WiesnerNormalizedG
