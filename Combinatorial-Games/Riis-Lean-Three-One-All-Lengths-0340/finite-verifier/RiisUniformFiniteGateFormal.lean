import Mathlib
import RiisFiniteIntegerRankFormal
import RiisP16TailFormal
noncomputable section
open Finset
namespace RiisUniformFiniteGate
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16RankAssembly RiisFiniteRelativeGate RiisFiniteProfile RiisFiniteIntegerRank RiisLowCountMeans RiisSparseUnscaled
set_option maxHeartbeats 2000000

def sp (A : Shape) : Real := 16*(beta^A.t-1)+16*term A.s+256*term A.r
def sj (A : Shape) : Real := 240+16*((A.t:Real)-15)*beta^A.t+16*weightedTerm 1 A.s+256*weightedTerm 2 A.r

theorem actual_proper (w : Bits) (n o : Nat) (A : Shape) (H : wordMatches w n o A) :
    properMean (lawOf hp hq w n)=sp A := by
  rw [properMean, actual_mean_shape w n o A H,prob_scaled w n o H.1]
  have HF := full_scaled n o (by have := ones_le w n;have := H.1;omega)
  have HD : (D n o:Real) ≠ 0 := by unfold D;positivity
  have HL : (L n:Real) ≠ 0 := by unfold L;positivity
  unfold sp
  field_simp [HD,HL]
  linear_combination HF

theorem actual_moment (w : Bits) (n o : Nat) (A : Shape) (H : wordMatches w n o A) :
    moment (lawOf hp hq w n)=(n:Real)/(lawOf hp hq w n).prob+sj A := by
  rw [actual_moment_shape w n o A H,prob_scaled w n o H.1]
  have HF := full_scaled n o (by have := ones_le w n;have := H.1;omega)
  have HD : (D n o:Real) ≠ 0 := by unfold D;positivity
  have HL : (L n:Real) ≠ 0 := by unfold L;positivity
  unfold sj
  field_simp [HD,HL]
  linear_combination (n:Real)*HF

theorem scalar_rank (w : Bits) (n o : Nat) (A : Shape) (H : wordMatches w n o A) :
    residualRank (lawOf hp hq w n)=sp A-(lawOf hp hq w n).prob*((n:Real)*sp A-sj A)/(1+(lawOf hp hq w n).prob*sp A) := by
  let B:=lawOf hp hq w n
  have hu : 0 < B.prob := RiisRenewalMean.coin_pos hp hq w n
  have hP : 0 ≤ sp A := by rw [←actual_proper w n o A H];exact proper_nonneg w n (by have := H.1;have:=H.2.1;have:=ones_le w n;omega)
  have hD : 0 < 1+B.prob*sp A := by nlinarith only [mul_nonneg hu.le hP]
  have hμ : mean B=1/B.prob+sp A := by have E:=actual_proper w n o A H;unfold properMean at E;change mean B-1/B.prob=sp A at E;linarith
  have hJ:=actual_moment w n o A H
  unfold residualRank rank K
  change mean B+moment B/mean B-1/B.prob-n=_
  rw [hμ,hJ]
  change 1/B.prob+sp A+((n:Real)/B.prob+sj A)/(1/B.prob+sp A)-1/B.prob-n=_
  field_simp [hu.ne',hD.ne']
  <;> ring

theorem scalar_deficit (w : Bits) (n o : Nat) (A : Shape) (H : wordMatches w n o A) :
    0 ≤ (n:Real)*sp A-sj A := by
  let B:=lawOf hp hq w n
  have hn : 0<n := by have := H.1;have:=H.2.1;have:=ones_le w n;omega
  have hu : 0 < B.prob := RiisRenewalMean.coin_pos hp hq w n
  have hμ : mean B=1/B.prob+sp A := by have E:=actual_proper w n o A H;unfold properMean at E;change mean B-1/B.prob=sp A at E;linarith
  have hJ:=actual_moment w n o A H
  have E:=(actual_K_bound w n hn).2
  have M:=mean_mul_K B (actual_mean_positive w n hn)
  change K B≤n at E
  have T:=mul_le_mul_of_nonneg_right E (actual_mean_positive w n hn).le
  rw [mul_comm (K B),M,hμ,hJ] at T
  change (n:Real)/B.prob+sj A≤(n:Real)*(1/B.prob+sp A) at T
  linarith [show (n:Real)/B.prob=(n:Real)*(1/B.prob) by ring]

