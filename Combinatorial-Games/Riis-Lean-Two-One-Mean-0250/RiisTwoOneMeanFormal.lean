import Mathlib
import RiisLowCountMeansFormal
open Finset Classical
open scoped BigOperators
namespace RiisLowCountMeans
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisP16ActualMean
open RiisP16Normalization RiisRenewalMean RiisDescriptorCoverage RiisLowCountShape
noncomputable def positiveProper (w : Bits) (n : Nat) : Finset Nat :=
  ((profile w n).erase n).filter (fun j=>0 < ones w j)

theorem actual_mean_split (w : Bits) (n t : Nat) (ho : 0 < ones w n)
    (H : ∀ j,j∈pureZeroBorderLengths w n↔0 < j ∧ j ≤ t) :
    mean (lawOf hp hq w n) =
      (16:Real)^(ones w n)*beta^(n-ones w n)+16*(beta^t-1)+
      ∑ j∈positiveProper w n,(16:Real)^(ones w j)*beta^(j-ones w j) := by
  have hn : 0 < n := by have := ones_le w n;omega
  rw [mean_as_profile]
  have hf := full_mem w n hn
  rw [←sum_erase_add (profile w n) (RiisP16ActualMean.val w n) hf, border_val w n n hf]
  have Hpure : pureZeroBorderLengths w n=((profile w n).erase n).filter (fun j=>ones w j=0) := by
    ext j
    unfold pureZeroBorderLengths
    simp only [mem_filter,mem_erase]
    constructor
    · rintro ⟨hj,hz⟩
      exact ⟨⟨fun he=>by subst j;omega,hj⟩,hz⟩
    · rintro ⟨⟨hne,hj⟩,hz⟩
      exact ⟨hj,hz⟩
  have Hsplit : (∑ j∈(profile w n).erase n,RiisP16ActualMean.val w n j)=
      (∑ j∈pureZeroBorderLengths w n,RiisP16ActualMean.val w n j)+
      ∑ j∈positiveProper w n,RiisP16ActualMean.val w n j := by
    rw [Hpure,positiveProper,sum_filter,sum_filter,←sum_add_distrib]
    apply sum_congr rfl
    intro j hj
    by_cases H : ones w j=0
    · simp [H]
    · simp [H,show 0 < ones w j by omega]
  rw [Hsplit,pure_mass w n t H]
  have Hvals : (∑ j∈positiveProper w n,RiisP16ActualMean.val w n j)=
      ∑ j∈positiveProper w n,(16:Real)^(ones w j)*beta^(j-ones w j) := by
    apply sum_congr rfl
    intro j hj
    exact border_val w n j (mem_erase.mp (mem_filter.mp hj).1).2
  rw [Hvals]
  ring

theorem two_one_mean_formula (w : Bits) (n : Nat) (ho : ones w n=2) :
    ∃ t ≤ n, ∃ s : Option Nat,
      (∀ j,j∈pureZeroBorderLengths w n↔0 < j ∧ j ≤ t) ∧
      mean (lawOf hp hq w n)=16^2*beta^(n-2)+16*(beta^t-1)+
        (match s with | none=>0 | some v=>16*beta^v) ∧
      (∀ v,s=some v→2*t ≤ v) := by
  obtain ⟨t,ht,Ht⟩:=pure_chain w n
  have E := actual_mean_split w n t (by omega) Ht
  rw [ho] at E
  by_cases H : (positiveProper w n).Nonempty
  · obtain ⟨j,hj⟩:=H
    have hj' := mem_filter.mp hj
    have Hjb := (mem_profile _ _ _).mp (mem_erase.mp hj'.1).2
    have hjlt : j < n := lt_of_le_of_ne Hjb.2.1 (mem_erase.mp hj'.1).1
    have h1 : ones w j=1 := by have K:=positive_proper_counts w n j 2 ho hjlt Hjb.2 hj'.2;omega
    have Hsingle : positiveProper w n={j} := by
      apply eq_singleton_iff_unique_mem.mpr
      refine ⟨hj,?_⟩
      intro k hk
      have hk' := mem_filter.mp hk
      have Hkb := (mem_profile _ _ _).mp (mem_erase.mp hk'.1).2
      exact two_one_unique_mixed_border w n ho k j (lt_of_le_of_ne Hkb.2.1 (mem_erase.mp hk'.1).1) hjlt Hkb.2 Hjb.2 hk'.2 hj'.2
    rw [Hsingle,sum_singleton,h1,pow_one] at E
    refine ⟨t,ht,some (j-1),Ht,E,?_⟩
    intro v hv
    have hv' := Option.some.inj hv
    by_cases ht0 : t=0
    · omega
    · have Htm := (Ht t).mpr ⟨by omega,le_rfl⟩
      have Htb := (mem_profile _ _ _).mp (mem_filter.mp Htm).1
      have Htz := (mem_filter.mp Htm).2
      have K:=pure_endpoint_bound_mixed w n t j Htb.2 Hjb.2 Htz h1
      omega
  · have Hnil:=not_nonempty_iff_eq_empty.mp H
    rw [Hnil,sum_empty] at E
    exact ⟨t,ht,none,Ht,E,by simp⟩
end RiisLowCountMeans
#print axioms RiisLowCountMeans.two_one_mean_formula

