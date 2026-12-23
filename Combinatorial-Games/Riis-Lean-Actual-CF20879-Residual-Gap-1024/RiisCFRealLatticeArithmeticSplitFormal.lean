import RiisDyadicRealBoundsAssemblyFormal
import RiisPracticalBitCoreFormal
import RiisCFResidueWitnessFormal
open Classical
noncomputable section
namespace RiisCFRealLattice
open RiisDyadicNumeric RiisDyadicSeries RiisDyadicLogBounds RiisNormalizedFiniteLattice
open RiisBitLeadingGaps RiisP16FiniteGates RiisLowCountMeans RiisLeadingApproximationRigidity RiisLogLatticeSeparation
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000

theorem alpha_interval : (4*(logTwo.1:Real))/(logBeta.2:Real)≤alpha ∧
    alpha≤(4*(logTwo.2:Real))/(logBeta.1:Real) := by
  have hd:(0:Real)<RiisDyadicNumeric.D:=by exact_mod_cast D_pos
  have hb:0<lb:=lb_pos
  have hL:(0:Real)<logBeta.1:=by exact_mod_cast logBeta_pos_exact
  have hU:(0:Real)<logBeta.2:=by norm_num [logBeta]
  have Hβ1:=logBeta_bounds.lower
  have Hβ2:=logBeta_bounds.upper
  change RiisDyadicSeries.val RiisDyadicNumeric.D logBeta.1≤lb at Hβ1
  change lb≤RiisDyadicSeries.val RiisDyadicNumeric.D logBeta.2 at Hβ2
  have HT1:=logTwo_bounds.lower
  have HT2:=logTwo_bounds.upper
  have Eq:Real.log 16=4*Real.log 2:=by rw [show (16:Real)=2^4 by norm_num,Real.log_pow];norm_num
  have HA:RiisDyadicSeries.val RiisDyadicNumeric.D (4*logTwo.1)≤Real.log 16:=by
    rw [Eq]
    have E:RiisDyadicSeries.val RiisDyadicNumeric.D (4*logTwo.1)=4*RiisDyadicSeries.val RiisDyadicNumeric.D logTwo.1:=by
      unfold RiisDyadicSeries.val
      push_cast
      ring
    rw [E]
    exact mul_le_mul_of_nonneg_left HT1 (by norm_num)
  have HB:Real.log 16≤RiisDyadicSeries.val RiisDyadicNumeric.D (4*logTwo.2):=by
    rw [Eq]
    have E:RiisDyadicSeries.val RiisDyadicNumeric.D (4*logTwo.2)=4*RiisDyadicSeries.val RiisDyadicNumeric.D logTwo.2:=by
      unfold RiisDyadicSeries.val
      push_cast
      ring
    rw [E]
    exact mul_le_mul_of_nonneg_left HT2 (by norm_num)
  have hp:0≤Real.log 16:=Real.log_nonneg (by norm_num)
  unfold alpha
  constructor
  · apply (div_le_div_iff₀ hU hb).2
    have T:=mul_le_mul HA Hβ2 hb.le hp
    have Eq1:RiisDyadicSeries.val RiisDyadicNumeric.D (4*logTwo.1)*lb=(4*(logTwo.1:Real)*lb)/(RiisDyadicNumeric.D:Real):=by unfold RiisDyadicSeries.val;push_cast;ring
    have Eq2:Real.log 16*RiisDyadicSeries.val RiisDyadicNumeric.D logBeta.2=(Real.log 16*(logBeta.2:Real))/(RiisDyadicNumeric.D:Real):=by unfold RiisDyadicSeries.val;ring
    rw [Eq1,Eq2] at T
    exact (div_le_div_iff_of_pos_right hd).mp T
  · apply (div_le_div_iff₀ hb hL).2
    -- Upper quotient: log16*AL ≤ (4*BH)*lb.
    have A:=mul_le_mul_of_nonneg_right HB (val_nonneg RiisDyadicNumeric.D logBeta.1)
    have B:=mul_le_mul_of_nonneg_left Hβ1 (val_nonneg RiisDyadicNumeric.D (4*logTwo.2))
    have W:=A.trans B
    have Eq1:Real.log 16*RiisDyadicSeries.val RiisDyadicNumeric.D logBeta.1=(Real.log 16*(logBeta.1:Real))/(RiisDyadicNumeric.D:Real):=by unfold RiisDyadicSeries.val;ring
    have Eq2:RiisDyadicSeries.val RiisDyadicNumeric.D (4*logTwo.2)*lb=(4*(logTwo.2:Real)*lb)/(RiisDyadicNumeric.D:Real):=by unfold RiisDyadicSeries.val;push_cast;ring
    rw [Eq1,Eq2] at W
    exact (div_le_div_iff_of_pos_right hd).mp W