theorem scalar_gap_lower (u n P Q J K : Real) (hu : 0<u) (hn : 0≤n)
    (hP : 0≤P) (hQ : P≤Q) (hJ : 0≤n*P-J) :
    (1-n*u)*(Q-P)-u*max 0 (J-K) ≤
    (Q-u*(n*Q-K)/(1+u*Q))-(P-u*(n*P-J)/(1+u*P)) := by
  have hQ0:=hP.trans hQ
  have H1 : 0<1+u*P := by nlinarith only [mul_nonneg hu.le hP]
  have H2 : 0<1+u*Q := by nlinarith only [mul_nonneg hu.le hQ0]
  have HH : (Q-u*(n*Q-K)/(1+u*Q))-(P-u*(n*P-J)/(1+u*P))=
      (Q-P)-u*(n*(Q-P)+J-K)/(1+u*Q)+
      u*u*(n*P-J)*(Q-P)/((1+u*P)*(1+u*Q)) := by field_simp;ring
  rw [HH]
  have hmax : J-K ≤ max 0 (J-K) := le_max_right _ _
  have hnon : 0 ≤ n*(Q-P)+max 0 (J-K) := add_nonneg (mul_nonneg hn (sub_nonneg.mpr hQ)) (le_max_left _ _)
  have E : u*(n*(Q-P)+J-K)/(1+u*Q)≤u*(n*(Q-P)+max 0 (J-K)) := by
    apply (div_le_iff₀ H2).2
    have A := mul_le_mul_of_nonneg_left (show n*(Q-P)+J-K≤n*(Q-P)+max 0 (J-K) by linarith) hu.le
    have B := mul_nonneg (mul_nonneg hu.le hnon) (mul_nonneg hu.le hQ0)
    nlinarith only [A,B]
  have C : 0≤u*u*(n*P-J)*(Q-P)/((1+u*P)*(1+u*Q)) := div_nonneg (mul_nonneg (mul_nonneg (mul_nonneg hu.le hu.le) hJ) (sub_nonneg.mpr hQ)) (mul_pos H1 H2).le
  nlinarith only [E,C]

def good (v U : Real) (A B : Shape) : Prop :=
  0≤sp A ∧ sp A<sp B ∧ (1-v)*(sp B-sp A)-U*max 0 (sj A-sj B)>52*v^2*sp B

theorem good_trans (v U : Real) (hU : 0≤U) (A B C : Shape)
    (Hab : good v U A B) (Hbc : good v U B C) : good v U A C := by
  refine ⟨Hab.1,Hab.2.1.trans Hbc.2.1,?_⟩
  have Hmax : max 0 (sj A-sj C) ≤ max 0 (sj A-sj B)+max 0 (sj B-sj C) := by
    apply max_le
    · exact add_nonneg (le_max_left _ _) (le_max_left _ _)
    · linarith [le_max_right (0:Real) (sj A-sj B),le_max_right (0:Real) (sj B-sj C)]
  have H := mul_le_mul_of_nonneg_left Hmax hU
  have HB : 0≤52*v^2*sp B := mul_nonneg (by positivity) Hbc.1
  have H1:=Hab.2.2
  have H2:=Hbc.2.2
  nlinarith only [H,H1,H2,HB]

theorem actual_good (a b : Bits) (n o : Nat) (A B : Shape) (v U : Real)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B)
    (hv : (n:Real)*(lawOf hp hq a n).prob≤v)
    (hU : (lawOf hp hq a n).prob≤U) (H : good v U A B) :
    1/2 < W p n n a b := by
  let u:=(lawOf hp hq a n).prob
  have hu : 0<u:=RiisRenewalMean.coin_pos hp hq a n
  have hcoin : (lawOf hp hq b n).prob=u := by change coin p b n=coin p a n;rw [coin_formula,coin_formula,HA.1,HB.1]
  have Hgap:=scalar_gap_lower u n (sp A) (sp B) (sj A) (sj B) hu (by positivity) H.1 H.2.1.le (scalar_deficit a n o A HA)
  have H1 := mul_le_mul_of_nonneg_right (show 1-v≤1-(n:Real)*u by linarith) (sub_nonneg.mpr H.2.1.le)
  have H2 := mul_le_mul_of_nonneg_right hU (le_max_left (0:Real) (sj A-sj B))
  have hnu : 0≤(n:Real)*u:=mul_nonneg (by positivity) hu.le
  have HV : ((n:Real)*u)^2≤v^2:=by nlinarith only [mul_nonneg (sub_nonneg.mpr hv) (add_nonneg (hnu.trans hv) hnu)]
  have HQ : 0≤sp B:=H.1.trans H.2.1.le
  have H3:=mul_le_mul_of_nonneg_right HV (show 0≤52*sp B by positivity)
  have H4 := H.2.2
  have G : 52*(n:Real)^2*u^2*sp B <
    residualRank (lawOf hp hq b n)-residualRank (lawOf hp hq a n) := by
    rw [scalar_rank a n o A HA,scalar_rank b n o B HB,hcoin]
    unfold u at Hgap H1 H2 H3 ⊢
    nlinarith only [Hgap,H1,H2,H3,H4]
  have HY := (actual_residual_bounds b n (by have := HB.1;have:=HB.2.1;have:=ones_le b n;omega)).2
  rw [actual_proper b n o B HB] at HY
  have H5 := mul_le_mul_of_nonneg_left HY (show 0≤52*(n:Real)^2*u^2 by positivity)
  apply relative_gate a b n (by have:=HA.1;have:=HA.2.1;omega) (HA.1.trans HB.1.symm)
  change residualRank (lawOf hp hq a n)<(1-52*(n:Real)^2*u^2)*residualRank (lawOf hp hq b n)
  nlinarith only [G,H5]

end RiisUniformFiniteGate
#print axioms RiisUniformFiniteGate.actual_good
#print axioms RiisUniformFiniteGate.good_trans

