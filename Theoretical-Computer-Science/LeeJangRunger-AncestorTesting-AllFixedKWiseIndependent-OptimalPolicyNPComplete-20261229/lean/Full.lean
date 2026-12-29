import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Sum
open Finset
namespace MobiusMoments
variable {I : Type*} [DecidableEq I]

def signedMass (H S : Finset I) : ℤ := if S⊆H then (-1)^(H.card-S.card) else 0

theorem interval_complement (H U : Finset I) (hU : U⊆H) :
    (∑ S ∈ H.powerset.filter (fun S => U⊆S), (-1:ℤ)^(H.card-S.card)) =
      ∑ T ∈ (H\U).powerset, (-1:ℤ)^T.card := by
  apply Finset.sum_bij' (fun S _ => H\S) (fun T _ => H\T)
  · intro S hS
    obtain ⟨hSH,hUS⟩ := Finset.mem_filter.mp hS
    apply Finset.mem_powerset.mpr
    intro x hx
    obtain ⟨hxH,hxS⟩ := Finset.mem_sdiff.mp hx
    exact Finset.mem_sdiff.mpr ⟨hxH,fun hxU => hxS (hUS hxU)⟩
  · intro T hT
    have hT' := Finset.mem_powerset.mp hT
    refine Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr Finset.sdiff_subset,?_⟩
    intro x hx
    exact Finset.mem_sdiff.mpr ⟨hU hx,fun ht => (Finset.mem_sdiff.mp (hT' ht)).2 hx⟩
  · intro S hS
    exact Finset.sdiff_sdiff_eq_self (Finset.mem_powerset.mp (Finset.mem_filter.mp hS).1)
  · intro T hT
    exact Finset.sdiff_sdiff_eq_self ((Finset.mem_powerset.mp hT).trans Finset.sdiff_subset)
  · intro S hS
    have hSH := Finset.mem_powerset.mp (Finset.mem_filter.mp hS).1
    rw [Finset.card_sdiff,Finset.inter_eq_left.mpr hSH]

theorem moment_kernel (H U J : Finset I) (hH : H⊆J) :
    (∑ S ∈ J.powerset, if U⊆S then signedMass H S else 0) =
      if U=H then 1 else 0 := by
  classical
  rw [← Finset.sum_filter]
  have hsubset : (H.powerset.filter (fun S => U⊆S))⊆
      (J.powerset.filter (fun S => U⊆S)) := by
    intro S hS
    obtain ⟨hSH,hUS⟩ := Finset.mem_filter.mp hS
    exact Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr ((Finset.mem_powerset.mp hSH).trans hH),hUS⟩
  rw [← Finset.sum_subset hsubset (fun S hS hn => by
    have hnot : ¬S⊆H := fun h => hn (Finset.mem_filter.mpr
      ⟨Finset.mem_powerset.mpr h,(Finset.mem_filter.mp hS).2⟩)
    simp [signedMass,hnot])]
  have he : ∑ S ∈ H.powerset.filter (fun S => U⊆S), signedMass H S =
      ∑ S ∈ H.powerset.filter (fun S => U⊆S), (-1:ℤ)^(H.card-S.card) := by
    apply Finset.sum_congr rfl
    intro S hS
    simp [signedMass,Finset.mem_powerset.mp (Finset.mem_filter.mp hS).1]
  rw [he]
  by_cases hU : U⊆H
  · rw [interval_complement H U hU,Finset.sum_powerset_neg_one_pow_card]
    by_cases heq : U=H
    · subst U; simp
    · have hn : ¬H⊆U := fun h => heq (Finset.Subset.antisymm hU h)
      simp [Finset.sdiff_eq_empty_iff_subset,hn,heq]
  · have he' : H.powerset.filter (fun S => U⊆S)=∅ :=
      Finset.filter_eq_empty_iff.mpr (fun S hS hUS => hU (hUS.trans (Finset.mem_powerset.mp hS)))
    have hne : U≠H := fun h => hU (h ▸ Finset.Subset.rfl)
    simp [he',hne]

def baseline (J : Finset I) (r : ℕ) (p : ℚ) (S : Finset I) : ℚ :=
  ∑ T ∈ J.powerset, (if T.card≤r then p^T.card else 0)*(signedMass T S:ℚ)

theorem baseline_moment (J U : Finset I) (r : ℕ) (p : ℚ)
    (hU : U⊆J) (hr : U.card≤r) :
    ∑ S ∈ J.powerset, (if U⊆S then baseline J r p S else 0)=p^U.card := by
  classical
  have he : ∀ S : Finset I, (if U⊆S then baseline J r p S else 0)=
      ∑ T ∈ J.powerset, (if T.card≤r then p^T.card else 0)*
        (if U⊆S then (signedMass T S:ℚ) else 0) := by
    intro S
    by_cases h : U⊆S <;> simp [h,baseline]
  simp_rw [he]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum]
  have hk : ∀ T∈J.powerset,
      (∑ S ∈ J.powerset, if U⊆S then (signedMass T S:ℚ) else 0) =
      if U=T then 1 else 0 := by
    intro T hT
    exact_mod_cast moment_kernel T U J (Finset.mem_powerset.mp hT)
  apply Eq.trans (Finset.sum_congr rfl (fun T ht => by rw [hk T ht]))
  simp_rw [mul_ite,mul_one,mul_zero]
  rw [Finset.sum_ite_eq]
  simp [Finset.mem_powerset.mpr hU,hr]

theorem perturbed_moment (J U : Finset I) (r : ℕ) (p θ : ℚ)
    (H : Finset (Finset I)) (hH : ∀ T∈H,T⊆J ∧ r<T.card)
    (hU : U⊆J) (hr : U.card≤r) :
    ∑ S ∈ J.powerset, (if U⊆S then
      baseline J r p S+θ*(∑ T∈H,(signedMass T S:ℚ)) else 0)=p^U.card := by
  classical
  have he : ∀ S : Finset I, (if U⊆S then
      baseline J r p S+θ*(∑ T∈H,(signedMass T S:ℚ)) else 0)=
      (if U⊆S then baseline J r p S else 0) +
        θ*(∑ T∈H,if U⊆S then (signedMass T S:ℚ) else 0) := by
    intro S
    by_cases h : U⊆S <;> simp [h]
  simp_rw [he]
  rw [Finset.sum_add_distrib,baseline_moment J U r p hU hr,← Finset.mul_sum,Finset.sum_comm]
  have hk : ∀ T∈H, (∑ S ∈ J.powerset, if U⊆S then (signedMass T S:ℚ) else 0)=0 := by
    intro T ht
    have hh := hH T ht
    have hne : U≠T := fun he => by rw [← he] at hh; omega
    have h := moment_kernel T U J hh.1
    rw [if_neg hne] at h
    exact_mod_cast h
  rw [Finset.sum_eq_zero hk,mul_zero,add_zero]

theorem signed_odd (H S : Finset I) (hH : Odd H.card) (hs : S⊆H) :
    signedMass H S = -(-1:ℤ)^S.card := by
  rw [signedMass,if_pos hs]
  have hc := Finset.card_le_card hs
  have he : (H.card-S.card)+S.card=H.card := Nat.sub_add_cancel hc
  have hp : (-1:ℤ)^(H.card-S.card)*(-1)^S.card= -1 := by
    rw [← pow_add,he,hH.neg_one_pow]
  have hh : (-1:ℤ)^S.card*(-1)^S.card=1 := by
    rw [← pow_add,← two_mul,pow_mul]
    norm_num
  calc
    _ = (-1:ℤ)^(H.card-S.card)*((-1)^S.card*(-1)^S.card) := by rw [hh,mul_one]
    _ = -(-1:ℤ)^S.card := by rw [← mul_assoc,hp,neg_one_mul]

def firstHit (m : ℕ) (π : I → ℕ) (S : Finset I) : ℤ :=
  ∑ t ∈ Finset.range m, if ∀ i∈S, t<π i then 1 else 0

theorem tail_sum (H : Finset I) (hH : Odd H.card) (π : I → ℕ) (t : ℕ) :
    ∑ S∈H.powerset, signedMass H S*(if ∀ i∈S,t<π i then 1 else 0) =
      if H.filter (fun i => t<π i)=∅ then -1 else 0 := by
  classical
  let J := H.filter (fun i => t<π i)
  have he : H.powerset.filter (fun S => ∀ i∈S,t<π i)=J.powerset := by
    ext S
    simp only [Finset.mem_filter,Finset.mem_powerset]
    exact ⟨fun ⟨h1,h2⟩ i hi => Finset.mem_filter.mpr ⟨h1 hi,h2 i hi⟩,
      fun h => ⟨fun i hi => (Finset.mem_filter.mp (h hi)).1,fun i hi => (Finset.mem_filter.mp (h hi)).2⟩⟩
  simp_rw [mul_ite,mul_one,mul_zero]
  rw [← Finset.sum_filter,he]
  have hsign : ∑ S∈J.powerset,signedMass H S = -(∑ S∈J.powerset,(-1:ℤ)^S.card) := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro S hS
    exact signed_odd H S hH ((Finset.mem_powerset.mp hS).trans (Finset.filter_subset _ _))
  rw [hsign,Finset.sum_powerset_neg_one_pow_card]
  change -(if J=∅ then (1:ℤ) else 0) = if J=∅ then (-1:ℤ) else 0
  split_ifs <;> norm_num

theorem maximum_hit_identity (H : Finset I) (hH : Odd H.card) (hNE : H.Nonempty)
    (m : ℕ) (π : I → ℕ) (hπ : ∀ i∈H,π i≤m) :
    let a := (H.image π).max' (hNE.image π)
    (∑ S∈H.powerset,signedMass H S*firstHit m π S) = (a:ℤ)-(m:ℤ) := by
  classical
  let a := (H.image π).max' (hNE.image π)
  change (∑ S∈H.powerset,signedMass H S*firstHit m π S)=(a:ℤ)-(m:ℤ)
  have ha : a≤m := by
    obtain ⟨i,hi,he⟩ := Finset.mem_image.mp (Finset.max'_mem (H.image π) (hNE.image π))
    change π i=a at he
    exact he ▸ hπ i hi
  unfold firstHit
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [tail_sum H hH π]
  have he : ∀ t : ℕ,H.filter (fun i => t<π i)=∅ ↔ a≤t := by
    intro t
    rw [Finset.filter_eq_empty_iff]
    constructor
    · intro h
      obtain ⟨i,hi,he⟩ := Finset.mem_image.mp (Finset.max'_mem (H.image π) (hNE.image π))
      have h' := not_lt.mp (h hi)
      change π i=a at he
      exact he ▸ h'
    · intro ht i hi
      exact not_lt.mpr ((Finset.le_max' (H.image π) _ (Finset.mem_image_of_mem π hi)).trans ht)
  have he' : ∑ t ∈ Finset.range m, (if H.filter (fun i => t<π i)=∅ then (-1:ℤ) else 0)=
      ∑ t ∈ Finset.range m, (if a≤t then (-1:ℤ) else 0) := by
    apply Finset.sum_congr rfl
    intro t _
    simp [he t]
  rw [he',← Finset.sum_filter]
  have hset : (Finset.range m).filter (fun t => a≤t)=Finset.Ico a m := by
    ext t
    simp [and_comm]
  rw [hset,Finset.sum_const,Nat.card_Ico,nsmul_eq_mul,Nat.cast_sub ha]
  ring

omit [DecidableEq I] in
theorem firstHit_empty (m : ℕ) (π : I → ℕ) : firstHit m π ∅=(m:ℤ) := by
  simp [firstHit]

omit [DecidableEq I] in
theorem firstHit_nonempty (m : ℕ) (π : I → ℕ) (S : Finset I) (hNE : S.Nonempty)
    (hπ : ∀ i∈S, π i≤m) :
    firstHit m π S = ((S.image π).min' (hNE.image π):ℤ) := by
  classical
  let a := (S.image π).min' (hNE.image π)
  change firstHit m π S=(a:ℤ)
  have ha : a≤m := by
    obtain ⟨i,hi,he⟩ := Finset.mem_image.mp (Finset.min'_mem (S.image π) (hNE.image π))
    change π i=a at he
    exact he ▸ hπ i hi
  have he : ∀ t : ℕ, (∀ i∈S,t<π i) ↔ t<a := by
    intro t
    constructor
    · intro h
      obtain ⟨i,hi,he⟩ := Finset.mem_image.mp (Finset.min'_mem (S.image π) (hNE.image π))
      change π i=a at he
      exact he ▸ h i hi
    · intro h i hi
      exact h.trans_le (Finset.min'_le (S.image π) _ (Finset.mem_image_of_mem π hi))
  unfold firstHit
  rw [← Finset.sum_filter]
  have hf : (Finset.range m).filter (fun t => ∀ i∈S,t<π i)=Finset.range a := by
    ext t
    simp only [Finset.mem_filter,Finset.mem_range,he]
    omega
  rw [hf]
  simp

theorem signed_binomial (Z : Finset I) (p : ℚ) :
    ∑ W∈Z.powerset,(-p)^W.card=(1-p)^Z.card := by
  induction Z using Finset.induction_on with
  | empty => simp
  | @insert a Z ha ih =>
    rw [Finset.sum_powerset_insert ha,ih,Finset.card_insert_of_notMem ha,pow_succ]
    have he : ∑ W∈Z.powerset,(-p)^(insert a W).card =
        (-p)*(∑ W∈Z.powerset,(-p)^W.card) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro W hW
      have h : a∉W := fun hm => ha ((Finset.mem_powerset.mp hW) hm)
      rw [Finset.card_insert_of_notMem h,pow_succ']
    rw [he,ih]
    ring

theorem absence_kernel (Z S : Finset I) :
    ∑ W∈Z.powerset, (if W⊆S then (-1:ℤ)^W.card else 0) =
      if Disjoint Z S then 1 else 0 := by
  classical
  rw [← Finset.sum_filter]
  have he : Z.powerset.filter (fun W => W⊆S)=(Z∩S).powerset := by
    ext W
    simp only [Finset.mem_filter,Finset.mem_powerset]
    exact ⟨fun h => Finset.subset_inter h.1 h.2,fun h => ⟨h.trans Finset.inter_subset_left,h.trans Finset.inter_subset_right⟩⟩
  rw [he,Finset.sum_powerset_neg_one_pow_card]
  by_cases hd : Disjoint Z S
  · simp [Finset.disjoint_iff_inter_eq_empty.mp hd,hd]
  · have hn : Z∩S≠∅ := fun h => hd (Finset.disjoint_iff_inter_eq_empty.mpr h)
    simp [hn,hd]

theorem all_joint_moments (J P Z : Finset I) (r : ℕ) (p : ℚ)
    (weight : Finset I→ℚ)
    (hP : P⊆J) (hZ : Z⊆J) (hd : Disjoint P Z) (hr : P.card+Z.card≤r)
    (hm : ∀ U⊆J,U.card≤r →
      ∑ S∈J.powerset,(if U⊆S then weight S else 0)=p^U.card) :
    ∑ S∈J.powerset,(if P⊆S ∧ Disjoint Z S then weight S else 0) =
      p^P.card*(1-p)^Z.card := by
  classical
  have he : ∀ S : Finset I,
      (if P⊆S ∧ Disjoint Z S then weight S else 0)=
        ∑ W∈Z.powerset,(-1:ℚ)^W.card*(if P∪W⊆S then weight S else 0) := by
    intro S
    have hA : (∑ W∈Z.powerset,if W⊆S then (-1:ℚ)^W.card else 0) =
        if Disjoint Z S then 1 else 0 := by exact_mod_cast absence_kernel Z S
    by_cases hp : P⊆S
    · have heq : ∀ W : Finset I,(-1:ℚ)^W.card*(if P∪W⊆S then weight S else 0)=
          (if W⊆S then (-1:ℚ)^W.card else 0)*weight S := by
        intro W
        by_cases hw : W⊆S <;> simp [Finset.union_subset_iff,hp,hw]
      simp_rw [heq,← Finset.sum_mul,hA]
      simp [hp,ite_mul]
    · simp [Finset.union_subset_iff,hp]
  simp_rw [he]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum]
  have heq : ∀ W∈Z.powerset,
      ∑ S∈J.powerset,(if P∪W⊆S then weight S else 0)=p^(P.card+W.card) := by
    intro W hW
    have hWZ := Finset.mem_powerset.mp hW
    have hd' := hd.mono_right hWZ
    have hcard := Finset.card_union_of_disjoint hd'
    have hh : (P∪W).card≤r := by rw [hcard]; exact (Nat.add_le_add_left (Finset.card_le_card hWZ) _).trans hr
    rw [hm _ (Finset.union_subset hP (hWZ.trans hZ)) hh,hcard]
  calc
    _ = ∑ W∈Z.powerset,(-1:ℚ)^W.card*p^(P.card+W.card) :=
      Finset.sum_congr rfl (fun W hW=>by rw [heq W hW])
    _ = p^P.card*∑ W∈Z.powerset,(-p)^W.card := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro W _
      rw [pow_add,neg_pow]
      ring
    _ = _ := by rw [signed_binomial]

end MobiusMoments
#print axioms MobiusMoments.interval_complement
#print axioms MobiusMoments.moment_kernel
#print axioms MobiusMoments.baseline_moment
#print axioms MobiusMoments.perturbed_moment
#print axioms MobiusMoments.signed_odd
#print axioms MobiusMoments.tail_sum
#print axioms MobiusMoments.maximum_hit_identity
#print axioms MobiusMoments.firstHit_empty
#print axioms MobiusMoments.firstHit_nonempty
#print axioms MobiusMoments.signed_binomial
#print axioms MobiusMoments.absence_kernel
#print axioms MobiusMoments.all_joint_moments
