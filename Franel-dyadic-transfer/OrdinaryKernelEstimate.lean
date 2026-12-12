import NormalizedLKernel

/-! Exact leading term and mixed-exponent estimates for the completed ordinary
kernel before odd projection, with the division by the child length cleared. -/
namespace WiesnerOrdinaryKernel
open WiesnerCompletion WiesnerReciprocalSums WiesnerConvolution WiesnerExponential
     WiesnerCenteredKernels WiesnerWeightedPower WiesnerCompletedTrace WiesnerNormalizedL
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

abbrev childN (q : Nat) : Z2 := Z2.ofInt (modulus q)
def baseH (q : Nat) : WSeries 0 := reciprocalAffine (childCenter q)

noncomputable def rawG (q : Nat) (hq : 2≤q) (r : Nat) (t : Int) : Z2 :=
  uValue q hq t^r*(1-dValue q t^r)

theorem dValue_explicit (q : Nat) (t : Int) :
    dValue q t=1-childN q*ev (baseH q) t := by
  unfold dValue baseH
  rw [weightedDCorrection_eval,evaluate_reciprocalAffine]
  change 1+ -(childN q*oddInv _ _) = 1-childN q*oddInv _ _
  grind only

private theorem dCorrection_eval (q : Nat) (t : Int) :
    ev (weightedDCorrection q (childCenter q)) t= -(childN q*ev (baseH q) t) := by
  rw [weightedDCorrection_eval,baseH,evaluate_reciprocalAffine]
  rfl

/-- The exact unprojected D quotient and its linear term, for every natural
exponent and every q≥2. -/
theorem d_value_quotient (q r : Nat) :
    ∃ Q : WSeries 0, ∃ R : WSeries q, ∀ t,
      childN q*ev Q t=1-dValue q t^r ∧
      ev Q t=Z2.ofInt r*ev (baseH q) t-ev R t := by
  obtain ⟨b,c,hbc⟩ := ordinary_power_expansion (weightedDCorrection q (childCenter q)) r
  let R : WSeries q := WSeries.weaken (by omega) (lowerBy c q (by omega))
  let Q := WSeries.sub 0 (WSeries.smul 0 (Z2.ofInt r) (baseH q)) (WSeries.toBase R)
  have hR (t : Int) : childN q*ev R t=ev c t := by
    dsimp only [R]
    rw [WSeries.evaluate_weaken]
    exact evaluate_lowerBy c q (by omega) t
  have hQ (t : Int) : ev Q t=Z2.ofInt r*ev (baseH q) t-ev R t := by
    dsimp only [Q]
    rw [WSeries.evaluate_subRing,WSeries.evaluate_smul,WSeries.evaluate_toBase]
    rfl
  refine ⟨Q,R,fun t=>⟨?_,hQ t⟩⟩
  have h1 : dValue q t^r=1+ev b t := (hbc t).1
  have h2 := (hbc t).2
  rw [dCorrection_eval] at h2
  rw [hQ,h1]
  have h3 := hR t
  grind only

private theorem dpow_add (x : Z2) (r s : Nat) : x^(r+s)=x^r*x^s :=
  WiesnerScalarBlock.zpow_add x r s

/-- Exact mixed quotient with first-order residual in W(q+e−1). -/
theorem d_value_difference (q s e n : Nat) (hq : 1≤q) :
    ∃ R : WSeries (q+e-1), ∀ t,
      dValue q t^s-dValue q t^(s+2^e*n : Nat)=
        childN q*(dValue q t^s*(Z2.ofInt (2^e*n : Nat)*ev (baseH q) t-ev R t)) := by
  obtain ⟨b,c,hbc⟩ := weighted_power_expansion hq (weightedDCorrection q (childCenter q)) e n
  let R : WSeries (q+e-1) := WSeries.weaken (by omega) (lowerBy c q (by omega))
  have hR (t : Int) : childN q*ev R t=ev c t := by
    dsimp only [R]
    rw [WSeries.evaluate_weaken]
    exact evaluate_lowerBy c q (by omega) t
  refine ⟨R,?_⟩
  intro t
  have hh1 : dValue q t^(2^e*n : Nat)=1+ev b t := (hbc t).1
  have hh2 := (hbc t).2
  rw [dCorrection_eval] at hh2
  rw [dpow_add,hh1]
  have hh3 := hR t
  grind only

/-- Dividing the raw G kernel by 2^q has leading term `r H` and error
in W(q−1). The identity is stated without using a field inverse of 2. -/
theorem rawG_leading (q r : Nat) (hq : 2≤q) :
    ∃ R : WSeries (q-1), ∀ t,
      rawG q hq r t=childN q*(Z2.ofInt r*ev (baseH q) t+ev R t) := by
  obtain ⟨ur,_,hur⟩ := ordinary_power_expansion (weightedUCorrection q hq (childCenter q)) r
  obtain ⟨Q,C,hQC⟩ := d_value_quotient q r
  let R := WSeries.sub (q-1) (WSeries.weaken (by omega) (convolve ur Q)) (WSeries.weaken (by omega) C)
  refine ⟨R,?_⟩
  intro t
  have hu : uValue q hq t^r=1+ev ur t := (hur t).1
  have hQ := (hQC t).1
  have hC := (hQC t).2
  rw [rawG,hu,← hQ]
  dsimp only [R]
  rw [WSeries.evaluate_subRing,WSeries.evaluate_weaken,evaluate_convolve,WSeries.evaluate_weaken]
  change (1+ev ur t)*(childN q*ev Q t)=
    childN q*(Z2.ofInt r*ev (baseH q) t+(ev ur t*ev Q t-ev C t))
  rw [hC]
  grind only

