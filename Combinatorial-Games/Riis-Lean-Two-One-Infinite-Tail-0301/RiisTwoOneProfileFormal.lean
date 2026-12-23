import Mathlib
import RiisTwoOneMeanFormal
import RiisP16LowCountTailFormal
import RiisCatalogActualFormal
/-! Exact length-indexed decomposition of the genuine two-one border law.
    The full border is separated, and the pure-zero and optional mixed
    border components are represented without losing their locations. -/
noncomputable section
open Finset Classical
open scoped BigOperators
namespace RiisTwoOneProfile
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage
open RiisP16Normalization RiisRenewalMean RiisLowCountShape RiisLowCountMeans RiisRationalSeparation
open RiisP16ActualMean RiisActualRank RiisKernelIdentity
set_option maxHeartbeats 2000000

def pure (t j : Nat) : Real := if 0 < j ∧ j ≤ t then beta^j else 0
def mixed (s : Option Nat) (j : Nat) : Real :=
  match s with
  | none => 0
  | some v => if j=v+1 then 16*beta^v else 0
def powTerm (s : Option Nat) : Real :=
  match s with | none=>0 | some v=>beta^v
def fullWeight (n j : Nat) : Real := if j=n then 16^2*beta^(n-2) else 0

def valid (w : Bits) (n t : Nat) (s : Option Nat) : Prop :=
  t < n ∧ (∀ v,s=some v→2*t ≤ v ∧ v+1 < n) ∧
    ∀ j, RiisP16ActualMean.val w n j=pure t j+mixed s j+fullWeight n j

