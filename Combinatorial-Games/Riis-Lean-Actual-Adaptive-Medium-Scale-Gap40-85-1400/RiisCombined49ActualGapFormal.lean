import RiisCombined49ActualTransferFormal
open Finset Classical
noncomputable section
namespace RiisCombined49Actual
open RiisUnequal RiisProfile RiisBorderCounts RiisP16Normalization RiisRenewalMean RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisImmediateParent
open RiisListedResidualActual RiisResidualStripping RiisLowCountMeans RiisGeometricPeriodMean RiisActualRationalGap RiisRootStdBridge
open RiisGap49Std RiisRootStd RiisActualScaleGap RiisCombined49Std RiisGap49Actual
local notation "Comp" => RiisP16FiniteGates.Comp
local notation "len" => RiisP16FiniteGates.len
local notation "Row" => RiisRootStd.Row
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- Uniform residual separation at 49 bits, conditional solely on exact
    complete integer window witnesses. The final statement is about actual
    border means of genuine words, not merely numerical descriptors. -/
theorem residual_gap_of_combined_windows (J:Nat) (hJ:J≤49) (K:∀ j≤J,CombinedWindow j) : ResidualGapBelow (2^J) (1/2^40) := by
  intro a b m n hm hn Hne Hdom HA0 HB0
  have HP:(2:Real)^J≤2^49:=pow_le_pow_right₀ (by norm_num) hJ
  have HA:weight (top a m)≤(2:Real)^49:=HA0.trans HP
  have HB:weight (top b n)≤(2:Real)^49:=HB0.trans HP
  by_contra! Hnear
  let U:=top a m
  let V:=top b n
  let X:=entries a m
  let Y:=entries b n
  let j:=max (bandScan U) (bandScan V)
  have Hbands:=band_close49 a b m n hm hn HA HB Hnear
  change j≤49 ∧ bandScan U∈windowIndices j ∧ bandScan V∈windowIndices j at Hbands
  have HA_band:bandScan U≤J:=by
    rw [bandScan_eq,band_eq]
    exact (pow_le_pow_iff_right₀ (show (1:Real)<2 by norm_num)).1 ((RiisRootSimpleBand.weight_band U).1.trans HA0)
  have HB_band:bandScan V≤J:=by
    rw [bandScan_eq,band_eq]
    exact (pow_le_pow_iff_right₀ (show (1:Real)<2 by norm_num)).1 ((RiisRootSimpleBand.weight_band V).1.trans HB0)
  have Hj:j≤J:=max_le HA_band HB_band
  let Q:=K j Hj
  obtain ⟨d,T,Hd,HT,Hdc,HrowA⟩:=row_coverCombined a m hm HA
  obtain ⟨e,S,He,HS,Hec,HrowB⟩:=row_coverCombined b n hn HB
  change X=d.block++T at Hd
  change Y=e.block++S at He
  have HmemA:makeCombinedRow U d∈Q.rows:=Q.coverage (bandScan U) Hbands.2.1 _ HrowA
  have HmemB:makeCombinedRow V e∈Q.rows:=Q.coverage (bandScan V) Hbands.2.2 _ HrowB
  have HA1:U.1≤residualCap:=(top_caps _ HA).1
  have HB1:V.1≤residualCap:=(top_caps _ HB).1
  have HcapX:∀ C∈X,C.1≤residualCap:=fun C HC=>(word_comp_cap a m C HC).1.trans HA1
  have HcapY:∀ C∈Y,C.1≤residualCap:=fun C HC=>(word_comp_cap b n C HC).1.trans HB1
  let D:Real:=RiisStateBounds.scaleDen residualCap
  have hD:0<D:=by unfold D RiisStateBounds.scaleDen;positivity
  have HX:=RiisStateBounds.mean_scaled residualCap X HcapX
  have HY:=RiisStateBounds.mean_scaled residualCap Y HcapY
  have HU:=RiisStateBounds.weight_scaled residualCap U HA1
  have HV:=RiisStateBounds.weight_scaled residualCap V HB1
  change (RiisStateBounds.scaledMean residualCap X:Real)=D*listMean X at HX
  change (RiisStateBounds.scaledMean residualCap Y:Real)=D*listMean Y at HY
  change (RiisStateBounds.scaledWeight residualCap U:Real)=D*weight U at HU
  change (RiisStateBounds.scaledWeight residualCap V:Real)=D*weight V at HV
  have HradU:=rad49_sound U
  have HradV:=rad49_sound V
  rw [scaledWeight_eq,HU] at HradU
  rw [scaledWeight_eq,HV] at HradV
  have hradU:0≤(rad49 U:Real):=le_trans (by unfold U top weight beta;positivity) HradU
  have hradV:0≤(rad49 V:Real):=le_trans (by unfold V top weight beta;positivity) HradV
  change |listMean X-listMean Y|<(1:Real)/2^40*max (weight U) (weight V) at Hnear
  have HDiff: (RiisResidualDFS.difference residualCap X Y:Real)=D*(listMean X-listMean Y):=by unfold RiisResidualDFS.difference;push_cast;rw [HX,HY];ring
  have HDiff': (RiisResidualDFS.difference residualCap Y X:Real)=D*(listMean Y-listMean X):=by unfold RiisResidualDFS.difference;push_cast;rw [HX,HY];ring
  have HDlt:=mul_lt_mul_of_pos_left Hnear hD
  have Htol: |(RiisResidualDFS.difference residualCap X Y:Real)|≤(tol49 U V:Real):=by
    rw [HDiff,abs_mul,abs_of_pos hD]
    rcases le_total (weight U) (weight V) with H|H
    · rw [max_eq_right H] at HDlt
      have E:(rad49 V:Real)≤(tol49 U V:Real):=by exact_mod_cast le_max_right (rad49 U) (rad49 V)
      linarith only [HDlt,HradV,E]
    · rw [max_eq_left H] at HDlt
      have E:(rad49 U:Real)≤(tol49 U V:Real):=by exact_mod_cast le_max_left (rad49 U) (rad49 V)
      linarith only [HDlt,HradU,E]
  have HtolI:|RiisResidualDFS.difference residualCap X Y|≤tol49 U V:=by exact_mod_cast Htol
  have HtolI':|RiisResidualDFS.difference residualCap Y X|≤tol49 V U:=by unfold RiisResidualDFS.difference tol49 at *;rwa [abs_sub_comm,max_comm]
  have Hnz:RiisResidualDFS.difference residualCap X Y≠0:=by
    intro E
    have Eq:(RiisResidualDFS.difference residualCap X Y:Real)=0:=by exact_mod_cast E
    rw [HDiff,mul_eq_zero] at Eq
    exact (distinct_top_unequal_means a b m n hm hn Hne) (sub_eq_zero.mp (Eq.resolve_left hD.ne'))
  have Hnz':RiisResidualDFS.difference residualCap Y X≠0:=by intro E;apply Hnz;unfold RiisResidualDFS.difference at *;omega
  have Hskip:skip49 U V=false:=by
    unfold skip49
    exact decide_eq_false (fun H=>H.elim Hne Hdom)
  have Hskip':skip49 V U=false:=by
    unfold skip49
    exact decide_eq_false (fun H=>H.elim (fun E=>Hne E.symm) (fun E=>Hdom (RiisRootWindowActual.canonical_symm V U E)))
  have Hrd:=descriptor_bounds49 d T HT Hdc
  have Hre:=descriptor_bounds49 e S HS Hec
  rw [←Hd] at Hrd
  rw [←He] at Hre
  have Hwid:|(RiisStateBounds.scaledMean residualCap X:Real)-(RiisStateBounds.scaledMean residualCap Y:Real)|≤(rad49 U:Real)+(rad49 V:Real):=by
    have E:(tol49 U V:Real)≤(rad49 U:Real)+(rad49 V:Real):=by unfold tol49;push_cast;exact max_le (by linarith) (by linarith)
    unfold RiisResidualDFS.difference at Htol
    push_cast at Htol
    exact Htol.trans E
  have HwI: |RiisStateBounds.scaledMean residualCap X-RiisStateBounds.scaledMean residualCap Y|≤rad49 U+rad49 V:=by exact_mod_cast Hwid
  have HwideI: |RiisStateBounds.scaledMean residualCap X-RiisStateBounds.scaledMean residualCap Y|≤combinedRadius U d+combinedRadius V e:=HwI.trans (add_le_add (le_max_left _ _) (le_max_left _ _))
  have HI:=abs_le.mp HwideI
  have Hover: (makeCombinedRow U d).lower≤(makeCombinedRow V e).upper ∧ (makeCombinedRow V e).lower≤(makeCombinedRow U d).upper:=by unfold makeCombinedRow;dsimp only;omega
  have Hdistinct:makeCombinedRow U d≠makeCombinedRow V e:=by intro E;exact Hne (congrArg (fun r:Row=>r.payload.top) E)
  have Hgood:=checked_combined_overlap_pair j Q (makeCombinedRow U d) (makeCombinedRow V e) HmemA HmemB Hdistinct Hover Hskip Hskip' rfl
  rw [Hd,He] at Hnz Hnz' HtolI HtolI'
  rcases Bool.or_eq_true_iff.mp Hgood with E|E
  · exact combined_direction_gap_reject U V d e T S HT HS Hskip Hnz HtolI E
  · exact combined_direction_gap_reject V U e d S T HS HT Hskip' Hnz' HtolI' E

theorem residual_gap49_of_combined_windows (K:∀ j≤49,CombinedWindow j):
    ResidualGapBelow (2^49) (1/2^40):=residual_gap_of_combined_windows 49 le_rfl K

theorem residual_gap40_of_combined_windows (K:∀ j≤40,CombinedWindow j):
    ResidualGapBelow (2^40) (1/2^40):=residual_gap_of_combined_windows 40 (by omega) K

end RiisCombined49Actual
#print axioms RiisCombined49Actual.residual_gap_of_combined_windows
#print axioms RiisCombined49Actual.residual_gap40_of_combined_windows
