import Mathlib
import RiisTwoOnePairFormal
import RiisThreeOneLeadingFormal
import RiisLowCountMeansFormal
noncomputable section
open Finset Classical
open scoped BigOperators
namespace RiisThreeOneProfile
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisBorderPeriods
open RiisDescriptorCoverage RiisLowCountMeans RiisLowCountShape RiisTwoOneProfile
set_option maxHeartbeats 2000000

def properCount (w : Bits) (n k : Nat) : Finset Nat :=
  ((profile w n).erase n).filter (fun j=>ones w j=k)

def component (k : Nat) (s : Option Nat) (j : Nat) : Real :=
  match s with
  | none=>0
  | some v=>if j=v+k then (16:Real)^k*beta^v else 0

def fullThree (n j : Nat) : Real := if j=n then 16^3*beta^(n-3) else 0
def valid3 (w : Bits) (n t : Nat) (s r : Option Nat) : Prop :=
  t < n ∧ 2*t ≤ n-3 ∧
  (∀ v,s=some v→2*t ≤ v ∧ v+1 < n ∧ 2*v ≤ n-3) ∧
  (∀ v,r=some v→v+2 < n ∧ ∃ u,s=some u ∧ 2*v=(n-3)+u ∧ n-3 ≤ 4*(v-u)) ∧
  (∀ j, RiisP16ActualMean.val w n j=pure t j+mixed s j+component 2 r j+fullThree n j)

theorem properCount_mem (w : Bits) (n k j : Nat) :
    j∈properCount w n k ↔ 0 < j ∧ j < n ∧ border w n j ∧ ones w j=k := by
  unfold properCount
  rw [mem_filter,mem_erase,mem_profile]
  constructor
  · rintro ⟨⟨hne,hpos,hb⟩,hc⟩
    exact ⟨hpos,lt_of_le_of_ne hb.1 hne,hb,hc⟩
  · intro H
    exact ⟨⟨H.2.1.ne,⟨H.1,H.2.2.1⟩⟩,H.2.2.2⟩

theorem optional_count (w : Bits) (n k : Nat) (hk : 0 < k) :
    ∃ s : Option Nat, (∀ v,s=some v→v+k∈properCount w n k) ∧
      ∀ j,j∈properCount w n k↔∃ v,s=some v ∧ j=v+k := by
  by_cases H : (properCount w n k).Nonempty
  · obtain ⟨j,hj⟩:=H
    have Hj:=(properCount_mem _ _ _ _).mp hj
    have Hjk : k ≤ j := by have := ones_le w j;omega
    have Hsingle : properCount w n k={j} := by
      apply eq_singleton_iff_unique_mem.mpr
      refine ⟨hj,?_⟩
      intro i hi
      have Hi := (properCount_mem _ _ _ _).mp hi
      by_contra Hneq
      have E := distinct_positive_counts w Hi.2.2.1 Hj.2.2.1 Hneq (by omega) (by omega)
      omega
    refine ⟨some (j-k),?_,?_⟩
    · intro v hv
      have he:=Option.some.inj hv
      rw [←he,Nat.sub_add_cancel Hjk]
      exact hj
    · intro i
      rw [Hsingle,mem_singleton]
      constructor
      · intro hi
        exact ⟨j-k,rfl,by omega⟩
      · rintro ⟨v,hv,he⟩
        have E := Option.some.inj hv
        omega
  · have Hnil := not_nonempty_iff_eq_empty.mp H
    exact ⟨none,by simp,by simp [Hnil]⟩

theorem component_value (w : Bits) (n k : Nat) (s : Option Nat)
    (H : ∀ j,j∈properCount w n k↔∃ v,s=some v ∧ j=v+k) (j : Nat) :
    component k s j=if j∈properCount w n k then RiisP16ActualMean.val w n j else 0 := by
  by_cases Hm : j∈properCount w n k
  · obtain ⟨v,Hv,hj⟩:=(H j).mp Hm
    have Hb:=(properCount_mem _ _ _ _).mp Hm
    rw [if_pos Hm, Hv,component,if_pos hj]
    rw [border_val w n j (mem_erase.mp (mem_filter.mp Hm).1).2,Hb.2.2.2,show j-k=v by omega]
  · rw [if_neg Hm]
    cases s with
    | none => rfl
    | some v =>
      have hne : j≠v+k := fun Hneq=>Hm ((H j).mpr ⟨v,rfl,Hneq⟩)
      simp [component,hne]

theorem mixed_component (s : Option Nat) (j : Nat) : mixed s j=component 1 s j := by
  cases s <;> simp [mixed,component]

theorem pure_value (w : Bits) (n t : Nat)
    (H : ∀ j,j∈pureZeroBorderLengths w n↔0 < j ∧ j ≤ t) (j : Nat) :
    pure t j=if j∈pureZeroBorderLengths w n then RiisP16ActualMean.val w n j else 0 := by
  by_cases Hj : j∈pureZeroBorderLengths w n
  · rw [if_pos Hj,RiisTwoOneProfile.pure,if_pos ((H j).mp Hj)]
    have Hm := mem_filter.mp Hj
    rw [border_val w n j Hm.1,Hm.2,pow_zero,one_mul,Nat.sub_zero]
  · have Hn : ¬(0 < j ∧ j ≤ t) := fun E=>Hj ((H j).mpr E)
    rw [if_neg Hj,RiisTwoOneProfile.pure,if_neg Hn]

theorem one_border_disjoint_three (w : Bits) (n j : Nat) (ho : ones w n=3)
    (hj : j < n) (hb : border w n j) (h1 : ones w j=1) : 2*j ≤ n := by
  by_contra! H
  let d:=n-j
  have hd : 0 < d := by dsimp [d];omega
  have hper : period w n d := (border_iff_period w n j hj.le).mp hb
  have H2 : 2 ≤ n/d := (Nat.le_div_iff_mul_le hd).2 (by dsimp [d];omega)
  have E1:=period_chain_count w n d 1 hper (by omega)
  have Hj : n-d=j := by dsimp [d];omega
  simp only [one_mul,Hj,ho,h1] at E1
  have Hd : ones w d=2 := by omega
  have Efull := period_full_count w n d hper
  rw [ho,Hd] at Efull
  omega

theorem has_shape_three (w : Bits) (n : Nat) (ho : ones w n=3) :
    ∃ t s r, valid3 w n t s r := by
  obtain ⟨t,ht,Ht⟩:=pure_chain w n
  have ht' := pure_endpoint_strict w n t (by omega) ht Ht
  have Htbound : 2*t≤n-3 := by
    by_cases H0 : t=0
    · subst t;omega
    · have Htm := (Ht t).mpr ⟨by omega,le_rfl⟩
      have Htb := (mem_profile _ _ _).mp (mem_filter.mp Htm).1
      have Htz := (mem_filter.mp Htm).2
      have Hn : 0<n := by have := ones_le w n;omega
      have Hfull := (mem_profile _ _ _).mp (full_mem w n Hn)
      have Hd := zero_border_disjoint_inside w n t n Htb.2 Hfull.2 Htz (by omega)
      have E := disjoint_border_counts w n t Hd.le Htb.2
      rw [Htz,ho,Nat.sub_zero] at E
      exact E.2
  obtain ⟨s,Hs,Hs'⟩:=optional_count w n 1 (by omega)
  obtain ⟨r,Hr,Hr'⟩:=optional_count w n 2 (by omega)
  refine ⟨t,s,r,ht',Htbound,?_,?_,?_⟩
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

end RiisThreeOneProfile
#print axioms RiisThreeOneProfile.has_shape_three