theorem endpoint_gap (A H P Q:Nat) (hH:0<H) (hQ:0<Q)
    (E:(Int.natAbs (((A*Q:Nat):Int)-((P*H:Nat):Int)))*Q≤H):
    |(A:Real)/H-(P:Real)/Q|≤1/(Q:Real)^2 := by
  have hHR:(0:Real)<H:=by exact_mod_cast hH
  have hQR:(0:Real)<Q:=by exact_mod_cast hQ
  have T:((Int.natAbs (((A*Q:Nat):Int)-((P*H:Nat):Int))):Real)*(Q:Real)≤H:=by exact_mod_cast E
  rw [Int.cast_natAbs,Int.cast_abs,Int.cast_sub] at T
  push_cast at T
  have Eq:(A:Real)/H-(P:Real)/Q=((A:Real)*Q-(P:Real)*H)/((H:Real)*Q):=by field_simp;ring
  rw [Eq,abs_div,abs_of_pos (mul_pos hHR hQR)]
  apply (div_le_iff₀ (mul_pos hHR hQR)).2
  have U:|(A:Real)*Q-(P:Real)*H|≤(H:Real)/Q:=(le_div_iff₀ hQR).2 T
  convert U using 1 <;> field_simp <;> ring

theorem cfApprox_sound (P Q:Nat) (H:cfApprox P Q=true) :
    0<Q ∧ Nat.Coprime P Q ∧ |alpha-(P:Real)/Q|≤1/(Q:Real)^2 := by
  unfold cfApprox at H
  obtain ⟨hQ,hG,hL,hU⟩:=of_decide_eq_true H
  have hBL:0<logBeta.2:=by norm_num [logBeta]
  have L:=endpoint_gap (4*logTwo.1) logBeta.2 P Q hBL hQ hL
  have U:=endpoint_gap (4*logTwo.2) logBeta.1 P Q logBeta_pos_exact hQ hU
  push_cast at L U
  have A:=alpha_interval
  have X:=abs_le.mp L
  have Y:=abs_le.mp U
  refine ⟨hQ,Nat.coprime_iff_gcd_eq_one.mpr hG,?_⟩
  apply abs_le.mpr
  constructor <;> linarith

theorem cf_hom_sound (B E P Q:Nat) (H:cfHomCheck (M B) E P Q=true) (m k:Int)
    (hm:|m|≤(M B:Int)) (hne:(m:Real)*alpha+(k:Real)≠0) :
    dyad E≤|(m:Real)*alpha+(k:Real)| := by
  unfold cfHomCheck at H
  simp only [Bool.and_eq_true] at H
  obtain ⟨Hap,Hc⟩:=H
  obtain ⟨hQ,hPQ,Happrox⟩:=cfApprox_sound P Q Hap
  obtain ⟨HM,HE⟩:=of_decide_eq_true Hc
  have Hmr:|(m:Real)|≤(M B:Real):=by exact_mod_cast hm
  by_cases Hz:m=0
  · subst m
    simp only [Int.cast_zero,zero_mul,zero_add] at hne ⊢
    have hi:k≠0:=by exact_mod_cast hne
    have h1:(1:Int)≤|k|:=by have:=abs_pos.mpr hi;omega
    exact (dyad_le_one E).trans (by exact_mod_cast h1)
  have hmQ:m.natAbs<Q:=by
    have Hnat:m.natAbs≤M B:=by
      have T:(m.natAbs:Real)≤(M B:Real):=by rw [Int.cast_natAbs,Int.cast_abs]; exact Hmr
      exact_mod_cast T
    unfold M at *
    omega
  have G:=rational_homogeneous_gap P Q m (-k) alpha (1/(Q:Real)^2) hQ hPQ Hz hmQ (by positivity) Happrox
  push_cast at G
  have Eq:(m:Real)*alpha- -(k:Real)=(m:Real)*alpha+(k:Real):=by ring
  rw [Eq] at G
  have hQR:(0:Real)<Q:=by exact_mod_cast hQ
  have HM':2*(M B:Real)≤Q:=by exact_mod_cast HM
  have A:|(m:Real)| * (1/(Q:Real)^2)≤1/(2*(Q:Real)):=by
    have K:=mul_le_mul_of_nonneg_right (show |(m:Real)|≤(Q:Real)/2 by linarith) (show 0≤1/(Q:Real)^2 by positivity)
    convert K using 1 <;> field_simp <;> ring
  have HE':(2:Real)*(Q:Real)≤(2:Real)^E:=by exact_mod_cast HE
  have D1:dyad E≤1/(2*(Q:Real)):=one_div_le_one_div_of_le (by positivity) HE'
  have Hf:(1:Real)/(2*Q)≤1/Q-|(m:Real)| * (1/(Q:Real)^2):=by
    have Eq:(1:Real)/Q=(1/(2*Q))+(1/(2*Q)):=by field_simp;ring
    linarith
  exact D1.trans (Hf.trans G)

theorem gamma_real_eq (z o:Nat) (hz:0<z) (ho:0<o):
    gamma (z,o)= -Real.log (1-(15:Real)^z/16^(z+o))/Real.log (16/15:Real) := by
  unfold gamma len lb beta
  rw [coefficient_formula (z+o) z hz (by omega)]
  have H:0<1-(15:Real)^z/16^(z+o):=by linarith [period_rho_upper z o ho]
  rw [Real.log_div (by norm_num) H.ne',Real.log_one,zero_sub]

end RiisCFRealLattice
