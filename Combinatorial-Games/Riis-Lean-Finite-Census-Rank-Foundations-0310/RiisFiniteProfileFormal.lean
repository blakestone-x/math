import Mathlib
import RiisLowCountCensusFormal
import RiisThreeOneCensusFormal
import RiisThreeOneProfileFormal
import RiisThreeOnePairFormal
noncomputable section
open Finset Classical
open scoped BigOperators
namespace RiisFiniteProfile
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisKernelIdentity
open RiisLowCountMeans RiisTwoOneProfile RiisThreeOneProfile RiisActualRank
set_option maxHeartbeats 2000000

structure Shape where
  t : Nat
  s : Option Nat
  r : Option Nat
deriving DecidableEq, Repr

def fullAny (n o j : Nat) : Real := if j=n then (16:Real)^o*beta^(n-o) else 0
def profileValue (n o : Nat) (P : Shape) (j : Nat) : Real :=
  pure P.t j+mixed P.s j+component 2 P.r j+fullAny n o j

def candidateData (n o : Nat) (P : Shape) : Prop :=
  let z:=n-o
  2*P.t ≤ z ∧
  (∀ s,P.s=some s→2*P.t ≤ s) ∧
  (o=2→P.r=none ∧ ∀ s,P.s=some s→2*s ≤ z+P.t) ∧
  (o=3→(∀ s,P.s=some s→2*s ≤ z) ∧
      ∀ r,P.r=some r→∃ s,P.s=some s ∧ 2*r=z+s ∧ 3*s ≤ z+2*P.t)

def wordMatches (w : Bits) (n o : Nat) (P : Shape) : Prop :=
  ones w n=o ∧ (o=2 ∨ o=3) ∧
  candidateData n o P ∧ P.t < n ∧
  (∀ s,P.s=some s→ s+1 < n) ∧ (∀ r,P.r=some r→ r+2 < n) ∧
  ∀ j,RiisP16ActualMean.val w n j=profileValue n o P j

theorem matchesTwo (w : Bits) (n : Nat) (ho : ones w n=2) :
    ∃ P,wordMatches w n 2 P := by
  obtain ⟨t,s,H,hcap,hscap⟩:=RiisLowCountCensus.two_census w n ho
  refine ⟨⟨t,s,none⟩,ho,Or.inl rfl,?_,H.1,fun v hv=>(H.2.1 v hv).2,by simp,?_⟩
  · exact ⟨hcap,fun v hv=>(H.2.1 v hv).1,fun _=>⟨rfl,hscap⟩,by omega⟩
  · intro j
    rw [H.2.2 j]
    simp [profileValue,fullWeight,fullAny,component]

