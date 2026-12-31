import Factored.Overlap
import Factored.Lengths

namespace Factored
universe u

theorem graph_extensional {α : Type u} {A B : Graph α}
    (hv : ∀ x, x ∈ A.V ↔ x ∈ B.V) (he : ∀ x y, A.E x y ↔ B.E x y) : A = B := by
  cases A; cases B
  congr
  · ext x; exact hv x
  · funext x y; exact propext (he x y)

theorem cart_union_left {α β : Type u} (A : Bool → Graph α) (B : Graph β) :
    BinCart (Union A) B = Union (fun i => BinCart (A i) B) := by
  apply graph_extensional
  · intro x
    change ((∃ b, x.1 ∈ (A b).V) ∧ x.2 ∈ B.V) ↔
      ∃ b, x.1 ∈ (A b).V ∧ x.2 ∈ B.V
    constructor
    · rintro ⟨⟨b,h⟩,k⟩; exact ⟨b,h,k⟩
    · rintro ⟨b,h,k⟩; exact ⟨⟨b,h⟩,k⟩
  · intro x y
    constructor
    · rintro ⟨⟨⟨a,ha⟩,hx⟩,⟨_,hy⟩,⟨⟨b,hb⟩,he⟩ | ⟨he,hb⟩⟩
      · exact ⟨b,⟨(A b).valid hb |>.1,hx⟩,⟨(A b).valid hb |>.2,hy⟩,Or.inl ⟨hb,he⟩⟩
      · exact ⟨a,⟨ha,hx⟩,⟨he ▸ ha,hy⟩,Or.inr ⟨he,hb⟩⟩
    · rintro ⟨b,⟨hx,hx'⟩,⟨hy,hy'⟩,h⟩
      refine ⟨⟨⟨b,hx⟩,hx'⟩,⟨⟨b,hy⟩,hy'⟩,?_⟩
      rcases h with ⟨he,k⟩ | ⟨he,k⟩
      · exact Or.inl ⟨⟨b,he⟩,k⟩
      · exact Or.inr ⟨he,k⟩

theorem cart_union_right {α β : Type u} (A : Graph α) (B : Bool → Graph β) :
    BinCart A (Union B) = Union (fun i => BinCart A (B i)) := by
  apply graph_extensional
  · intro x
    change (x.1 ∈ A.V ∧ (∃ b, x.2 ∈ (B b).V)) ↔
      ∃ b, x.1 ∈ A.V ∧ x.2 ∈ (B b).V
    constructor
    · rintro ⟨h,⟨b,k⟩⟩; exact ⟨b,h,k⟩
    · rintro ⟨b,h,k⟩; exact ⟨h,⟨b,k⟩⟩
  · intro x y
    constructor
    · rintro ⟨⟨hx,⟨a,ha⟩⟩,⟨hy,_⟩,⟨hb,he⟩ | ⟨he,⟨b,hb⟩⟩⟩
      · exact ⟨a,⟨hx,ha⟩,⟨hy,he ▸ ha⟩,Or.inl ⟨hb,he⟩⟩
      · exact ⟨b,⟨hx,(B b).valid hb |>.1⟩,⟨hy,(B b).valid hb |>.2⟩,Or.inr ⟨he,hb⟩⟩
    · rintro ⟨b,⟨hx,hx'⟩,⟨hy,hy'⟩,h⟩
      refine ⟨⟨hx,⟨b,hx'⟩⟩,⟨hy,⟨b,hy'⟩⟩,?_⟩
      rcases h with ⟨he,k⟩ | ⟨he,k⟩
      · exact Or.inl ⟨he,k⟩
      · exact Or.inr ⟨he,⟨b,k⟩⟩

theorem disjoint_union_reach {α : Type u} (G : Bool → Graph α)
    (h : ∀ x, ¬ Overlap G x) (x y : α) :
    Reach (Union G) x y ↔ ∃ b, Reach (G b) x y := by
  rw [union_criterion]
  constructor
  · rintro (h1 | ⟨l,r,a,b,hl,hm,hr⟩)
    · exact h1
    · exact (h a hm.1).elim
  · exact Or.inl

end Factored

#print axioms Factored.graph_extensional
#print axioms Factored.cart_union_left
#print axioms Factored.cart_union_right
#print axioms Factored.disjoint_union_reach
