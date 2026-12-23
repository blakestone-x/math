import RiisAdaptiveNormalizedRealFormal
import RiisTight49OriginalNormalizedBridgeFormal
open Classical
noncomputable section
namespace RiisAdaptiveOriginalBitLattice
open RiisUnequal RiisProfile RiisBorderCounts RiisBorderPeriods RiisP16FiniteGates RiisProfileLists
open RiisP16Normalization RiisRenewalMean RiisResidualStripping RiisStateBounds RiisLowCountMeans
open RiisGeometricPeriodMean RiisActualLogProfile RiisLeadingApproximationRigidity RiisActualTailObstruction
open RiisEffectiveLogStages RiisEffectiveTailArithmetic RiisActualRationalGap RiisActualScaleGap
open RiisActualMatveevAssembly RiisBitTailAssembly RiisBitLeadingGaps RiisActualBitLattice RiisNormalizedFiniteLattice
open RiisTight49OriginalNormalizedBridge
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

structure AdaptiveBitLattice (B h T U:Nat):Prop where
  two:∀ (C D:Comp) (d z e t:Nat),1≤z→z<d→1≤t→t<e→
    weight C≤(2:Real)^(B+4)→weight D≤(2:Real)^(B+4)→
    -Real.log ((15:Real)^z/16^d)≤bitLog T→
    -Real.log ((15:Real)^t/16^e)≤bitLog U→
    weight C*coeff d z≠weight D*coeff e t→
    ∃ u v:Nat,∃ L:Real,
      (16:Real)^d/15^z≤(u:Real) ∧ (16:Real)^e/15^t≤(v:Real) ∧
      0≤L ∧ L≤1/31 ∧
      L≤|Real.log (weight C*coeff d z)-Real.log (weight D*coeff e t)| ∧
      (5/4:Real)*((u:Real)+(v:Real))<((49/50:Real)*L-dyad 29)*(2:Real)^h

theorem adaptive_bit_of_local (B h T U:Nat)
    (N:RiisAdaptiveNormalizedReal.AdaptiveNormalized (M B) h T U):
    AdaptiveBitLattice B h T U := by
  constructor
  intro C D d z e t hz hzd ht hte HC HD HT HU Hne
  have hp:=coeff_pos d z hz hzd
  have hq:=coeff_pos e t ht hte
  have H:=natural_log_form C D (coeff d z) (coeff e t) hp hq
  rw [←period_gamma_eq d z hzd.le,←period_gamma_eq e t hte.le] at H
  have HCcat:=mixed_period_catalog_covers d z _ hz hzd HT
  have HDcat:=mixed_period_catalog_covers e t _ ht hte HU
  have HC':(z,d-z)∈RiisDyadicNumeric.periodTypes T:=by rwa [catalog_eq]
  have HD':(t,e-t)∈RiisDyadicNumeric.periodTypes U:=by rwa [catalog_eq]
  rw [←alpha_eq,←gamma_eq _ _ HC',←gamma_eq _ _ HD'] at H
  have Hn:(mCoeff C D:Real)*RiisDirectNormalizedRealCore.alpha+(kCoeff C D:Real)+
      RiisDirectNormalizedRealCore.gamma (z,d-z)-RiisDirectNormalizedRealCore.gamma (t,e-t)≠0:=by
    intro E
    rw [E,mul_zero] at H
    exact log_product_form_nonzero _ _ (mul_pos (by unfold weight beta;positivity) hp) (mul_pos (by unfold weight beta;positivity) hq) Hne H
  obtain ⟨u,v,L,HA,HB,HL0,HLmax,HL,HG⟩:=N.bound _ _ _ _ (mCoeff_bound B C D HC HD) HC' HD' Hn
  have HA':(16:Real)^d/15^z≤(u:Real):=by
    unfold RiisAdaptiveNormalizedReal.periodWeight at HA
    simpa only [Prod.fst,Prod.snd,Nat.add_sub_of_le hzd.le] using HA
  have HB':(16:Real)^e/15^t≤(v:Real):=by
    unfold RiisAdaptiveNormalizedReal.periodWeight at HB
    simpa only [Prod.fst,Prod.snd,Nat.add_sub_of_le hte.le] using HB
  have Hlog:L≤|Real.log (weight C*coeff d z)-Real.log (weight D*coeff e t)|:=by
    rw [H,abs_mul,abs_of_pos lb_pos]
    exact HL
  rw [dyad_eq] at HG
  exact ⟨u,v,L,HA',HB',HL0,HLmax,Hlog,HG⟩

theorem actual_adaptive_two (B h T U:Nat) (L:AdaptiveBitLattice B h T U)
    (a b:Bits) (m n d e:Nat) (hd:leastPeriod a m d) (he:leastPeriod b n e)
    (hne:top a m≠top b n) (HA:weight (top a m)≤(2:Real)^B) (HB:weight (top b n)≤(2:Real)^B)
    (hm:(actualData a m d hd).mixed) (hn:(actualData b n e he).mixed)
    (HT:(actualData a m d hd).tau≤bitLog T) (HU:(actualData b n e he).tau≤bitLog U):
    ∃ u v:Nat,∃ q:Real,
      1/periodProb a d≤(u:Real) ∧ 1/periodProb b e≤(v:Real) ∧
      0≤q ∧ q≤1/31 ∧ q≤|Real.log (actualData a m d hd).J-Real.log (actualData b n e he).J| ∧
      (5/4:Real)*((u:Real)+(v:Real))<((49/50:Real)*q-dyad 29)*(2:Real)^h := by
  have hmA:0 < ones a m ∧ 0 < m - ones a m:=hm
  have hmB:0 < ones b n ∧ 0 < n - ones b n:=hn
  have Hp:=mixed_period_counts a m d hd hmA.1 hmA.2
  have Hq:=mixed_period_counts b n e he hmB.1 hmB.2
  have Hd:d-ones a d<d:=by omega
  have He:e-ones b e<e:=by omega
  have HA4:weight (top a m)≤(2:Real)^(B+4):=HA.trans (pow_le_pow_right₀ (by norm_num) (by omega))
  have HB4:weight (top b n)≤(2:Real)^(B+4):=HB.trans (pow_le_pow_right₀ (by norm_num) (by omega))
  change -Real.log (periodProb a d)≤bitLog T at HT
  change -Real.log (periodProb b e)≤bitLog U at HU
  rw [period_prob_frac] at HT HU
  have Hneq:weight (top a m)*coeff d (d-ones a d)≠weight (top b n)*coeff e (e-ones b e):=by
    intro H
    exact hne (two_included_rigid _ _ d e _ _ Hp.2 Hd Hq.2 He H).2.2
  obtain ⟨u,v,q,H1,H2,Hq0,Hqmax,Hlog,Hmargin⟩:=L.two _ _ d (d-ones a d) e (e-ones b e)
    Hp.2 Hd Hq.2 He HA4 HB4 HT HU Hneq
  have EA:1/periodProb a d=(16:Real)^d/15^(d-ones a d):=by rw [period_prob_frac];field_simp
  have EB:1/periodProb b e=(16:Real)^e/15^(e-ones b e):=by rw [period_prob_frac];field_simp
  rw [actual_included_coeff a m d hd hmA,actual_included_coeff b n e he hmB]
  exact ⟨u,v,q,EA.trans_le H1,EB.trans_le H2,Hq0,Hqmax,Hlog,Hmargin⟩

end RiisAdaptiveOriginalBitLattice
#print axioms RiisAdaptiveOriginalBitLattice.adaptive_bit_of_local
#print axioms RiisAdaptiveOriginalBitLattice.actual_adaptive_two
