import Mathlib
import RiisThreeOneProfileFormal
import RiisTwoComponentTailFormal
open Finset
open scoped BigOperators
noncomputable section
namespace RiisThreeOnePair
open RiisUnequal RiisP16Normalization RiisRenewalMean RiisActualRank RiisLowCountMeans
open RiisTwoOneProfile RiisSparseUnscaled RiisTwoOnePair RiisThreeOneProfile RiisTwoComponentTail
set_option maxHeartbeats 2000000

theorem comp_valid (w : Bits) (n t : Nat) (s r : Option Nat) (H : valid3 w n t s r) :
    compValid n t s := ⟨H.1, fun v hv=>⟨(H.2.2.1 v hv).1,(H.2.2.1 v hv).2.1⟩⟩

theorem diff_three (a b : Bits) (n tA tB : Nat) (sA sB rA rB : Option Nat)
    (HA : valid3 a n tA sA rA) (HB : valid3 b n tB sB rB) (j : Nat) :
    RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j=
      (pure tB j-pure tA j)+(mixed sB j-mixed sA j)+(component 2 rB j-component 2 rA j) := by
  rw [HA.2.2.2.2 j,HB.2.2.2.2 j]
  ring

theorem component_nonneg (k : Nat) (s : Option Nat) (j : Nat) : 0 ≤ component k s j := by
  cases s with
  | none => exact le_rfl
  | some v =>
    simp only [component]
    split
    · exact mul_nonneg (pow_nonneg (by norm_num : (0:Real)≤16) _) (pow_nonneg beta_pos.le _)
    · exact le_rfl

theorem component_sum (s : Option Nat) (k N : Nat) (H : ∀ v,s=some v→v+k ≤ N) :
    ∑ j∈range (N+1),component k s j=(16:Real)^k*term s := by
  cases s with
  | none => simp [component,term]
  | some v =>
    unfold component term
    rw [sum_eq_single (v+k)]
    · simp
    · intro j hj hne
      simp [hne]
    · intro hj
      exact False.elim (hj (mem_range.mpr (by have := H v rfl;omega)))

theorem three_mean_diff (a b : Bits) (n tA tB : Nat) (sA sB rA rB : Option Nat)
    (HA : valid3 a n tA sA rA) (HB : valid3 b n tB sB rB) :
    mean (lawOf hp hq b n)-mean (lawOf hp hq a n)=
      16*(beta^tB-beta^tA+term sB-term sA)+256*(term rB-term rA) := by
  rw [mean_reindex,mean_reindex,←sum_sub_distrib]
  simp_rw [diff_three a b n tA tB sA sB rA rB HA HB,sum_add_distrib,sum_sub_distrib]
  rw [pure_sum tB n HB.1.le,pure_sum tA n HA.1.le,
      mixed_sum sB n (fun v hv=>(HB.2.2.1 v hv).2.1.le),mixed_sum sA n (fun v hv=>(HA.2.2.1 v hv).2.1.le),
      powTerm_eq_term,powTerm_eq_term,
      component_sum rB 2 n (fun v hv=>(HB.2.2.2.1 v hv).1.le),component_sum rA 2 n (fun v hv=>(HA.2.2.2.1 v hv).1.le)]
  ring

theorem pure_unchanged_bound (a b M : Nat) (ha : a ≤ M) (hb : b ≤ M) :
    bounded M (pureRemain a b) := by
  intro v hv
  by_cases H : a=b
  · simp [pureRemain,H] at hv
  · simp [pureRemain,H] at hv
    omega

theorem mixed_unchanged_bound (s t : Option Nat) (M : Nat) (H : bounded M s) :
    bounded M (mixedRemain s t) := by
  intro v hv
  by_cases H' : s=t
  · simp [mixedRemain,H'] at hv
  · rw [mixedRemain,if_neg H'] at hv
    exact H v hv

theorem third_S_bound (a b : Bits) (n tA tB M : Nat) (sA sB rA rB : Option Nat)
    (HA : valid3 a n tA sA rA) (HB : valid3 b n tB sB rB)
    (hTA : tA ≤ M) (hTB : tB ≤ M) (hSA : bounded M sA) (hSB : bounded M sB)
    (hRA : bounded M rA) (hRB : bounded M rB) :
    S (lawOf hp hq a n) (lawOf hp hq b n) ≤ 576*beta^M := by
  have Hp := pure_L1_bound tA tB n M HA.1.le HB.1.le (pure_unchanged_bound _ _ _ hTA hTB) (pure_unchanged_bound _ _ _ hTB hTA)
  have Hm := mixed_L1_bound sA sB n M (fun v hv=>(HA.2.2.1 v hv).2.1.le) (fun v hv=>(HB.2.2.1 v hv).2.1.le)
    (mixed_unchanged_bound _ _ _ hSA) (mixed_unchanged_bound _ _ _ hSB)
  have Hd : (∑ j∈range (n+1),|component 2 rB j-component 2 rA j|) ≤ 512*beta^M := by
    have E : (∑ j∈range (n+1),|component 2 rB j-component 2 rA j|)≤
        ∑ j∈range (n+1),(component 2 rB j+component 2 rA j) := by
      apply sum_le_sum
      intro j hj
      have H1 := component_nonneg 2 rA j
      have H2 := component_nonneg 2 rB j
      exact abs_le.mpr ⟨by linarith,by linarith⟩
    rw [sum_add_distrib,component_sum rB 2 n (fun v hv=>(HB.2.2.2.1 v hv).1.le),component_sum rA 2 n (fun v hv=>(HA.2.2.2.1 v hv).1.le)] at E
    norm_num at E
    linarith [term_bounded rA M hRA,term_bounded rB M hRB]
  have E : S (lawOf hp hq a n) (lawOf hp hq b n) ≤L1pure tA tB n+L1mixed sA sB n+
      ∑ j∈range (n+1),|component 2 rB j-component 2 rA j| := by
    rw [mass_reindex]
    simp_rw [diff_three a b n tA tB sA sB rA rB HA HB]
    unfold L1pure L1mixed
    rw [←sum_add_distrib,←sum_add_distrib]
    apply sum_le_sum
    intro j hj
    exact (abs_add_le _ _).trans (add_le_add_right (abs_add_le _ _) _)
  linarith

theorem sameR_simple (a b : Bits) (n tA tB : Nat) (sA sB rA rB : Option Nat)
    (HA : valid3 a n tA sA rA) (HB : valid3 b n tB sB rB)
    (H : rA=rB) : pairDiff a b n tA tB sA sB := by
  intro j
  rw [diff_three a b n tA tB sA sB rA rB HA HB,H,sub_self,add_zero]

end RiisThreeOnePair
#print axioms RiisThreeOnePair.three_mean_diff
#print axioms RiisThreeOnePair.third_S_bound

