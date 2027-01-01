import Classification
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G]
abbrev C (H : Subgroup G) := centralizer (H : Set G)

theorem le_double (H : Subgroup G) : H ≤ C (C H) :=
  le_centralizer_iff.mpr le_rfl

theorem central_join (H K : Subgroup G) : C (H ⊔ K) = C H ⊓ C K := by
  refine le_antisymm (le_inf (centralizer_le (show H ≤ H ⊔ K from le_sup_left))
    (centralizer_le (show K ≤ H ⊔ K from le_sup_right))) ?_
  rw [C, le_centralizer_iff]
  exact sup_le (le_centralizer_iff.mp inf_le_left) (le_centralizer_iff.mp inf_le_right)

theorem central_meet (H K : Subgroup G) : C H ⊔ C K ≤ C (H ⊓ K) :=
  sup_le (centralizer_le (show H ⊓ K ≤ H from inf_le_left))
    (centralizer_le (show H ⊓ K ≤ K from inf_le_right))

variable [Finite G]

omit [Finite G] in
theorem rel_card {H K : Subgroup G} (h : H ≤ K) :
    Nat.card H * H.relindex K = Nat.card K := by
  simpa only [relindex_bot_left] using
    relindex_mul_relindex (⊥ : Subgroup G) H K bot_le h

theorem subgroup_ineq (H K : Subgroup G) :
    Nat.card H * Nat.card K ≤ Nat.card ↥(H ⊓ K) * Nat.card ↥(H ⊔ K) := by
  have e : Nat.card ↥(H ⊓ K) * K.relindex H = Nat.card H := by
    rw [← inf_relindex_left, rel_card inf_le_left]
  have le : K.relindex H ≤ K.relindex (H ⊔ K) :=
    relindex_le_of_le_right le_sup_left (by
      intro hz
      have he := rel_card (show K ≤ H ⊔ K from le_sup_right)
      rw [hz,mul_zero] at he
      exact Nat.card_pos.ne' he.symm)
  calc
    _ = (Nat.card ↥(H ⊓ K) * K.relindex H) * Nat.card K := by rw [e]
    _ ≤ (Nat.card ↥(H ⊓ K) * K.relindex (H ⊔ K)) * Nat.card K :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ le)
    _ = _ := by rw [mul_assoc,mul_comm (K.relindex _),rel_card le_sup_right]

theorem m_ineq (H K : Subgroup G) :
    m H * m K ≤ m (H ⊓ K) * m (H ⊔ K) := by
  have h := subgroup_ineq H K
  have h' := (subgroup_ineq (C H) (C K)).trans
    (Nat.mul_le_mul_left _ (Subgroup.card_le_of_le (central_meet H K)))
  rw [← central_join] at h'
  change Nat.card H * Nat.card (C H) * (Nat.card K * Nat.card (C K)) ≤
    Nat.card ↥(H ⊓ K) * Nat.card (C (H ⊓ K)) *
    (Nat.card ↥(H ⊔ K) * Nat.card (C (H ⊔ K)))
  rw [mul_mul_mul_comm, mul_mul_mul_comm (Nat.card ↥(H ⊓ K)),
    mul_comm (Nat.card (C (H ⊓ K)))]
  exact Nat.mul_le_mul h h'

theorem max_lattice {H K : Subgroup G} (h : Maximal H) (k : Maximal K) :
    Maximal (H ⊓ K) ∧ Maximal (H ⊔ K) := by
  have hu := m_ineq H K
  constructor
  · intro J
    apply (h J).trans
    exact Nat.le_of_mul_le_mul_right
      (hu.trans (Nat.mul_le_mul_left _ (k _))) (max_pos K)
  · intro J
    apply (k J).trans
    exact Nat.le_of_mul_le_mul_left
      (hu.trans (Nat.mul_le_mul_right _ (h _))) (max_pos H)

theorem max_dual {H : Subgroup G} (h : Maximal H) : Maximal (C H) ∧ C (C H) = H := by
  have hk : m H ≤ m (C H) := by
    unfold m
    rw [mul_comm]
    exact Nat.mul_le_mul_left _ (card_le_of_le (le_double H))
  have hr := h (C H)
  change Nat.card (C H) * Nat.card (C (C H)) ≤ Nat.card H * Nat.card (C H) at hr
  rw [mul_comm (Nat.card H)] at hr
  exact ⟨fun J => (h J).trans hk, (eq_of_le_of_card_ge (le_double H)
    (Nat.le_of_mul_le_mul_left hr Nat.card_pos)).symm⟩

theorem contains_center {H : Subgroup G} (h : Maximal H) : center G ≤ H :=
  (max_dual h).2 ▸ (show center G ≤ C (C H) from center_le_centralizer _)

theorem center_cyclic_of_many (hn : ¬Scarce G) : IsCyclic (center G) := by
  unfold Scarce at hn
  push_neg at hn
  obtain ⟨H,K,cy,_,h,_,_⟩ := hn
  exact Subgroup.isCyclic_of_le (contains_center h)

theorem power_gap_noncyclic_center {p a : ℕ} (hp : p.Prime)
    (hc : Nat.card G = p^a) (hn : ¬IsCyclic (center G)) : target G ≤ delta G := by
  have scarce : Scarce G := by
    by_contra hs
    exact hn (center_cyclic_of_many hs)
  have noncy : ¬IsCyclic G := by
    intro c
    exact hn (inferInstance : IsCyclic (center G))
  exact scarce_prime_gap hp hc noncy scarce
end
end CD
