import Mathlib
import RiisThreeOneProfileFormal
open Finset Classical
noncomputable section
namespace RiisLowCountCensus
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisBorderPeriods RiisDescriptorCoverage
open RiisLowCountShape RiisLowCountMeans RiisTwoOneProfile RiisThreeOneProfile
set_option maxHeartbeats 2000000

theorem two_one_overlap_cap (w : Bits) (n j t : Nat)
    (ho : ones w n=2) (hj : j < n) (hb : border w n j) (h1 : ones w j=1)
    (Ht : ∀ k,k∈pureZeroBorderLengths w n↔0 < k ∧ k ≤ t) :
    2*(j-1) ≤ (n-2)+t := by
  let d:=n-j
  have hdpos : 0 < d := by dsimp [d];omega
  have hper : period w n d := (border_iff_period w n j hj.le).mp hb
  by_cases H : 2*d < n
  · have Hk2 : 2 ≤ n/d := (Nat.le_div_iff_mul_le hdpos).2 (by omega)
    have E1:=period_chain_count w n d 1 hper (by omega)
    have Hj : n-d=j := by dsimp [d];omega
    simp only [one_mul,Hj,ho,h1] at E1
    have Hd1 : ones w d=1 := by omega
    have Hper2 := period_multiple w n d hper 2 (by omega)
    have Hborder : border w n (n-2*d) := (border_iff_period w n (n-2*d) (Nat.sub_le _ _)).2 (by
      rw [show n-(n-2*d)=2*d by omega];exact Hper2)
    have E2:=period_chain_count w n d 2 hper Hk2
    rw [ho,Hd1] at E2
    have Hz : ones w (n-2*d)=0 := by omega
    have Hpure : n-2*d∈pureZeroBorderLengths w n := mem_filter.mpr ⟨(mem_profile _ _ _).mpr ⟨by omega,Hborder⟩,Hz⟩
    have Ht:=(Ht _).mp Hpure
    have Hj1:=ones_le w j
    have Hn:=ones_le w n
    dsimp [d] at *
    omega
  · have Hj1:=ones_le w j
    have Hn:=ones_le w n
    dsimp [d] at H
    omega

theorem three_two_overlap_cap (w : Bits) (n j t : Nat)
    (ho : ones w n=3) (hj : j < n) (hb : border w n j) (h2 : ones w j=2)
    (Ht : ∀ k,k∈pureZeroBorderLengths w n↔0 < k ∧ k ≤ t) :
    let d:=n-j
    let k:=n-2*d
    3*(k-1) ≤ (n-3)+2*t := by
  dsimp only
  let d:=n-j
  have hdpos : 0 < d := by dsimp [d];omega
  have hper : period w n d := (border_iff_period w n j hj.le).mp hb
  have Hov : n < 2*j := by
    by_contra! H
    have E:=disjoint_border_counts w n j H hb
    omega
  have Hd2 : 2*d < n := by dsimp [d];omega
  have Hk2 : 2 ≤ n/d := (Nat.le_div_iff_mul_le hdpos).2 (by omega)
  have E1:=period_chain_count w n d 1 hper (by omega)
  have Hj : n-d=j := by dsimp [d];omega
  simp only [one_mul,Hj,ho,h2] at E1
  have Hd1 : ones w d=1 := by omega
  have Hn:=ones_le w n
  by_cases H : 3*d < n
  · have Hk3 : 3 ≤ n/d := (Nat.le_div_iff_mul_le hdpos).2 (by omega)
    have Hper3 := period_multiple w n d hper 3 (by omega)
    have Hborder : border w n (n-3*d) := (border_iff_period w n (n-3*d) (Nat.sub_le _ _)).2 (by
      rw [show n-(n-3*d)=3*d by omega];exact Hper3)
    have E3:=period_chain_count w n d 3 hper Hk3
    rw [ho,Hd1] at E3
    have Hz : ones w (n-3*d)=0 := by omega
    have Hpure : n-3*d∈pureZeroBorderLengths w n := mem_filter.mpr ⟨(mem_profile _ _ _).mpr ⟨by omega,Hborder⟩,Hz⟩
    have Ht:=(Ht _).mp Hpure
    dsimp [d] at *
    omega
  · dsimp [d] at *
    omega

/-- Actual border shape with exact pure endpoint and witness of optional
    mixed position, stronger than the generic lengthwise representation. -/
