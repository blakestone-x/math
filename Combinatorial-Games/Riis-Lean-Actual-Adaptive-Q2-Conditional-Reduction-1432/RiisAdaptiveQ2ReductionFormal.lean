import RiisAdaptiveCombinedActualRankFormal
import RiisAdaptiveActualGap85Formal
import RiisFiniteRootSmall16Formal
open Finset Classical
noncomputable section
namespace RiisAdaptiveQ2Reduction
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisResidualStripping RiisStateBounds RiisLowCountMeans RiisGeometricPeriodMean
open RiisActualScaleGap RiisActualMatveevAssembly RiisEffectiveTailArithmetic RiisBitTailAssembly RiisBitLeadingGaps
open RiisCombined49Actual RiisSharpCutoff51 RiisFiniteRootPrefix RiisAdaptiveActualGap85
open RiisP16FiniteGates RiisCanonicalDominanceActual
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- Reduction of the original equal-length triangle exclusion to explicit
    remaining certificate families. Medium separation and root cutoff40 are
    actual kernel theorems; this is NOT a proof of the unconditioned race
    theorem. `P` is the prior published practical transfer, not assumed
    available merely from a source archive; `L` is the effective log lattice. -/
theorem no_triangle_of_adaptive_certificates
    (K:∀ j≤40,CombinedWindow j)
    (P:ResidualGapBelow ((2:Real)^85) (dyad 40)→PracticalGapCertificates)
    (L:∀ S, S0≤S→EffectiveLogLattice S) (a b c:Bits) (n:Nat) :
    ¬(1/2<W p n n a b ∧ 1/2<W p n n b c ∧ 1/2<W p n n c a) := by
  classical
  have H85:=gap85_of_combined40 K
  have G:=P H85
  by_cases Hlarge:(2:Real)^56 ≤ weight (top a n)
  · exact practical_tail_no_triangle G L a b c n Hlarge
  by_cases HM:(2:Real)^51 ≤ weight (top a n)
  · have Hhi:weight (top a n)≤(2:Real)^3677:=by
      have E:(2:Real)^56≤2^3677:=pow_le_pow_right₀ (by norm_num) (by omega)
      exact (le_of_not_ge Hlarge).trans E
    have Hcoin:=RiisRenewalMean.coin_pos hp hq a n
    have Htop:weight (top a n)=1/coin p a n:=actual_weight_inv_local a n
    rw [Htop] at HM
    have E: (2:Real)^51*coin p a n≤1:=(le_div_iff₀ Hcoin).1 HM
    have Hprob:(lawOf hp hq a n).prob≤(1:Real)/2^51:=by change coin p a n≤_;apply (le_div_iff₀ (by positivity)).2;linarith
    exact no_triangle_of_scale_gap_51 ((2:Real)^3677) G.gap4 a b c n Hhi Hprob
  by_cases Hn:16≤n
  · intro H
    obtain ⟨e1,e2,ho,hz⟩:=RiisLowCountFullActual.strict_triangle_high_count a b c n H
    have Htop:weight (top a n)=1/coin p a n:=actual_weight_inv_local a n
    have Hcoin:=RiisRenewalMean.coin_pos hp hq a n
    have Hprob:(1:Real)/2^51<(lawOf hp hq a n).prob:=by
      have T:1/coin p a n<(2:Real)^51:=by rw [←Htop];exact lt_of_not_ge HM
      have E:(1:Real)<2^51*coin p a n:=(div_lt_iff₀ Hcoin).1 T
      change (1:Real)/2^51<coin p a n
      apply (div_lt_iff₀ (by positivity)).2
      linarith
    have Hprob56:(1:Real)/2^56<(lawOf hp hq a n).prob:=(by norm_num : (1:Real)/2^56<1/2^51).trans Hprob
    have EB:(lawOf hp hq a n).prob=(lawOf hp hq b n).prob:=by change coin p a n=coin p b n;rw [P16.coin_u,P16.coin_u,e1]
    have EC:(lawOf hp hq a n).prob=(lawOf hp hq c n).prob:=by change coin p a n=coin p c n;rw [P16.coin_u,P16.coin_u,e1,e2]
    have H1:=rank_of_adaptive_combined40 a b n Hn e1 ho (by omega) Hprob56 Hprob K H.1
    have H2:=rank_of_adaptive_combined40 b c n Hn e2 (by omega) (by omega) (by rwa [←EB]) (by rwa [←EB]) K H.2.1
    have H3:=rank_of_adaptive_combined40 c a n Hn (e1.trans e2).symm (by omega) (by omega) (by rwa [←EC]) (by rwa [←EC]) K H.2.2
    exact lt_irrefl _ (H1.trans (H2.trans H3))
  · exact RiisFiniteRootSmall.no_triangle_small a b c n (by omega)
end RiisAdaptiveQ2Reduction
#print axioms RiisAdaptiveQ2Reduction.no_triangle_of_adaptive_certificates
