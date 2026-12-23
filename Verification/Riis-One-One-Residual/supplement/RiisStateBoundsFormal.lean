import Mathlib
import RiisActualDescriptorsFormal
import RiisResidualStrippingFormal
import RiisUniversalMeanBoundsFormal
import RiisP16TailFormal
open Finset Classical
noncomputable section
namespace RiisStateBounds
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage
open RiisP16FiniteGates RiisCatalogActual RiisProfileLists RiisP16Normalization RiisRenewalMean
open RiisActualDescriptors RiisResidualStripping RiisUniversalMeanBounds RiisLowCountMeans
set_option maxHeartbeats 3000000

def scaleDen (cap : Nat) : Int:=15^cap
def scaledWeight (cap : Nat) (C : Comp) : Int:=16^len C*15^(cap-C.1)
def scaledMean (cap : Nat) (P : List Comp) : Int:=(P.map (scaledWeight cap)).sum

theorem weight_scaled (cap : Nat) (C : Comp) (H : C.1≤cap) :
    (scaledWeight cap C:Real)=(scaleDen cap:Real)*weight C := by
  unfold scaledWeight scaleDen weight len beta
  push_cast
  rw [pow_add,div_pow,show (15:Real)^cap=15^(cap-C.1)*15^C.1 by rw [←pow_add,Nat.sub_add_cancel H]]
  field_simp
  ring

theorem mean_scaled (cap : Nat) (P : List Comp) (H : ∀ C∈P,C.1≤cap) :
    (scaledMean cap P:Real)=(scaleDen cap:Real)*listMean P := by
  unfold scaledMean listMean
  induction P with
  | nil=>simp
  | cons C T ih=>
    simp only [List.map_cons,List.sum_cons,Int.cast_add]
    rw [weight_scaled cap C (H C (by simp)),ih (fun C HC=>H C (by simp [HC]))]
    ring

theorem pure_zero_list_mean (z : Nat) : listMean (pureEntries z 0)=16*(beta^z-1) := by
  induction z with
  | zero=>simp [pureEntries,listMean]
  | succ z ih=>
    unfold pureEntries at ih ⊢
    simp only [if_true] at ih
    simp only [if_true,List.range_succ,List.reverse_append,List.map_append,List.reverse_singleton,List.map_cons,List.map_nil,List.singleton_append]
    unfold listMean at *
    simp only [List.map_cons,List.sum_cons,weight,pow_zero,one_mul]
    rw [ih,pow_succ]
    unfold beta
    ring

theorem pure_one_list_mean (o : Nat) : listMean (pureEntries 0 o)=(16:Real)/15*(16^o-1) := by
  induction o with
  | zero=>simp [pureEntries,listMean]
  | succ o ih=>
    by_cases ho:o=0
    · subst o
      norm_num [pureEntries,listMean,weight,List.range_succ,List.range_zero]
    · unfold pureEntries at ih ⊢
      simp only [ho,if_false] at ih
      simp only [show o+1≠0 by omega,if_false,ho,List.range_succ,List.reverse_append,List.map_append,List.reverse_singleton,List.map_cons,List.map_nil,List.singleton_append]
      unfold listMean at *
      simp only [List.map_cons,List.sum_cons,weight,pow_zero,mul_one]
      rw [ih,pow_succ]
      ring

theorem actual_weight_inv (w : Bits) (n : Nat) :
    weight (n-ones w n,ones w n)=1/coin p w n := by
  rw [RiisP16ActualMean.inv_coin_formula]
  unfold weight beta
  change (16:Real)^ones w n*(16/15:Real)^(n-ones w n)=_
  rw [div_pow,show (16:Real)^n=16^(ones w n)*16^(n-ones w n) by rw [←pow_add,Nat.add_sub_of_le (ones_le w n)]]
  ring

theorem positive_mean_le2_weight (w : Bits) (n : Nat) (H : 0 < ones w n) :
    listMean (entries w n)≤2*weight (n-ones w n,ones w n) := by
  rw [listMean_entries,actual_weight_inv]
  have hu:=RiisRenewalMean.coin_pos hp hq w n
  have HB:=normalized_positive_le2 w n H
  rw [show 2*(1/coin p w n)=2/coin p w n by ring]
  apply (le_div_iff₀ hu).2
  linarith [HB]

def mixedO (o l : Nat) := min o (l-1)
def mixedZ (z o l : Nat) := min z (l-mixedO o l)

theorem mixed_weight_max (z o l : Nat) (C : Comp)
    (Hz:0<C.1) (Ho:0<C.2) (Hcap:C.1≤z ∧ C.2≤o ∧ len C≤l) :
    weight C≤weight (mixedZ z o l,mixedO o l) := by
  have HOC:C.2≤ mixedO o l:=by unfold mixedO len at *;omega
  have Hlen:len C≤ mixedZ z o l+mixedO o l:=by unfold mixedZ len at *;omega
  have Hprob:=RiisP16Tail.u_monotone C.1 C.2 (mixedZ z o l) (mixedO o l) Hlen HOC
  have invU (C : Comp) : weight C=1/RiisP16Tail.u C.1 C.2 := by
    unfold weight beta RiisP16Tail.u
    rw [div_pow,div_pow,one_pow,div_pow]
    field_simp
  rw [invU,invU]
  exact one_div_le_one_div_of_le (by unfold RiisP16Tail.u;positivity) Hprob

