import RiisPracticalBitCoreFormal
open Finset Classical
noncomputable section
namespace RiisTight49
open RiisUnequal RiisProfile RiisBorderCounts RiisBorderPeriods RiisP16FiniteGates RiisProfileLists
open RiisP16Normalization RiisRenewalMean RiisActualRank RiisResidualStripping RiisStateBounds RiisLowCountMeans
open RiisGeometricPeriodMean RiisActualLogProfile RiisLeadingApproximationRigidity RiisActualTailObstruction
open RiisEffectiveLogStages RiisEffectiveTailArithmetic RiisActualRationalGap RiisActualScaleGap
open RiisActualMatveevAssembly RiisBitTailAssembly RiisBitLeadingGaps RiisActualBitLattice RiisNormalizedFiniteLattice
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
structure TightBitLeadingGates (E1 E2 E3:Nat) (A B:LogData) : Prop where
  hom : lb*dyad E1 ≤ |Real.log A.K-Real.log B.K|
  oneAB : A.mixed → A.tau≤bitLog (E1+6) → lb*dyad E2 ≤ |Real.log A.J-Real.log B.K|
  oneBA : B.mixed → B.tau≤bitLog (E1+6) → lb*dyad E2 ≤ |Real.log A.K-Real.log B.J|
  twoAB : A.mixed → B.mixed → A.tau≤bitLog (E1+6) → B.tau≤bitLog (E2+6) →
    lb*dyad E3 ≤ |Real.log A.J-Real.log B.J|
  twoBA : A.mixed → B.mixed → B.tau≤bitLog (E1+6) → A.tau≤bitLog (E2+6) →
    lb*dyad E3 ≤ |Real.log A.J-Real.log B.J|

structure TightFiniteBitLattice (Bmax E1 E2 E3:Nat) : Prop where
  hom : ∀ C D : Comp, weight C≤(2:Real)^(Bmax+4) → weight D≤(2:Real)^(Bmax+4) →
    weight C≠weight D → lb*dyad E1 ≤ |Real.log (weight C)-Real.log (weight D)|
  one : ∀ (C D:Comp) (d z:Nat), 1≤z → z < d →
    weight C≤(2:Real)^(Bmax+4) → weight D≤(2:Real)^(Bmax+4) →
    -Real.log ((15:Real)^z/16^d)≤bitLog (E1+6) →
    weight C*coeff d z≠weight D →
    lb*dyad E2 ≤ |Real.log (weight C*coeff d z)-Real.log (weight D)|
  two : ∀ (C D:Comp) (d z e t:Nat), 1≤z → z < d → 1≤t → t < e →
    weight C≤(2:Real)^(Bmax+4) → weight D≤(2:Real)^(Bmax+4) →
    -Real.log ((15:Real)^z/16^d)≤bitLog (E1+6) →
    -Real.log ((15:Real)^t/16^e)≤bitLog (E2+6) →
    weight C*coeff d z≠weight D*coeff e t →
    lb*dyad E3 ≤ |Real.log (weight C*coeff d z)-Real.log (weight D*coeff e t)|

structure TightNormalizedLattice (B E1 E2 E3:Nat) : Prop where
  hom : ∀ m k:Int, |m|≤(M B:Int) →
    (m:Real)*alpha+(k:Real)≠0 →
    dyad E1≤|(m:Real)*alpha+(k:Real)|
  one : ∀ (m k:Int) (C:Comp), |m|≤(M B:Int) → C∈mixedPeriodCatalog (E1+6) →
    (m:Real)*alpha+(k:Real)+gamma C≠0 →
    dyad E2≤|(m:Real)*alpha+(k:Real)+gamma C|
  two : ∀ (m k:Int) (C D:Comp), |m|≤(M B:Int) →
    C∈mixedPeriodCatalog (E1+6) → D∈mixedPeriodCatalog (E2+6) →
    (m:Real)*alpha+(k:Real)+gamma C-gamma D≠0 →
    dyad E3≤|(m:Real)*alpha+(k:Real)+gamma C-gamma D|

