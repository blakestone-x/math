import RiisActualLogProfileFormal
import RiisProperResidualWeightFormal
import RiisActualMatveevAssemblyFormal
import RiisDisjointResidualSquareFormal
import RiisPracticalBitCoreFormal
open Finset Classical
noncomputable section
namespace RiisAdaptiveWordErrors
open RiisUnequal RiisProfile RiisBorderCounts RiisBorderPeriods RiisBorderGeometry RiisP16FiniteGates RiisProfileLists
open RiisP16Normalization RiisRenewalMean RiisResidualStripping RiisStateBounds RiisLowCountMeans
open RiisActualDescriptors RiisImmediateParent RiisGeometricPeriodMean RiisActualLogProfile RiisActualTailObstruction RiisLogApproximation
open RiisFiniteRootPrefix RiisActualMatveevAssembly RiisBitLeadingGaps RiisEffectiveLogStages
open RiisResidualDominance
local notation "top" => RiisGeometricPeriodMean.top
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem mixed_rho_le_sixteenth (w:Bits) (n d:Nat) (hd:leastPeriod w n d)
    (hm:0<ones w n ∧ 0<n-ones w n) : periodProb w d≤1/16 := by
  have H:=mixed_period_counts w n d hd hm.1 hm.2
  unfold periodProb RiisP16Tail.u
  have A:(1/16:Real)^ones w d≤1/16:=by
    have E:=pow_le_pow_of_le_one (show (0:Real)≤1/16 by norm_num) (show (1/16:Real)≤1 by norm_num) (show 1≤ones w d by omega)
    simpa using E
  exact (mul_le_of_le_one_right (pow_nonneg (by norm_num) _) (pow_le_one₀ (by norm_num) (by norm_num))).trans A

theorem geometric_mean_sharp (w:Bits) (n d:Nat) (hd:leastPeriod w n d)
    (hm:0<ones w n ∧ 0<n-ones w n) : ∃ T:List Comp,
      listMean (entries w n)=weight (top w n)*∑ j∈range (n/d),(periodProb w d)^j+listMean T ∧
      0≤listMean T ∧ listMean T≤(5/4:Real)/periodProb w d ∧
      weight (top w n)*(periodProb w d)^(n/d)≤1/periodProb w d := by
  let T := (entries w n).filter (fun C=>decide (len C<d))
  have Hsplit:=split_sorted (entries w n) d (entries_desc w n n)
  have HL:=long_entries_actual w n d hd
  change (entries w n).filter (fun C=>decide (d≤len C))=longEntries (top w n) (d-ones w d) (ones w d) at HL
  rw [HL] at Hsplit
  have Hcomb:entries w n=longEntries (top w n) (d-ones w d) (ones w d)++T:=Hsplit.symm
  refine ⟨T,?_,listMean_nonneg T,?_,?_⟩
  · rw [Hcomb,listMean_append,geometric_long_mean w n d hd]
  · cases HT:T with
    | nil=>simp [listMean];exact div_nonneg (by norm_num) (rho_pos _ _).le
    | cons C R=>
      have HCr:C∈T:=by rw [HT];simp
      have HdC:len C<d:=of_decide_eq_true (List.mem_filter.mp HCr).2
      have HCN:= (List.mem_filter.mp HCr).1
      have Hseq:=suffix_cut w n (longEntries (top w n) (d-ones w d) (ones w d)) C R (by rw [Hcomb,HT])
      have Hinv:weight (top w d)=1/periodProb w d:=by rw [weight_inv_u];rfl
      by_cases HO:0<ones w (len C)
      · have E:=actual_positive_mean_le5_4_weight w (len C) HO
        change listMean (entries w (len C))≤(5/4:Real)*weight (top w (len C)) at E
        rw [←Hseq] at E
        have HW:=weight_mono_prefix w (len C) d HdC.le
        rw [Hinv] at HW
        have H0:0≤1/periodProb w d:=div_nonneg (by norm_num) (rho_pos w d).le
        have HE:=mul_le_mul_of_nonneg_left HW (by norm_num:(0:Real)≤5/4)
        calc
          _ ≤ (5/4:Real)*(1/periodProb w d) := E.trans HE
          _ = _ := by ring
      · have Hzero:ones w (len C)=0:=by omega
        have Hz:=zeros_mono w HdC.le
        rw [Hzero,Nat.sub_zero] at Hz
        have Hp:=mixed_period_counts w n d hd hm.1 hm.2
        have Hpow:beta^(len C)≤beta^(d-ones w d):=pow_le_pow_right₀ (by norm_num [beta]) Hz
        have H16:(16:Real)≤16^ones w d:=by
          have E:=pow_le_pow_right₀ (by norm_num:(1:Real)≤16) (show 1≤ones w d by omega)
          simpa using E
        have HW:16*beta^(len C)≤weight (top w d):=by
          unfold weight RiisGeometricPeriodMean.top
          exact mul_le_mul H16 Hpow (by unfold beta;positivity) (by positivity)
        rw [Hinv] at HW
        have E:listMean (entries w (len C))=16*(beta^len C-1):=by rw [pure_entries_actual w _ (Or.inl Hzero),Hzero,Nat.sub_zero,pure_zero_list_mean]
        rw [←Hseq] at E
        have H0:0≤1/periodProb w d:=div_nonneg (by norm_num) (rho_pos w d).le
        have HW2:(1:Real)/periodProb w d≤(5/4)/periodProb w d:=div_le_div_of_nonneg_right (by norm_num) (rho_pos w d).le
        linarith only [HW,E,HW2]
  · rw [←period_weight w n d (n/d) hd le_rfl]
    have Hdiv:n-(n/d)*d=n%d:=by have E:=Nat.div_add_mod n d;rw [Nat.mul_comm d (n/d)] at E;omega
    rw [Hdiv]
    have E:=weight_mono_prefix w (n%d) d (Nat.mod_lt n hd.1).le
    have Hinv:weight (top w d)=1/periodProb w d:=by rw [weight_inv_u];rfl
    rwa [Hinv] at E