def zeroUpper (cap z l : Nat) : Int := 16*(scaledWeight cap (min z l,0)-scaleDen cap)
def oneUpper (cap o l : Nat) : Int := 16*15^(cap-1)*(16^(min o l)-1)
def mixedUpper (cap z o l : Nat) : Int := 2*scaledWeight cap (mixedZ z o l,mixedO o l)
def upper (cap z o l : Nat) : Int :=
  max (zeroUpper cap z l) (max (oneUpper cap o l)
    (if 0<z ∧ 0<o ∧ 2≤l then mixedUpper cap z o l else 0))

-- Superset descriptor bounds; mixed branch may be included even if infeasible.
theorem state_upper (cap z o l : Nat) (P : List Comp)
    (hc:1≤cap) (hz:z≤cap) (HG:Genuine P) (Hcap:belowCaps z o l P) :
    scaledMean cap P≤upper cap z o l := by
  have HcapZ:∀ C∈P,C.1≤cap:=fun C HC=>(Hcap C HC).1.trans hz
  have Hscaled:=mean_scaled cap P HcapZ
  have hD : 0<(scaleDen cap:Real):=by unfold scaleDen;positivity
  have Hzero : 0≤zeroUpper cap z l := by
    have S:=weight_scaled cap (min z l,0) ((min_le_left z l).trans hz)
    have Hw : (1:Real)≤weight (min z l,0) := by unfold weight beta;norm_num;exact one_le_pow₀ (by norm_num)
    have E : (scaleDen cap:Real)≤scaledWeight cap (min z l,0):=by rw [S];nlinarith
    unfold zeroUpper
    exact Int.mul_nonneg (by norm_num) (sub_nonneg.mpr (by exact_mod_cast E))
  rcases HG with rfl|⟨w,n,hn,rfl⟩
  · simp [scaledMean]
    exact Hzero.trans (le_max_left _ _)
  · let C:Comp:=(n-ones w n,ones w n)
    have HC:C∈entries w n:=by rw [full_head w n hn];simp [C]
    have E:=Hcap C HC
    have Hlen:len C=n:=by unfold C len;have:=ones_le w n;omega
    by_cases H0:ones w n=0
    · have HC0 : n≤ min z l:=by unfold C len at E;omega
      have HM : listMean (entries w n)=16*(beta^n-1) := by rw [pure_entries_actual w n (Or.inl H0),H0,Nat.sub_zero,pure_zero_list_mean]
      have HW:=weight_scaled cap (min z l,0) ((min_le_left z l).trans hz)
      have Hβ:beta^n≤beta^(min z l):=pow_le_pow_right₀ (by norm_num [beta]) HC0
      have HW' : (scaledWeight cap (min z l,0):Real)=(scaleDen cap:Real)*beta^(min z l) := by simpa [weight] using HW
      have E' : (scaledMean cap (entries w n):Real)≤(zeroUpper cap z l:Real) := by
        rw [Hscaled,HM]
        unfold zeroUpper
        push_cast
        rw [HW']
        have H:=mul_le_mul_of_nonneg_left Hβ hD.le
        linarith
      exact (show scaledMean cap (entries w n)≤zeroUpper cap z l by exact_mod_cast E').trans (le_max_left _ _)
    · by_cases H1:n-ones w n=0
      · have Eo:ones w n=n:=by have:=ones_le w n;omega
        have HC1:n≤ min o l:=by unfold C len at E;omega
        have HM:listMean (entries w n)=(16:Real)/15*(16^n-1):=by rw [pure_entries_actual w n (Or.inr H1),H1,Eo,pure_one_list_mean]
        have Hpow:(16:Real)^n≤16^(min o l):=pow_le_pow_right₀ (by norm_num) HC1
        have HD:(scaleDen cap:Real)=15*15^(cap-1):=by
          unfold scaleDen
          push_cast
          calc
            (15:Real)^cap=(15:Real)^((cap-1)+1):=congrArg (fun k:Nat=>(15:Real)^k) (by omega)
            _ = _:=by rw [pow_succ];ring
        have E' : (scaledMean cap (entries w n):Real)≤(oneUpper cap o l:Real) := by
          rw [Hscaled,HM,HD]
          unfold oneUpper
          push_cast
          have H:=mul_le_mul_of_nonneg_left Hpow (show 0≤(16:Real)*15^(cap-1) by positivity)
          nlinarith
        exact (show scaledMean cap (entries w n)≤oneUpper cap o l by exact_mod_cast E').trans ((le_max_left _ _).trans (le_max_right _ _))
      · have HW:=mixed_weight_max z o l C (by unfold C;omega) (by unfold C;omega) E
        have HM:=positive_mean_le2_weight w n (by omega)
        have HCmax : mixedZ z o l≤cap:= (min_le_left _ _).trans hz
        have HWscaled:=weight_scaled cap (mixedZ z o l,mixedO o l) HCmax
        have E' : (scaledMean cap (entries w n):Real)≤(mixedUpper cap z o l:Real) := by
          rw [Hscaled]
          unfold mixedUpper
          push_cast
          rw [HWscaled]
          have T : listMean (entries w n)≤2*weight (mixedZ z o l,mixedO o l):=HM.trans (mul_le_mul_of_nonneg_left HW (by norm_num))
          have HT:=mul_le_mul_of_nonneg_left T hD.le
          linarith
        have Hmix:0<z ∧ 0<o ∧ 2≤l:=by unfold C len at E;omega
        unfold upper
        rw [if_pos Hmix]
        exact (show scaledMean cap (entries w n)≤ mixedUpper cap z o l by exact_mod_cast E').trans ((le_max_right _ _).trans (le_max_right _ _))

end RiisStateBounds
#print axioms RiisStateBounds.state_upper