theorem tight_bit_lattice_of_normalized (B E1 E2 E3:Nat) (N:TightNormalizedLattice B E1 E2 E3) :
    TightFiniteBitLattice B E1 E2 E3 := by
  constructor
  · intro C D HC HD Hne
    have H:=natural_log_form C D 1 1 (by norm_num) (by norm_num)
    simp only [mul_one,Real.log_one,zero_div,add_zero,sub_zero] at H
    have Hn:(mCoeff C D:Real)*alpha+(kCoeff C D:Real)≠0:=by
      intro E
      rw [E,mul_zero] at H
      exact log_product_form_nonzero _ _ (by unfold weight beta;positivity) (by unfold weight beta;positivity) Hne H
    have V:=N.hom _ _ (mCoeff_bound B C D HC HD) Hn
    rw [H,abs_mul,abs_of_pos lb_pos]
    exact mul_le_mul_of_nonneg_left V lb_pos.le
  · intro C D d z hz hzd HC HD HT Hne
    have hp:=coeff_pos d z hz hzd
    have H:=natural_log_form C D (coeff d z) 1 hp (by norm_num)
    simp only [mul_one,Real.log_one,zero_div,sub_zero] at H
    rw [←period_gamma_eq d z hzd.le] at H
    have Hn:(mCoeff C D:Real)*alpha+(kCoeff C D:Real)+gamma (z,d-z)≠0:=by
      intro E
      rw [E,mul_zero] at H
      exact log_product_form_nonzero _ _ (mul_pos (by unfold weight beta;positivity) hp) (by unfold weight beta;positivity) Hne H
    have V:=N.one _ _ _ (mCoeff_bound B C D HC HD) (mixed_period_catalog_covers d z _ hz hzd HT) Hn
    rw [H,abs_mul,abs_of_pos lb_pos]
    exact mul_le_mul_of_nonneg_left V lb_pos.le
  · intro C D d z e t hz hzd ht hte HC HD HT HU Hne
    have hp:=coeff_pos d z hz hzd
    have hq:=coeff_pos e t ht hte
    have H:=natural_log_form C D (coeff d z) (coeff e t) hp hq
    rw [←period_gamma_eq d z hzd.le,←period_gamma_eq e t hte.le] at H
    have Hn:(mCoeff C D:Real)*alpha+(kCoeff C D:Real)+gamma (z,d-z)-gamma (t,e-t)≠0:=by
      intro E
      rw [E,mul_zero] at H
      exact log_product_form_nonzero _ _ (mul_pos (by unfold weight beta;positivity) hp) (mul_pos (by unfold weight beta;positivity) hq) Hne H
    have V:=N.two _ _ _ _ (mCoeff_bound B C D HC HD) (mixed_period_catalog_covers d z _ hz hzd HT) (mixed_period_catalog_covers e t _ ht hte HU) Hn
    rw [H,abs_mul,abs_of_pos lb_pos]
    exact mul_le_mul_of_nonneg_left V lb_pos.le
