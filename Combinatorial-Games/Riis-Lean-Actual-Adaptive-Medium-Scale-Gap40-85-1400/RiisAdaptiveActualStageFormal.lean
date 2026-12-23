import RiisAdaptiveWordErrorsFormal
import RiisAdaptiveActualBitLatticeFiniteFormal
open Finset Classical
noncomputable section
namespace RiisAdaptiveActualStage
open RiisUnequal RiisProfile RiisBorderCounts RiisBorderPeriods RiisP16FiniteGates RiisProfileLists
open RiisP16Normalization RiisRenewalMean RiisResidualStripping RiisStateBounds RiisLowCountMeans
open RiisGeometricPeriodMean RiisActualLogProfile RiisActualMatveevAssembly RiisEffectiveLogStages
open RiisCanonicalDominanceActual RiisResidualDominance RiisBitLeadingGaps RiisAdaptiveWordErrors RiisAdaptiveOriginalBitLattice RiisAdaptiveAbsTransfer RiisTight49
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem actual_K_ge_H (w:Bits) (n d:Nat) (hd:leastPeriod w n d) :
    (actualData w n d hd).H ≤ (actualData w n d hd).K := by
  change weight (top w n) ≤ weight (canonicalTop (top w n))
  generalize top w n=C
  rcases C with ⟨z,o⟩
  unfold canonicalTop
  dsimp only
  split
  · rename_i H
    subst o
    unfold weight beta
    simp only [Prod.fst,Prod.snd,pow_one,pow_zero,one_mul]
    have P:0 ≤ (16/15:Real)^z:=by positivity
    linarith
  · split
    · rename_i H
      subst z
      unfold weight beta
      simp only [Prod.fst,Prod.snd,pow_one,pow_zero,mul_one]
      have P:0 ≤ (16:Real)^o:=by positivity
      linarith
    · exact le_rfl

theorem actual_J_ge_H (w:Bits) (n d:Nat) (hd:leastPeriod w n d) :
    (actualData w n d hd).H ≤ (actualData w n d hd).J := by
  change weight (top w n) ≤ weight (top w n)/(1-periodProb w d)
  have hr:=rho_pos w d
  have h1:0 < 1-periodProb w d:=by linarith [rho_bound w d hd.1]
  apply (le_div_iff₀ h1).2
  have P:0 ≤ weight (top w n)*periodProb w d:=mul_nonneg (by unfold weight beta;positivity) hr.le
  nlinarith only [P]

theorem included_small_error (w:Bits) (n d:Nat) (hd:leastPeriod w n d)
    (hm:(actualData w n d hd).mixed) (ht:(actualData w n d hd).tau ≤ bitLog 11) :
    |(actualData w n d hd).mu-(actualData w n d hd).J| ≤ (5/4:Real)*2^11 := by
  have E:=actual_included_abs_sharp w n d hd hm
  change -Real.log (periodProb w d) ≤ bitLog 11 at ht
  have H:=Real.exp_le_exp.mpr ht
  rw [Real.exp_neg,Real.exp_log (rho_pos w d),bitLog_pow,Real.exp_log (by positivity)] at H
  have T:=mul_le_mul_of_nonneg_left H (show (0:Real) ≤ 5/4 by norm_num)
  exact E.trans (by simpa only [div_eq_mul_inv] using T)

theorem strong_lb : (2:Real)/31 ≤ lb := RiisAdaptiveNormalizedReal.lb_lower

def logMargin (E:Nat):Real:=(2/31:Real)*dyad E

theorem logMargin_lower (E:Nat) : 0 ≤ logMargin E:=mul_nonneg (by norm_num) (dyad_pos E).le
theorem logMargin_upper (E:Nat) (h:1 ≤ E) : logMargin E ≤ 1/31:=by
  have A:=dyad_antitone h
  have T:=mul_le_mul_of_nonneg_left A (show (0:Real) ≤ 2/31 by norm_num)
  unfold logMargin
  exact T.trans (by norm_num [dyad])
theorem logMargin_le (E:Nat) (x:Real) (H:lb*dyad E ≤ x):logMargin E ≤ x:=
  (mul_le_mul_of_nonneg_right strong_lb (dyad_pos E).le).trans H

theorem hom_budget (H:Real) (hH:0 < H):
    2*dyad 10*H < ((49/50:Real)*logMargin 5-dyad 29)*H := by
  apply mul_lt_mul_of_pos_right _ hH
  norm_num [logMargin,dyad]

