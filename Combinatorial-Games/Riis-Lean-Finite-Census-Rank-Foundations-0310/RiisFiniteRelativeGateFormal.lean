import Mathlib
import RiisP16ActualRankFormal
import RiisP16RankAssemblyFormal
noncomputable section
open Finset
open scoped BigOperators
namespace RiisFiniteRelativeGate
open RiisUnequal RiisKernelIdentity RiisRenewalMean RiisP16Normalization
open RiisActualRank RiisP16RankAssembly RiisProfile
set_option maxHeartbeats 2000000

def properMean {n : Nat} (A : Law n) : Real := mean A-1/A.prob
def residualRank {n : Nat} (A : Law n) : Real := rank A-1/A.prob-n

theorem h_full (w : Bits) (n : Nat) (hn : 0 < n) :
    h (lawOf hp hq w n) 0=1/(lawOf hp hq w n).prob := by
  rw [actual_h_border hp hq w n 0 hn]
  simp [overlap]
  rfl

theorem actual_proper_sum (w : Bits) (n : Nat) (hn : 0 < n) :
    properMean (lawOf hp hq w n)=∑ d∈(range n).erase 0,h (lawOf hp hq w n) d := by
  unfold properMean mean
  rw [←sum_erase_add (range n) (h (lawOf hp hq w n)) (mem_range.mpr hn),h_full w n hn,add_sub_cancel_right]

theorem proper_nonneg (w : Bits) (n : Nat) (hn : 0 < n) :
    0 ≤ properMean (lawOf hp hq w n) := by
  rw [actual_proper_sum w n hn]
  exact sum_nonneg (fun d _=>actual_h_nonneg hp hq w n d)

