import ZSharp
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G]

theorem z_order_index [IsZGroup G] (nc : ¬IsCyclic G) {a : ℕ} (ha : 0 < a)
    (size : Nat.card G = 2^a * 3) (P : Sylow 2 G) :
    P.1.index = 3 ∧ Nat.card (Sylow 2 G) = 3 := by
  have ev : 2 ∣ Nat.card G := (dvd_pow_self 2 ha.ne').trans
    ((dvd_mul_right _ 3).trans size.symm.dvd)
  have mn := (Nat.minFac_eq_two_iff _).mpr ev
  have cy : IsCyclic P := inferInstance
  let K := (MonoidHom.transferSylow P (cy.normalizer_le_centralizer mn)).ker
  have comp : IsComplement' K P.1 := cy.isComplement' mn
  have dv : P.1.index ∣ 3 := by
    have c := (Nat.prime_two.coprime_iff_not_dvd.mpr P.not_dvd_index).symm.pow_right a
    exact c.dvd_of_dvd_mul_left (P.1.index_dvd_card.trans size.dvd)
  have idx : P.1.index = 3 := by
    rcases (Nat.dvd_prime (by decide : Nat.Prime 3)).mp dv with one|three
    · have all := index_eq_one.mp one
      obtain ⟨x,hx⟩ := P.1.isCyclic_iff_exists_zpowers_eq_top.mp cy
      exact (nc (isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,hx.trans all⟩)).elim
    exact three
  refine ⟨idx,?_⟩
  have ni : ¬Group.IsNilpotent G := fun _ => nc inferInstance
  obtain ⟨r,hr,hn⟩ := moving_sylow ni
  haveI := Fact.mk hr
  have two : r = 2 := by
    by_contra ne
    let R : Sylow r G := default
    obtain ⟨b,cb⟩ := R.isPGroup'.exists_card_eq
    obtain ⟨c,cc⟩ := P.isPGroup'.exists_card_eq
    have cp : (Nat.card R).Coprime K.index := by
      rw [comp.symm.index_eq_card,cb,cc]
      exact Nat.coprime_pow_primes b c hr Nat.prime_two ne
    have sub : R.1 ≤ K := relindex_eq_one.mp
      (Nat.eq_one_of_dvd_coprimes cp (relindex_dvd_card _ _) (relindex_dvd_index_of_normal _ _))
    have ck := comp.index_eq_card.symm.trans idx
    have dv := (card_dvd_of_le sub).trans ck.dvd
    have high := R.dvd_card_of_dvd_card (sylow_lower hr hn).2
    have bound := Nat.le_of_dvd (Nat.card_pos (α := R)) high
    have pr := hr.two_le
    have cr := ((Nat.dvd_prime (by decide : Nat.Prime 3)).mp dv).resolve_left (by omega)
    have eq := eq_of_le_of_card_ge sub (ck.trans cr.symm).le
    have n : R.1.Normal := eq.symm ▸ (inferInstance : K.Normal)
    haveI := Sylow.unique_of_normal R n
    exact hn.ne' Nat.card_unique
  subst r
  exact ((Nat.dvd_prime (by decide : Nat.Prime 3)).mp (P.card_dvd_index.trans idx.dvd)).resolve_left hn.ne'

/-- At all noncyclic Z-groups, excess at most three occurs exactly at orders 3 times 2^a.
    The value there is exactly two. -/
theorem z_classification [IsZGroup G] (nc : ¬IsCyclic G) :
    (delta G ≤ target G + 2 ↔ ∃ a : ℕ, 0 < a ∧ Nat.card G = 2^a * 3) ∧
    (delta G ≤ target G + 2 → delta G = target G + 1) := by
  refine ⟨⟨fun h => ?_,?_⟩,fun h => ((z_low_iff nc).mp h).1⟩
  · obtain ⟨a,ha,sz,_⟩ := ((z_low_iff nc).mp h).2
    exact ⟨a,ha,sz⟩
  rintro ⟨a,ha,sz⟩
  let P : Sylow 2 G := default
  obtain ⟨idx,num⟩ := z_order_index nc ha sz P
  rw [z_index_three P idx num]
  omega
end
end CD