theorem two_census (w : Bits) (n : Nat) (ho : ones w n=2) :
    ∃ t s, valid w n t s ∧ 2*t ≤ n-2 ∧ (∀ v,s=some v→2*v ≤ (n-2)+t) := by
  obtain ⟨t,ht,Ht⟩ := pure_chain w n
  have ht' := pure_endpoint_strict w n t (by omega) ht Ht
  have Hcap : 2*t ≤ n-2 := by
    by_cases H0 : t=0
    · omega
    · have Htm:=(Ht t).mpr ⟨by omega,le_rfl⟩
      have Htb:=(mem_profile _ _ _).mp (mem_filter.mp Htm).1
      have Htz:=(mem_filter.mp Htm).2
      have Hfull := (mem_profile _ _ _).mp (full_mem w n (by omega))
      have E:=zero_border_disjoint_inside w n t n Htb.2 Hfull.2 Htz (by omega)
      have K:=disjoint_border_counts w n t E.le Htb.2
      rw [Htz,ho,Nat.sub_zero] at K
      exact K.2
  -- Obtain already verified canonical lengthwise shape; identify its
  -- pure-chain endpoint from its exact values rather than recomputing.
  obtain ⟨a,s,HA⟩:=has_shape w n ho
  have hEq : a=t := by
    -- both descriptions give the exact reciprocal weights at pure borders
    have Hle : ∀ j,0 < j→j ≤ a→j∈pureZeroBorderLengths w n := by
      intro j hj hja
      have hjn : j < n := hja.trans_lt HA.1
      have Hm : mixed s j=0 := by
        cases s with
        | none => rfl
        | some v =>
          have E:=HA.2.1 v rfl
          simp [mixed,show j≠v+1 by omega]
      have HV:=HA.2.2 j
      rw [RiisTwoOneProfile.pure,if_pos ⟨hj,hja⟩,Hm,fullWeight,if_neg hjn.ne,add_zero,add_zero] at HV
      have Hpos : 0 < RiisP16ActualMean.val w n j := by rw [HV];exact pow_pos (by norm_num [beta]) _
      have Hprof : j∈profile w n := by
        by_contra H
        rw [val_outside _ _ _ H] at Hpos
        exact lt_irrefl _ Hpos
      have HE:=border_val w n j Hprof
      rw [HV] at HE
      have Hcount : ones w j=0 := by
        by_contra H0
        have hpos : 0 < ones w j := by omega
        have Hfac : (16:Real)^(ones w j)*beta^(j-ones w j)=(15:Real)^(ones w j)*beta^j := by
          have Hones:=ones_le w j
          rw [show (16:Real)^ones w j=(15:Real)^ones w j*beta^ones w j by rw [←mul_pow];congr 1;norm_num [beta],
             mul_assoc,←pow_add,Nat.add_sub_of_le Hones]
        rw [Hfac] at HE
        have H15 : 1 < (15:Real)^ones w j := one_lt_pow₀ (by norm_num) (by omega)
        have Hβ : 0 < beta^j := pow_pos (by norm_num [beta]) _
        nlinarith
      exact mem_filter.mpr ⟨Hprof,Hcount⟩
    have H1 : a ≤ t := by
      by_cases H0 : a=0
      · omega
      · exact ((Ht a).mp (Hle a (by omega) le_rfl)).2
    have H2 : t ≤ a := by
      by_cases H0 : t=0
      · omega
      · have Htm := (Ht t).mpr ⟨by omega,le_rfl⟩
        have Htp := (mem_filter.mp Htm)
        have Hval := border_val w n t Htp.1
        rw [Htp.2,pow_zero,one_mul,Nat.sub_zero] at Hval
        have E := HA.2.2 t
        rw [Hval,fullWeight,if_neg ht'.ne,add_zero] at E
        by_contra! Hgt
        rw [RiisTwoOneProfile.pure,if_neg (by omega),zero_add] at E
        cases s with
        | none =>
          simp [mixed] at E
          norm_num [beta] at E
        | some v =>
          by_cases Htv : t=v+1
          · simp [mixed,Htv] at E
            rw [pow_succ] at E
            have Hp : 0 < beta^v := pow_pos (by norm_num [beta]) _
            unfold beta at E Hp
            linarith
          · simp [mixed,Htv] at E
            norm_num [beta] at E
    omega
  rw [hEq] at HA
  refine ⟨t,s,HA,Hcap,?_⟩
  intro v hv
  have Hshape:=HA.2.1 v hv
  have Hval:=HA.2.2 (v+1)
  rw [hv, mixed,if_pos rfl,RiisTwoOneProfile.pure,if_neg (by omega),fullWeight,if_neg Hshape.2.ne,zero_add,add_zero] at Hval
  have Hpos : 0 < RiisP16ActualMean.val w n (v+1) := by rw [Hval];exact mul_pos (by norm_num) (pow_pos (by norm_num [beta]) _)
  have Hprof : v+1∈profile w n := by
    by_cases Hm : v+1∈profile w n
    · exact Hm
    · rw [val_outside _ _ _ Hm] at Hpos
      exact False.elim (lt_irrefl _ Hpos)
  have Hb := (mem_profile _ _ _).mp Hprof
  have Hone : ones w (v+1)=1 := by
    have Hbound := ones_le w (v+1)
    by_cases Hzero : ones w (v+1)=0
    · have E:=border_val w n (v+1) Hprof
      rw [Hzero,pow_zero,one_mul,Nat.sub_zero,pow_succ] at E
      rw [Hval] at E
      have Hp : 0 < beta^v := pow_pos (by norm_num [beta]) _
      unfold beta at E Hp
      linarith
    · have E:=positive_proper_counts w n (v+1) 2 ho Hshape.2 Hb.2 (by omega)
      omega
  have K := two_one_overlap_cap w n (v+1) t ho Hshape.2 Hb.2 Hone Ht
  omega

end RiisLowCountCensus
#print axioms RiisLowCountCensus.two_one_overlap_cap
#print axioms RiisLowCountCensus.three_two_overlap_cap
#print axioms RiisLowCountCensus.two_census