theorem one_budget (E h:Nat) (H:Real) (hH:(2:Real)^h ≤ H)
    (hstage:(E=12∧h=40)∨(E=13∧h=50)):
    (5/4:Real)*2^11+dyad (E+5)*H < ((49/50:Real)*logMargin E-dyad 29)*H := by
  rcases hstage with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  all_goals norm_num [logMargin,dyad] at hH ⊢
  all_goals linarith only [hH]

/-- The full two-stage adaptive separation on original word border means.
    Both the homogeneous/one-included and weighted two-included lattice
    estimates are supplied by actual compiled original source instances. -/
theorem stage_gap (B E h:Nat) (hstage:(E=12∧h=40)∨(E=13∧h=50))
    (L:TightFiniteBitLattice B 5 E 22) (W:AdaptiveBitLattice B h 11 (E+6))
    (a b:Bits) (m n:Nat) (hm:0 < m) (hn:0 < n) (hne:top a m≠top b n)
    (HD:¬canonicalDominance (top a m) (top b n))
    (HA:weight (top a m) ≤ (2:Real)^B) (HB:weight (top b n) ≤ (2:Real)^B)
    (Hsize:(2:Real)^h ≤ max (weight (top a m)) (weight (top b n))) :
    dyad 29*max (weight (top a m)) (weight (top b n)) < |listMean (entries a m)-listMean (entries b n)| := by
  classical
  obtain ⟨d,hd⟩:=least_period_exists a m hm
  obtain ⟨e,he⟩:=least_period_exists b n hn
  let A:=actualData a m d hd
  let Bv:=actualData b n e he
  let H:=max A.H Bv.H
  change (2:Real)^h ≤ H at Hsize
  change dyad 29*H< |A.mu-Bv.mu|
  have hH:0 < H:=A.hH.trans_le (le_max_left _ _)
  have Hgate:=actual_tight_leading_gates B 5 E 22 L a b m n d e hd he hne HD HA HB
  have HK1:=actual_K_ge_H a m d hd
  have HK2:=actual_K_ge_H b n e he
  have HJ1:=actual_J_ge_H a m d hd
  have HJ2:=actual_J_ge_H b n e he
  have hE:2*(E+7) ≤ h:=by omega
  have h5:2*(5+7) ≤ h:=by omega
  have hE1:1 ≤ E:=by omega
  have ignoreA (j:Nat) (hj:2*(j+7) ≤ h) (G:A.mixed→bitLog (j+6) ≤ A.tau) : |A.mu-A.K|≤dyad (j+5)*H:=
    actual_ignored_abs_dyad a m d j h hd H Hsize (le_max_left _ _) hj G
  have ignoreB (j:Nat) (hj:2*(j+7) ≤ h) (G:Bv.mixed→bitLog (j+6) ≤ Bv.tau) : |Bv.mu-Bv.K|≤dyad (j+5)*H:=
    actual_ignored_abs_dyad b n e j h he H Hsize (le_max_right _ _) hj G
  by_cases A1:A.mixed∧A.tau ≤ bitLog 11
  · by_cases B2:Bv.mixed∧Bv.tau ≤ bitLog (E+6)
    · obtain ⟨u,v,q,Hu,Hv,Hq,Hqmax,Hlog,Hmargin⟩:=actual_adaptive_two B h 11 (E+6) W a b m n d e hd he hne HA HB A1.1 B2.1 A1.2 B2.2
      have EA:=actual_included_abs_sharp a m d hd A1.1
      have EB:=actual_included_abs_sharp b n e he B2.1
      have E1:=mul_le_mul_of_nonneg_left Hu (show (0:Real) ≤ 5/4 by norm_num)
      have E2:=mul_le_mul_of_nonneg_left Hv (show (0:Real) ≤ 5/4 by norm_num)
      have HErr:|A.mu-A.J|+|Bv.mu-Bv.J|≤(5/4:Real)*((u:Real)+(v:Real)):=by
        change |A.mu-A.J|≤(5/4:Real)/periodProb a d at EA
        change |Bv.mu-Bv.J|≤(5/4:Real)/periodProb b e at EB
        rw [div_eq_mul_inv] at EA EB
        simp only [one_div] at E1 E2
        linarith only [EA,EB,E1,E2]
      have M:=mul_le_mul_of_nonneg_left Hsize (show 0 ≤ (49/50:Real)*q-dyad 29 by
        by_contra! Hz
        have N:=mul_neg_of_neg_of_pos Hz (show (0:Real) < 2^h by positivity)
        linarith [show (0:Real) ≤ (5/4)*((u:Real)+(v:Real)) by positivity])
      exact abs_transfer A.J Bv.J A.mu Bv.mu H q _ A.hJ Bv.hJ hH (max_le_max HJ1 HJ2) Hq Hqmax Hlog HErr (Hmargin.trans_le M)
    · have EA:=included_small_error a m d hd A1.1 A1.2
      have EB:=ignoreB E hE (fun G=>le_of_not_ge (fun F=>B2 ⟨G,F⟩))
      exact abs_transfer A.J Bv.K A.mu Bv.mu H (logMargin E) _ A.hJ Bv.hK hH (max_le_max HJ1 HK2) (logMargin_lower _) (logMargin_upper _ hE1)
        (logMargin_le _ _ (Hgate.oneAB A1.1 A1.2)) (add_le_add EA EB) (one_budget E h H Hsize hstage)
  · by_cases B1:Bv.mixed∧Bv.tau ≤ bitLog 11
    · by_cases A2:A.mixed∧A.tau ≤ bitLog (E+6)
      · obtain ⟨u,v,q,Hu,Hv,Hq,Hqmax,Hlog,Hmargin⟩:=actual_adaptive_two B h 11 (E+6) W b a n m e d he hd (Ne.symm hne) HB HA B1.1 A2.1 B1.2 A2.2
        have EA:=actual_included_abs_sharp a m d hd A2.1
        have EB:=actual_included_abs_sharp b n e he B1.1
        have E1:=mul_le_mul_of_nonneg_left Hu (show (0:Real) ≤ 5/4 by norm_num)
        have E2:=mul_le_mul_of_nonneg_left Hv (show (0:Real) ≤ 5/4 by norm_num)
        have HErr:|A.mu-A.J|+|Bv.mu-Bv.J|≤(5/4:Real)*((u:Real)+(v:Real)):=by
          change |A.mu-A.J|≤(5/4:Real)/periodProb a d at EA
          change |Bv.mu-Bv.J|≤(5/4:Real)/periodProb b e at EB
          rw [div_eq_mul_inv] at EA EB
          simp only [one_div] at E1 E2
          linarith only [EA,EB,E1,E2]
        have M:=mul_le_mul_of_nonneg_left Hsize (show 0 ≤ (49/50:Real)*q-dyad 29 by
          by_contra! Hz
          have N:=mul_neg_of_neg_of_pos Hz (show (0:Real) < 2^h by positivity)
          linarith [show (0:Real) ≤ (5/4)*((u:Real)+(v:Real)) by positivity])
        rw [abs_sub_comm] at Hlog
        exact abs_transfer A.J Bv.J A.mu Bv.mu H q _ A.hJ Bv.hJ hH (max_le_max HJ1 HJ2) Hq Hqmax Hlog HErr (Hmargin.trans_le M)
      · have EA:=ignoreA E hE (fun G=>le_of_not_ge (fun F=>A2 ⟨G,F⟩))
        have EB:=included_small_error b n e he B1.1 B1.2
        have HErr:=add_le_add EB EA
        rw [add_comm |Bv.mu-Bv.J|] at HErr
        exact abs_transfer A.K Bv.J A.mu Bv.mu H (logMargin E) _ A.hK Bv.hJ hH (max_le_max HK1 HJ2) (logMargin_lower _) (logMargin_upper _ hE1)
          (logMargin_le _ _ (Hgate.oneBA B1.1 B1.2)) HErr (one_budget E h H Hsize hstage)
    · have EA:=ignoreA 5 h5 (fun G=>le_of_not_ge (fun F=>A1 ⟨G,F⟩))
      have EB:=ignoreB 5 h5 (fun G=>le_of_not_ge (fun F=>B1 ⟨G,F⟩))
      have EAB:|A.mu-A.K|+|Bv.mu-Bv.K|≤2*dyad 10*H:=by linarith only [EA,EB]
      exact abs_transfer A.K Bv.K A.mu Bv.mu H (logMargin 5) _ A.hK Bv.hK hH (max_le_max HK1 HK2) (logMargin_lower _) (logMargin_upper _ (by omega))
        (logMargin_le _ _ Hgate.hom) EAB (hom_budget H hH)

end RiisAdaptiveActualStage
#print axioms RiisAdaptiveActualStage.stage_gap
