import Unrestricted

/- External interface check. This statement uses proper divisors, a subtype of
   elements commuting pointwise, and strict improvement of the measure. -/
universe u
theorem proper_divisor_test (G : Type u) [Group G] [Finite G] :
    ((Nat.card G).properDivisors.card ≤
      Nat.card {H : Subgroup G // ∃ K : Subgroup G,
        Nat.card H * Nat.card {g : G // ∀ h : G, h ∈ H → h * g = g * h} <
        Nat.card K * Nat.card {g : G // ∀ h : G, h ∈ K → h * g = g * h}}) ↔
    ¬ Nonempty (G ≃* QuaternionGroup 2) := by
  have cnt : (Nat.card G).divisors.card - 1 = (Nat.card G).properDivisors.card := by
    rw [← Nat.cons_self_properDivisors Nat.card_pos.ne', Finset.card_cons]
    omega
  have cent (H : Subgroup G) :
      Nat.card {g : G // ∀ h : G, h ∈ H → h * g = g * h} =
        Nat.card (Subgroup.centralizer (H : Set G)) := by
    apply Nat.card_congr
    exact Equiv.subtypeEquiv (Equiv.refl G)
      (fun _ => Subgroup.mem_centralizer_iff.symm)
  have eq : (fun H : Subgroup G => ¬ CD.Maximal H) =
      (fun H : Subgroup G => ∃ K : Subgroup G,
        Nat.card H * Nat.card {g : G // ∀ h : G, h ∈ H → h * g = g * h} <
        Nat.card K * Nat.card {g : G // ∀ h : G, h ∈ K → h * g = g * h}) := by
    funext H
    simp only [cent, CD.Maximal, CD.m, not_forall, not_le]
  have a := CD.divisor_bound_iff G
  unfold CD.delta at a
  rw [eq, cnt] at a
  exact a

-- Attempting to include every group of order eight would give a false statement.
theorem order_eight_control :
    CD.delta (QuaternionGroup 2) < (Nat.card (QuaternionGroup 2)).properDivisors.card := by
  have cnt : (Nat.card (QuaternionGroup 2)).divisors.card - 1 = (Nat.card (QuaternionGroup 2)).properDivisors.card := by
    rw [← Nat.cons_self_properDivisors Nat.card_pos.ne', Finset.card_cons]
    omega
  rw [← cnt]
  exact lt_of_not_ge fun h => (CD.divisor_bound_iff _).mp h ⟨MulEquiv.refl _⟩

#print axioms proper_divisor_test
#print axioms order_eight_control
