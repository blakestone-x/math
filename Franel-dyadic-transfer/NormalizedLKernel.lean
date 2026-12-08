import WeightedSubstitution
import CompletedTrace

/-! Full completed alternating kernel and its dyadic exponent-difference
filtration estimates, including the exact transfer of the finite trace. -/
namespace WiesnerNormalizedL
open WiesnerCompletion WiesnerReciprocalSums WiesnerConvolution WiesnerExponential
     WiesnerCenteredKernels WiesnerWeightedPower WiesnerCompletedTrace WiesnerBlock
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

def childCenter (q : Nat) : Nat := 2^(q-2)

noncomputable def uValue (q : Nat) (hq : 2≤q) (t : Int) : Z2 :=
  1+ev (weightedUCorrection q hq (childCenter q : Int)) t

def dValue (q : Nat) (t : Int) : Z2 :=
  1+ev (weightedDCorrection q (childCenter q : Int)) t

noncomputable def rawL (q : Nat) (hq : 2≤q) (r : Nat) (f : Int→Z2) (t : Int) : Z2 :=
  uValue q hq t^r*(f (2*t)+dValue q t^r*f (2*t+1))

private theorem cube8 :
    Z2.ofInt (modulus 3)=(2:Z2)*4 := by
  change Z2.ofInt (modulus 3)=Z2.mul (Z2.ofInt 2) (Z2.ofInt 4)
  rw [Z2.mul_ofInt]
  rfl

theorem rawL_correction (q : Nat) (hq : 2≤q) (r : Nat) {h : Nat} (g : WSeries h) :
    ∃ b : WSeries (h+q-1), ∀ t,
      rawL q hq r (ev g) t=ev (WSeries.numeratorComplete g) t+ev b t := by
  obtain ⟨ur,_,hur⟩ := ordinary_power_expansion (weightedUCorrection q hq (childCenter q)) r
  obtain ⟨dr,_,hdr⟩ := ordinary_power_expansion (weightedDCorrection q (childCenter q)) r
  let g1 := WSeries.dilateComplete (WSeries.translateComplete g 1) 2
  let p := convolve ur (WSeries.numeratorComplete g)
  let s := convolve (onePlus ur) (convolve dr g1)
  refine ⟨WSeries.add _ (WSeries.weaken (by omega) p) (WSeries.weaken (by omega) s),?_⟩
  intro t
  have hu : (uValue q hq t)^r=1+ev ur t := (hur t).1
  have hd : (dValue q t)^r=1+ev dr t := (hdr t).1
  unfold rawL
  rw [hu,hd,WSeries.evaluate_addRing,WSeries.evaluate_weaken,WSeries.evaluate_weaken]
  simp only [p,s,g1,evaluate_convolve,ev_onePlus,WSeries.evaluate_dilate,WSeries.evaluate_translation,
    WSeries.evaluate_numerator]
  change (1+ev ur t)*(ev g (2*t)+(1+ev dr t)*ev g (2*t+1))=
    ev g (2*t)+ev g (2*t+1)+
      (ev ur t*(ev g (2*t)+ev g (2*t+1))+(1+ev ur t)*(ev dr t*ev g (2*t+1)))
  grind only

/-- The unnormalized L difference improves by the full dyadic separation
of the exponents; no parity hypothesis on the exponents is needed. -/
theorem rawL_difference (q : Nat) (hq : 2≤q) (s e n : Nat) {h : Nat} (g : WSeries h) :
    ∃ b : WSeries (h+q-1+e), ∀ t,
      rawL q hq (s+2^e*n) (ev g) t-rawL q hq s (ev g) t=ev b t := by
  obtain ⟨u,hu⟩ := weighted_power_difference (by omega : 1≤q-1)
    (weightedUCorrection q hq (childCenter q)) e n s
  obtain ⟨d,hd⟩ := weighted_power_difference (by omega : 1≤q)
    (weightedDCorrection q (childCenter q)) e n s
  let g0 := WSeries.dilateComplete g 2
  let g1 := WSeries.dilateComplete (WSeries.translateComplete g 1) 2
  let us := weightedPow (onePlus (weightedUCorrection q hq (childCenter q))) s
  let dr := weightedPow (onePlus (weightedDCorrection q (childCenter q))) (s+2^e*n)
  let p := convolve u (WSeries.add _ g0 (WSeries.weaken (by omega) (convolve dr g1)))
  let v := convolve us (convolve d g1)
  refine ⟨WSeries.add _ (WSeries.weaken (by omega) p) (WSeries.weaken (by omega) v),?_⟩
  intro t
  have hu' : (uValue q hq t)^(s+2^e*n)-(uValue q hq t)^s=ev u t := hu t
  have hd' : (dValue q t)^(s+2^e*n)-(dValue q t)^s=ev d t := hd t
  unfold rawL
  simp only [WSeries.evaluate_addRing,WSeries.evaluate_weaken,p,v,us,dr,g0,g1,
    evaluate_convolve,ev_pow,ev_onePlus,WSeries.evaluate_dilate,WSeries.evaluate_translation]
  change (uValue q hq t)^(s+2^e*n)*(ev g (2*t)+(dValue q t)^(s+2^e*n)*ev g (2*t+1))-
      (uValue q hq t)^s*(ev g (2*t)+(dValue q t)^s*ev g (2*t+1))=
      ev u t*(ev g (2*t)+(dValue q t)^(s+2^e*n)*ev g (2*t+1))+
      (uValue q hq t)^s*(ev d t*ev g (2*t+1))
  rw [← hu',← hd']
  grind only

