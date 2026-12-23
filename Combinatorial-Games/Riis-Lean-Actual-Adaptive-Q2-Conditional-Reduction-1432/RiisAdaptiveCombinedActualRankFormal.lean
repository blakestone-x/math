import RiisCombined49ActualRootHelpersFormal
import RiisAdaptiveActualGap85Formal
import RiisSharpCutoff51ActualFormal
import RiisAdaptiveCutoff44ArithmeticFormal
open Finset Classical
noncomputable section
namespace RiisCombined49Actual
open RiisUnequal RiisProfile RiisBorderCounts RiisBorderGeometry RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisImmediateParent RiisListedResidualActual
open RiisResidualStripping RiisStateBounds RiisLowCountMeans RiisRootParentBounds RiisRootSimpleBand RiisActualDescriptors
open RiisActualRankObstruction RiisP16RankAssembly RiisResidualDominance RiisActualTailObstruction
open RiisRootIntervals RiisEfficientRootTolerance RiisRootWindowActual RiisSmallHighCount RiisResidualDFS RiisIntervalSweep
open RiisOneOneResidualFar RiisCanonicalDominanceActual RiisOneOneResidualFullActual RiisGeometricPeriodMean
open RiisFiniteRootPrefix RiisGap49Actual RiisGap49Std RiisCombined49Std RiisRootStdBridge
local notation "Comp" => RiisP16FiniteGates.Comp
local notation "len" => RiisP16FiniteGates.len
local notation "Row" => RiisRootStd.Row
local notation "nub" => RiisRootStd.nub
local notation "nextComp" => RiisRootStd.nextComp
local notation "nextPair" => RiisRootStd.nextPair
local notation "q2" => RiisRootStd.q2
local notation "NUS" => RiisRootStd.NUS
local notation "top" => RiisGeometricPeriodMean.top
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem rank_of_adaptive_combined40 (a b:Bits) (n:Nat) (hn:16 ≤ n) (he:ones a n=ones b n)
    (ho:4 ≤ ones a n) (hz:1 ≤ n-ones a n)
    (hprob:(1:Real)/2^56 < (lawOf hp hq a n).prob)
    (hprefix:(1:Real)/2^51 < (lawOf hp hq a n).prob)
    (K:∀ j ≤ 40,CombinedWindow j) (hw:1/2 < W p n n a b) :
    rank (lawOf hp hq a n) < rank (lawOf hp hq b n) := by
  classical
  by_contra Hbad
  obtain ⟨P,C,U,V,A,B,HA,HB,Hne,_,HN⟩:=rank_obstruction a b n he ho hz hw Hbad
  let R:=P++[C]
  let X:=U::A
  let Y:=V::B
  let N:Real:=(n:Real)*(lawOf hp hq a n).prob
  have HA':entries a n=R++X:=by simpa [R,X,List.append_assoc] using HA
  have HB':entries b n=R++Y:=by simpa [R,Y,List.append_assoc] using HB
  have HUa:U∈entries a n:=by rw [HA];simp
  have HVb:V∈entries b n:=by rw [HB];simp
  have HM:=common_parent_mixed a b n P C U V A B HA HB Hne
  have Hae:(lawOf hp hq a n).prob=(lawOf hp hq b n).prob:=by change coin p a n=coin p b n;rw [P16.coin_u,P16.coin_u,he]
  have hprobB:(1:Real)/2^56 < (lawOf hp hq b n).prob:=by rwa [←Hae]
  have hprefixB:(1:Real)/2^51 < (lawOf hp hq b n).prob:=by rwa [←Hae]
  have Hnlt:n < 434:=by
    by_contra! HC
    have E:=RiisP16Tail.length_434_cutoff (n-ones a n) (ones a n) (by rwa [Nat.sub_add_cancel (ones_le a n)]) ho
    change (1:Real)/2^56 < coin p a n at hprob
    rw [P16.coin_u] at hprob
    exact (not_lt_of_ge E) hprob
  have HCX:∀ c∈X,c.1 ≤ residualCap:=by
    intro c hc
    have E:=(word_comp_cap a n c (by rw [HA'];exact List.mem_append.mpr (Or.inr hc))).1
    unfold residualCap
    omega
  have HCY:∀ c∈Y,c.1 ≤ residualCap:=by
    intro c hc
    have E:=(word_comp_cap b n c (by rw [HB'];exact List.mem_append.mpr (Or.inr hc))).1
    unfold residualCap
    omega
  have hUcap:U.1 ≤ residualCap:=HCX U (by simp [X])
  have hVcap:V.1 ≤ residualCap:=HCY V (by simp [Y])
  have HUL:0 < len U:=(entries_mem a n U HUa).2.1
  have HVL:0 < len V:=(entries_mem b n V HVb).2.1
  have HUC:=comp_counts a n U HUa
  have HVC:=comp_counts b n V HVb
  have HUp:U=(len U-ones a (len U),ones a (len U)):=Prod.ext HUC.1 HUC.2
  have HVp:V=(len V-ones b (len V),ones b (len V)):=Prod.ext HVC.1 HVC.2
  have HCUT:=suffix_cut a n R U A (by simpa [X] using HA')
  have HCVT:=suffix_cut b n R V B (by simpa [Y] using HB')
  have HweightA:weight (top a (len U)) ≤ (2:Real)^49:=by
    unfold RiisGeometricPeriodMean.top
    rw [←HUp]
    have HH:=proper_residual_weight16 a n P C U A HA HM.2
    have Hineq:weight (n-ones a n,ones a n) < (2:Real)^51:=by
      rw [actual_weight_inv_local]
      change (1:Real)/2^51 < coin p a n at hprefix
      apply (div_lt_iff₀ (RiisRenewalMean.coin_pos hp hq a n)).2
      exact (by have F: (1:Real) < coin p a n*2^51:=(div_lt_iff₀ (by positivity)).1 hprefix;simpa [mul_comm] using F)
    have HN:(2:Real)^51 < 16*2^49:=by norm_num
    linarith
  have HweightB:weight (top b (len V)) ≤ (2:Real)^49:=by
    unfold RiisGeometricPeriodMean.top
    rw [←HVp]
    have HH:=proper_residual_weight16 b n P C V B HB HM.2
    have Hineq:weight (n-ones b n,ones b n) < (2:Real)^51:=by
      rw [actual_weight_inv_local]
      change (1:Real)/2^51 < coin p b n at hprefixB
      apply (div_lt_iff₀ (RiisRenewalMean.coin_pos hp hq b n)).2
      exact (by have F: (1:Real) < coin p b n*2^51:=(div_lt_iff₀ (by positivity)).1 hprefixB;simpa [mul_comm] using F)
    have HN:(2:Real)^51 < 16*2^49:=by norm_num
    linarith
  have Hdom:¬canonicalDominance U V:=fun H=>Hbad (canonical_residual_rank a b n R U V A B (by simpa [X] using HA') (by simpa [Y] using HB') Hne H (by omega) he hw)
  have HUtop0:top a (len U)=U:=HUp.symm
  have HVtop0:top b (len V)=V:=HVp.symm
  have HsmallWeight:max (weight U) (weight V) ≤ (2:Real)^40:=by
    by_contra! Hbig
    have EA:=proper_residual_weight16 a n P C U A HA HM.2
    have EB:=proper_residual_weight16 b n P C V B HB HM.2
    rw [←he] at EB
    have HmaxP:16*max (weight U) (weight V) ≤ weight (n-ones a n,ones a n):=by
      rcases le_total (weight U) (weight V) with H|H
      · rw [max_eq_right H];exact EB
      · rw [max_eq_left H];exact EA
    have HlargeP:(2:Real)^44 < weight (n-ones a n,ones a n):=by
      have P:16*(2:Real)^40=2^44:=by norm_num
      nlinarith only [P,HmaxP,Hbig]
    rw [actual_weight_inv_local] at HlargeP
    have Hcoin:=RiisRenewalMean.coin_pos hp hq a n
    have Hprob44:(lawOf hp hq a n).prob ≤ (1:Real)/2^44:=by
      change coin p a n≤_
      apply (le_div_iff₀ (by positivity)).2
      have F: (2:Real)^44*coin p a n < 1:=(lt_div_iff₀ Hcoin).1 HlargeP
      linarith
    have Hnear:=RiisSharpCutoff51.actual_near_scale_sharp a b n R U V A B (by simpa [X] using HA') (by simpa [Y] using HB') HN Hdom ho hz
    have HA85:weight (top a (len U)) ≤ (2:Real)^85:=HweightA.trans (pow_le_pow_right₀ (by norm_num) (by omega))
    have HB85:weight (top b (len V)) ≤ (2:Real)^85:=HweightB.trans (pow_le_pow_right₀ (by norm_num) (by omega))
    have G:=RiisAdaptiveActualGap85.sharp_gap_40_85 a b (len U) (len V) HUL HVL
       (by rwa [HUtop0,HVtop0]) (by rwa [HUtop0,HVtop0]) HA85 HB85 (by rw [HUtop0,HVtop0];exact Hbig.le)
    rw [HUtop0,HVtop0,←HCUT,←HCVT] at G
    change coin p a n ≤ (1:Real)/2^44 at Hprob44
    rw [P16.coin_u] at Hprob44
    have F:=RiisSharpCutoff51.factor_44 (n-ones a n) (ones a n) ho Hprob44
    rw [Nat.sub_add_cancel (ones_le a n),←P16.coin_u] at F
    have Hpos:0 < max (weight U) (weight V):=(show 0 < weight U by unfold weight beta;positivity).trans_le (le_max_left _ _)
    have T:=mul_lt_mul_of_pos_right F Hpos
    have S:((1:Real)/2^33)*max (weight U) (weight V) ≤ RiisBitLeadingGaps.dyad 29*max (weight U) (weight V):=
      mul_le_mul_of_nonneg_right (by norm_num [RiisBitLeadingGaps.dyad]) Hpos.le
    exact (not_lt_of_ge ((Hnear.trans T.le).trans S)) G
  have HbandU':RiisRootStd.bandScan U ≤ 40:=by
    rw [RiisRootStd.bandScan_eq,RiisRootStdBridge.band_eq]
    exact (pow_le_pow_iff_right₀ (show (1:Real) < 2 by norm_num)).1 ((RiisRootSimpleBand.weight_band U).1.trans ((le_max_left _ _).trans HsmallWeight))
  have HbandV':RiisRootStd.bandScan V ≤ 40:=by
    rw [RiisRootStd.bandScan_eq,RiisRootStdBridge.band_eq]
    exact (pow_le_pow_iff_right₀ (show (1:Real) < 2 by norm_num)).1 ((RiisRootSimpleBand.weight_band V).1.trans ((le_max_right _ _).trans HsmallWeight))
  let j:=max (RiisRootStd.bandScan U) (RiisRootStd.bandScan V)
  have Hj:j ≤ 40:=max_le HbandU' HbandV'
  let KW:=K j Hj
  have hN:0 < N:=by unfold N;exact mul_pos (by exact_mod_cast (show 0 < n by omega)) (RiisRenewalMean.coin_pos hp hq a n)
  have Hglobal:=RiisAllLengthParentBound.parent_bound_all 0 0 (n-ones a n) (ones a n) (Nat.zero_le _) (Nat.zero_le _) hz ho
  change (((n-ones a n)+ones a n:Nat):Real)*RiisP16Tail.u (n-ones a n) (ones a n) ≤ globalNu at Hglobal
  rw [Nat.sub_add_cancel (ones_le a n),←P16.coin_u] at Hglobal
  change N ≤ globalNu at Hglobal
  have hsmall:2*N < 1/1000:=by linarith [global_nu_small.2]
  have HLX:∀ c∈X,len c ≤ n:=fun c hc=>rep_len a n (entries a n) (entries_rep a n) c (by rw [HA'];exact List.mem_append.mpr (Or.inr hc))
  have HLY:∀ c∈Y,len c ≤ n:=fun c hc=>rep_len b n (entries b n) (entries_rep b n) c (by rw [HB'];exact List.mem_append.mpr (Or.inr hc))
  have E:=cancellation_actual a b n R X Y HA' HB'
  have Hnear:|listMean X-listMean Y|≤2*N*listS X Y n:=by
    have H:|mean (lawOf hp hq b n)-mean (lawOf hp hq a n)|≤2*N*S (lawOf hp hq a n) (lawOf hp hq b n):=by
      by_contra! H
      apply HN
      right
      left
      dsimp [N] at H
      linarith only [H]
    rwa [E.1,E.2,abs_sub_comm] at H
  have Hsum:=residual_mass_upper X Y n HLX HLY
  have Hnear':|listMean X-listMean Y|≤2*N*(listMean X+listMean Y):=Hnear.trans (mul_le_mul_of_nonneg_left Hsum (by positivity))
  have HUX:weight U ≤ listMean X:=listMean_mem_ge X U (by simp [X])
  have HVY:weight V ≤ listMean Y:=listMean_mem_ge Y V (by simp [Y])
  have HUX':listMean X ≤ 16*weight U:=residual_mean_le16_head a n R U A (by simpa [X] using HA')
  have HVY':listMean Y ≤ 16*weight V:=residual_mean_le16_head b n R V B (by simpa [Y] using HB')
  have Hclose:=band_close_of_near U V _ _ N hN.le hsmall HUX HUX' HVY HVY' Hnear'
  have Hsingle:¬(U.2=1∧V.2=1):=fun H=>Hbad (no_bad_one_one a b n P C U V A B HA HB H.1 H.2 Hne he ho hz hw)
  have HskipA:skip49 U V=false:=by unfold skip49;exact decide_eq_false (fun H=>H.elim Hne Hdom)
  have HskipB:skip49 V U=false:=by unfold skip49;exact decide_eq_false (fun H=>H.elim (fun E=>Hne E.symm) (fun E=>Hdom (canonical_symm V U E)))
  have Htol:=actual_simple_root_tolerance a b n P C U V A B HA HB HM ho hz hn hprob
  have Htol':=actual_simple_root_tolerance b a n P C V U B A HB HA HM (by omega) (by omega) hn hprobB
  have Hsharp:=actual_efficient_root_tolerance a b n P C U V A B HA HB ho hz hn hprob
  have Hsharp':=actual_efficient_root_tolerance b a n P C V U B A HB HA (by omega) (by omega) hn hprobB
  rw [←Hae] at Htol' Hsharp'
  change N ≤ (nub (nextPair U V):Real)/NUS ∧ N ≤ (nub (nextComp U):Real)/NUS ∧ N ≤ (nub (nextComp V):Real)/NUS at Htol
  change N ≤ (nub (nextPair V U):Real)/NUS ∧ N ≤ (nub (nextComp V):Real)/NUS ∧ N ≤ (nub (nextComp U):Real)/NUS at Htol'

  have HqU:0 < nub (nextComp U):=by
    by_contra! H
    have T:nub (nextComp U)=0:=by omega
    rw [T,Nat.cast_zero,zero_div] at Htol
    exact (not_le_of_gt hN) Htol.2.1
  have HqV:0 < nub (nextComp V):=by
    by_contra! H
    have T:nub (nextComp V)=0:=by omega
    rw [T,Nat.cast_zero,zero_div] at Htol
    exact (not_le_of_gt hN) Htol.2.2
  have Hrootq:0 < nub (nextPair U V):=by
    by_contra! H
    have E:nub (nextPair U V)=0:=by omega
    rw [E,Nat.cast_zero,zero_div] at Htol
    exact (not_le_of_gt hN) Htol.1
  have Hrootq':0 < nub (nextPair V U):=by
    by_contra! H
    have E:nub (nextPair V U)=0:=by omega
    rw [E,Nat.cast_zero,zero_div] at Htol'
    exact (not_le_of_gt hN) Htol'.1
  have HskipRootA:skipRoot U V=false:=by
    unfold skipRoot
    exact decide_eq_false (fun H=>H.elim (by omega) (fun H=>H.elim Hsingle (by unfold maxRootBand;omega)))
  have HskipRootB:skipRoot V U=false:=by
    unfold skipRoot
    exact decide_eq_false (fun H=>H.elim (by omega) (fun H=>H.elim (fun E=>Hsingle ⟨E.2,E.1⟩) (by unfold maxRootBand;omega)))
  obtain ⟨d,T,Hd,HT,HdCap,HdMem⟩:=row_coverCombined a (len U) HUL HweightA
  obtain ⟨e,S,He,HS,HeCap,HeMem⟩:=row_coverCombined b (len V) HVL HweightB
  have HUtop:top a (len U)=U:=HUp.symm
  have HVtop:top b (len V)=V:=HVp.symm
  rw [HUtop] at HdMem
  rw [HVtop] at HeMem
  have HcloseA:j-6 ≤ RiisRootStd.bandScan U:=by unfold j;simpa [RiisRootStd.bandScan_eq,RiisRootStdBridge.band_eq] using Hclose.1
  have HcloseB:j-6 ≤ RiisRootStd.bandScan V:=by unfold j;simpa [RiisRootStd.bandScan_eq,RiisRootStdBridge.band_eq] using Hclose.2
  have HmemA:makeCombinedRow U d∈KW.rows:=KW.coverage _ (by have hle : RiisRootStd.bandScan U ≤ j := le_max_left _ _; simp only [RiisRootStd.windowIndices,List.mem_range'_1]; omega) _ HdMem
  have HmemB:makeCombinedRow V e∈KW.rows:=KW.coverage _ (by have hle : RiisRootStd.bandScan V ≤ j := le_max_right _ _; simp only [RiisRootStd.windowIndices,List.mem_range'_1]; omega) _ HeMem
  have EX:X=d.block++T:=by rw [show X=U::A by rfl,HCUT,Hd]
  have EY:Y=e.block++S:=by rw [show Y=V::B by rfl,HCVT,He]
  have Hdata:=combined_scale_near_data a b n R X Y HA' HB' HN hw HCX HCY (by unfold maxResidualLength;omega) (by omega)
  dsimp only at Hdata
  rcases Hdata with ⟨HneXY,HneYX,HnearXY,HnearYX,HsumXY,HsumYX,HposXY,HposYX⟩
  have HboundsU:=descriptor_bounds49 d T HT HdCap
  have HboundsV:=descriptor_bounds49 e S HS HeCap
  rw [←EX] at HboundsU
  rw [←EY] at HboundsV
  have HscaledX:=mean_scaled residualCap X HCX
  have HscaledY:=mean_scaled residualCap Y HCY
  have hD:0 < (scaleDen residualCap:Real):=by unfold scaleDen;positivity
  have HscaledNear:|(scaledMean residualCap X:Real)-(scaledMean residualCap Y:Real)|≤2*N*((scaledMean residualCap X:Real)+(scaledMean residualCap Y:Real)):=by
    rw [HscaledX,HscaledY,←mul_sub,abs_mul,abs_of_pos hD,←mul_add]
    nlinarith only [mul_le_mul_of_nonneg_left Hnear' hD.le]
  have hXnon:0 ≤ (scaledMean residualCap X:Real):=by rw [HscaledX];exact mul_nonneg hD.le (by linarith [HUX,show 0 < weight U by unfold weight beta;positivity])
  have hYnon:0 ≤ (scaledMean residualCap Y:Real):=by rw [HscaledY];exact mul_nonneg hD.le (by linarith [HVY,show 0 < weight V by unfold weight beta;positivity])
  have HXtol:=mul_le_mul_of_nonneg_right Htol.2.1 (show 0 ≤ 2*(scaledMean residualCap X:Real) by positivity)
  have HYtol:=mul_le_mul_of_nonneg_right Htol.2.2 (show 0 ≤ 2*(scaledMean residualCap Y:Real) by positivity)
  have Hoverlap:=combined_widening_overlap U V d e (scaledMean residualCap X) (scaledMean residualCap Y) (by unfold maxRootBand;omega) (by unfold maxRootBand;omega) HboundsU HboundsV (by
    calc
      _ ≤ 2*N*((scaledMean residualCap X:Real)+(scaledMean residualCap Y:Real)) := HscaledNear
      _ = N*(2*(scaledMean residualCap X:Real))+N*(2*(scaledMean residualCap Y:Real)) := by ring
      _ ≤ _ := by convert add_le_add HXtol HYtol using 1 <;> ring)
  have Hdistinct:makeCombinedRow U d≠makeCombinedRow V e:=by intro H;exact Hne (congrArg (fun r:RiisRootStd.Row=>r.payload.top) H)
  have Hgood:=checked_combined_overlap_pair j KW (makeCombinedRow U d) (makeCombinedRow V e) HmemA HmemB Hdistinct Hoverlap HskipA HskipB rfl
  have HnearRoot:=root_pair_tol_sound U V d e X Y N hN.le Htol.1 HboundsU.2 HboundsV.2 HnearXY HsumXY HposXY
  have HnearRoot':=root_pair_tol_sound V U e d Y X N hN.le Htol'.1 HboundsV.2 HboundsU.2 HnearYX HsumYX HposYX
  rw [EX,EY] at HneXY HneYX HnearXY HnearYX HnearRoot HnearRoot' HposXY HposYX
  rcases Bool.or_eq_true_iff.mp Hgood with E|E
  · have Hleaf:=combined_direction_root_leaf U V d e T S HT HS HskipA HskipRootA HneXY HnearRoot E
    exact root_leaf_reject (q2 U V) (d.block++T) (e.block++S) N hN.le Hsharp.1 HnearXY HposXY Hleaf
  · have Hleaf:=combined_direction_root_leaf V U e d S T HS HT HskipB HskipRootB HneYX HnearRoot' E
    exact root_leaf_reject (q2 V U) (e.block++S) (d.block++T) N hN.le Hsharp'.1 HnearYX HposYX Hleaf

end RiisCombined49Actual
#print axioms RiisCombined49Actual.rank_of_adaptive_combined40
