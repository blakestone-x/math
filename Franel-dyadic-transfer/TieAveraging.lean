import AllRowExponentPair

/-! Exact stabilization of the repeated completed averaging at every graded
precision. This is the operator ingredient of the Wiesner equality case. -/
namespace WiesnerTie
open WiesnerAveraging WiesnerCompletion WiesnerWeightedPower WiesnerRankOne
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

theorem odd_add {h : Nat} {a b : WSeries h} (ha : WSeries.OddComplete a)
    (hb : WSeries.OddComplete b) : WSeries.OddComplete (WSeries.add h a b) := by
  intro t
  have ha := ha t
  have hb := hb t
  change ev a (-1-t)= -ev a t at ha
  change ev b (-1-t)= -ev b t at hb
  change ev (WSeries.add h a b) (-1-t)= -ev (WSeries.add h a b) t
  rw [WSeries.evaluate_addRing,WSeries.evaluate_addRing,ha,hb]
  grind only

theorem odd_sub {h : Nat} {a b : WSeries h} (ha : WSeries.OddComplete a)
    (hb : WSeries.OddComplete b) : WSeries.OddComplete (WSeries.sub h a b) := by
  intro t
  have ha := ha t
  have hb := hb t
  change ev a (-1-t)= -ev a t at ha
  change ev b (-1-t)= -ev b t at hb
  change ev (WSeries.sub h a b) (-1-t)= -ev (WSeries.sub h a b) t
  rw [WSeries.evaluate_subRing,WSeries.evaluate_subRing,ha,hb]
  grind only

theorem odd_smul {h : Nat} (x : Z2) {a : WSeries h} (ha : WSeries.OddComplete a) :
    WSeries.OddComplete (WSeries.smul h x a) := by
  intro t
  have hh := ha t
  change ev a (-1-t)= -ev a t at hh
  change ev (WSeries.smul h x a) (-1-t)= -ev (WSeries.smul h x a) t
  rw [WSeries.evaluate_smul,WSeries.evaluate_smul,hh]
  change x*(-ev a t)= -(x*ev a t)
  grind only

private theorem line_smul (z : Z2) : WSeries.lineComplete z=WSeries.smul 0 z line := by
  apply WSeries.ext
  intro d
  rcases d with _|d
  · change z = Z2.mul z (Z2.ofInt 1)
    rw [Z2.mul_comm,Z2.one_mul]
  rcases d with _|d
  · change Z2.mul (Z2.ofInt (modulus 1)) z =
      Z2.mul z (Z2.mul (Z2.ofInt (modulus 1)) (Z2.ofInt 1))
    rw [Z2.mul_comm (Z2.ofInt (modulus 1)) (Z2.ofInt 1),Z2.one_mul,Z2.mul_comm]
  · change Z2.ofInt 0 = Z2.mul z (Z2.ofInt 0)
    rw [WiesnerReciprocalSums.mul_zero]

theorem evaluate_line_smul (z : Z2) (t : Int) :
    ev (WSeries.lineComplete z) t=z*ev line t := by
  rw [line_smul,WSeries.evaluate_smul]
  rfl

private theorem avg_base_rank (a : WSeries 0) (ha : WSeries.OddComplete a) :
    ∃ z : Z2, ∃ R : WSeries 1, WSeries.OddComplete R ∧ ∀ t,
      ev (WSeries.averageComplete a ha) t=z*ev line t+ev R t := by
  let b := WSeries.averageComplete a ha
  let L := WSeries.lineComplete (WSeries.slopeComplete a)
  have he (d : Nat) : (b.coeff d).res (weight d+1)=(L.coeff d).res (weight d+1) :=
    WSeries.completed_rank_one a ha d
  let R : WSeries 1 := ⟨(WSeries.sub 0 b L).coeff, fun d=>by
    change (Z2.sub (b.coeff d) (L.coeff d)).res (weight d+1)=0
    rw [Z2.sub_res,he,Int.sub_self,Int.zero_emod]⟩
  have h0 : WSeries.toBase R = WSeries.sub 0 b L := WSeries.ext (fun _=>rfl)
  have hR (t : Int) : ev R t=ev b t-ev L t := by
    rw [← WSeries.evaluate_toBase R,h0,WSeries.evaluate_subRing]
  refine ⟨WSeries.slopeComplete a,R,?_,?_⟩
  · exact odd_sub (WSeries.average_complete_odd _ _) (by
      rw [show L=WSeries.smul 0 (WSeries.slopeComplete a) line from line_smul _]
      exact odd_smul _ line_odd)
  · intro t
    rw [hR,show ev L t=WSeries.slopeComplete a*ev line t from evaluate_line_smul _ _]
    grind only

