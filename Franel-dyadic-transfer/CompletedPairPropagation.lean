import RankOneCalibration

/-! Propagation of normalized alternating trace divisibility from the single
q=4 basis statement, keeping that base premise explicit. -/
namespace WiesnerPairPropagation
open WiesnerCompletion WiesnerConvolution WiesnerExponential WiesnerCompletedTrace
     WiesnerWeightedPower WiesnerNormalizedL WiesnerOrdinaryKernel WiesnerNormalizedG
     WiesnerRankOne
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

def traceQ (q r : Nat) (f : Int→Z2) : Z2 := trace (2^q) r f

def pairQ (q r s : Nat) (f : Int→Z2) : Z2 := traceQ q r f-traceQ q s f

def isOdd (n : Nat) : Prop := n%2=1

theorem traceQ_add (q r : Nat) (f g : Int→Z2) :
    traceQ q r (fun t=>f t+g t)=traceQ q r f+traceQ q r g :=
  trace_add _ _ _ _

theorem traceQ_scale (q r : Nat) (a : Z2) (f : Int→Z2) :
    traceQ q r (fun t=>a*f t)=a*traceQ q r f :=
  trace_scale _ _ _ _

theorem traceQ_sub (q r : Nat) (f g : Int→Z2) :
    traceQ q r (fun t=>f t-g t)=traceQ q r f-traceQ q r g :=
  trace_sub _ _ _ _

theorem pairQ_add (q r s : Nat) (f g : Int→Z2) :
    pairQ q r s (fun t=>f t+g t)=pairQ q r s f+pairQ q r s g := by
  rw [pairQ,traceQ_add,traceQ_add,pairQ,pairQ]
  grind only

theorem pairQ_scale (q r s : Nat) (a : Z2) (f : Int→Z2) :
    pairQ q r s (fun t=>a*f t)=a*pairQ q r s f := by
  rw [pairQ,traceQ_scale,traceQ_scale,pairQ]
  grind only

theorem res_add_of_zero {a b : Z2} {k : Nat} (hb : b.res k=0) :
    (a+b).res k=a.res k := by
  change (Z2.add a b).res k=_
  rw [Z2.add_res,hb,Int.add_zero,a.canonical]

theorem res_add_mul {a b : Z2} (ha : a.res 1=1) (hb : b.res 1=1) :
    (a*b).res 1=1 := by
  change (Z2.mul a b).res 1=_
  rw [Z2.mul_res,ha,hb]
  decide

theorem res_ofOdd (r : Nat) (hr : isOdd r) : (Z2.ofInt r).res 1=1 := by
  unfold isOdd at hr
  rw [Z2.ofInt_res]
  change (r:Int)%2=1
  omega

theorem residue_deep_trace (q r k h : Nat)
    (H : ∀ a : WSeries 0, WSeries.OddComplete a → (traceQ q r (ev a)).res k=0)
    (a : WSeries h) (ha : WSeries.OddComplete a) :
    (traceQ q r (ev a)).res (h+k)=0 := by
  have he : ev a =(fun t=>Z2.ofInt (modulus h)*ev (WSeries.descend a) t) := by
    funext t
    change ev a t=Z2.mul (Z2.ofInt (modulus h)) (ev (WSeries.descend a) t)
    rw [← WSeries.evaluate_raise,WSeries.raise_descend]
  rw [he,traceQ_scale]
  change (Z2.mul (Z2.ofInt (modulus h)) _).res (h+k)=0
  rw [Z2.mul_power_res,H _ (WSeries.descend_odd a ha),Int.mul_zero]

theorem residue_deep_pair (q r s k h : Nat)
    (H : ∀ a : WSeries 0, WSeries.OddComplete a → (pairQ q r s (ev a)).res k=0)
    (a : WSeries h) (ha : WSeries.OddComplete a) :
    (pairQ q r s (ev a)).res (h+k)=0 := by
  have he : ev a =(fun t=>Z2.ofInt (modulus h)*ev (WSeries.descend a) t) := by
    funext t
    change ev a t=Z2.mul (Z2.ofInt (modulus h)) (ev (WSeries.descend a) t)
    rw [← WSeries.evaluate_raise,WSeries.raise_descend]
  rw [he,pairQ_scale]
  change (Z2.mul (Z2.ofInt (modulus h)) _).res (h+k)=0
  rw [Z2.mul_power_res,H _ (WSeries.descend_odd a ha),Int.mul_zero]

theorem traceQ_normalized (q r : Nat) (hq : 2≤q) (hr : isOdd r) {h k : Nat}
    (g : WSeries h) (L : WSeries k)
    (hL : ∀ t, (2:Z2)*(4*ev L t)=rawL q hq r (ev g) t-rawL q hq r (ev g) (-1-t)) :
    traceQ q r (ev g)=4*traceQ (q-1) r (ev L) := by
  unfold isOdd at hr
  obtain ⟨a,rfl⟩ : ∃ a, r=2*a+1 := ⟨r/2,by omega⟩
  exact normalizedL_trace q a hq g L hL