theorem divide_oddNumerator {k : Nat} (a : WSeries k) (hk : 3≤k) :
    ∃ b : WSeries (k-3), WSeries.OddComplete b ∧ ∀ t,
      Z2.ofInt (modulus 3)*ev b t=ev a t-ev a (-1-t) := by
  let b := lowerBy (WSeries.oddNumerator a) 3 hk
  have hb (t : Int) : Z2.ofInt (modulus 3)*ev b t=ev a t-ev a (-1-t) := by
    change Z2.mul (Z2.ofInt (modulus 3)) (ev (lowerBy (WSeries.oddNumerator a) 3 hk) t)=_
    rw [evaluate_lowerBy,WSeries.evaluate_oddNumerator]
  refine ⟨b,?_,hb⟩
  intro t
  apply Z2.mul_power_cancel 3
  change Z2.ofInt (modulus 3)*ev b (-1-t)=Z2.ofInt (modulus 3)*(-ev b t)
  rw [show ∀ x : Z2, Z2.ofInt (modulus 3)*(-x)= -(Z2.ofInt (modulus 3)*x) by intro; grind only,
    hb,hb,show (-1:Int)-(-1-t)=t by omega]
  grind only

/-- For an odd input, normalized L equals the exact averaging operator plus
a correction in W(h+q-4), and remains odd. -/
theorem normalizedL_exists (q r : Nat) (hq : 4≤q) {h : Nat} (g : WSeries h) (hg : WSeries.OddComplete g) :
    ∃ L : WSeries h, ∃ B : WSeries (h+q-4),
      WSeries.OddComplete L ∧ WSeries.OddComplete B ∧
      (∀ t, ev L t=ev (WSeries.averageAt g hg) t+ev B t) ∧
      ∀ t, (2:Z2)*(4*ev L t)=rawL q (by omega) r (ev g) t-rawL q (by omega) r (ev g) (-1-t) := by
  obtain ⟨b,hb⟩ := rawL_correction q (by omega) r g
  obtain ⟨B0,hodd,hB0⟩ := divide_oddNumerator b (by omega)
  let B : WSeries (h+q-4) := WSeries.weaken (by omega) B0
  let L := WSeries.add h (WSeries.averageAt g hg) (WSeries.weaken (by omega) B)
  have hde (t : Int) : ev L t=ev (WSeries.averageAt g hg) t+ev B t := by
    dsimp only [L]; rw [WSeries.evaluate_addRing,WSeries.evaluate_weaken]
  have he (t : Int) : ev B t=ev B0 t := WSeries.evaluate_weaken _ _ _
  refine ⟨L,B,?_,?_,hde,?_⟩
  · intro t
    rw [hde,hde,he,he]
    have ho := WSeries.averageAt_odd g hg t
    have hp := hodd t
    change ev (WSeries.averageAt g hg) (-1-t)= -ev (WSeries.averageAt g hg) t at ho
    change ev B0 (-1-t)= -ev B0 t at hp
    rw [ho,hp]
    change _ = -(ev (WSeries.averageAt g hg) t+ev B0 t)
    grind only
  · intro t
    exact hodd t
  · intro t
    have ha := WSeries.evaluate_averageAt g hg t
    have hn := WSeries.evaluate_numerator g t
    have hr := WSeries.numerator_odd_complete g hg t
    change ev (WSeries.numeratorComplete g) (-1-t)= -ev (WSeries.numeratorComplete g) t at hr
    change (4:Z2)*ev (WSeries.averageAt g hg) t=ev g (2*t)+ev g (2*t+1) at ha
    have hB (t : Int) : (2:Z2)*(4*ev B t)=ev b t-ev b (-1-t) := by
      rw [he,← Lean.Grind.Semiring.mul_assoc,← cube8,hB0]
    rw [hde,hb,hb,hr]
    have ht := hB t
    change ev (WSeries.numeratorComplete g) t=ev g (2*t)+ev g (2*t+1) at hn
    grind only

