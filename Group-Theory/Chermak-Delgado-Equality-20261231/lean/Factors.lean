import Refined
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] {U V : Subgroup G}

/-- Setwise product, stronger than subgroup generation. -/
def Covers (U V : Subgroup G) : Prop := ∀ g : G, ∃ x : U, ∃ y : V, (x : G) * y = g

theorem Covers.symm (h : Covers U V) : Covers V U := by
  intro g
  obtain ⟨x,y,he⟩ := h g⁻¹
  refine ⟨y⁻¹,x⁻¹,?_⟩
  change (y : G)⁻¹ * (x : G)⁻¹ = g
  rw [← mul_inv_rev,he,inv_inv]

theorem Covers.enlarge {A B : Subgroup G} (h : Covers U V) (ha : U ≤ A) (hb : V ≤ B) :
    Covers A B := by
  intro g
  obtain ⟨x,y,he⟩ := h g
  exact ⟨⟨x,ha x.2⟩,⟨y,hb y.2⟩,he⟩

theorem Covers.top (h : Covers U V) : U ⊔ V = ⊤ := by
  apply top_unique
  intro g _
  obtain ⟨x,y,rfl⟩ := h g
  exact (U ⊔ V).mul_mem (mem_sup_left x.2) (mem_sup_right y.2)

theorem Covers.centers (h : Covers U V) : C U ⊓ C V = center G := by
  rw [← central_join,h.top,C,coe_top,centralizer_univ]

theorem Covers.central_abelian [IsMulCommutative U] [IsMulCommutative V] (h : Covers U V) :
    C U ≤ C (C U) := by
  intro g hg
  apply mem_centralizer_iff.mpr
  intro k hk
  obtain ⟨x,y,rfl⟩ := h k
  have uy : (y : G) ∈ C U := ((C U).mul_mem_cancel_left (U.le_centralizer x.2)).mp hk
  have zy : (y : G) ∈ center G := h.centers ▸
    (show (y : G) ∈ C U ⊓ C V from ⟨uy,V.le_centralizer y.2⟩)
  rw [mul_assoc,← mem_center_iff.mp zy g,← mul_assoc,
    mem_centralizer_iff.mp hg x x.2,mul_assoc]

variable [Finite G]
theorem Covers.order (h : Covers U V) :
    Nat.card U * Nat.card V = Nat.card ↥(U ⊓ V) * Nat.card G := by
  refine le_antisymm ((subgroup_ineq U V).trans
    (Nat.mul_le_mul_left _ (U ⊔ V).card_le_card_group)) ?_
  choose x y prod using h
  let f : ↥(U ⊓ V) × G → U × V := fun ⟨t,g⟩ =>
    (⟨(x g : G) * t,U.mul_mem (x g).2 t.2.1⟩,
     ⟨(t : G)⁻¹ * y g,V.mul_mem (V.inv_mem t.2.2) (y g).2⟩)
  have key (z : ↥(U ⊓ V) × G) : ((f z).1 : G) * (f z).2 = z.2 := by
    simp [f,mul_assoc,prod]
  have inj : Function.Injective f := by
    rintro ⟨t,g⟩ ⟨s,k⟩ eq
    have e : g = k := (key (t,g)).symm.trans ((congrArg
      (fun w : U × V => (w.1 : G) * w.2) eq).trans (key (s,k)))
    subst k
    have d : (x g : G) * t = (x g : G) * s := congrArg (fun w : U × V => (w.1 : G)) eq
    exact Prod.ext (Subtype.ext (mul_left_cancel d)) rfl
  simpa only [Nat.card_prod] using Nat.card_le_card_of_injective f inj

/-- In a group maximizing in itself, the centralizers of two abelian
    factors have equal sizes, even if the original factor orders differ. -/
theorem central_sizes [IsMulCommutative U] [IsMulCommutative V]
    (h : Covers U V) (self : Maximal (⊤ : Subgroup G)) :
    Nat.card (C U) = Nat.card (C V) := by
  have e := (h.enlarge U.le_centralizer V.le_centralizer).order
  change Nat.card (C U) * Nat.card (C V) = Nat.card ↥(C U ⊓ C V) * Nat.card G at e
  rw [h.centers,mul_comm (Nat.card (center G))] at e
  have top : m (⊤ : Subgroup G) = Nat.card (C U) * Nat.card (C V) := by
    rw [e]; unfold m; rw [coe_top,card_top,centralizer_univ]
  have a := (Nat.mul_le_mul_left (Nat.card (C U)) (card_le_of_le h.central_abelian)).trans
    ((self (C U)).trans_eq top)
  have b := (Nat.mul_le_mul_left (Nat.card (C V)) (card_le_of_le h.symm.central_abelian)).trans
    ((self (C V)).trans_eq top)
  exact le_antisymm (Nat.le_of_mul_le_mul_left a Nat.card_pos)
    (Nat.le_of_mul_le_mul_right b Nat.card_pos)

theorem factor_index [IsMulCommutative U] [IsMulCommutative V] (h : Covers U V) :
    Nat.card U * Nat.card (C V) = Nat.card ↥(U ⊓ center G) * Nat.card G := by
  have he : U ⊓ center G = U ⊓ C V := by
    rw [← h.centers,← inf_assoc,inf_eq_left.mpr (show U ≤ C U from U.le_centralizer)]
  rw [he]
  exact (h.enlarge le_rfl V.le_centralizer).order

/-- Lemma 3.2 of the divisor paper, for arbitrary abelian factors. -/
theorem equal_intersections [IsMulCommutative U] [IsMulCommutative V]
    (h : Covers U V) (self : Maximal (⊤ : Subgroup G)) (eq : Nat.card U = Nat.card V) :
    Nat.card ↥(U ⊓ center G) = Nat.card ↥(V ⊓ center G) := by
  apply Nat.eq_of_mul_eq_mul_right (Nat.card_pos (α := G))
  rw [← factor_index h,← factor_index h.symm,eq,central_sizes h self]
end
end CD
