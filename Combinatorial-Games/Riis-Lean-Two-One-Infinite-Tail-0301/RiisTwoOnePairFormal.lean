import Mathlib
import RiisTwoOneProfileFormal
import RiisSparseUnscaledFormal
noncomputable section
namespace RiisTwoOnePair
open RiisLowCountMeans RiisTwoOneProfile RiisSparseUnscaled
open RiisUnequal RiisP16Normalization RiisRenewalMean RiisActualRank RiisKernelIdentity
open Finset
open scoped BigOperators
set_option maxHeartbeats 2000000

def pureRemain (a b : Nat) : Option Nat := if a=b then none else some a
def mixedRemain (a b : Option Nat) : Option Nat := if a=b then none else a
def maxExponent (pa pb ma mb : Option Nat) : Nat := max (max (pa.getD 0) (pb.getD 0)) (max (ma.getD 0) (mb.getD 0))

def L1pure (a b N : Nat) : Real := ∑ j∈range (N+1),|pure b j-pure a j|
def L1mixed (a b : Option Nat) (N : Nat) : Real := ∑ j∈range (N+1),|mixed b j-mixed a j|

theorem pure_L1_bound (a b N M : Nat) (hA : a ≤ N) (hB : b ≤ N)
    (HA : bounded M (pureRemain a b)) (HB : bounded M (pureRemain b a)) :
    L1pure a b N ≤ 32*beta^M := by
  by_cases H : a=b
  · subst b
    simp [L1pure,show 0 ≤ 32*beta^M by exact mul_nonneg (by norm_num) (pow_nonneg beta_pos.le _)]
  · have Ha : a ≤ M := HA a (by simp [pureRemain,H])
    have Hb : b ≤ M := HB b (by simp [pureRemain,Ne.symm H])
    unfold L1pure
    have E : (∑ j∈range (N+1),|pure b j-pure a j|)≤
        ∑ j∈range (N+1), (pure b j+pure a j) := by
      apply sum_le_sum
      intro j hj
      have HnegA := pure_nonneg a j
      have HnegB := pure_nonneg b j
      exact abs_le.mpr ⟨by linarith,by linarith⟩
    rw [sum_add_distrib,pure_sum b N hB,pure_sum a N hA] at E
    linarith [beta_mono a M Ha,beta_mono b M Hb]

theorem powTerm_eq_term (s : Option Nat) : powTerm s=term s := by cases s <;> rfl

theorem mixed_L1_bound (a b : Option Nat) (N M : Nat)
    (ha : ∀ v,a=some v→v+1 ≤ N) (hb : ∀ v,b=some v→v+1 ≤ N)
    (HA : bounded M (mixedRemain a b)) (HB : bounded M (mixedRemain b a)) :
    L1mixed a b N ≤ 32*beta^M := by
  by_cases H : a=b
  · subst b
    simp [L1mixed,show 0 ≤ 32*beta^M by exact mul_nonneg (by norm_num) (pow_nonneg beta_pos.le _)]
  · have Ha : bounded M a := by simpa [mixedRemain,H] using HA
    have Hb : bounded M b := by simpa [mixedRemain,Ne.symm H] using HB
    unfold L1mixed
    have E : (∑ j∈range (N+1),|mixed b j-mixed a j|)≤
        ∑ j∈range (N+1), (mixed b j+mixed a j) := by
      apply sum_le_sum
      intro j hj
      have HnegA := mixed_nonneg a j
      have HnegB := mixed_nonneg b j
      exact abs_le.mpr ⟨by linarith,by linarith⟩
    rw [sum_add_distrib,mixed_sum b N hb,mixed_sum a N ha,powTerm_eq_term,powTerm_eq_term] at E
    linarith [term_bounded a M Ha,term_bounded b M Hb]

theorem bound_getD (M : Nat) (s : Option Nat) (H : s.getD 0 ≤ M) : bounded M s := by
  intro x hx
  subst s
  simpa using H

theorem max_bounded (pa pb ma mb : Option Nat) :
    let M:=maxExponent pa pb ma mb
    bounded M pa ∧ bounded M pb ∧ bounded M ma ∧ bounded M mb := by
  dsimp only
  unfold maxExponent
  exact ⟨bound_getD _ _ (le_trans (le_max_left _ _) (le_max_left _ _)),
    bound_getD _ _ (le_trans (le_max_right _ _) (le_max_left _ _)),
    bound_getD _ _ (le_trans (le_max_left _ _) (le_max_right _ _)),
    bound_getD _ _ (le_trans (le_max_right _ _) (le_max_right _ _))⟩

