import Assembly

open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {N U : Subgroup G}

/-- The inside and outside counts are combined before invoking the
    quotient inequality. A single prime-order image is reserved. -/
theorem Envelope.lost_center (en : Envelope N) (mu : Maximal U)
    (lost : ¬N ⊓ C N ≤ U) : target G ≤ delta G := by
  haveI := en.2.1
  haveI := en.2.2.1
  obtain ⟨p,b,B,L,hp,nb,bn,cb,co,bl,cl,nc⟩ := center_extension en.1 mu lost
  haveI := Fact.mk hp
  obtain ⟨T,lp⟩ := (IsPGroup.of_card cl).exists_le_sylow
  obtain ⟨R,rn,nr,nil,sr⟩ := normal_hall N p
  obtain ⟨_,nt⟩ := component_card hp bn cb co sr
  obtain ⟨a,ct⟩ := T.isPGroup'.exists_card_eq
  have rp : (Nat.card T).Coprime (Nat.card R) := by
    rw [ct,sr]
    exact (clean_spec Nat.card_pos p).2.1.symm.pow_left _
  have cut : T.1 ⊓ N ≤ B := by
    apply hall_absorb (show (B.subgroupOf N).Normal from inferInstance)
      (inf_le_right : T.1 ⊓ N ≤ N)
    apply Nat.Coprime.of_dvd_right (card_dvd_of_le (show T.1 ⊓ N ≤ T.1 from inf_le_left))
    rw [ct]
    exact (hp.coprime_iff_not_dvd.mpr co).symm.pow_right _
  have ip := main_image bn bl lp cut cb cl hp
  have low := combined_lower hp bn rn cb bl cl nc T lp rp nt
  have high := separated_omissions en hp T.isPGroup' rn cut rp ip
  exact (rest_weight hp sr _ ip).trans ((Nat.add_le_add_right low _).trans high)

/-- Every nonnilpotent finite group satisfies the bound. -/
theorem nonnilpotent_complete (nn : ¬Group.IsNilpotent G) : Bound G := by
  by_cases few : (cyclicMax G).card ≤ 2
  · exact two_cyclic_max G few
  obtain ⟨N,en⟩ := envelope_of_many (G := G) (by omega)
  haveI := en.2.1
  haveI := en.2.2.1
  by_cases q : Quaternion N
  · exact en.quaternion nn q
  by_cases keep : ∀ U : Subgroup G, U ≤ N → Maximal U → N ⊓ C N ≤ U
  · have a := restriction_count en.1 keep
    have b := nilpotent_complete N q
    have c := en.estimate nn
    unfold Bound at b ⊢
    omega
  push_neg at keep
  obtain ⟨V,_,mv,h⟩ := keep
  exact (en.lost_center mv h).trans (Nat.le_succ _)

theorem bound_complete (G : Type) [Group G] [Finite G] (nq : ¬ Quaternion G) :
    Bound G := by
  by_cases n : Group.IsNilpotent G
  · exact nilpotent_complete G nq
  exact nonnilpotent_complete n

universe u v

/-- The quaternion group of order eight is the only exception,
    including among groups of order eight. -/
theorem divisor_bound_iff (X : Type u) [Group X] [Finite X] :
    (Nat.card X).divisors.card - 1 ≤ delta X ↔ ¬ Nonempty (X ≃* QuaternionGroup 2) := by
  change target X - 1 ≤ delta X ↔ ¬ Nonempty (X ≃* Q)
  rw [Nat.sub_le_iff_le_add]
  constructor
  · rintro h ⟨e⟩
    rw [target_iso e,delta_iso e,target_Q,Eight.delta_Q] at h
    omega
  intro nq
  suffices resize : ∀ (Y : Type) [Finite Y], (Y ≃ X) → target X ≤ delta X + 1 from
    resize (Fin (Nat.card X)) (Finite.equivFin X).symm
  intro Y _ e
  letI := e.group
  let f : Y ≃* X := e.mulEquiv
  rw [← target_iso f,← delta_iso f]
  exact bound_complete Y (fun ⟨g⟩ => nq ⟨f.symm.trans g⟩)

/-- Burrell–Cocke–McCulloch, Question 1, in the divisor formulation. -/
theorem question_one (X : Type u) [Group X] [Finite X] (hne : Nat.card X ≠ 8) :
    (Nat.card X).divisors.card - 1 ≤ delta X :=
  (divisor_bound_iff X).mpr fun ⟨e⟩ => hne ((Nat.card_congr e.toEquiv).trans Eight.card_Q)

/-- Direct comparison with any cyclic group of the same order. -/
theorem cyclic_minimum (X : Type u) (Y : Type v) [Group X] [Group Y] [Finite X] [Finite Y]
    [IsCyclic Y] (size : Nat.card X = Nat.card Y) (hne : Nat.card X ≠ 8) :
    delta Y ≤ delta X := by
  have h := question_one X hne
  have k := cyclic_count Y
  change target X - 1 ≤ delta X at h
  unfold target at h k
  rw [size,← k] at h
  omega

end
end CD