theorem actual_residual_bounds (w : Bits) (n : Nat) (hn : 0 < n) :
    let A:=lawOf hp hq w n
    let X:=residualRank A
    let P:=properMean A
    (1-(n:Real)*A.prob)*P ≤ X ∧ X ≤ P := by
  dsimp only
  let A:=lawOf hp hq w n
  let X:=residualRank A
  let P:=properMean A
  have hμ:=actual_mean_positive w n hn
  have hu : 0 < A.prob := RiisRenewalMean.coin_pos hp hq w n
  have HP : 0 ≤ P := proper_nonneg w n hn
  have HK:=actual_K_bound w n hn
  have HJ : (n:Real)/A.prob ≤ moment A := by
    unfold moment
    have E:=single_le_sum (f:=fun d=>((n-d:Nat):Real)*h A d)
      (fun d hd=>mul_nonneg (by positivity) (actual_h_nonneg hp hq w n d)) (mem_range.mpr hn : 0∈range n)
    change ((n:Real)*h (lawOf hp hq w n) 0)≤_ at E
    rw [h_full w n hn] at E
    convert E using 1 <;> ring
  have HKlow : (n:Real)/A.prob/mean A ≤ K A := by unfold K;exact div_le_div_of_nonneg_right HJ hμ.le
  have Hinv := actual_mean_inv w n hn
  have Hmul : (n:Real)-K A ≤ (n:Real)*P/mean A := by
    apply (le_div_iff₀ hμ).2
    have Hmom:=mean_mul_K A hμ
    unfold properMean at P
    change ((n:Real)-K A)*mean A ≤ (n:Real)*(mean A-1/A.prob)
    rw [sub_mul,mul_comm (K A),Hmom,mul_sub]
    linarith [HJ,show (n:Real)/A.prob=(n:Real)*(1/A.prob) by ring]
  have Hmul' : (n:Real)-K A ≤ (n:Real)*A.prob*P := by
    refine Hmul.trans ?_
    change 1/mean A≤A.prob at Hinv
    have H:=mul_le_mul_of_nonneg_left Hinv (show 0≤(n:Real)*P from mul_nonneg (by positivity) HP)
    convert H using 1 <;> ring
  have HEX : X=P+K A-(n:Real) := by unfold X P residualRank rank properMean;ring
  constructor
  · change (1-(n:Real)*A.prob)*P≤X
    nlinarith only [HEX,Hmul']
  · change X≤P
    linarith only [HEX,HK.2]

theorem S_proper_bound (a b : Bits) (n : Nat) (hn : 0 < n) (he : ones a n=ones b n) :
    S (lawOf hp hq a n) (lawOf hp hq b n)≤
      properMean (lawOf hp hq a n)+properMean (lawOf hp hq b n) := by
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  have HE : A.prob=B.prob := by change coin p a n=coin p b n;rw [coin_formula,coin_formula,he]
  unfold S delta
  rw [←sum_erase_add (range n) (fun d=>|h B d-h A d|) (mem_range.mpr hn)]
  rw [h_full a n hn,h_full b n hn,HE,sub_self,abs_zero,add_zero]
  rw [actual_proper_sum a n hn,actual_proper_sum b n hn,←sum_add_distrib]
  apply sum_le_sum
  intro d hd
  have H1:=actual_h_nonneg hp hq a n d
  have H2:=actual_h_nonneg hp hq b n d
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem relative_gate (a b : Bits) (n : Nat) (ho : 2 ≤ ones a n) (he : ones a n=ones b n) :
    let A:=lawOf hp hq a n
    let B:=lawOf hp hq b n
    residualRank A < (1-52*(n:Real)^2*A.prob^2)*residualRank B→1/2 < W p n n a b := by
  dsimp only
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  let X:=residualRank A
  let Y:=residualRank B
  let P:=properMean A
  let Q:=properMean B
  let u:=A.prob
  intro Hfar
  have hn : 0 < n := by have := ones_le a n;omega
  have hcoin : u=B.prob := by change coin p a n=coin p b n;rw [coin_formula,coin_formula,he]
  have hu : 0 < u := RiisRenewalMean.coin_pos hp hq a n
  have HB := actual_residual_bounds b n hn
  have HA := actual_residual_bounds a n hn
  change (1-(n:Real)*u)*P ≤ X ∧ X ≤ P at HA
  change (1-(n:Real)*B.prob)*Q ≤ Y ∧ Y ≤ Q at HB
  rw [←hcoin] at HB
  have Hu := (P16.probability_bounds a n ho).2
  change (n:Real)*u ≤ 1/32 at Hu
  have Hnon : 0 ≤ 1-(n:Real)*u := by linarith
  have HQ : 0 ≤ Q:=proper_nonneg b n hn
  have HX : 0 ≤ Y := (mul_nonneg Hnon HQ).trans HB.1
  have HS:=S_proper_bound a b n hn he
  change S A B ≤ P+Q at HS
  have HS0:=S_nonneg A B
  have Hcoef : 0 ≤ 52*(n:Real)^2*u^2 := by positivity
  have HXY : X < Y := by
    have K:=mul_nonneg Hcoef HX
    change X < (1-52*(n:Real)^2*u^2)*Y at Hfar
    linarith
  have H1 : (1-(n:Real)*u)*S A B ≤ X+Y := by
    have K:=mul_le_mul_of_nonneg_left HS Hnon
    rw [mul_add] at K
    linarith [HA.1,HB.1]
  have H2 : (31/32:Real)*S A B ≤ 2*Y := by
    have K:=mul_le_mul_of_nonneg_right (show (31/32:Real) ≤ 1-(n:Real)*u by linarith) HS0
    linarith
  have H3 : 25*S A B ≤ 52*Y := by linarith
  have Hcoef2 : 0 ≤ (n:Real)^2*u^2 := by positivity
  have H4 := mul_le_mul_of_nonneg_left H3 Hcoef2
  have Hgate : 25*(n:Real)^2*u^2*S A B < Y-X := by
    change X < (1-52*(n:Real)^2*u^2)*Y at Hfar
    nlinarith only [H4,Hfar]
  have Hrank : Y-X=rank B-rank A := by
    unfold Y X residualRank
    rw [←hcoin]
    unfold u
    ring
  rw [Hrank] at Hgate
  have HG : 25*(n:Real)^2*u^2*S A B < |rank B-rank A| := Hgate.trans_le (le_abs_self _)
  have Hord := (P16.p16_affine_gate_actual a b n ho he HG).1
  have Hpos : 0 ≤ 25*(n:Real)^2*u^2*S A B := by positivity
  exact Hord.mpr (sub_pos.mp (Hpos.trans_lt Hgate))

end RiisFiniteRelativeGate
#print axioms RiisFiniteRelativeGate.relative_gate