theorem matchesThree (w : Bits) (n : Nat) (ho : ones w n=3) :
    ∃ P,wordMatches w n 3 P := by
  obtain ⟨t,s,r,H,Hr⟩:=RiisThreeOneProfile.three_census w n ho
  refine ⟨⟨t,s,r⟩,ho,Or.inr rfl,?_,H.1,fun v hv=>(H.2.2.1 v hv).2.1,fun v hv=>(H.2.2.2.1 v hv).1,?_⟩
  · refine ⟨H.2.1,fun v hv=>(H.2.2.1 v hv).1,by omega,fun _=>⟨fun v hv=>(H.2.2.1 v hv).2.2,?_⟩⟩
    intro v hv
    obtain ⟨u,hu,he,hg⟩:=(H.2.2.2.1 v hv).2
    obtain ⟨u',hu',HC⟩:=Hr v hv
    have Eq:=Option.some.inj (hu.symm.trans hu')
    exact ⟨u,hu,he,by change 3*u≤n-3+2*t;omega⟩
  · intro j
    rw [H.2.2.2.2 j]
    rfl

theorem matches_exponents (w : Bits) (n o : Nat) (P : Shape) (H : wordMatches w n o P) :
    P.t ≤ n-o ∧ (∀ s,P.s=some s → s ≤ n-o) ∧ ∀ r,P.r=some r → r ≤ n-o := by
  have HD:=H.2.2.1
  dsimp only [candidateData] at HD
  refine ⟨by omega,?_,?_⟩
  · intro s hs
    rcases H.2.1 with h|h
    · have E:=(HD.2.2.1 h).2 s hs
      omega
    · have E:=(HD.2.2.2 h).1 s hs
      omega
  · intro r hr
    rcases H.2.1 with h|h
    · have E:=(HD.2.2.1 h).1
      rw [E] at hr
      contradiction
    · obtain ⟨s,hs,E,J⟩:=(HD.2.2.2 h).2 r hr
      have K:=(HD.2.2.2 h).1 s hs
      omega

theorem actual_moment_reindex (w : Bits) (n : Nat) :
    moment (lawOf hp hq w n)=∑ j∈range (n+1),(j:Real)*RiisP16ActualMean.val w n j := by
  unfold moment
  rw [sum_range_succ']
  simp only [Nat.cast_zero,zero_mul,add_zero]
  rw [←sum_range_reflect]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  have hd : n-1-i < n := by omega
  rw [←RiisCatalogActual.val_h w n (n-1-i) hd,show n-(n-1-i)=i+1 by omega]

 theorem geom_moment (t : Nat) : ∑ j∈range (t+1),(j:Real)*beta^j=
    240+16*((t:Real)-15)*beta^t := by
  induction t with
  | zero => norm_num
  | succ t ih =>
    rw [show t+1+1=t+1+1 by rfl,sum_range_succ,ih,pow_succ]
    push_cast
    unfold beta
    try ring

theorem pure_moment (t N : Nat) (ht : t ≤ N) :
    ∑ j∈range (N+1),(j:Real)*pure t j=240+16*((t:Real)-15)*beta^t := by
  have E : (∑ j∈range (N+1),(j:Real)*pure t j)=∑ j∈range (t+1),(j:Real)*pure t j := by
    symm
    apply sum_subset (range_mono (by omega))
    intro j hj hnot
    have Hnot : ¬ j < t+1 := fun H=>hnot (mem_range.mpr H)
    simp [RiisTwoOneProfile.pure,show ¬j ≤ t by omega]
  rw [E,←geom_moment]
  apply sum_congr rfl
  intro j hj
  by_cases H : j=0
  · simp [H]
  · have Hj:=mem_range.mp hj
    rw [RiisTwoOneProfile.pure,if_pos ⟨by omega,by omega⟩]

def weightedTerm (k : Nat) (s : Option Nat) : Real :=
  match s with | none => 0 | some v => ((v+k:Nat):Real)*beta^v

theorem component_moment (k N : Nat) (s : Option Nat) (H : ∀ v,s=some v→v+k ≤ N) :
    ∑ j∈range (N+1),(j:Real)*component k s j=(16:Real)^k*weightedTerm k s := by
  cases s with
  | none => simp [component,weightedTerm]
  | some v =>
    unfold component weightedTerm
    rw [sum_eq_single (v+k)]
    · simp
      ring
    · intro j hj hne
      simp [hne]
    · intro Hnot
      exact False.elim (Hnot (mem_range.mpr (by have := H v rfl;omega)))

theorem full_moment (n o : Nat) :
    ∑ j∈range (n+1),(j:Real)*fullAny n o j=(n:Real)*((16:Real)^o*beta^(n-o)) := by
  unfold fullAny
  rw [sum_eq_single n]
  · simp
  · intro j hj hne
    simp [hne]
  · intro H
    exact False.elim (H (mem_range.mpr (by omega)))

theorem full_sum (n o : Nat) :
    ∑ j∈range (n+1),fullAny n o j=(16:Real)^o*beta^(n-o) := by
  unfold fullAny
  rw [sum_eq_single n]
  · simp
  · intro j hj hne
    simp [hne]
  · intro H
    exact False.elim (H (mem_range.mpr (by omega)))

theorem actual_mean_shape (w : Bits) (n o : Nat) (P : Shape) (H : wordMatches w n o P) :
    mean (lawOf hp hq w n)=(16:Real)^o*beta^(n-o)+16*(beta^P.t-1)+
      16*RiisSparseUnscaled.term P.s+256*RiisSparseUnscaled.term P.r := by
  rw [RiisTwoOnePair.mean_reindex]
  simp_rw [H.2.2.2.2.2.2,profileValue,sum_add_distrib]
  rw [pure_sum P.t n H.2.2.2.1.le,mixed_sum P.s n (fun v hv=>(H.2.2.2.2.1 v hv).le),
    RiisTwoOnePair.powTerm_eq_term,RiisThreeOnePair.component_sum P.r 2 n (fun v hv=>(H.2.2.2.2.2.1 v hv).le),full_sum]
  norm_num
  ring

theorem actual_moment_shape (w : Bits) (n o : Nat) (P : Shape) (H : wordMatches w n o P) :
    moment (lawOf hp hq w n)=(n:Real)*((16:Real)^o*beta^(n-o))+
       (240+16*((P.t:Real)-15)*beta^P.t)+16*weightedTerm 1 P.s+256*weightedTerm 2 P.r := by
  rw [actual_moment_reindex]
  simp_rw [H.2.2.2.2.2.2,profileValue,mul_add,sum_add_distrib]
  rw [pure_moment P.t n H.2.2.2.1.le]
  simp_rw [mixed_component]
  rw [component_moment 1 n P.s (fun v hv=>(H.2.2.2.2.1 v hv).le),
    component_moment 2 n P.r (fun v hv=>(H.2.2.2.2.2.1 v hv).le),full_moment]
  norm_num
  ring

end RiisFiniteProfile
#print axioms RiisFiniteProfile.actual_mean_shape
#print axioms RiisFiniteProfile.actual_moment_shape

