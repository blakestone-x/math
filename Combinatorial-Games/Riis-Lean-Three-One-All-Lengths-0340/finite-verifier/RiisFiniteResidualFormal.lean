import Mathlib
import RiisFiniteProfileFormal
import RiisPackedResidualFormal
open Finset
open scoped BigOperators
noncomputable section
namespace RiisFiniteResidual
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisKernelIdentity
open RiisFiniteProfile RiisTwoOneProfile RiisThreeOneProfile RiisLowCountMeans
open RiisPackedResidual
set_option maxHeartbeats 2000000

def scale (ell : Nat) : Int := 16^ell
def scaledU (ell n o : Nat) : Int := 16^(ell-n)*15^(n-o)
def scaledMass (ell n o k v : Nat) : Int := 16^(ell-n+v+k)*15^(n-o-v)
def pureRet (ell n o t j : Nat) : Int := if 0 < j ∧ j ≤ t then scaledMass ell n o 0 j else 0
def optRet (ell n o k : Nat) (s : Option Nat) (j : Nat) : Int :=
  match s with | none => 0 | some v => if j=v+k then scaledMass ell n o k v else 0
def scaledRet (ell n o : Nat) (P : Shape) (d : Nat) : Int :=
  if d=n then scaledU ell n o else if d=0 then scale ell else
    pureRet ell n o P.t (n-d)+optRet ell n o 1 P.s (n-d)+optRet ell n o 2 P.r (n-d)
def polyCoeff (ell n o : Nat) (P : Shape) (d : Nat) : Int :=
  scaledRet ell n o P d-if d=0 then 0 else scaledRet ell n o P (d-1)

theorem full_prob_scaled (w : Bits) (ell n o : Nat) (hE : n ≤ ell) (H : ones w n=o) :
    (scale ell:Real)*(lawOf hp hq w n).prob=(scaledU ell n o:Real) := by
  change (scale ell:Real)*coin p w n=_
  rw [coin_formula,H]
  unfold scale scaledU p q
  push_cast
  rw [div_pow,div_pow,one_pow,div_mul_div_comm,one_mul,←pow_add,Nat.add_sub_of_le (show o ≤ n by have:=ones_le w n;omega)]
  have E : (16:Real)^ell=16^(ell-n)*16^n := by rw [←pow_add,Nat.sub_add_cancel hE]
  rw [E]
  field_simp
  ring

theorem scaledMass_correct (ell n o k v : Nat) (hv : v ≤ n-o) :
    (scaledMass ell n o k v:Real)=(scaledU ell n o:Real)*((16:Real)^k*beta^v) := by
  unfold scaledMass scaledU beta
  push_cast
  rw [div_pow,show (15:Real)^(n-o)=15^(n-o-v)*15^v by rw [←pow_add,Nat.sub_add_cancel hv]]
  rw [pow_add,pow_add]
  field_simp
  ring

theorem pureRet_correct (ell n o t j : Nat) (H : t ≤ n-o) :
    (pureRet ell n o t j:Real)=(scaledU ell n o:Real)*pure t j := by
  unfold pureRet RiisTwoOneProfile.pure
  split_ifs with h
  · rw [scaledMass_correct _ _ _ _ _ (h.2.trans H),pow_zero,one_mul]
  · simp

theorem optRet_correct (ell n o k j : Nat) (s : Option Nat) (H : ∀ v,s=some v→v ≤ n-o) :
    (optRet ell n o k s j:Real)=(scaledU ell n o:Real)*component k s j := by
  cases s with
  | none => simp [optRet,component]
  | some v =>
    simp only [optRet,component]
    split_ifs with h
    · exact scaledMass_correct ell n o k v (H v rfl)
    · simp

