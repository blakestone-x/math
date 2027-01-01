import QuestionOne
open Subgroup
namespace CD
noncomputable section
variable {G B : Type} [Group G] [Group B] [Finite G] [Finite B]

/-- The cyclic subgroups and the group itself already give a+3 subgroups. -/
theorem power_total {p a : ℕ} (hp : p.Prime) (hcard : Nat.card G = p^a)
    (hnc : ¬ IsCyclic G) : a+3 ≤ total G := by
  classical
  letI := Fintype.ofFinite (Subgroup G)
  have ht : ¬ IsCyclic (⊤ : Subgroup G) := fun h =>
    hnc (isCyclic_iff_exists_zpowers_eq_top.mpr
      ((⊤ : Subgroup G).isCyclic_iff_exists_zpowers_eq_top.mp h))
  have hh := (power_cyclic_count hp (IsPGroup.of_card hcard)
    (show Nat.card (⊤ : Subgroup G) = p^a from card_top.trans hcard)).2 ht
  let S := cyclics (⊤ : Subgroup G)
  have out : (⊤ : Subgroup G) ∉ S := by simp [S,ht]
  have h := Finset.card_le_univ (insert (⊤ : Subgroup G) S)
  rw [Finset.card_insert_of_not_mem out, ← Nat.card_eq_fintype_card] at h
  exact (Nat.succ_le_succ hh).trans h

theorem product_gap {p a : ℕ} (hp : p.Prime) (hcard : Nat.card G = p^a)
    (hnc : ¬ IsCyclic G) (localBound : a+1 ≤ delta G)
    (cp : (Nat.card G).Coprime (Nat.card B)) (hb : Bound B) :
    target (G × B) + 2 * target B ≤ delta (G × B) + 2 := by
  have num := power_total hp hcard hnc
  rw [← partition] at num
  have hu := Nat.mul_le_mul_right (delta B) num
  have hl := Nat.mul_le_mul_left (delta G) (good_pos B)
  have ht : target G = a + 1 := by unfold target; rw [hcard,tau_prime_pow hp]
  unfold Bound at hb
  have hi := Nat.mul_le_mul_left (a+3) hb
  rw [target_prod cp,delta_prod cp, ht]
  nlinarith

theorem quaternion_gap (bc : ¬2 ∣ Nat.card B) (hb : Bound B) :
    target (Q × B) + 2 * target B ≤ delta (Q × B) + 5 := by
  have cp : (Nat.card Q).Coprime (Nat.card B) := by
    rw [Eight.card_Q]
    exact (Nat.prime_two.coprime_iff_not_dvd.mpr bc).pow_left 3
  rw [target_prod cp,delta_prod cp,target_Q,Eight.good_Q,Eight.delta_Q]
  unfold Bound at hb
  have := good_pos B
  omega
end
end CD