theorem pairQ_normalized (q s e n : Nat) (hq : 4≤q) (hs : isOdd s) (he : 1≤e)
    (g : WSeries 0) (hg : WSeries.OddComplete g) :
    ∃ L : WSeries 0, ∃ B : WSeries (q-4), ∃ E : WSeries (q-4+e),
      WSeries.OddComplete L ∧ WSeries.OddComplete B ∧ WSeries.OddComplete E ∧
      (∀ t, ev L t=ev (WSeries.averageAt g hg) t+ev B t) ∧
      pairQ q (s+2^e*n) s (ev g)=
      4*(pairQ (q-1) (s+2^e*n) s (ev L)+traceQ (q-1) s (ev E)) := by
  let r := s+2^e*n
  have hr : isOdd r := by
    have hb : 2∣2^e*n := by
      refine Nat.dvd_trans ?_ (Nat.dvd_mul_right _ _)
      rw [show e=(e-1)+1 by omega,Nat.pow_succ]
      exact Nat.dvd_mul_left _ _
    have hc := Nat.dvd_iff_mod_eq_zero.mp hb
    unfold isOdd at *
    dsimp only [r]
    omega
  have hL0 := normalizedL_exists q r hq g hg
  obtain ⟨L,B,hL,hB,havg,hLt⟩ := hL0
  obtain ⟨M,_,hM,_,_,hMt⟩ := normalizedL_exists q s hq g hg
  have hE0 := normalizedL_difference q s e n hq g
  obtain ⟨E,hE,hEt⟩ := hE0
  have hE : WSeries.OddComplete E := hE
  have heval (t : Int) : ev E t=ev L t-ev M t := by
    apply Z2.mul_power_cancel 3
    change (8:Z2)*ev E t=8*(ev L t-ev M t)
    have h8 (x : Z2) : (8:Z2)*x=(2:Z2)*(4*x) := by grind only
    rw [h8,show (8:Z2)*(ev L t-ev M t)=2*(4*ev L t)-2*(4*ev M t) by grind only,
      hEt,hLt,hMt]
    grind only
  have hTr := traceQ_normalized q r (by omega) hr g L hLt
  have hTs := traceQ_normalized q s (by omega) hs g M hMt
  have hc : traceQ (q-1) s (ev E)=traceQ (q-1) s (ev L)-traceQ (q-1) s (ev M) := by
    rw [show ev E = (fun t=>ev L t-ev M t) from funext heval,traceQ_sub]
  refine ⟨L,WSeries.weaken (by omega) B,WSeries.weaken (by omega) E,hL,hB,hE,havg,?_⟩
  change pairQ q r s (ev g)=4*(pairQ (q-1) r s (ev L)+traceQ (q-1) s (ev E))
  rw [pairQ,hTr,hTs,hc,pairQ]
  grind only

/-- The ordinary alternating traces need this single family of level-four
divisibility facts. -/
def TraceBase : Prop :=
  ∀ r, isOdd r → ∀ g : WSeries 0, WSeries.OddComplete g → (traceQ 4 r (ev g)).res 8=0

/-- The mixed level-four facts on all odd completed series and on the
specific line. No boundedness of the exponents appears in this premise. -/
def PairBase : Prop :=
  ∀ s e n, isOdd s → 1≤e → isOdd n →
    (∀ g : WSeries 0, WSeries.OddComplete g → (pairQ 4 (s+2^e*n) s (ev g)).res (8+e-1)=0) ∧
    (pairQ 4 (s+2^e*n) s (ev line)).res (8+e) = modulus (8+e-1)

theorem trace_integral_all (base : TraceBase) (q : Nat) (hq : 4≤q) (r : Nat) (hr : isOdd r)
    (g : WSeries 0) (hg : WSeries.OddComplete g) :
    (traceQ q r (ev g)).res (2*q)=0 := by
  induction q using Nat.strongRecOn generalizing g with
  | ind q ih =>
    by_cases h4 : q=4
    · subst q
      exact base r hr g hg
    · obtain ⟨L,_,hL,_,_,hLt⟩ := normalizedL_exists q r hq g hg
      rw [traceQ_normalized q r (by omega) hr g L hLt,show 2*q=2+2*(q-1) by omega]
      change (Z2.mul (Z2.ofInt (modulus 2)) _).res (2+2*(q-1))=0
      rw [Z2.mul_power_res,ih (q-1) (by omega) (by omega) L hL,Int.mul_zero]

