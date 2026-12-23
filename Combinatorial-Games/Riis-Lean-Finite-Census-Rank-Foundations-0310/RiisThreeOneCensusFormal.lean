import Mathlib
import RiisLowCountCensusFormal
open Finset Classical
noncomputable section
namespace RiisThreeOneProfile
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisBorderPeriods
open RiisDescriptorCoverage RiisLowCountMeans RiisLowCountShape RiisTwoOneProfile
theorem three_census (w : Bits) (n : Nat) (ho : ones w n=3) :
    ∃ t s r, valid3 w n t s r ∧ (∀ v,r=some v→∃ u,s=some u ∧ 3*u ≤ (n-3)+2*t) := by
  obtain ⟨t,ht,Ht⟩:=pure_chain w n
  have ht' := pure_endpoint_strict w n t (by omega) ht Ht
  have Htbound : 2*t ≤ n-3 := by
    by_cases H0 : t=0
    · subst t;omega
    · have Htm := (Ht t).mpr ⟨by omega,le_rfl⟩
      have Htb := (mem_profile _ _ _).mp (mem_filter.mp Htm).1
      have Htz := (mem_filter.mp Htm).2
      have Hn : 0 < n := by have := ones_le w n;omega
      have Hfull := (mem_profile _ _ _).mp (full_mem w n Hn)
      have Hd := zero_border_disjoint_inside w n t n Htb.2 Hfull.2 Htz (by omega)
      have E := disjoint_border_counts w n t Hd.le Htb.2
      rw [Htz,ho,Nat.sub_zero] at E
      exact E.2
  obtain ⟨s,Hs,Hs'⟩:=optional_count w n 1 (by omega)
  obtain ⟨r,Hr,Hr'⟩:=optional_count w n 2 (by omega)
  refine ⟨t,s,r,⟨ht',Htbound,?_,?_,?_⟩,?_⟩
  · intro v hv
    have Hv := (properCount_mem _ _ _ _).mp (Hs v hv)
    have Hdis:=one_border_disjoint_three w n (v+1) ho Hv.2.1 Hv.2.2.1 Hv.2.2.2
    have Hcnt:=disjoint_border_counts w n (v+1) Hdis Hv.2.2.1
    have Hcap : 2*t ≤ v := by
      by_cases H0 : t=0
      · omega
      · have Htm := (Ht t).mpr ⟨by omega,le_rfl⟩
        have Htb := (mem_profile _ _ _).mp (mem_filter.mp Htm).1
        have E:=pure_endpoint_bound_mixed w n t (v+1) Htb.2 Hv.2.2.1 (mem_filter.mp Htm).2 Hv.2.2.2
        omega
    exact ⟨Hcap,Hv.2.1,by rw [ho,Hv.2.2.2] at Hcnt;omega⟩
  · intro v hv
    have Hv := (properCount_mem _ _ _ _).mp (Hr v hv)
    have E := three_one_leading_relation w n (v+2) ho Hv.2.1 Hv.2.2.1 Hv.2.2.2
    dsimp only at E
    let k:=n-2*(n-(v+2))
    have Hk : 0 < k := E.1
    have Hkn : k < n := by dsimp [k];omega
    have Hkb: k∈properCount w n 1 := (properCount_mem _ _ _ _).mpr ⟨Hk,Hkn,E.2.1,E.2.2.1⟩
    obtain ⟨u,hu,he⟩:=(Hs' k).mp Hkb
    refine ⟨Hv.2.1,u,hu,?_,?_⟩ <;> dsimp [k] at he <;> omega
  · intro j
    rw [pure_value w n t Ht j,mixed_component,component_value w n 1 s Hs' j,component_value w n 2 r Hr' j]
    by_cases Hjn : j=n
    · subst j
      have Hfull := full_mem w n (by have := ones_le w n;omega)
      have Hzero : n∉pureZeroBorderLengths w n := fun H=>by have := (mem_filter.mp H).2;omega
      have H1 : n∉properCount w n 1 := fun H=>by have := (properCount_mem _ _ _ _).mp H;omega
      have H2 : n∉properCount w n 2 := fun H=>by have := (properCount_mem _ _ _ _).mp H;omega
      simp [Hzero,H1,H2,fullThree,border_val _ _ _ Hfull,ho]
    · rw [show fullThree n j=0 by simp [fullThree,Hjn]]
      by_cases Hm : j∈profile w n
      · have Hj := (mem_profile _ _ _).mp Hm
        have hjlt : j < n := lt_of_le_of_ne Hj.2.1 Hjn
        have Hcnt : ones w j ≤ 2 := by
          by_cases Hzero : ones w j=0
          · omega
          · have E := positive_proper_counts w n j 3 ho hjlt Hj.2 (by omega)
            omega
        have Hzero : (j∈pureZeroBorderLengths w n)↔ones w j=0 := by simp [pureZeroBorderLengths,Hm]
        have H1 : (j∈properCount w n 1)↔ones w j=1 := by simp [properCount,Hm,Hjn]
        have H2 : (j∈properCount w n 2)↔ones w j=2 := by simp [properCount,Hm,Hjn]
        interval_cases H : ones w j <;>
          simp [Hzero,H1,H2,H]
      · have Hzero : j∉pureZeroBorderLengths w n := fun H=>Hm (mem_filter.mp H).1
        have H1 : j∉properCount w n 1 := fun H=>Hm (mem_erase.mp (mem_filter.mp H).1).2
        have H2 : j∉properCount w n 2 := fun H=>Hm (mem_erase.mp (mem_filter.mp H).1).2
        rw [val_outside w n j Hm]
        simp [Hzero,H1,H2]

  · intro v hv
    have Hv := (properCount_mem _ _ _ _).mp (Hr v hv)
    have E := three_one_leading_relation w n (v+2) ho Hv.2.1 Hv.2.2.1 Hv.2.2.2
    dsimp only at E
    let k:=n-2*(n-(v+2))
    have Hk : 0 < k := E.1
    have Hkn : k < n := by dsimp [k];omega
    have Hkb: k∈properCount w n 1 := (properCount_mem _ _ _ _).mpr ⟨Hk,Hkn,E.2.1,E.2.2.1⟩
    obtain ⟨u,hu,he⟩:=(Hs' k).mp Hkb
    have HC:=RiisLowCountCensus.three_two_overlap_cap w n (v+2) t ho Hv.2.1 Hv.2.2.1 Hv.2.2.2 Ht
    dsimp only at HC
    have Hku : k-1=u := by omega
    refine ⟨u,hu,?_⟩
    dsimp [k] at Hku
    omega

end RiisThreeOneProfile
#print axioms RiisThreeOneProfile.three_census