/-- At level h, one average leaves a scalar fixed line plus an odd
error in W(h+1), not just a coefficientwise evaluation congruence. -/
theorem average_rank_at {h : Nat} (a : WSeries h) (ha : WSeries.OddComplete a) :
    ∃ z : Z2, ∃ R : WSeries (h+1), WSeries.OddComplete R ∧ ∀ t,
      ev (WSeries.averageAt a ha) t=z*ev line t+ev R t := by
  obtain ⟨z,B,hB,hEval⟩ := avg_base_rank (WSeries.descend a) (WSeries.descend_odd a ha)
  let R : WSeries (h+1) := WSeries.weaken (by omega) (boost h B)
  have hR (t : Int) : ev R t=Z2.ofInt (modulus h)*ev B t := by
    dsimp only [R]
    rw [WSeries.evaluate_weaken,ev_boost]
  refine ⟨Z2.ofInt (modulus h)*z,R,?_,?_⟩
  · intro t
    change ev R (-1-t)= -ev R t
    have hh := hB t
    change ev B (-1-t)= -ev B t at hh
    rw [hR,hR,hh]
    grind only
  · intro t
    rw [WSeries.averageAt,WSeries.evaluate_raise,hEval,hR]
    change Z2.ofInt (modulus h)*(z*ev line t+ev B t)=Z2.ofInt (modulus h)*z*ev line t+
      Z2.ofInt (modulus h)*ev B t
    grind only

structure OddTest where
  series : WSeries 0
  odd : WSeries.OddComplete series

abbrev OddTest.eval (a : OddTest) : Int→Z2 := ev a.series

def OddTest.avg (a : OddTest) : OddTest :=
  ⟨WSeries.averageAt a.series a.odd,WSeries.averageAt_odd _ _⟩

def OddTest.iter (a : OddTest) : Nat→OddTest
  | 0=>a
  | n+1=>(a.iter n).avg

theorem avg_eval (a : OddTest) (t : Int) :
    (4:Z2)*a.avg.eval t=a.eval (2*t)+a.eval (2*t+1) :=
  WSeries.evaluate_averageAt a.series a.odd t

theorem average_combo {h : Nat} (a : OddTest) (R : WSeries h) (hR : WSeries.OddComplete R)
    (z : Z2) (ha : ∀ t, a.eval t=z*ev line t+ev R t) :
    ∀ t, a.avg.eval t=z*ev line t+ev (WSeries.averageAt R hR) t := by
  intro t
  apply Z2.mul_power_cancel 2
  change (4:Z2)*a.avg.eval t=4*(z*ev line t+ev (WSeries.averageAt R hR) t)
  rw [avg_eval,ha,ha]
  have hL := WSeries.evaluate_averageAt line line_odd t
  rw [evaluate_average_line] at hL
  have hh := WSeries.evaluate_averageAt R hR t
  change (4:Z2)*ev line t=ev line (2*t)+ev line (2*t+1) at hL
  change (4:Z2)*ev (WSeries.averageAt R hR) t=ev R (2*t)+ev R (2*t+1) at hh
  rw [show (4:Z2)*(z*ev line t+ev (WSeries.averageAt R hR) t) =
    z*(4*ev line t)+4*ev (WSeries.averageAt R hR) t by grind only,hL,hh]
  grind only

theorem iter_decomp (a : OddTest) (k : Nat) :
    ∃ z : Z2, ∃ R : WSeries k, WSeries.OddComplete R ∧ ∀ t,
      (a.iter k).eval t=z*ev line t+ev R t := by
  induction k with
  | zero =>
    refine ⟨0,a.series,a.odd,fun t=>?_⟩
    change ev a.series t=0*ev line t+ev a.series t
    grind only
  | succ k ih =>
    obtain ⟨z,R,hR,hr⟩ := ih
    obtain ⟨w,B,hB,hb⟩ := average_rank_at R hR
    refine ⟨z+w,B,hB,fun t=>?_⟩
    change (a.iter k).avg.eval t=_
    rw [average_combo _ R hR z hr,hb]
    grind only

/-- Consecutive iterates differ by an odd series in W(k); thus their values
against an integral trace stabilize to any fixed dyadic precision. -/
theorem iter_consecutive (a : OddTest) (k : Nat) :
    ∃ R : WSeries k, WSeries.OddComplete R ∧ ∀ t,
      (a.iter (k+1)).eval t-(a.iter k).eval t=ev R t := by
  obtain ⟨z,R,hR,hr⟩ := iter_decomp a k
  refine ⟨WSeries.sub k (WSeries.averageAt R hR) R,
    odd_sub (WSeries.averageAt_odd _ _) hR,fun t=>?_⟩
  change (a.iter k).avg.eval t-(a.iter k).eval t=_
  rw [average_combo _ R hR z hr,hr,WSeries.evaluate_subRing]
  grind only

#print axioms average_rank_at
#print axioms iter_decomp
#print axioms iter_consecutive

end WiesnerTie
