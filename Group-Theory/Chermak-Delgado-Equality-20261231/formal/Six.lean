import SylowCounts
open CD Subgroup Finset
namespace Solvability
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {H : Subgroup G}

theorem mixed_six {q : ℕ} (hq : q.Prime) (dv : q ∣ Nat.card H.normalizer)
    (prod : Nat.card H * q = 6) (cp : (Nat.card H).Coprime q) :
    ∃ U : Subgroup G, Nat.card U = 6 := by
  haveI := Fact.mk hq
  let A := H.subgroupOf H.normalizer
  have ca : Nat.card A = Nat.card H := Nat.card_congr (subgroupOfEquivOfLe le_normalizer).toEquiv
  haveI : A.Normal := normal_in_normalizer
  obtain ⟨B,cb⟩ := Sylow.exists_subgroup_card_pow_prime q
    (show q^1 ∣ Nat.card H.normalizer by rwa [pow_one])
  rw [pow_one] at cb
  have d : Disjoint A B := co_disjoint (by rw [ca,cb]; exact cp)
  exact ⟨(A ⊔ B).map H.normalizer.subtype,by
    rw [card_map_of_injective H.normalizer.subtype_injective,normal_product_order d,ca,cb,prod]⟩

theorem rel_two {A B : Subgroup G} (le : A ≤ B) (s : Nat.card B = Nat.card A * 2) :
    B ≤ A.normalizer := by
  apply (normal_subgroupOf_iff_le_normalizer le).mp
  apply normal_of_index_eq_two
  have h := (A.subgroupOf B).card_mul_index
  rw [Nat.card_congr (subgroupOfEquivOfLe le).toEquiv,s] at h
  exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h

theorem central_two (h : Nat.card H = 2) : H.normalizer ≤ C H := by
  have cy : IsCyclic H := isCyclic_of_prime_card h
  have dv := card_dvd_of_injective _ (QuotientGroup.kerLift_injective H.normalizerMonoidHom)
  rw [normalizerMonoidHom_ker,← index,← relindex,cy.card_mulAut,h] at dv
  apply relindex_eq_one.mp
  exact Nat.dvd_one.mp (by simpa using dv)

variable [IsSimpleGroup G] (ns : ¬IsSolvable G)
include ns

theorem no_commuting_six (sz : Nat.card G = 60) (h : Nat.card H = 2)
    (dv : 3 ∣ Nat.card H.normalizer) : False := by
  obtain ⟨A,ca⟩ := Sylow.exists_subgroup_card_pow_prime 3
    (show 3^1 ∣ Nat.card H.normalizer from dv)
  let K := A.map H.normalizer.subtype
  have ck : Nat.card K = 3 := (card_map_of_injective H.normalizer.subtype_injective).trans ca
  obtain ⟨P,kp⟩ := (IsPGroup.of_card (show Nat.card K = 3^1 from ck)).exists_le_sylow
  have cp : Nat.card P = 3 := by rw [P.card_eq_multiplicity,sz]; native_decide
  have eq := eq_of_le_of_card_ge kp (by rw [cp,ck])
  have hc : H ≤ C P.1 := le_centralizer_iff.mp
    (eq.ge.trans ((map_subtype_le A).trans (central_two h)))
  haveI : IsCyclic P := isCyclic_of_prime_card cp
  have pc : P.1 ≤ C P.1 := P.1.le_centralizer
  have c2 : 2 ∣ Nat.card (C P.1) := h.symm.dvd.trans (card_dvd_of_le hc)
  have c3 : 3 ∣ Nat.card (C P.1) := cp.symm.dvd.trans (card_dvd_of_le pc)
  have le : C P.1 ≤ P.1.normalizer := c_normalizes le_rfl
  have ct := Nat.pos_of_dvd_of_pos P.1.normalizer.index_dvd_card Nat.card_pos
  have he := P.card_eq_index_normalizer
  have hm : Nat.card (Sylow 3 G) % 3 = 1 := card_sylow_modEq_one 3 G
  have b := lower_le (degree ns (normalizer_small (H := P.1) (by rw [cp]; decide)
    (by rw [cp,sz]; decide))) 19
  rw [sz,← he] at b
  have lo : 5 ≤ Nat.card (Sylow 3 G) := b
  have en := P.1.normalizer.card_mul_index
  rw [sz,← he] at en
  have step : 6 ≤ Nat.card (C P.1) := by have := Nat.card_pos (α := C P.1); omega
  have lt : Nat.card (C P.1) < Nat.card P.1.normalizer := by
    by_contra! ge
    exact transfer ns (by decide) (by rw [sz]; decide) P (eq_of_le_of_card_ge le ge).ge
  have hi : Nat.card (Sylow 3 G) ≤ 8 := by nlinarith
  have dv' : Nat.card (Sylow 3 G) ∣ 60 := Dvd.intro_left _ en
  revert dv' hm
  interval_cases (Nat.card (Sylow 3 G)) <;> decide

theorem order_sixty (sz : Nat.card G = 60) : 15 ≤ number G 2 := by
  let P := (default : Sylow 2 G)
  have cp : Nat.card P = 4 := by rw [P.card_eq_multiplicity,sz]; native_decide
  obtain ⟨A,ca⟩ := Sylow.exists_subgroup_card_pow_prime 2
    (show 2^1 ∣ Nat.card P by rw [cp]; decide)
  let J := A.map P.1.subtype
  have cj : Nat.card J = 2 := (card_map_of_injective P.1.subtype_injective).trans ca
  have pn : P.1 ≤ J.normalizer := rel_two (map_subtype_le _) (by rw [cp,cj])
  have d := index_dvd_of_le pn
  have e := P.1.card_mul_index
  rw [cp,sz] at e
  rw [show P.1.index = 15 by omega] at d
  have b := lower_le (degree ns (normalizer_small (H := J) (by rw [cj]; decide)
    (by rw [cj,sz]; decide))) 19
  rw [sz] at b
  have lo : 5 ≤ J.normalizer.index := b
  have up := Nat.le_of_dvd (by decide : 0 < 15) d
  have either : J.normalizer.index = 5 ∨ J.normalizer.index = 15 := by
    revert d
    interval_cases J.normalizer.index <;> decide
  rcases either with five|fifteen
  · have en := J.normalizer.card_mul_index
    rw [five,sz] at en
    exact (no_commuting_six ns sz cj (by omega)).elim
  rw [← cj,← fifteen]
  exact orbit_bound J

theorem order_168 (sz : Nat.card G = 168) (t : Nat.card (Sylow 3 G) = 7) :
    7 ≤ number G 6 := by
  let P := (default : Sylow 3 G)
  have cp : Nat.card P = 3 := by rw [P.card_eq_multiplicity,sz]; native_decide
  have en := P.1.normalizer.card_mul_index
  rw [← P.card_eq_index_normalizer,t,sz] at en
  obtain ⟨H,h⟩ := mixed_six (H := P.1) Nat.prime_two (by omega) (by rw [cp]) (by rw [cp]; decide)
  have b := lower_le (degree ns (normalizer_small (H := H) (by rw [h]; decide)
    (by rw [h,sz]; decide))) 19
  rw [sz] at b
  rw [← h]
  exact le_trans (show 7 ≤ H.normalizer.index from b) (orbit_bound H)
end
end Solvability
