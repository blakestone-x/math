import RiisDirectNormalizedRealCoreFormal
import RiisWeightedCircleBinsFormal
open Classical
noncomputable section
namespace RiisAdaptiveAbsTransfer
open RiisDirectNormalizedRealCore RiisDirectNumeric RiisWeightedCircleBins
open RiisDyadicNumeric RiisDyadicSeriesAnalytic
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Exact natural adaptive threshold transferred to the real error budget. -/
theorem margin_sound (M h u v g:Nat) (hG:M+2≤g)
    (H:numerator h u v<denominator h*(g-(M+2))) :
    (5/4:Real)*((u:Real)+(v:Real))<
    ((49/50:Real)*((2/31:Real)*((g:Real)-(M:Real)-2)/(DD:Real))-dyad 29)*(2:Real)^h := by
  have HR : (numerator h u v:Real)<(denominator h*(g-(M+2)):Nat) := by exact_mod_cast H
  simp only [numerator,denominator,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_pow,Nat.cast_sub hG] at HR
  have hD:(0:Real)<(DD:Real):=by norm_num [DD]
  apply (mul_lt_mul_iff_of_pos_right (show (0:Real)<4*775*(DD:Real) by positivity)).mp
  have E:((5/4:Real)*((u:Real)+(v:Real)))*(4*775*(DD:Real))=5*((u:Real)+(v:Real))*(DD:Real)*775:=by ring
  rw [E]
  have F:((49/50:Real)*((2/31:Real)*((g:Real)-(M:Real)-2)/(DD:Real))-dyad 29)*(2:Real)^h*(4*775*(DD:Real))=
      49*4*(2:Real)^h*((g:Real)-((M:Real)+2))-4*(2:Real)^h*775*2^31:=by
    unfold dyad
    norm_num [DD]
    ring
  rw [F]
  linarith only [HR]

/-- Logarithmic gap to almost full relative absolute gap. The proof uses the
    rigorously bounded logarithm series at order two, not floating values. -/
theorem log_gap_to_abs_ordered (X Y L:Real) (hX:0<X) (hY:0<Y)
    (Hord:Y≤X) (hL:0≤L) (hLmax:L≤1/31)
    (HG:L≤Real.log X-Real.log Y) : (49/50:Real)*L*X≤X-Y := by
  let t:Real:=(X-Y)/X
  have ht0:0≤t:=by unfold t;exact div_nonneg (sub_nonneg.mpr Hord) hX.le
  have ht1:t<1:=by unfold t;apply (div_lt_one hX).2;linarith
  have Ht:1-t=Y/X:=by unfold t;field_simp <;> ring
  have HQ:-Real.log (1-t)=Real.log X-Real.log Y:=by rw [Ht,Real.log_div hY.ne' hX.ne'];ring
  have Hlt:(49/50:Real)*L≤t:=by
    by_cases ht:1/31≤t
    · linarith
    · have hs:t≤1/31:=by linarith
      have U: -Real.log (1-t)≤t+t^2/2+t^3/(1-t):=by
        have H:=(negLog_bounds t ht0 ht1 2).2
        norm_num [negLogSum,Finset.sum_range_succ] at H
        exact H
      have V:t/(1-t)≤1/30:=(div_le_iff₀ (by linarith)).2 (by linarith)
      have W:t^3/(1-t)≤t^2/30:=by
        have K:=mul_le_mul_of_nonneg_left V (sq_nonneg t)
        convert K using 1 <;> field_simp <;> ring
      have T:t^2≤t/31:=by nlinarith only [mul_le_mul_of_nonneg_left hs ht0]
      rw [HQ] at U
      linarith only [U,W,T,HG,ht0]
  exact (le_div_iff₀ hX).mp Hlt

theorem log_gap_to_abs (X Y L:Real) (hX:0<X) (hY:0<Y)
    (hL:0≤L) (hLmax:L≤1/31) (HG:L≤|Real.log X-Real.log Y|) :
    (49/50:Real)*L*max X Y≤|X-Y|:=by
  rcases le_total X Y with H|H
  · have Hlog:=Real.log_le_log hX H
    rw [abs_of_nonpos (by linarith only [Hlog]),neg_sub] at HG
    rw [max_eq_right H,abs_of_nonpos (by linarith),neg_sub]
    exact log_gap_to_abs_ordered Y X L hY hX H hL hLmax HG
  · have Hlog:=Real.log_le_log hY H
    rw [abs_of_nonneg (by linarith only [Hlog])] at HG
    rw [max_eq_left H,abs_of_nonneg (by linarith)]
    exact log_gap_to_abs_ordered X Y L hX hY H hL hLmax HG

/-- Transfer of leading logarithmic separation and exact absolute errors
    into a relative mean gap. All hypotheses stay explicit. -/
theorem abs_transfer (X Y A B H L err:Real) (hX:0<X) (hY:0<Y)
    (hH:0<H) (Hmax:H≤max X Y) (hL:0≤L) (hLmax:L≤1/31)
    (HG:L≤|Real.log X-Real.log Y|)
    (HE:|A-X|+|B-Y|≤err) (HM:err<((49/50:Real)*L-dyad 29)*H) :
    dyad 29*H < |A-B| := by
  have S:=log_gap_to_abs X Y L hX hY hL hLmax HG
  have T:=(mul_le_mul_of_nonneg_left Hmax (show 0≤(49/50:Real)*L by positivity)).trans S
  have E1:=abs_add_le (X-A) (A-B)
  have E2:=abs_add_le ((X-A)+(A-B)) (B-Y)
  rw [show X-A+(A-B)=X-B by ring] at E1 E2
  rw [show X-B+(B-Y)=X-Y by ring] at E2
  rw [abs_sub_comm X A] at E1
  nlinarith only [E1,E2,T,HE,HM]
end RiisAdaptiveAbsTransfer
#print axioms RiisAdaptiveAbsTransfer.margin_sound
#print axioms RiisAdaptiveAbsTransfer.log_gap_to_abs
#print axioms RiisAdaptiveAbsTransfer.abs_transfer