theorem scaledRet_correct (w : Bits) (ell n o : Nat) (P : Shape) (d : Nat)
    (hd : d ≤ n) (hE : n ≤ ell) (H : wordMatches w n o P) :
    (scale ell:Real)*ret p w n d=(scaledRet ell n o P d:Real) := by
  have hn : 0 < n := by have := H.1;have := H.2.1;have := ones_le w n;omega
  by_cases Hdn : d=n
  · subst d
    rw [ret_memory p w n n le_rfl,scaledRet,if_pos rfl]
    exact full_prob_scaled w ell n o hE H.1
  by_cases H0 : d=0
  · subst d
    rw [ret_zero w n,scaledRet,if_neg (by omega),if_pos rfl,mul_one]
  have hdn : d < n := lt_of_le_of_ne hd Hdn
  have Hval := H.2.2.2.2.2.2 (n-d)
  have Hrel : RiisP16ActualMean.val w n (n-d)=h (lawOf hp hq w n) d := RiisCatalogActual.val_h w n d hdn
  have Hfull0 : fullAny n o (n-d)=0 := by simp [fullAny,show n-d≠n by omega]
  rw [profileValue,Hfull0,add_zero] at Hval
  have Hcap:=matches_exponents w n o P H
  rw [scaledRet,if_neg Hdn,if_neg H0]
  push_cast
  rw [pureRet_correct _ _ _ _ _ Hcap.1,optRet_correct _ _ _ _ _ _ Hcap.2.1,optRet_correct _ _ _ _ _ _ Hcap.2.2]
  rw [←mixed_component]
  have E : (scaledU ell n o:Real)*(RiisP16ActualMean.val w n (n-d))=(scale ell:Real)*ret p w n d := by
    rw [←full_prob_scaled w ell n o hE H.1,Hrel]
    change (scale ell:Real)*coin p w n*(ret p w n d/coin p w n)=_
    field_simp [(RiisRenewalMean.coin_pos hp hq w n).ne']
    ring
  rw [Hval] at E
  rw [←E]
  ring

theorem coeff_correct (w : Bits) (ell n o : Nat) (P : Shape) (d : Nat)
    (hd : d ≤ n) (hE : n ≤ ell) (H : wordMatches w n o P) :
    (scale ell:Real)*(lawOf hp hq w n).coeff d=(polyCoeff ell n o P d:Real) := by
  unfold Law.coeff polyCoeff
  change (scale ell:Real)*(ret p w n d-if d=0 then 0 else ret p w n (d-1))=_
  push_cast
  by_cases H0 : d=0
  · subst d
    simp [scaledRet_correct w ell n o P 0 (by omega) hE H]
  · rw [if_neg H0,if_neg H0,mul_sub,scaledRet_correct w ell n o P d hd hE H,
      scaledRet_correct w ell n o P (d-1) (by omega) hE H]

theorem coeff_L1 (w : Bits) (ell n o : Nat) (P : Shape) (hE : n ≤ ell) (H : wordMatches w n o P) :
    l1 (n+1) (fun d=>(scale ell:Real)*(lawOf hp hq w n).coeff d-polyCoeff ell n o P d) ≤ 0 := by
  unfold l1
  have E : (∑ d∈range (n+1),|(scale ell:Real)*(lawOf hp hq w n).coeff d-polyCoeff ell n o P d|)=0 := by
    apply sum_eq_zero
    intro d hd
    rw [coeff_correct w ell n o P d (by have := mem_range.mp hd;omega) hE H,sub_self,abs_zero]
  rw [E]

theorem prob_abs_le_one (w : Bits) (n : Nat) : |(lawOf hp hq w n).prob|≤1 := by
  let A:=lawOf hp hq w n
  have Hnon : 0 ≤ A.prob := (RiisRenewalMean.coin_pos hp hq w n).le
  rw [abs_of_nonneg Hnon,←A.initial]
  have E : A.mass 0≤∑' i,A.mass i := A.normalized.summable.le_tsum 0 (fun i _=>A.mass_nonneg i)
  rwa [A.normalized.tsum_eq] at E

def listAt (l : List Int) (i : Nat) : Int := l.getD i 0
def certPositive (ell n o : Nat) (P Q : Shape) (T R : List Int) : Bool :=
  decide (packedBound (scale ell) n n (polyCoeff ell n o P) (polyCoeff ell n o Q)
      (listAt T) (listAt R) 0 0 <
    packedMargin (scale ell) (scaledU ell n o) (scaledU ell n o) n n (listAt T) (listAt R))
def certNegative (ell n o : Nat) (P Q : Shape) (T R : List Int) : Bool :=
  decide (packedMargin (scale ell) (scaledU ell n o) (scaledU ell n o) n n (listAt T) (listAt R)+
      packedBound (scale ell) n n (polyCoeff ell n o P) (polyCoeff ell n o Q)
      (listAt T) (listAt R) 0 0 < 0)

theorem exact_cert_positive (a b : Bits) (ell n o : Nat) (P Q : Shape) (T R : List Int)
    (hE : n ≤ ell) (HA : wordMatches a n o P) (HB : wordMatches b n o Q)
    (H : certPositive ell n o P Q T R=true) : 1/2 < W p n n a b := by
  have hn : 0 < n := by have := HA.1;have := HA.2.1;have := ones_le a n;omega
  have hD : 0 < scale ell := by unfold scale;positivity
  have hDa : |(scale ell:Real)*(lawOf hp hq a n).prob-scaledU ell n o|≤1 := by
    rw [full_prob_scaled a ell n o hE HA.1,sub_self,abs_zero];norm_num
  have hDb : |(scale ell:Real)*(lawOf hp hq b n).prob-scaledU ell n o|≤1 := by
    rw [full_prob_scaled b ell n o hE HB.1,sub_self,abs_zero];norm_num
  have hU : |(scaledU ell n o:Real)|≤scale ell := by
    rw [←full_prob_scaled a ell n o hE HA.1,abs_mul,abs_of_nonneg (by exact_mod_cast hD.le)]
    exact mul_le_of_le_one_right (by exact_mod_cast hD.le) (prob_abs_le_one a n)
  have HC := of_decide_eq_true H
  rw [packedBound_correct _ _ _ _ _ _ _ _ _ hn,packedMargin_correct] at HC
  exact dyadic_word_positive hp hq n n hn hn a b
    (polyCoeff ell n o P) (polyCoeff ell n o Q) (listAt T) (listAt R)
    (scale ell) (scaledU ell n o) (scaledU ell n o) 0 0 hD (prob_abs_le_one b n) hU hDa hDb
    (by simpa using coeff_L1 a ell n o P hE HA) (by simpa using coeff_L1 b ell n o Q hE HB) HC

theorem exact_cert_negative (a b : Bits) (ell n o : Nat) (P Q : Shape) (T R : List Int)
    (hE : n ≤ ell) (HA : wordMatches a n o P) (HB : wordMatches b n o Q)
    (H : certNegative ell n o P Q T R=true) : W p n n a b < 1/2 := by
  have hn : 0 < n := by have := HA.1;have := HA.2.1;have := ones_le a n;omega
  have hD : 0 < scale ell := by unfold scale;positivity
  have hDa : |(scale ell:Real)*(lawOf hp hq a n).prob-scaledU ell n o|≤1 := by
    rw [full_prob_scaled a ell n o hE HA.1,sub_self,abs_zero];norm_num
  have hDb : |(scale ell:Real)*(lawOf hp hq b n).prob-scaledU ell n o|≤1 := by
    rw [full_prob_scaled b ell n o hE HB.1,sub_self,abs_zero];norm_num
  have hU : |(scaledU ell n o:Real)|≤scale ell := by
    rw [←full_prob_scaled a ell n o hE HA.1,abs_mul,abs_of_nonneg (by exact_mod_cast hD.le)]
    exact mul_le_of_le_one_right (by exact_mod_cast hD.le) (prob_abs_le_one a n)
  have HC := of_decide_eq_true H
  rw [packedBound_correct _ _ _ _ _ _ _ _ _ hn,packedMargin_correct] at HC
  exact dyadic_word_negative hp hq n n hn hn a b
    (polyCoeff ell n o P) (polyCoeff ell n o Q) (listAt T) (listAt R)
    (scale ell) (scaledU ell n o) (scaledU ell n o) 0 0 hD (prob_abs_le_one b n) hU hDa hDb
    (by simpa using coeff_L1 a ell n o P hE HA) (by simpa using coeff_L1 b ell n o Q hE HB) HC

end RiisFiniteResidual
#print axioms RiisFiniteResidual.exact_cert_positive
#print axioms RiisFiniteResidual.exact_cert_negative