/-- Exact absolute included-period error, using the maximum of two
    nonnegative omitted tails rather than adding their magnitudes. -/
theorem actual_included_abs_sharp (w:Bits) (n d:Nat) (hd:leastPeriod w n d)
    (hm:0<ones w n∧0<n-ones w n):
    |(actualData w n d hd).mu-(actualData w n d hd).J|≤(5/4:Real)/periodProb w d := by
  obtain ⟨T,HM,Hnon,Htail,Hrem⟩:=geometric_mean_sharp w n d hd hm
  let H:=weight (top w n)
  let rho:=periodProb w d
  have hr:0<rho:=rho_pos w d
  have hbound:rho≤1/16:=mixed_rho_le_sixteenth w n d hd hm
  have h1:0<1-rho:=by linarith
  have Eq:(actualData w n d hd).mu-(actualData w n d hd).J=
      listMean T-(H*rho^(n/d))/(1-rho):=by
    change listMean (entries w n)-H/(1-rho)=_
    rw [HM]
    change H*(∑ j∈range (n/d),rho^j)+listMean T-H/(1-rho)=_
    rw [geom_sum_eq (show rho≠1 by linarith)]
    field_simp [show rho-1≠0 by linarith,h1.ne'] <;> ring
  have Hnon2:0≤(H*rho^(n/d))/(1-rho):=by unfold H weight beta;positivity
  have Hupper:(H*rho^(n/d))/(1-rho)≤(5/4:Real)/rho:=by
    apply (div_le_iff₀ h1).2
    have A:(1:Real)≤(5/4)*(1-rho):=by linarith
    have B:=mul_le_mul_of_nonneg_left A (show 0≤1/rho by positivity)
    have C:1/rho≤(5/4:Real)/rho*(1-rho):=by convert B using 1 <;> ring
    exact Hrem.trans C
  rw [Eq]
  exact abs_le.mpr ⟨by linarith [Hnon,Hupper],by linarith [Htail,Hnon2]⟩

theorem actual_pure_abs_error (w:Bits) (n d:Nat) (hd:leastPeriod w n d)
    (hm:¬(actualData w n d hd).mixed):
    |(actualData w n d hd).mu-(actualData w n d hd).K|≤16 := by
  have hn:0<n:=hd.1.trans_le hd.2.1.1
  change ¬(0<ones w n∧0<n-ones w n) at hm
  have Hp:ones w n=0∨n-ones w n=0:=by omega
  change |listMean (entries w n)-weight (canonicalTop (top w n))|≤16
  rw [pure_entries_actual w n Hp]
  rcases Hp with E|E
  · have Et:top w n=(n,0):=by unfold RiisGeometricPeriodMean.top;rw [E,Nat.sub_zero]
    rw [Et,E,Nat.sub_zero,pure_zero_list_mean]
    simp only [canonicalTop,Prod.snd,Prod.fst,if_pos rfl,if_true]
    unfold weight
    simp only [Prod.fst,Prod.snd,pow_one,pow_zero,one_mul]
    rw [show 16*(beta^n-1)-16*beta^n=(-16:Real) by ring]
    norm_num
  · have Ho:ones w n=n:=by have:=ones_le w n;omega
    have Et:top w n=(0,n):=by unfold RiisGeometricPeriodMean.top;rw [Ho,Nat.sub_self]
    rw [Et,E,Ho,pure_one_list_mean]
    simp only [canonicalTop,Prod.snd,Prod.fst,if_neg hn.ne',if_pos rfl,if_true]
    unfold weight beta
    simp only [Prod.fst,Prod.snd,pow_one,pow_zero,mul_one]
    rw [show (16:Real)/15*(16^n-1)-16^n*(16/15)=-(16/15:Real) by ring]
    norm_num [abs_of_nonneg (show (0:Real)≤16/15 by norm_num)]

/-- The largest disjoint proper border contributes at most 4 sqrt(H) in
    absolute mean, expressed here as an exact square inequality. -/
theorem actual_mixed_short_square (w:Bits) (n d:Nat) (hd:leastPeriod w n d)
    (hm:(actualData w n d hd).mixed) (Hshort:n<2*d):
    |(actualData w n d hd).mu-(actualData w n d hd).K|^2≤16*(actualData w n d hd).H := by
  have hn:0<n:=hd.1.trans_le hd.2.1.1
  change 0<ones w n∧0<n-ones w n at hm
  change |listMean (entries w n)-weight (canonicalTop (top w n))|^2≤16*weight (top w n)
  rw [canonical_mixed_eq w n hm.1 hm.2]
  have Hhead:=full_head w n hn
  cases E:entriesUpTo w n (n-1) with
  | nil=>
    rw [Hhead,E]
    have hH:0≤weight (top w n):=by unfold weight beta;positivity
    simp [listMean, RiisGeometricPeriodMean.top] at *
    linarith only [hH]
  | cons U T=>
    rw [E] at Hhead
    have Hproper:=proper_least_period w n _ U T Hhead
    have Hd:d=n-len U:=le_antisymm (hd.2.2 _ Hproper.1 Hproper.2.1) (Hproper.2.2 _ hd.1 hd.2.1)
    have Hlt:len U<n:=(largest_proper w n _ U T Hhead).2.1
    have Hdis:2*len U≤n:=by omega
    have Q:=disjoint_positive_parent_residual_square w n (top w n) U T Hhead hm.1 Hdis
    have HR:=listMean_nonneg (U::T)
    rw [Hhead]
    change |weight (top w n)+listMean (U::T)-weight (top w n)|^2≤_
    rw [show weight (top w n)+listMean (U::T)-weight (top w n)=listMean (U::T) by ring,abs_of_nonneg HR]
    exact Q

theorem actual_mixed_long_abs (w:Bits) (n d:Nat) (hd:leastPeriod w n d)
    (hm:(actualData w n d hd).mixed) (Hlong:2*d≤n) :
    |(actualData w n d hd).mu-(actualData w n d hd).K|≤2*(actualData w n d hd).H*periodProb w d := by
  have hn:0<n:=hd.1.trans_le hd.2.1.1
  change 0<ones w n∧0<n-ones w n at hm
  have Hhead:=full_head w n hn
  have Hlow:=actual_top_le_mean w n hn
  have Hhigh:listMean (entries w n)≤weight (top w n)+2*weight (top w n)*periodProb w d:=by
    cases E:entriesUpTo w n (n-1) with
    | nil=>rw [Hhead,E];change weight (top w n)+listMean []≤_;simp [listMean];exact mul_nonneg (mul_nonneg (by norm_num) (by unfold weight beta;positivity)) (rho_pos w d).le
    | cons U T=>
      rw [E] at Hhead
      have Hproper:=proper_least_period w n _ U T Hhead
      have Hd:d=n-len U:=le_antisymm (hd.2.2 _ Hproper.1 Hproper.2.1) (Hproper.2.2 _ hd.1 hd.2.1)
      have Hcu:=comp_counts w n U (by rw [Hhead];simp)
      have Hlen:len U=n-d:=by have Hlt:len U<n:=(largest_proper w n _ U T Hhead).2.1;omega
      have HJ:1≤n/d:=(Nat.le_div_iff_mul_le hd.1).2 (by simpa using hd.2.1.1)
      have Htop:U=top w (n-d):=by rw [←Hlen];exact Prod.ext Hcu.1 Hcu.2
      have HP:=period_weight w n d 1 hd HJ
      simp only [one_mul,pow_one] at HP
      have Hpc:=mixed_period_counts w n d hd hm.1 hm.2
      have Hmono:=ones_mono w (show d≤len U by omega)
      have Hpos:0<U.2:=by omega
      have Htail:=residual_positive_mean_le5_4_head w n [top w n] U T (by simpa using Hhead) Hpos
      have HW:weight U=weight (top w n)*periodProb w d:=by rw [Htop,HP]
      rw [HW] at Htail
      rw [Hhead]
      change weight (top w n)+listMean (U::T)≤_
      have HP:0≤weight (top w n)*periodProb w d:=mul_nonneg (by unfold weight beta;positivity) (rho_pos w d).le
      linarith only [Htail,HP]

  change |listMean (entries w n)-weight (canonicalTop (top w n))|≤2*weight (top w n)*periodProb w d
  rw [canonical_mixed_eq w n hm.1 hm.2,abs_of_nonneg (by linarith only [Hlow])]
  linarith only [Hhigh]

theorem actual_ignored_abs_dyad (w:Bits) (n d E h:Nat) (hd:leastPeriod w n d) (H:Real)
    (Hsize:(2:Real)^h≤H) (Htop:(actualData w n d hd).H≤H) (hE:2*(E+7)≤h)
    (Hguard:(actualData w n d hd).mixed→bitLog (E+6)≤(actualData w n d hd).tau):
    |(actualData w n d hd).mu-(actualData w n d hd).K|≤dyad (E+5)*H := by
  have hH:0<H:=(by positivity:(0:Real)<2^h).trans_le Hsize
  by_cases hm:(actualData w n d hd).mixed
  · by_cases Hlong:2*d≤n
    · have E0:=actual_mixed_long_abs w n d hd hm Hlong
      have Hr:=rho_pos w d
      have P:periodProb w d≤dyad (E+6):=by
        rw [←exp_neg_bitLog,←Real.exp_log Hr]
        exact Real.exp_le_exp.mpr (by have T:=Hguard hm;change bitLog (E+6)≤-Real.log (periodProb w d) at T;linarith)
      have Y:=mul_le_mul (mul_le_mul_of_nonneg_left Htop (by norm_num:(0:Real)≤2)) P Hr.le (by positivity)
      have Eq:2*H*dyad (E+6)=dyad (E+5)*H:=by unfold dyad;rw [show E+6=E+5+1 by omega,pow_succ];field_simp;ring
      exact E0.trans (Y.trans_eq Eq)
    · have S:=actual_mixed_short_square w n d hd hm (by omega)
      let x:=|(actualData w n d hd).mu-(actualData w n d hd).K|
      have hx:0≤x:=abs_nonneg _
      have Z:x^2≤16*H:=S.trans (mul_le_mul_of_nonneg_left Htop (by norm_num))
      have F:16*((2:Real)^(E+5))^2≤H:=by
        rw [←pow_mul,show (16:Real)=2^4 by norm_num,←pow_add,show 4+(E+5)*2=2*(E+7) by omega]
        exact (pow_le_pow_right₀ (by norm_num) hE).trans Hsize
      have M:=mul_le_mul_of_nonneg_right Z (sq_nonneg ((2:Real)^(E+5)))
      have N:=mul_le_mul_of_nonneg_right F hH.le
      have E1:(x*(2:Real)^(E+5))^2≤H^2:=by nlinarith only [M,N]
      have E2:x*(2:Real)^(E+5)≤H:=by
        by_contra! K
        nlinarith only [E1,K,sq_nonneg (x*(2:Real)^(E+5)-H),mul_pos hH (sub_pos.mpr K)]
      unfold dyad
      rw [one_div,mul_comm]
      exact (le_div_iff₀ (by positivity)).2 E2
  · have E0:=actual_pure_abs_error w n d hd hm
    have F:(2:Real)^(E+9)≤H:=(pow_le_pow_right₀ (by norm_num) (show E+9≤h by omega)).trans Hsize
    have Eq:(2:Real)^(E+9)=16*2^(E+5):=by rw [show E+9=4+(E+5) by omega,pow_add];norm_num
    rw [Eq] at F
    apply E0.trans
    unfold dyad
    rw [one_div,mul_comm]
    exact (le_div_iff₀ (by positivity)).2 F
end RiisAdaptiveWordErrors
#print axioms RiisAdaptiveWordErrors.actual_included_abs_sharp
#print axioms RiisAdaptiveWordErrors.actual_mixed_short_square
#print axioms RiisAdaptiveWordErrors.actual_ignored_abs_dyad