theorem S_bound (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (HA : valid a n tA sA) (HB : valid b n tB sB) :
    let M:=maxExponent (pureRemain tA tB) (pureRemain tB tA) (mixedRemain sA sB) (mixedRemain sB sA)
    S (lawOf hp hq a n) (lawOf hp hq b n) ≤ 64*beta^M := by
  dsimp only
  let M:=maxExponent (pureRemain tA tB) (pureRemain tB tA) (mixedRemain sA sB) (mixedRemain sB sA)
  have Hbound:=max_bounded (pureRemain tA tB) (pureRemain tB tA) (mixedRemain sA sB) (mixedRemain sB sA)
  have Hp:=pure_L1_bound tA tB n M HA.1.le HB.1.le Hbound.1 Hbound.2.1
  have Hm:=mixed_L1_bound sA sB n M (fun v hv=>(HA.2.1 v hv).2.le) (fun v hv=>(HB.2.1 v hv).2.le) Hbound.2.2.1 Hbound.2.2.2
  have E : S (lawOf hp hq a n) (lawOf hp hq b n) ≤ L1pure tA tB n+L1mixed sA sB n := by
    rw [mass_reindex]
    simp_rw [val_diff a b n tA tB sA sB HA HB]
    unfold L1pure L1mixed
    rw [←sum_add_distrib]
    apply sum_le_sum
    intro j hj
    exact abs_add_le _ _
  linarith

theorem mean_reindex (w : Bits) (n : Nat) :
    mean (lawOf hp hq w n)=∑ j∈range (n+1),RiisP16ActualMean.val w n j := by
  rw [RiisP16ActualMean.actual_mean_eq w n n le_rfl]
  unfold RiisP16MeanInjectivity.borderMeanN
  rw [Rat.cast_sum]
  apply sum_congr rfl
  intro j hj
  unfold RiisP16ActualMean.val
  cases E : RiisBorderGeometry.datum w n j <;> simp [E]

theorem full_sum (n : Nat) : ∑ j∈range (n+1),fullWeight n j=16^2*beta^(n-2) := by
  unfold fullWeight
  rw [sum_eq_single n]
  · simp
  · intro j hj hne
    rw [if_neg hne]
  · intro hn
    exact False.elim (hn (mem_range.mpr (by omega)))

theorem two_mean (w : Bits) (n t : Nat) (s : Option Nat) (H : valid w n t s) :
    mean (lawOf hp hq w n)=16^2*beta^(n-2)+16*(beta^t-1)+16*term s := by
  rw [mean_reindex]
  simp_rw [H.2.2,sum_add_distrib,pure_sum t n H.1.le,
    mixed_sum s n (fun v hv=>(H.2.1 v hv).2.le),full_sum,powTerm_eq_term]
  ring

theorem pure_remain_difference (a b : Nat) :
    beta^b-beta^a=term (pureRemain b a)-term (pureRemain a b) := by
  by_cases H : a=b
  · subst b;simp [pureRemain,term]
  · simp [pureRemain,H,Ne.symm H,term]

theorem mixed_remain_difference (a b : Option Nat) :
    term b-term a=term (mixedRemain b a)-term (mixedRemain a b) := by
  by_cases H : a=b
  · subst b;simp [mixedRemain,term]
  · simp [mixedRemain,H,Ne.symm H]

theorem mean_diff (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (HA : valid a n tA sA) (HB : valid b n tB sB) :
    mean (lawOf hp hq b n)-mean (lawOf hp hq a n)=
      16*(term (pureRemain tB tA)+term (mixedRemain sB sA)-
          term (pureRemain tA tB)-term (mixedRemain sA sB)) := by
  rw [two_mean _ _ _ _ HA,two_mean _ _ _ _ HB]
  have H1 := pure_remain_difference tA tB
  have H2 := mixed_remain_difference sA sB
  linarith

end RiisTwoOnePair
#print axioms RiisTwoOnePair.S_bound
#print axioms RiisTwoOnePair.mean_diff

namespace RiisTwoOnePair
open RiisLowCountMeans RiisTwoOneProfile RiisSparseUnscaled

theorem no_both_pure_same (a b M : Nat) :
    ¬(pureRemain a b=some M ∧ pureRemain b a=some M) := by
  rintro ⟨HA,HB⟩
  by_cases H : a=b
  · simp [pureRemain,H] at HA
  · simp [pureRemain,H,Ne.symm H] at HA HB
    omega

theorem no_both_mixed_same (a b : Option Nat) (M : Nat) :
    ¬(mixedRemain a b=some M ∧ mixedRemain b a=some M) := by
  rintro ⟨HA,HB⟩
  by_cases H : a=b
  · simp [mixedRemain,H] at HA
  · simp [mixedRemain,H,Ne.symm H] at HA HB
    exact H (HA.trans HB.symm)

theorem all_none_same (a b : Nat) (s t : Option Nat)
    (HA : pureRemain a b=none) (HB : mixedRemain s t=none) (HC : mixedRemain t s=none) :
    a=b ∧ s=t := by
  constructor
  · by_contra H
    simp [pureRemain,H] at HA
  · by_contra H
    simp [mixedRemain,H,Ne.symm H] at HB HC
    exact H (HB.trans HC.symm)

theorem max_present (pa pb ma mb : Option Nat)
    (H : pa≠none ∨ pb≠none ∨ ma≠none ∨ mb≠none) :
    let M:=maxExponent pa pb ma mb
    pa=some M ∨ pb=some M ∨ ma=some M ∨ mb=some M := by
  dsimp only
  cases pa <;> cases pb <;> cases ma <;> cases mb <;>
    simp [maxExponent] at H ⊢ <;> omega

theorem strict_of_bounded_not_max (s : Option Nat) (M : Nat)
    (H : bounded M s) (Hne : s≠some M) : strictBounded M s := by
  intro v hv
  have Hv:=H v hv
  have Hneq : v≠M := fun he=>Hne (he ▸ hv)
  omega

def crossMaximum (pa pb ma mb : Option Nat) : Prop :=
  let M:=maxExponent pa pb ma mb
  (pa=some M ∧ mb=some M) ∨ (pb=some M ∧ ma=some M)

theorem no_cross_gap (a b : Nat) (s t : Option Nat)
    (Hdiff : a≠b ∨ s≠t) (Hcross : ¬crossMaximum (pureRemain a b) (pureRemain b a) (mixedRemain s t) (mixedRemain t s)) :
    let pa:=pureRemain a b
    let pb:=pureRemain b a
    let ma:=mixedRemain s t
    let mb:=mixedRemain t s
    let M:=maxExponent pa pb ma mb
    RiisP16Sparse.c*beta^M < |term pb+term mb-term pa-term ma| := by
  dsimp only
  let pa:=pureRemain a b
  let pb:=pureRemain b a
  let ma:=mixedRemain s t
  let mb:=mixedRemain t s
  let M:=maxExponent pa pb ma mb
  have Hnon : pa≠none ∨ pb≠none ∨ ma≠none ∨ mb≠none := by
    by_contra! H
    have HH := all_none_same a b s t H.1 H.2.2.1 H.2.2.2
    tauto
  have Hmax := max_present pa pb ma mb Hnon
  have Hbounds := max_bounded pa pb ma mb
  have Hnp := no_both_pure_same a b M
  have Hnm := no_both_mixed_same s t M
  change ¬((pa=some M ∧ mb=some M) ∨ (pb=some M ∧ ma=some M)) at Hcross
  change pa=some M ∨ pb=some M ∨ ma=some M ∨ mb=some M at Hmax
  change bounded M pa ∧ bounded M pb ∧ bounded M ma ∧ bounded M mb at Hbounds
  change RiisP16Sparse.c*beta^M < |term pb+term mb-term pa-term ma|
  rcases Hmax with Hpa|Hpb|Hma|Hmb
  · have Hpb' : pb≠some M := fun H=>Hnp ⟨Hpa,H⟩
    have Hmb' : mb≠some M := fun H=>Hcross (Or.inl ⟨Hpa,H⟩)
    have HG:=maximum_gap ma pb mb M Hbounds.2.2.1
      (strict_of_bounded_not_max _ _ Hbounds.2.1 Hpb') (strict_of_bounded_not_max _ _ Hbounds.2.2.2 Hmb')
    rw [Hpa]
    change RiisP16Sparse.c*beta^M < |term pb+term mb-beta^M-term ma|
    rwa [show term pb+term mb-beta^M-term ma=-(beta^M+term ma-term pb-term mb) by ring,abs_neg]
  · have Hpa' : pa≠some M := fun H=>Hnp ⟨H,Hpb⟩
    have Hma' : ma≠some M := fun H=>Hcross (Or.inr ⟨Hpb,H⟩)
    have HG:=maximum_gap mb pa ma M Hbounds.2.2.2
      (strict_of_bounded_not_max _ _ Hbounds.1 Hpa') (strict_of_bounded_not_max _ _ Hbounds.2.2.1 Hma')
    rw [Hpb]
    exact HG
  · have Hpb' : pb≠some M := fun H=>Hcross (Or.inr ⟨H,Hma⟩)
    have Hmb' : mb≠some M := fun H=>Hnm ⟨Hma,H⟩
    have HG:=maximum_gap pa pb mb M Hbounds.1
      (strict_of_bounded_not_max _ _ Hbounds.2.1 Hpb') (strict_of_bounded_not_max _ _ Hbounds.2.2.2 Hmb')
    rw [Hma]
    change RiisP16Sparse.c*beta^M < |term pb+term mb-term pa-beta^M|
    rwa [show term pb+term mb-term pa-beta^M=-(beta^M+term pa-term pb-term mb) by ring,abs_neg]
  · have Hpa' : pa≠some M := fun H=>Hcross (Or.inl ⟨H,Hmb⟩)
    have Hma' : ma≠some M := fun H=>Hnm ⟨H,Hmb⟩
    have HG:=maximum_gap pb pa ma M Hbounds.2.1
      (strict_of_bounded_not_max _ _ Hbounds.1 Hpa') (strict_of_bounded_not_max _ _ Hbounds.2.2.1 Hma')
    rw [Hmb]
    change RiisP16Sparse.c*beta^M < |term pb+beta^M-term pa-term ma|
    rwa [show term pb+beta^M-term pa-term ma=beta^M+term pb-term pa-term ma by ring]

end RiisTwoOnePair
#print axioms RiisTwoOnePair.no_cross_gap