theorem val_outside (w : Bits) (n j : Nat) (H : j∉profile w n) :
    RiisP16ActualMean.val w n j=0 := by
  unfold RiisP16ActualMean.val datum
  have H' : ¬(0 < j ∧ border w n j) := fun E=>H ((mem_profile _ _ _).mpr E)
  rw [if_neg H']

theorem pure_endpoint_strict (w : Bits) (n t : Nat) (ho : 0 < ones w n)
    (ht : t ≤ n) (H : ∀ j,j∈pureZeroBorderLengths w n↔0 < j ∧ j ≤ t) : t < n := by
  by_contra! K
  have he : t=n := by omega
  have hn : 0 < n := by have := ones_le w n;omega
  have Hm := (H n).mpr ⟨hn,by omega⟩
  have Hzero := (mem_filter.mp Hm).2
  omega

theorem has_shape (w : Bits) (n : Nat) (ho : ones w n=2) :
    ∃ t s, valid w n t s := by
  obtain ⟨t,ht,Ht⟩ := pure_chain w n
  have ht' := pure_endpoint_strict w n t (by omega) ht Ht
  by_cases H : (positiveProper w n).Nonempty
  · obtain ⟨k,hk⟩:=H
    have hk' := mem_filter.mp hk
    have Hkb := (mem_profile _ _ _).mp (mem_erase.mp hk'.1).2
    have hklt : k < n := lt_of_le_of_ne Hkb.2.1 (mem_erase.mp hk'.1).1
    have hkpos : 0 < k := Hkb.1
    have h1 : ones w k=1 := by have K:=positive_proper_counts w n k 2 ho hklt Hkb.2 hk'.2;omega
    have Hsingle : positiveProper w n={k} := by
      apply eq_singleton_iff_unique_mem.mpr
      refine ⟨hk,?_⟩
      intro j hj
      have hj' := mem_filter.mp hj
      have Hjb := (mem_profile _ _ _).mp (mem_erase.mp hj'.1).2
      exact two_one_unique_mixed_border w n ho j k (lt_of_le_of_ne Hjb.2.1 (mem_erase.mp hj'.1).1) hklt Hjb.2 Hkb.2 hj'.2 hk'.2
    have Hkt : 2*t ≤ k-1 := by
      by_cases H0 : t=0
      · omega
      · have Htm := (Ht t).mpr ⟨by omega,le_rfl⟩
        have Htb := (mem_profile _ _ _).mp (mem_filter.mp Htm).1
        have K:=pure_endpoint_bound_mixed w n t k Htb.2 Hkb.2 (mem_filter.mp Htm).2 h1
        omega
    refine ⟨t,some (k-1),ht',?_,?_⟩
    · intro v Hv
      have he := Option.some.inj Hv
      omega
    · intro j
      have Hk1 : k-1+1=k := by omega
      by_cases Hjn : j=n
      · subst j
        rw [border_val w n n (full_mem w n (by omega)),ho]
        unfold pure mixed fullWeight
        simp [show ¬ n ≤ t by omega,Hk1,show n≠k by omega]
      · by_cases Hjk : j=k
        · subst j
          rw [border_val w n k (mem_erase.mp hk'.1).2,h1,pow_one]
          unfold pure mixed fullWeight
          simp [show ¬k ≤ t by omega,Hk1,show k≠n by omega]
        · by_cases Hpure : 0 < j ∧ j ≤ t
          · have Hm := (Ht j).mpr Hpure
            have HB := (mem_filter.mp Hm)
            rw [border_val w n j HB.1,HB.2,pow_zero,one_mul,Nat.sub_zero]
            unfold pure mixed fullWeight
            simp [Hpure,Hk1,Hjk,Hjn]
          · have Hnone : j∉profile w n := by
              intro Hm
              by_cases hz : ones w j=0
              · exact Hpure ((Ht j).mp (mem_filter.mpr ⟨Hm,hz⟩))
              · have HP : j∈positiveProper w n := mem_filter.mpr ⟨mem_erase.mpr ⟨Hjn,Hm⟩,by omega⟩
                rw [Hsingle,mem_singleton] at HP
                exact Hjk HP
            rw [val_outside w n j Hnone]
            simp [pure,mixed,fullWeight,Hpure,Hk1,Hjk,Hjn]
  · have Hnil := not_nonempty_iff_eq_empty.mp H
    refine ⟨t,none,ht',by simp,?_⟩
    intro j
    by_cases Hjn : j=n
    · subst j
      rw [border_val w n n (full_mem w n (by omega)),ho]
      simp [pure,mixed,fullWeight,show ¬n ≤ t by omega]
    · by_cases Hpure : 0 < j ∧ j ≤ t
      · have HB := mem_filter.mp ((Ht j).mpr Hpure)
        rw [border_val w n j HB.1,HB.2,pow_zero,one_mul,Nat.sub_zero]
        simp [pure,mixed,fullWeight,Hpure,Hjn]
      · have Hnone : j∉profile w n := by
          intro Hm
          by_cases hz : ones w j=0
          · exact Hpure ((Ht j).mp (mem_filter.mpr ⟨Hm,hz⟩))
          · have HP : j∈positiveProper w n := mem_filter.mpr ⟨mem_erase.mpr ⟨Hjn,Hm⟩,by omega⟩
            rw [Hnil] at HP
            exact not_mem_empty j HP
        rw [val_outside w n j Hnone]
        simp [pure,mixed,fullWeight,Hpure,Hjn]

theorem pure_nonneg (t j : Nat) : 0 ≤ pure t j := by
  unfold pure
  split
  · exact pow_nonneg (by norm_num [beta]) _
  · exact le_rfl

theorem mixed_nonneg (s : Option Nat) (j : Nat) : 0 ≤ mixed s j := by
  cases s <;> simp [mixed]
  split
  · exact mul_nonneg (by norm_num) (pow_nonneg (by norm_num [beta]) _)
  · exact le_rfl

theorem beta_mono (j k : Nat) (H : j ≤ k) : beta^j ≤ beta^k :=
  pow_le_pow_right₀ (by norm_num [beta]) H

theorem pure_sum (t N : Nat) (ht : t ≤ N) :
    ∑ j∈range (N+1),pure t j=16*(beta^t-1) := by
  have E : ∑ j∈range (N+1),pure t j=∑ j∈range (t+1),pure t j := by
    symm
    apply sum_subset (range_mono (by omega))
    intro j hj hnot
    have Hnot : ¬j < t+1 := fun H=>hnot (mem_range.mpr H)
    simp [pure,show ¬j ≤ t by omega]
  rw [E]
  unfold pure
  have Hpoint (j : Nat) (hj : j∈range (t+1)) :
      (if 0 < j ∧ j ≤ t then beta^j else 0)=(if j=0 then 0 else beta^j) := by
    have h := mem_range.mp hj
    by_cases H : j=0 <;> simp [H,show j ≤ t by omega,show j≠0→0 < j by omega]
  have Hsum : (∑ j∈range (t+1),if 0 < j ∧ j ≤ t then beta^j else 0)=∑ j∈range (t+1),if j=0 then 0 else beta^j := sum_congr rfl Hpoint
  rw [Hsum,←sum_erase_add (range (t+1)) (fun j=>if j=0 then 0 else beta^j) (mem_range.mpr (by omega) : 0∈range (t+1))]
  try simp only [if_pos rfl,add_zero]
  have Hsum2 : (∑ j∈(range (t+1)).erase 0,if j=0 then 0 else beta^j)=∑ j∈(range (t+1)).erase 0,beta^j := by
    apply sum_congr rfl
    intro j hj
    rw [if_neg (mem_erase.mp hj).1]
  rw [Hsum2]
  simp only [if_true,add_zero]
  have Hs := sum_erase_add (range (t+1)) (fun j=>beta^j) (mem_range.mpr (by omega) : 0∈range (t+1))
  simp only [pow_zero] at Hs
  have Hr : (∑ j∈range (t+1),beta^j)=16*beta^t-15 := by
    have HG:=geom_sum_mul beta (t+1)
    rw [pow_succ] at HG
    unfold beta at *
    linarith
  linarith

theorem mixed_sum (s : Option Nat) (N : Nat) (H : ∀ v,s=some v→v+1 ≤ N) :
    ∑ j∈range (N+1),mixed s j=16*powTerm s := by
  cases s with
  | none => simp [mixed,powTerm]
  | some v =>
    unfold mixed powTerm
    rw [sum_eq_single (v+1)]
    · simp
    · intro j hj hne
      simp [hne]
    · intro hj
      exact False.elim (hj (mem_range.mpr (by have := H v rfl;omega)))

theorem val_diff (a b : Bits) (n tA tB : Nat) (sA sB : Option Nat)
    (HA : valid a n tA sA) (HB : valid b n tB sB) (j : Nat) :
    RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j =
      (pure tB j-pure tA j)+(mixed sB j-mixed sA j) := by
  rw [HA.2.2 j,HB.2.2 j]
  ring

theorem mass_reindex (a b : Bits) (n : Nat) :
    S (lawOf hp hq a n) (lawOf hp hq b n)=
      ∑ j∈range (n+1),|RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j| := by
  rw [sum_range_succ',val_zero,val_zero,sub_self,abs_zero,add_zero]
  unfold S delta
  rw [←sum_range_reflect]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  have hd : n-1-i<n := by omega
  rw [← RiisCatalogActual.val_h a n (n-1-i) hd,← RiisCatalogActual.val_h b n (n-1-i) hd,show n-(n-1-i)=i+1 by omega]

end RiisTwoOneProfile
#print axioms RiisTwoOneProfile.has_shape
#print axioms RiisTwoOneProfile.pure_sum
#print axioms RiisTwoOneProfile.mass_reindex