/-- Full mixed first-order estimate for the raw G kernel. For exponents
separated by `2^e*n`, the quotient difference is `2^e*n*H` modulo
W(q+e−1). This covers q=2 for the unprojected estimate. -/
theorem rawG_difference (q s e n : Nat) (hq : 2≤q) :
    ∃ R : WSeries (q+e-1), ∀ t,
      rawG q hq (s+2^e*n) t-rawG q hq s t=
        childN q*(Z2.ofInt (2^e*n : Nat)*ev (baseH q) t+ev R t) := by
  obtain ⟨u,hu⟩ := weighted_power_difference (by omega : 1≤q-1)
    (weightedUCorrection q hq (childCenter q)) e n s
  obtain ⟨us,_,hus⟩ := ordinary_power_expansion (weightedUCorrection q hq (childCenter q)) s
  obtain ⟨ds,_,hds⟩ := ordinary_power_expansion (weightedDCorrection q (childCenter q)) s
  obtain ⟨Q,_,hQ⟩ := d_value_quotient q (s+2^e*n)
  obtain ⟨C,hC⟩ := d_value_difference q s e n (by omega)
  let H := boost e (WSeries.smul 0 (Z2.ofInt n) (baseH q))
  let a := WSeries.add (q-1) us (WSeries.weaken (by omega)
    (convolve (onePlus us) ds))
  let P := WSeries.weaken (by omega : q+e-1≤(q-1+e)+0) (convolve u Q)
  let E := WSeries.weaken (by omega : q+e-1≤(q-1)+(0+e)) (convolve a H)
  let T := WSeries.weaken (by omega : q+e-1≤0+(q+e-1))
    (convolve (onePlus a) C)
  let R := WSeries.sub (q+e-1) (WSeries.add _ P E) T
  refine ⟨R,?_⟩
  intro t
  have hU : uValue q hq t^(s+2^e*n : Nat)-uValue q hq t^s=ev u t := hu t
  have hUs : uValue q hq t^s=1+ev us t := (hus t).1
  have hDs : dValue q t^s=1+ev ds t := (hds t).1
  have ha : 1+ev a t=uValue q hq t^s*dValue q t^s := by
    rw [hUs,hDs]
    dsimp only [a]
    rw [WSeries.evaluate_addRing,WSeries.evaluate_weaken,evaluate_convolve,ev_onePlus]
    change 1+(ev us t+(1+ev us t)*ev ds t)=(1+ev us t)*(1+ev ds t)
    grind only
  have hH : ev H t=Z2.ofInt (2^e*n : Nat)*ev (baseH q) t := by
    dsimp only [H]
    rw [ev_boost,WSeries.evaluate_smul,Int.natCast_mul,Int.natCast_pow,Z2.cast_mul]
    change Z2.ofInt (modulus e)*(Z2.ofInt n*ev (baseH q) t)=
      Z2.ofInt (modulus e)*Z2.ofInt n*ev (baseH q) t
    grind only
  have hR : ev R t=ev u t*ev Q t+ev a t*ev H t-(1+ev a t)*ev C t := by
    dsimp only [R,P,E,T]
    rw [WSeries.evaluate_subRing,WSeries.evaluate_addRing]
    simp only [WSeries.evaluate_weaken,evaluate_convolve,ev_onePlus]
    rfl
  rw [hR,← hH,rawG,rawG]
  have hQt := (hQ t).1
  have hCt := hC t
  rw [← hH] at hCt
  calc
    _ = (uValue q hq t^(s+2^e*n : Nat)-uValue q hq t^s)*(1-dValue q t^(s+2^e*n : Nat))+
        uValue q hq t^s*(dValue q t^s-dValue q t^(s+2^e*n : Nat)) := by grind only
    _ = ev u t*(childN q*ev Q t)+uValue q hq t^s*
        (childN q*(dValue q t^s*(ev H t-ev C t))) := by rw [hU,← hQt,hCt]
    _ = childN q*(ev H t+(ev u t*ev Q t+ev a t*ev H t-(1+ev a t)*ev C t)) := by
      have hc (u N d x : Z2) : u*(N*(d*x))=N*((u*d)*x) := by grind only
      rw [hc (uValue q hq t^s) (childN q),← ha]
      grind only

#print axioms d_value_quotient
#print axioms d_value_difference
#print axioms rawG_leading
#print axioms rawG_difference

end WiesnerOrdinaryKernel
