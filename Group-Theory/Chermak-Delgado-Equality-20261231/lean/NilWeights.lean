import Weights
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {A B G : Type} [Group A] [Group B] [Group G] [Finite A] [Finite B] [Finite G]

@[simp] theorem mem_cycDiv (U : Subgroup G) (d : ℕ) :
    U ∈ cycDiv G d ↔ IsCyclic U ∧ Nat.card U ∣ d := by
  simp [cycDiv]

theorem cycDiv_prod (cp : (Nat.card A).Coprime (Nat.card B)) (e : (A × B) ≃* G)
    (i j : ℕ) :
    (cycDiv A i).card * (cycDiv B j).card ≤ (cycDiv G (i*j)).card := by
  rw [← card_product]
  apply card_le_card_of_injOn (fun x => e.mapSubgroup (prodEquiv cp x))
  · rintro ⟨U,V⟩ h
    obtain ⟨hu,hv⟩ := mem_product.mp h
    obtain ⟨cu,du⟩ := (mem_cycDiv _ _).mp hu
    obtain ⟨cv,dv⟩ := (mem_cycDiv _ _).mp hv
    apply (mem_cycDiv _ _).mpr
    have cy : IsCyclic (U.prod V) := (cyclic_iso (U.prodEquiv V)).mpr
      (cyclic_prod ((cp.of_dvd_left U.card_subgroup_dvd_card).of_dvd_right V.card_subgroup_dvd_card))
    refine ⟨(cyclic_iso (e.subgroupMap (U.prod V))).mp cy,?_⟩
    have eq : Nat.card (e.mapSubgroup (U.prod V)) = Nat.card (U.prod V) :=
      Nat.card_congr (e.subgroupMap (U.prod V)).symm.toEquiv
    change Nat.card (e.mapSubgroup (U.prod V)) ∣ i*j
    rw [eq,card_prod_sub]
    exact Nat.mul_dvd_mul du dv
  exact fun _ _ _ _ h => (prodEquiv cp).injective (e.mapSubgroup.injective h)

theorem full_cycDiv (G : Type) [Group G] [Finite G] :
    cycDiv G (Nat.card G) = cyclics (⊤ : Subgroup G) := by
  ext U
  simp [U.card_subgroup_dvd_card]

def SharpEnough (G : Type) [Group G] [Finite G] :=
  Enough G ∧ (¬IsCyclic G → target G < (cyclics (⊤ : Subgroup G)).card)

theorem sharp_prime {p a : ℕ} (hp : p.Prime) (size : Nat.card A = p^a) : SharpEnough A := by
  haveI := Fact.mk hp
  refine ⟨enough_prime hp size,fun nc => ?_⟩
  have nt : ¬IsCyclic (⊤ : Subgroup A) := fun cy =>
    nc (isCyclic_iff_exists_zpowers_eq_top.mpr
      ((⊤ : Subgroup A).isCyclic_iff_exists_zpowers_eq_top.mp cy))
  rw [target,size,tau_prime_pow hp]
  exact (power_cyclic_count hp (IsPGroup.of_card size) (card_top.trans size)).2 nt

theorem sharp_product (cp : (Nat.card A).Coprime (Nat.card B)) (e : (A × B) ≃* G)
    (a : SharpEnough A) (b : SharpEnough B) : SharpEnough G := by
  have n : Nat.card G = Nat.card A * Nat.card B :=
    (Nat.card_congr e.symm.toEquiv).trans (Nat.card_prod _ _)
  constructor
  · intro d hd
    rw [n] at hd
    obtain ⟨i,j,di,dj,rfl⟩ := Nat.dvd_mul.mp hd
    unfold tau
    rw [((cp.of_dvd_left di).of_dvd_right dj).card_divisors_mul]
    exact (Nat.mul_le_mul (a.1 i di) (b.1 j dj)).trans (cycDiv_prod cp e i j)
  intro nc
  have all := cycDiv_prod cp e (Nat.card A) (Nat.card B)
  rw [← n,full_cycDiv,full_cycDiv,full_cycDiv] at all
  rw [← target_iso e,target_prod cp]
  apply lt_of_lt_of_le _ all
  have pos (X : Type) [Finite X] [Nonempty X] : 0 < target X :=
    card_pos.mpr ⟨1,Nat.mem_divisors.mpr ⟨one_dvd _,Nat.card_pos.ne'⟩⟩
  have la := a.1 _ dvd_rfl
  have lb := b.1 _ dvd_rfl
  rw [full_cycDiv] at la lb
  by_cases ca : IsCyclic A
  · have cb : ¬IsCyclic B := fun _ => nc ((cyclic_iso e).mp (cyclic_prod cp))
    exact lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_left (b.2 cb) (pos A)) (Nat.mul_le_mul_right _ la)
  exact lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right (a.2 ca) (pos B)) (Nat.mul_le_mul_left _ lb)

theorem nilpotent_enough (G : Type) [Group G] [Finite G] [Group.IsNilpotent G] :
    SharpEnough G := by
  generalize hn : Nat.card G = n
  induction n using Nat.strong_induction_on generalizing G with
  | h n ih =>
    by_cases one : Nat.card G = 1
    · haveI := (Nat.card_eq_one_iff_unique.mp one).1
      exact ⟨enough_cyclic G,fun nc => (nc inferInstance).elim⟩
    have hp := Nat.minFac_prime one
    obtain ⟨A,B,_,_,_,_,_,⟨e⟩,⟨_,ca⟩,_,cp,sm⟩ := split G _ hp (Nat.minFac_dvd _)
    exact sharp_product cp e (sharp_prime hp ca) (ih _ (sm.trans_eq hn) B rfl)

/-- The quotient can share arbitrary prime powers with the kernel. -/
theorem nilpotent_quotient_weights (N : Subgroup G) [N.Normal]
    [Group.IsNilpotent (G ⧸ N)] :
    target G ≤ totalWeight (G ⧸ N) (Nat.card N) ∧
    (¬IsCyclic (G ⧸ N) → target G < totalWeight (G ⧸ N) (Nat.card N)) := by
  have h := nilpotent_enough (G ⧸ N)
  rw [target,← N.card_mul_index,index_eq_card]
  exact ⟨quotient_weights Nat.card_pos h.1,fun nc => strict_weights Nat.card_pos h.1 (h.2 nc)⟩
end
end CD
