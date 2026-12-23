import RiisPracticalBitCoreFormal
open Classical
noncomputable section
namespace RiisRawMatveevApplication
open RiisP16FiniteGates RiisResidualStripping RiisLowCountMeans RiisActualRationalGap
open RiisLeadingApproximationRigidity RiisPeriodDenominatorRigidity RiisEffectiveTailArithmetic RiisActualMatveevAssembly
open RiisNormalizedFiniteLattice RiisBitLeadingGaps RiisGlobalTailConditional
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Explicit external rational logarithmic-form interface, specialized to
    bases 16 and 15, plus one positive raw rational factor. No theorem in
    this file assumes that this contract has already been formalized. -/
def rawBase (m k:Int):Real:=(m:Real)*Real.log 16+(k:Real)*Real.log 15
def rawForm (m k:Int) (a b:Nat):Real:=rawBase m k+Real.log ((a:Real)/(b:Real))
structure RawMatveevBounds : Prop where
  hom : ∀ (B:Real) (m k:Int), 1 ≤ B → |(m:Real)|≤B → |(k:Real)|≤B → rawBase m k≠0 →
    Real.exp (-10^10*(1+Real.log B)) < |rawBase m k|
  rat : ∀ (B:Real) (m k:Int) (a b:Nat), 1 ≤ B → |(m:Real)|≤B → |(k:Real)|≤B → 0 < a → 0 < b → rawForm m k a b≠0 →
    Real.exp (-2*10^12*(1+Real.log B)*(1+max (Real.log (a:Real)) (Real.log (b:Real)))) < |rawForm m k a b|

theorem weight_pos_local (C:Comp):0 < weight C:=by unfold weight beta;positivity

theorem len_log_weight (C:Comp):((len C:Nat):Real) ≤ 16*Real.log (weight C) := by
  unfold weight
  rw [Real.log_mul (by positivity) (by unfold beta;positivity),Real.log_pow,Real.log_pow]
  have Hβ:=log_beta_ge_sixteenth
  have H16: (1:Real)/16 ≤ Real.log 16:=Hβ.trans (Real.log_le_log (by unfold beta;positivity) (by unfold beta;norm_num))
  have A:=mul_le_mul_of_nonneg_left Hβ (show (0:Real) ≤ C.1 by positivity)
  have B:=mul_le_mul_of_nonneg_left H16 (show (0:Real) ≤ C.2 by positivity)
  unfold len
  push_cast
  linarith only [A,B]

def rawM (C D:Comp):Int:=(len C:Int)-(len D:Int)
def rawK (C D:Comp):Int:=(D.1:Int)-(C.1:Int)

theorem rawBase_eq (C D:Comp):rawBase (rawM C D) (rawK C D)=Real.log (weight C)-Real.log (weight D) := by
  rw [weight_fraction C,weight_fraction D,Real.log_div (by positivity) (by positivity),Real.log_div (by positivity) (by positivity)]
  unfold rawBase rawM rawK
  simp only [Real.log_pow,Int.cast_sub,Int.cast_natCast]
  ring

theorem raw_coeff_bounds (S:Real) (C D:Comp) (HC:Real.log (weight C) ≤ S+4) (HD:Real.log (weight D) ≤ S+4):
    |(rawM C D:Real)|≤16*(S+4)+1 ∧ |(rawK C D:Real)|≤16*(S+4)+1 := by
  have A:=len_log_weight C
  have B:=len_log_weight D
  have A':(len C:Real) ≤ 16*(S+4):=by linarith
  have B':(len D:Real) ≤ 16*(S+4):=by linarith
  have C1:(C.1:Real) ≤ (len C:Real):=by exact_mod_cast (show C.1 ≤ len C by unfold len;omega)
  have D1:(D.1:Real) ≤ (len D:Real):=by exact_mod_cast (show D.1 ≤ len D by unfold len;omega)
  unfold rawM rawK
  push_cast
  constructor <;> apply abs_le.mpr <;> constructor <;> linarith [show (0:Real) ≤ len C by positivity,show (0:Real) ≤ len D by positivity,show (0:Real) ≤ C.1 by positivity,show (0:Real) ≤ D.1 by positivity]