theorem actual_tight_leading_gates (Bmax E1 E2 E3:Nat) (L:TightFiniteBitLattice Bmax E1 E2 E3)
    (a b:Bits) (m n d e:Nat) (hd:leastPeriod a m d) (he:leastPeriod b n e)
    (hne:top a m≠top b n) (Hdom:¬RiisCanonicalDominanceActual.canonicalDominance (top a m) (top b n))
    (HA:weight (top a m)≤(2:Real)^Bmax) (HB:weight (top b n)≤(2:Real)^Bmax) :
    TightBitLeadingGates E1 E2 E3 (actualData a m d hd) (actualData b n e he) := by
  have hm:0 < m:=hd.1.trans_le hd.2.1.1
  have hn:0 < n:=he.1.trans_le he.2.1.1
  have hCm:0 < len (top a m):=by unfold top len;have:=ones_le a m;omega
  have hCn:0 < len (top b n):=by unfold top len;have:=ones_le b n;omega
  have HC:=canonical_top_collision _ _ hne Hdom hCm hCn
  have HCneq:weight (canonicalTop (top a m))≠weight (canonicalTop (top b n)):=fun h=>HC (weight_injective _ _ h)
  have HAcan:=canonical_bit_bound _ Bmax HA
  have HBcan:=canonical_bit_bound _ Bmax HB
  have HA4:weight (top a m)≤(2:Real)^(Bmax+4):=HA.trans (pow_le_pow_right₀ (by norm_num) (by omega))
  have HB4:weight (top b n)≤(2:Real)^(Bmax+4):=HB.trans (pow_le_pow_right₀ (by norm_num) (by omega))
  constructor
  · exact L.hom _ _ HAcan HBcan HCneq
  · intro hA hT
    have hmA:0 < ones a m ∧ 0 < m-ones a m:=hA
    have HCp:=mixed_period_counts a m d hd hmA.1 hmA.2
    have Hz:d-ones a d < d:=by omega
    change lb*dyad E2 ≤ |Real.log (actualData a m d hd).J-Real.log (weight (canonicalTop (top b n)))|
    rw [actual_included_coeff a m d hd hmA]
    apply L.one _ _ d (d-ones a d) HCp.2 Hz HA4 HBcan
    · change -Real.log (periodProb a d)≤bitLog (E1+6) at hT
      rwa [period_prob_frac] at hT
    · exact one_included_neq _ _ _ _ HCp.2 Hz
  · intro hB hT
    have hmB:0 < ones b n ∧ 0 < n-ones b n:=hB
    have HCp:=mixed_period_counts b n e he hmB.1 hmB.2
    have Hz:e-ones b e < e:=by omega
    change lb*dyad E2 ≤ |Real.log (weight (canonicalTop (top a m)))-Real.log (actualData b n e he).J|
    rw [actual_included_coeff b n e he hmB,abs_sub_comm]
    apply L.one _ _ e (e-ones b e) HCp.2 Hz HB4 HAcan
    · change -Real.log (periodProb b e)≤bitLog (E1+6) at hT
      rwa [period_prob_frac] at hT
    · exact one_included_neq _ _ _ _ HCp.2 Hz
  · intro hA hB hTA hTB
    have hmA:0 < ones a m ∧ 0 < m-ones a m:=hA
    have hmB:0 < ones b n ∧ 0 < n-ones b n:=hB
    have Hp:=mixed_period_counts a m d hd hmA.1 hmA.2
    have Hq:=mixed_period_counts b n e he hmB.1 hmB.2
    have Hd:d-ones a d < d:=by omega
    have He:e-ones b e < e:=by omega
    change lb*dyad E3 ≤ |Real.log (actualData a m d hd).J-Real.log (actualData b n e he).J|
    rw [actual_included_coeff a m d hd hmA,actual_included_coeff b n e he hmB]
    apply L.two _ _ d (d-ones a d) e (e-ones b e) Hp.2 Hd Hq.2 He HA4 HB4
    · change -Real.log (periodProb a d)≤bitLog (E1+6) at hTA
      rwa [period_prob_frac] at hTA
    · change -Real.log (periodProb b e)≤bitLog (E2+6) at hTB
      rwa [period_prob_frac] at hTB
    · intro h
      exact hne (two_included_rigid _ _ d e _ _ Hp.2 Hd Hq.2 He h).2.2
  · intro hA hB hTB hTA
    have hmA:0 < ones a m ∧ 0 < m-ones a m:=hA
    have hmB:0 < ones b n ∧ 0 < n-ones b n:=hB
    have Hp:=mixed_period_counts a m d hd hmA.1 hmA.2
    have Hq:=mixed_period_counts b n e he hmB.1 hmB.2
    have Hd:d-ones a d < d:=by omega
    have He:e-ones b e < e:=by omega
    change lb*dyad E3 ≤ |Real.log (actualData a m d hd).J-Real.log (actualData b n e he).J|
    rw [actual_included_coeff a m d hd hmA,actual_included_coeff b n e he hmB,abs_sub_comm]
    apply L.two _ _ e (e-ones b e) d (d-ones a d) Hq.2 He Hp.2 Hd HB4 HA4
    · change -Real.log (periodProb b e)≤bitLog (E1+6) at hTB
      rwa [period_prob_frac] at hTB
    · change -Real.log (periodProb a d)≤bitLog (E2+6) at hTA
      rwa [period_prob_frac] at hTA
    · intro h
      exact hne (two_included_rigid _ _ e d _ _ Hq.2 He Hp.2 Hd h).2.2.symm

end RiisTight49
#print axioms RiisTight49.tight_bit_lattice_of_normalized
#print axioms RiisTight49.actual_tight_leading_gates
