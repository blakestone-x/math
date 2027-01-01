import SmallFactors
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {U V : Subgroup G}

/-- The product of two maximizers is their set product, not merely the generated subgroup. -/
theorem set_product (u : Maximal U) (v : Maximal V) (g : G) (hg : g ∈ U ⊔ V) :
    ∃ x : U, ∃ y : V, (x : G) * y = g := by
  let S := {g : G // ∃ x : U, ∃ y : V, (x : G) * y = g}
  let prod (t : U × V) : S := ⟨t.1.val * t.2.val,t.1,t.2,rfl⟩
  have reps : ∀ s : S, ∃ x : U, ∃ y : V, (x : G) * y = s.val := fun s => s.property
  choose x y he using reps
  have both (t : U × V) : (x (prod t) : G)⁻¹ * t.1.val ∈ U ⊓ V := by
    refine ⟨U.mul_mem (U.inv_mem (x _).2) t.1.2,?_⟩
    have eq : (x (prod t) : G) * y (prod t) = t.1.val * t.2.val := he _
    apply (V.mul_mem_cancel_right t.2.2).mp
    rw [mul_assoc,← eq,inv_mul_cancel_left]
    exact (y _).2
  let f : U × V → S × ↥(U ⊓ V) := fun t =>
    ⟨prod t,⟨(x (prod t) : G)⁻¹ * t.1.val,both t⟩⟩
  have inj : Function.Injective f := by
    intro a b eq
    have ht : prod a = prod b := congrArg Prod.fst eq
    have hx : (x (prod a) : G)⁻¹ * a.1.val = (x (prod b) : G)⁻¹ * b.1.val :=
      congrArg (fun z : S × ↥(U ⊓ V) => z.2.val) eq
    rw [ht] at hx
    have h1 := mul_left_cancel hx
    have hp : a.1.val * a.2.val = b.1.val * b.2.val := congrArg Subtype.val ht
    rw [h1] at hp
    exact Prod.ext (Subtype.ext h1) (Subtype.ext (mul_left_cancel hp))
  let i : S → ↥(U ⊔ V) := fun s => ⟨s.val,by
    rw [← he s]
    exact (U ⊔ V).mul_mem (mem_sup_left (x s).2) (mem_sup_right (y s).2)⟩
  have ii : Function.Injective i := fun _ _ eq => Subtype.ext (congrArg (fun w : ↥(U ⊔ V) => w.val) eq)
  have bound := Nat.card_le_card_of_injective f inj
  rw [Nat.card_prod,Nat.card_prod,maximizing_product u v,mul_comm (Nat.card S)] at bound
  have eq := le_antisymm (Nat.card_le_card_of_injective i ii)
    (Nat.le_of_mul_le_mul_left bound Nat.card_pos)
  obtain ⟨s,es⟩ := ((Nat.bijective_iff_injective_and_card i).mpr ⟨ii,eq⟩).2 ⟨g,hg⟩
  exact ⟨x s,y s,(he s).trans (congrArg Subtype.val es)⟩

theorem max_covers (u : Maximal U) (v : Maximal V) (h : U ⊔ V = ⊤) : Covers U V :=
  fun g => set_product u v g (by rw [h]; exact mem_top _)
end
end CD