theorem pair_propagates (base : TraceBase) (pbase : PairBase)
    (q s e n : Nat) (hq : 4≤q) (hs : isOdd s) (he : 1≤e) (hn : isOdd n) :
    (∀ g : WSeries 0, WSeries.OddComplete g → (pairQ q (s+2^e*n) s (ev g)).res (2*q+e-1)=0) ∧
    (pairQ q (s+2^e*n) s (ev line)).res (2*q+e)=modulus (2*q+e-1) := by
  induction q using Nat.strongRecOn with
  | ind q ih =>
    by_cases h4 : q=4
    · subst q
      exact pbase s e n hs he hn
    · have pred := ih (q-1) (by omega) (by omega)
      have htrace := fun g hg => trace_integral_all base (q-1) (by omega) s hs g hg
      have hTextra (E : WSeries (q-4+e)) (hE : WSeries.OddComplete E) :
          (traceQ (q-1) s (ev E)).res (2*(q-1)+e)=0 := by
        have hhi := residue_deep_trace (q-1) s (2*(q-1)) (q-4+e) htrace E hE
        exact Z2.vanishes_lower (by omega) hhi
      constructor
      · intro g hg
        obtain ⟨L,_,E,hL,_,hE,_,hp⟩ := pairQ_normalized q s e n hq hs he g hg
        rw [hp,show 2*q+e-1=2+(2*(q-1)+e-1) by omega]
        change (Z2.mul (Z2.ofInt (modulus 2)) _).res (2+(2*(q-1)+e-1))=0
        rw [Z2.mul_power_res,res_add_of_zero (Z2.vanishes_lower (by omega) (hTextra E hE)),
          pred.1 L hL,Int.mul_zero]
      · obtain ⟨L,B,E,_,hB,hE,havg,hp⟩ := pairQ_normalized q s e n hq hs he line line_odd
        have hev : ev L =(fun t=>ev line t+ev B t) := by
          funext t
          rw [havg,evaluate_average_line]
        have hb := residue_deep_pair (q-1) (s+2^e*n) s (2*(q-1)+e-1) (q-4) pred.1 B hB
        have hb := Z2.vanishes_lower (by omega : 2*(q-1)+e≤(q-4)+(2*(q-1)+e-1)) hb
        rw [hp,hev,pairQ_add,show 2*q+e=2+(2*(q-1)+e) by omega]
        change (Z2.mul (Z2.ofInt (modulus 2)) _).res (2+(2*(q-1)+e))=_
        rw [Z2.mul_power_res,res_add_of_zero (hTextra E hE),res_add_of_zero hb,pred.2,← modulus_add]
        congr 1
        omega

theorem pair_reciprocal_odd (base : TraceBase) (pbase : PairBase)
    (q s e n : Nat) (hq : 5≤q) (hs : isOdd s) (he : 1≤e) (hn : isOdd n) :
    (pairQ q (s+2^e*n) s (ev invLine)).res (2*q+e)=modulus (2*q+e-1) := by
  have pred := pair_propagates base pbase (q-1) s e n (by omega) hs he hn
  obtain ⟨L,B,E,_,hB,hE,havg,hp⟩ := pairQ_normalized q s e n (by omega) hs he invLine invLine_odd
  obtain ⟨A,hA,hAE⟩ := reciprocal_rank_one
  have htrace := fun g hg=>trace_integral_all base (q-1) (by omega) s hs g hg
  have heE := residue_deep_trace (q-1) s (2*(q-1)) (q-4+e) htrace E hE
  have heE := Z2.vanishes_lower (by omega : 2*(q-1)+e≤q-4+e+2*(q-1)) heE
  have hev : ev L =(fun t=>(ev line t+ev A t)+ev B t) := by
    funext t
    rw [havg,hAE]
  have ha := residue_deep_pair (q-1) (s+2^e*n) s (2*(q-1)+e-1) 1 pred.1 A hA
  have ha := Z2.vanishes_lower (by omega : 2*(q-1)+e≤1+(2*(q-1)+e-1)) ha
  have hb := residue_deep_pair (q-1) (s+2^e*n) s (2*(q-1)+e-1) (q-4) pred.1 B hB
  have hb := Z2.vanishes_lower (by omega : 2*(q-1)+e≤(q-4)+(2*(q-1)+e-1)) hb
  rw [hp,hev,pairQ_add,pairQ_add,show 2*q+e=2+(2*(q-1)+e) by omega]
  change (Z2.mul (Z2.ofInt (modulus 2)) _).res (2+(2*(q-1)+e))=_
  rw [Z2.mul_power_res,res_add_of_zero heE,res_add_of_zero hb,res_add_of_zero ha,pred.2,← modulus_add]
  congr 1
  omega

#print axioms trace_integral_all
#print axioms pair_propagates
#print axioms pair_reciprocal_odd

end WiesnerPairPropagation
