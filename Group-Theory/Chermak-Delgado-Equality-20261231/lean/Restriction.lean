import ThinStep
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] {H U : Subgroup G}

theorem lift_centralizer (K : Subgroup H) :
    (C K).map H.subtype = H ⊓ C (K.map H.subtype) := by
  ext x
  constructor
  · rintro ⟨y,hy,rfl⟩
    refine ⟨y.2,mem_centralizer_iff.mpr ?_⟩
    rintro _ ⟨z,hz,rfl⟩
    exact congrArg H.subtype (mem_centralizer_iff.mp hy z hz)
  · rintro ⟨hx,comm⟩
    refine ⟨⟨x,hx⟩,mem_centralizer_iff.mpr ?_,rfl⟩
    intro y hy
    exact Subtype.ext (mem_centralizer_iff.mp comm _ ⟨y,hy,rfl⟩)

def inside (H U : Subgroup G) : ℕ := Nat.card U * Nat.card ↥(H ⊓ C U)

theorem inside_map (K : Subgroup H) : inside H (K.map H.subtype) = m K := by
  unfold inside
  rw [← lift_centralizer,card_map_of_injective H.subtype_injective,
      card_map_of_injective H.subtype_injective]
  rfl

theorem lift_top (H : Subgroup G) : (⊤ : Subgroup H).map H.subtype = H := by
  refine le_antisymm (map_subtype_le _) ?_
  exact fun x hx => ⟨⟨x,hx⟩,mem_top _,rfl⟩

theorem lift_center (H : Subgroup G) : (center H).map H.subtype = H ⊓ C H := by
  simpa only [C,coe_top,centralizer_univ,lift_top] using
    lift_centralizer (⊤ : Subgroup H)

variable [Finite G]

theorem inside_compare (le : U ≤ H) :
    inside H U * Nat.card (C H) ≤ m U * Nat.card ↥(H ⊓ C H) := by
  have rev : C H ≤ C U := centralizer_le le
  have i := subgroup_ineq (H ⊓ C U) (C H)
  rw [inf_assoc,inf_eq_right.mpr rev] at i
  have j : (H ⊓ C U) ⊔ C H ≤ C U := sup_le inf_le_right rev
  have h := i.trans (Nat.mul_le_mul_left _ (card_le_of_le j))
  change Nat.card U * Nat.card ↥(H ⊓ C U) * Nat.card (C H) ≤
    Nat.card U * Nat.card (C U) * Nat.card ↥(H ⊓ C H)
  rw [mul_assoc,mul_assoc,mul_comm (Nat.card (C U))]
  exact Nat.mul_le_mul_left _ h

/-- Any ambient maximizer is a maximizer in itself. -/
theorem max_self (maxH : Maximal H) : Maximal (⊤ : Subgroup H) := by
  intro K
  rw [← inside_map,← inside_map, lift_top]
  apply Nat.le_of_mul_le_mul_right _ (Nat.card_pos (α := C H))
  refine (inside_compare (map_subtype_le K)).trans ?_
  have hi := Nat.mul_le_mul_right (Nat.card ↥(H ⊓ C H)) (maxH (K.map H.subtype))
  exact hi.trans_eq (mul_right_comm _ _ _)

theorem max_inside (maxH : Maximal H) (maxU : Maximal U)
    (z : H ⊓ C H ≤ U) : inside H H ≤ inside H U := by
  let L := H ⊔ C H
  have ml : Maximal L := (max_lattice maxH (max_dual maxH).1).2
  have cl : C L = H ⊓ C H := by
    unfold L
    rw [central_join,(max_dual maxH).2,inf_comm]
  have le : C U ≤ L := by
    have lz : C U ≤ C (C L) := centralizer_le (cl.symm ▸ z : C L ≤ U)
    rwa [(max_dual ml).2] at lz
  have hh : H ⊔ C U ≤ L := sup_le le_sup_left le
  have eq : Nat.card L * Nat.card ↥(H ⊓ C H) = m L := by rw [← cl]; rfl
  have step := (subgroup_ineq H (C U)).trans
    (Nat.mul_le_mul_left _ (card_le_of_le hh))
  apply Nat.le_of_mul_le_mul_right _ (Nat.card_pos (α := L))
  calc
    inside H H * Nat.card L = Nat.card H * m L := by rw [← eq]; unfold inside; ring
    _ ≤ Nat.card H * m U := Nat.mul_le_mul_left _ (maxU L)
    _ = Nat.card U * (Nat.card H * Nat.card (C U)) := mul_left_comm _ _ _
    _ ≤ Nat.card U * (Nat.card ↥(H ⊓ C U) * Nat.card L) := Nat.mul_le_mul_left _ step
    _ = inside H U * Nat.card L := (mul_assoc _ _ _).symm

/-- Restriction theorem for the actual subgroup of the subgroup.
    The center condition is required in the reverse direction. -/
theorem restriction (maxH : Maximal H) (K : Subgroup H) :
    Maximal K ↔ Maximal (K.map H.subtype) ∧ center H ≤ K := by
  constructor
  · intro mk
    refine ⟨?_,contains_center mk⟩
    have h := mk ⊤
    rw [← inside_map, ← inside_map, lift_top] at h
    have hc := (Nat.mul_le_mul_right (Nat.card (C H)) h).trans (inside_compare (map_subtype_le K))
    have hi : m H ≤ m (K.map H.subtype) := by
      apply Nat.le_of_mul_le_mul_right _ (Nat.card_pos (α := ↥(H ⊓ C H)))
      exact le_trans (mul_right_comm _ _ _).le hc
    exact fun V => (maxH V).trans hi
  · rintro ⟨mk,z⟩
    have ineq : m (⊤ : Subgroup H) ≤ m K := by
      rw [← inside_map,← inside_map,lift_top]
      apply max_inside maxH mk
      rw [← lift_center]
      exact map_mono z
    exact fun V => (max_self maxH V).trans ineq
end
end CD