/-- Difference of normalized L kernels lies in W(h+q-4+e), up to the exact
common normalizing factor 8 on the reflected numerator. -/
theorem normalizedL_difference (q s e n : Nat) (hq : 4≤q) {h : Nat} (g : WSeries h) :
    ∃ B : WSeries (h+q-4+e), WSeries.OddComplete B ∧ ∀ t,
      (2:Z2)*(4*ev B t)=
        (rawL q (by omega) (s+2^e*n) (ev g) t-rawL q (by omega) s (ev g) t)-
        (rawL q (by omega) (s+2^e*n) (ev g) (-1-t)-rawL q (by omega) s (ev g) (-1-t)) := by
  obtain ⟨b,hb⟩ := rawL_difference q (by omega) s e n g
  obtain ⟨B,hOdd,hB⟩ := divide_oddNumerator b (by omega)
  refine ⟨WSeries.weaken (by omega) B,hOdd,?_⟩
  intro t
  rw [WSeries.evaluate_weaken,← Lean.Grind.Semiring.mul_assoc,← cube8,hB,hb,hb]

theorem centered_child_size (q : Nat) (hq : 2≤q) :
    2^(q-1)=2*childCenter q := by
  calc
    2^(q-1)=2^(1+(q-2)) := by congr 1; omega
    _=2*childCenter q := by rw [Nat.pow_add]; rfl

theorem child_center_exact (q j : Nat) (hq : 2≤q) :
    center (2^(q-1)) j=(j:Int)-(childCenter q : Int) := by
  unfold center
  rw [centered_child_size q hq]
  congr 2
  omega

theorem uValue_at_grid (q j : Nat) (hq : 2≤q) :
    uValue q hq (center (2^(q-1)) j)=WiesnerBlockIdentity.blockProduct q j := by
  rw [child_center_exact q j hq]
  exact centeredU_eval q _ j hq

theorem dValue_at_grid (q j : Nat) (hq : 2≤q) :
    dValue q (center (2^(q-1)) j)=WiesnerScalarBlock.blockFactor q j := by
  rw [child_center_exact q j hq]
  exact centeredD_eval q _ j

theorem fromCenter_grid (q j : Nat) (hq : 2≤q) :
    fromCenter (childCenter q) (center (2^(q-1)) j)=j := by
  unfold fromCenter
  rw [child_center_exact q j hq,show (j:Int)-(childCenter q:Int)+(childCenter q:Int)=j by omega]
  simp

theorem trace_grid_congr (N r : Nat) (f g : Int→Z2)
    (hg : ∀ j<N,f (center N j)=g (center N j)) :
    trace N r f=trace N r g := by
  unfold trace
  have hi (m : Nat) (hm : m≤N) :
      zsum (fun j=>(-1:Z2)^j*ibin N j^r*f (center N j)) m =
      zsum (fun j=>(-1:Z2)^j*ibin N j^r*g (center N j)) m := by
    induction m with
    | zero => rfl
    | succ m ih => rw [zsum,zsum,ih (by omega),hg m (by omega)]
  exact hi N (by omega)

/-- Actual finite alternating recursion with any normalized completed kernel
satisfying the pointwise multiplication identity. -/
theorem normalizedL_trace (q a : Nat) (hq : 2≤q) {h k : Nat}
    (g : WSeries h) (L : WSeries k)
    (hL : ∀ t, (2:Z2)*(4*ev L t)=rawL q hq (2*a+1) (ev g) t-
      rawL q hq (2*a+1) (ev g) (-1-t)) :
    trace (2^q) (2*a+1) (ev g)=4*trace (2^(q-1)) (2*a+1) (ev L) := by
  rw [trace_transfer q a hq]
  have hh : trace (2^(q-1)) (2*a+1) (alternatingKernel2 q (2*a+1) (childCenter q) (ev g)) =
      trace (2^(q-1)) (2*a+1) (rawL q hq (2*a+1) (ev g)) := by
    apply trace_grid_congr
    intro j hj
    rw [alternatingKernel2,rawL,fromCenter_grid q j hq,uValue_at_grid q j hq,dValue_at_grid q j hq]
  change trace (2^(q-1)) (2*a+1) (alternatingKernel2 q (2*a+1) (childCenter q) (ev g)) = _
  rw [hh,centered_child_size q hq]
  exact (trace_normalize (childCenter q) (2*a+1) 4 _ _ hL).symm

#print axioms rawL_correction
#print axioms rawL_difference
#print axioms normalizedL_exists
#print axioms normalizedL_difference
#print axioms normalizedL_trace

end WiesnerNormalizedL