theorem period_tau_bound (d z:Nat) (hz:z ≤ d): (d:Real) ≤ 16*(-Real.log ((15:Real)^z/16^d)) := by
  have A:=len_log_weight (z,d-z)
  rw [weight_fraction] at A
  have E:len (z,d-z)=d:=by unfold len;simp only [Prod.fst,Prod.snd,Nat.add_sub_of_le hz]
  rw [E,Real.log_div (by positivity) (by positivity)] at A
  rw [Real.log_div (by positivity) (by positivity)]
  linarith

theorem log16_bound:Real.log 16 ≤ (45:Real)/16 := by
  rw [show (16:Real)=2^4 by norm_num,Real.log_pow]
  linarith [Real.log_two_lt_d9]

theorem period_raw_height (d z:Nat) (hz:1 ≤ z) (hzd:z < d):
    0 < N d z ∧ Real.log ((16:Nat)^d:Nat) ≤ 45*(-Real.log ((15:Real)^z/16^d)) ∧
    Real.log (N d z:Real) ≤ 45*(-Real.log ((15:Real)^z/16^d)) := by
  have A:=period_denominator_nontrivial d z hz hzd
  have hN:0 < N d z:=by omega
  have T:=period_tau_bound d z hzd.le
  have H:=mul_le_mul_of_nonneg_left log16_bound (show (0:Real) ≤ d by positivity)
  have H2:(d:Real)*((45:Real)/16) ≤ 45*(-Real.log ((15:Real)^z/16^d)):=by linarith only [T]
  have Eq:Real.log ((16:Nat)^d:Nat)=(d:Real)*Real.log 16:=by push_cast;rw [Real.log_pow]
  have Hpow:Real.log ((16:Nat)^d:Nat) ≤ 45*(-Real.log ((15:Real)^z/16^d)):=by rw [Eq];exact H.trans H2
  have Hsmall:N d z ≤ (16:Nat)^d:=by unfold N;exact Nat.sub_le _ _
  refine ⟨hN,Hpow,?_⟩
  exact (Real.log_le_log (by exact_mod_cast hN) (by exact_mod_cast Hsmall)).trans Hpow

