import Restriction
open Subgroup
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p : ℕ} {H K : Subgroup G}

theorem maximizing_product (h : Maximal H) (k : Maximal K) :
    Nat.card H * Nat.card K = Nat.card ↥(H ⊓ K) * Nat.card ↥(H ⊔ K) := by
  have hi := (subgroup_ineq (C H) (C K)).trans
    (Nat.mul_le_mul_left _ (card_le_of_le (central_meet H K)))
  rw [← central_join] at hi
  have eq := Nat.mul_le_mul (h (H ⊓ K)) (k (H ⊔ K))
  change Nat.card ↥(H ⊓ K) * Nat.card (C (H ⊓ K)) *
    (Nat.card ↥(H ⊔ K) * Nat.card (C (H ⊔ K))) ≤
    Nat.card H * Nat.card (C H) * (Nat.card K * Nat.card (C K)) at eq
  rw [mul_mul_mul_comm, mul_mul_mul_comm (Nat.card H),
    mul_comm (Nat.card (C (H ⊓ K)))] at eq
  exact le_antisymm (subgroup_ineq H K) (Nat.le_of_mul_le_mul_right
    ((Nat.mul_le_mul_left _ hi).trans eq) (Nat.mul_pos Nat.card_pos Nat.card_pos))

theorem join_prime (hp : p.Prime) (ph : IsPGroup p H) (pk : IsPGroup p K)
    (h : Maximal H) (k : Maximal K) : IsPGroup p ↥(H ⊔ K) := by
  haveI := Fact.mk hp
  obtain ⟨a,ha⟩ := ph.exists_card_eq
  obtain ⟨b,hb⟩ := pk.exists_card_eq
  have hd : Nat.card ↥(H ⊔ K) ∣ p^(a+b) := by
    rw [pow_add,← ha,← hb,maximizing_product h k]
    exact dvd_mul_left _ _
  obtain ⟨n,_,hn⟩ := (Nat.dvd_prime_pow hp).mp hd
  exact IsPGroup.of_card hn

/-- A maximizing p-subgroup lies in a characteristic maximizing p-subgroup. -/
theorem characteristic_envelope (hp : p.Prime) (ph : IsPGroup p H) (h : Maximal H) :
    ∃ D : Subgroup G, H ≤ D ∧ IsPGroup p D ∧ Maximal D ∧
        ∀ e : G ≃* G, e.mapSubgroup D = D := by
  haveI := Fact.mk hp
  letI := Fintype.ofFinite (Subgroup G)
  let S := (Finset.univ : Finset (Subgroup G)).filter (fun U : Subgroup G => IsPGroup p U ∧ Maximal U)
  have ne : S.Nonempty := ⟨H,Finset.mem_filter.mpr ⟨Finset.mem_univ H,ph,h⟩⟩
  obtain ⟨D,hd,hi⟩ := S.exists_max_image (fun K => Nat.card K) ne
  obtain ⟨pd,md⟩ := (Finset.mem_filter.mp hd).2
  have whole (U : Subgroup G) (pu : IsPGroup p U) (mu : Maximal U) : U ≤ D := by
    have hu : D ⊔ U ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      join_prime hp pd pu md mu,(max_lattice md mu).2⟩
    have eq : D = D ⊔ U := eq_of_le_of_card_ge le_sup_left (hi _ hu)
    exact le_sup_right.trans eq.ge
  refine ⟨D,whole H ph h,pd,md,fun e => ?_⟩
  have iso : Nat.card (e.mapSubgroup D) = Nat.card D :=
    Nat.card_congr (e.subgroupMap D).symm.toEquiv
  obtain ⟨a,ha⟩ := pd.exists_card_eq
  have pu := IsPGroup.of_card (iso.trans ha)
  exact eq_of_le_of_card_ge (whole _ pu ((max_iso e D).mp md)) iso.ge

theorem inside_all_sylows (hp : p.Prime) (ph : IsPGroup p H) (h : Maximal H)
    (P : Sylow p G) : H ≤ P.1 := by
  haveI := Fact.mk hp
  obtain ⟨D,hd,pd,_,fix⟩ := characteristic_envelope hp ph h
  obtain ⟨R,dr⟩ := pd.exists_le_sylow
  obtain ⟨x,rfl⟩ := MulAction.exists_smul_eq G R P
  apply hd.trans
  have le := Subgroup.map_mono (f := (MulAut.conj x).toMonoidHom) dr
  change (MulAut.conj x).mapSubgroup D ≤ (x • R : Sylow p G).1 at le
  rwa [fix] at le

theorem sylow_count (G : Type) [Group G] [Finite G] (hp : p.Prime)
    (nonuniq : 1 < Nat.card (Sylow p G)) : Nat.card (Sylow p G) ≤ delta G := by
  haveI := Fact.mk hp
  have om (P : Sylow p G) : ¬Maximal P.1 := by
    intro h
    have sub (R : Sylow p G) : P = R :=
      Sylow.ext (P.is_maximal' R.isPGroup' (inside_all_sylows hp P.isPGroup' h R)).symm
    haveI : Subsingleton (Sylow p G) := ⟨fun R T => (sub R).symm.trans (sub T)⟩
    exact nonuniq.ne' Nat.card_unique
  exact Nat.card_le_card_of_injective
    (fun P : Sylow p G => (⟨P.1,om P⟩ : {K : Subgroup G // ¬Maximal K}))
    (fun _ _ eq => Sylow.ext (congrArg Subtype.val eq))

/-- Count omitted nonidentity prime-power subgroups for all primes at once. -/
def outside (G : Type) [Group G] [Finite G] (p : ℕ) : Finset (Subgroup G) :=
  letI := Fintype.ofFinite (Subgroup G)
  Finset.univ.filter fun H : Subgroup G => IsPGroup p H ∧ ∃ P : Sylow p G, ¬H ≤ P.1

theorem outside_count (G : Type) [Group G] [Finite G]
    (S : Finset ℕ) (primes : ∀ p ∈ S, Nat.Prime p) :
    (∑ p ∈ S, (outside G p).card) ≤ delta G := by
  have mem (p : ℕ) (U : Subgroup G) : U ∈ outside G p ↔
      IsPGroup p U ∧ ∃ P : Sylow p G, ¬U ≤ P.1 := by simp [outside]
  have dis : (S : Set ℕ).PairwiseDisjoint (outside G) := by
    intro p ps q qs ne
    haveI := Fact.mk (primes p ps)
    haveI := Fact.mk (primes q qs)
    apply Finset.disjoint_left.mpr
    intro U up uq
    obtain ⟨pu,P,mis⟩ := (mem p U).mp up
    have dn := IsPGroup.disjoint_of_ne p q ne U U pu ((mem q U).mp uq).1
    have eq : U = ⊥ := disjoint_self.mp dn
    exact mis (eq ▸ bot_le)
  rw [← Finset.card_biUnion dis,← misses_top]
  apply Finset.card_le_card
  intro U hu
  obtain ⟨p,ps,h⟩ := Finset.mem_biUnion.mp hu
  obtain ⟨pu,P,mis⟩ := (mem p U).mp h
  exact mem_misses.mpr ⟨le_top,fun mx => mis (inside_all_sylows (primes p ps) pu mx P)⟩

theorem bound_from_outside (G : Type) [Group G] [Finite G]
    (S : Finset ℕ) (primes : ∀ p ∈ S, Nat.Prime p)
    (budget : target G ≤ (∑ p ∈ S, (outside G p).card) + 1) : Bound G :=
  budget.trans (Nat.succ_le_succ (outside_count G S primes))
end
end CD