theorem effective_of_raw (H:RawMatveevBounds) (S:Real) (hS:0 ≤ S):EffectiveLogLattice S := by
  let B:=16*(S+4)+1
  have hB:1 ≤ B:=by unfold B;linarith
  have hL:0 ≤ L S:=le_trans (by norm_num) (L_ge_one S hS)
  constructor
  · intro C D HC HD Hne
    have F:=rawBase_eq C D
    have Hnz:rawBase (rawM C D) (rawK C D)≠0:=by
      rw [F,sub_ne_zero]
      intro E
      exact Hne (Real.log_injOn_pos (weight_pos_local C) (weight_pos_local D) E)
    have HB:=raw_coeff_bounds S C D HC HD
    have E:=H.hom B (rawM C D) (rawK C D) hB HB.1 HB.2 Hnz
    rw [F] at E
    simpa [E1,L,B,neg_mul] using E
  · intro C D d z hz hzd HC HD Hτ Hne
    have Hheight:=period_raw_height d z hz hzd
    let a:Nat:=16^d
    let b:=N d z
    have ha:0 < a:=by unfold a;positivity
    have hb:0 < b:=Hheight.1
    have HA:Real.log (a:Real) ≤ 45*t1 S:=Hheight.2.1.trans (by linarith only [Hτ])
    have HB:Real.log (b:Real) ≤ 45*t1 S:=Hheight.2.2.trans (by linarith only [Hτ])
    have Hmax:max (Real.log (a:Real)) (Real.log (b:Real)) ≤ 45*t1 S:=max_le HA HB
    have F:rawForm (rawM C D) (rawK C D) a b=Real.log (weight C*coeff d z)-Real.log (weight D):=by
      unfold rawForm a b coeff
      rw [rawBase_eq,Real.log_mul (weight_pos_local C).ne' (ne_of_gt (div_pos (by positivity) (by exact_mod_cast hb)))]
      push_cast
      ring
    have Hnz:rawForm (rawM C D) (rawK C D) a b≠0:=by
      rw [F,sub_ne_zero]
      intro E
      exact Hne (Real.log_injOn_pos (mul_pos (weight_pos_local C) (coeff_pos d z hz hzd)) (weight_pos_local D) E)
    have Hcoeff:=raw_coeff_bounds S C D HC HD
    have E:=H.rat B (rawM C D) (rawK C D) a b hB Hcoeff.1 Hcoeff.2 ha hb Hnz
    rw [F] at E
    have M:=mul_le_mul_of_nonneg_left (add_le_add_left Hmax 1) (show 0 ≤ 2*10^12*L S by exact mul_nonneg (by norm_num) hL)
    have Q:Real.exp (-E2 S) ≤ Real.exp (-2*10^12*(1+Real.log B)*(1+max (Real.log (a:Real)) (Real.log (b:Real)))):=by
      apply Real.exp_le_exp.mpr
      change -E2 S≤ -2*10^12*L S*(1+max (Real.log (a:Real)) (Real.log (b:Real)))
      unfold E2
      linarith only [M]
    exact Q.trans_lt E
  · intro C D d z e t hz hzd ht hte HC HD Hτ Hσ Hne
    have A:=period_raw_height d z hz hzd
    have B0:=period_raw_height e t ht hte
    let a:Nat:=16^d*N e t
    let b:Nat:=N d z*16^e
    have ha:0 < a:=by unfold a;exact Nat.mul_pos (by positivity) B0.1
    have hb:0 < b:=by unfold b;exact Nat.mul_pos A.1 (by positivity)
    have HA:Real.log (a:Real) ≤ 45*(t1 S+t2 S):=by
      unfold a
      push_cast
      rw [Real.log_mul (by positivity) (by exact_mod_cast B0.1.ne')]
      push_cast at A
      linarith only [A.2.1,B0.2.2,Hτ,Hσ]
    have HB:Real.log (b:Real) ≤ 45*(t1 S+t2 S):=by
      unfold b
      push_cast
      rw [Real.log_mul (by exact_mod_cast A.1.ne') (by positivity)]
      push_cast at B0
      linarith only [A.2.2,B0.2.1,Hτ,Hσ]
    have Hmax:max (Real.log (a:Real)) (Real.log (b:Real)) ≤ 45*(t1 S+t2 S):=max_le HA HB
    have F:rawForm (rawM C D) (rawK C D) a b=Real.log (weight C*coeff d z)-Real.log (weight D*coeff e t):=by
      unfold rawForm a b
      rw [rawBase_eq,Real.log_mul (weight_pos_local C).ne' (coeff_pos d z hz hzd).ne',Real.log_mul (weight_pos_local D).ne' (coeff_pos e t ht hte).ne']
      unfold coeff
      push_cast
      rw [Real.log_div (mul_ne_zero (by positivity) (by exact_mod_cast B0.1.ne')) (mul_ne_zero (by exact_mod_cast A.1.ne') (by positivity)),Real.log_mul (by positivity) (by exact_mod_cast B0.1.ne'),Real.log_mul (by exact_mod_cast A.1.ne') (by positivity),Real.log_div (by positivity) (by exact_mod_cast A.1.ne'),Real.log_div (by positivity) (by exact_mod_cast B0.1.ne')]
      ring
    have Hnz:rawForm (rawM C D) (rawK C D) a b≠0:=by
      rw [F,sub_ne_zero]
      intro E
      exact Hne (Real.log_injOn_pos (mul_pos (weight_pos_local C) (coeff_pos d z hz hzd)) (mul_pos (weight_pos_local D) (coeff_pos e t ht hte)) E)
    have Hcoeff:=raw_coeff_bounds S C D HC HD
    have E:=H.rat B (rawM C D) (rawK C D) a b hB Hcoeff.1 Hcoeff.2 ha hb Hnz
    rw [F] at E
    have M:=mul_le_mul_of_nonneg_left (add_le_add_left Hmax 1) (show 0 ≤ 2*10^12*L S by exact mul_nonneg (by norm_num) hL)
    have Q:Real.exp (-E3 S) ≤ Real.exp (-2*10^12*(1+Real.log B)*(1+max (Real.log (a:Real)) (Real.log (b:Real)))):=by
      apply Real.exp_le_exp.mpr
      change -E3 S≤ -2*10^12*L S*(1+max (Real.log (a:Real)) (Real.log (b:Real)))
      unfold E3
      linarith only [M]
    exact Q.trans_lt E

end RiisRawMatveevApplication
#print axioms RiisRawMatveevApplication.effective_of_raw
