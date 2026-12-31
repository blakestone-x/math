import LFMIS.Carry
namespace LFMIS
variable {b : ℕ}
inductive Formula (b : ℕ) where
  | leaf : (Fin b → Fin b → Prop) → Formula b
  | union : Formula b → Formula b → Formula b
  | cart : Formula b → Formula b → Formula b
  | tensor : Formula b → Formula b → Formula b
def arity : Formula b → ℕ
  | .leaf _ => 1
  | .union f _ => arity f
  | .cart f g => arity f + arity g
  | .tensor f g => arity f + arity g
def leaves : Formula b → ℕ
  | .leaf _ => 1
  | .union f g | .cart f g | .tensor f g => leaves f + leaves g
def wellFormed : Formula b → Prop
  | .leaf _ => True
  | .union f g => wellFormed f ∧ wellFormed g ∧ arity f = arity g
  | .cart f g | .tensor f g => wellFormed f ∧ wellFormed g
def vertices (f : Formula b) : Set (List (Fin b)) := {x | x.length = arity f}
def edge : Formula b → List (Fin b) → List (Fin b) → Prop
  | .leaf R, x, y => ∃ a c, x=[a] ∧ y=[c] ∧ R a c
  | .union f g, x, y => edge f x y ∨ edge g x y
  | .cart f g, x, y =>
      x.length = arity f + arity g ∧ y.length = arity f + arity g ∧
      ((edge f (x.take (arity f)) (y.take (arity f)) ∧ x.drop (arity f) = y.drop (arity f)) ∨
        (x.take (arity f) = y.take (arity f) ∧ edge g (x.drop (arity f)) (y.drop (arity f))))
  | .tensor f g, x, y =>
      x.length = arity f + arity g ∧ y.length = arity f + arity g ∧
      edge f (x.take (arity f)) (y.take (arity f)) ∧ edge g (x.drop (arity f)) (y.drop (arity f))
theorem cart_append (f g : Formula b) (x y u v : List (Fin b))
    (hx : x.length = arity f) (hy : y.length = arity g)
    (hu : u.length = arity f) (hv : v.length = arity g) :
    edge (.cart f g) (x++y) (u++v) ↔ (edge f x u ∧ y=v) ∨ (x=u ∧ edge g y v) := by
  simp only [edge,List.length_append,hx,hy,hu,hv,true_and]
  rw [← hx, List.take_left,List.drop_left,hx,← hu,List.take_left,List.drop_left]
theorem tensor_append (f g : Formula b) (x y u v : List (Fin b))
    (hx : x.length = arity f) (hy : y.length = arity g)
    (hu : u.length = arity f) (hv : v.length = arity g) :
    edge (.tensor f g) (x++y) (u++v) ↔ edge f x u ∧ edge g y v := by
  simp only [edge,List.length_append,hx,hy,hu,hv,true_and]
  rw [← hx,List.take_left,List.drop_left,hx,← hu,List.take_left,List.drop_left]
theorem edge_vertices (f : Formula b) (h : wellFormed f) (x y : List (Fin b))
    (he : edge f x y) : x ∈ vertices f ∧ y ∈ vertices f := by
  induction f generalizing x y with
  | leaf R => obtain ⟨a,c,rfl,rfl,_⟩ := he; exact ⟨rfl,rfl⟩
  | union f g ih ih' =>
    rcases h with ⟨hf,hg,heq⟩
    rcases he with he | he
    · exact ih hf x y he
    · simpa [vertices,arity,heq] using ih' hg x y he
  | cart f g ih ih' => exact ⟨he.1,he.2.1⟩
  | tensor f g ih ih' => exact ⟨he.1,he.2.1⟩
def reverse : Formula b → Formula b
  | .leaf R => .leaf (fun x y => R y x)
  | .union f g => .union (reverse f) (reverse g)
  | .cart f g => .cart (reverse f) (reverse g)
  | .tensor f g => .tensor (reverse f) (reverse g)
theorem reverse_arity (f : Formula b) : arity (reverse f) = arity f := by induction f <;> simp [reverse,arity, *]
theorem reverse_leaves (f : Formula b) : leaves (reverse f) = leaves f := by induction f <;> simp [reverse,leaves, *]
theorem reverse_wf (f : Formula b) (h : wellFormed f) : wellFormed (reverse f) := by
  induction f <;> simp_all [reverse,wellFormed,reverse_arity]
theorem reverse_edge (f : Formula b) (x y : List (Fin b)) :
    edge (reverse f) x y ↔ edge f y x := by
  induction f generalizing x y with
  | leaf R =>
    constructor <;> rintro ⟨a,c,rfl,rfl,h⟩ <;> exact ⟨c,a,rfl,rfl,h⟩
  | union f g ih ih' => simp [reverse,edge,ih,ih']
  | cart f g ih ih' => simp only [reverse,edge,reverse_arity,ih,ih']; tauto
  | tensor f g ih ih' => simp only [reverse,edge,reverse_arity,ih,ih']; tauto
end LFMIS

#print axioms LFMIS.Formula
#print axioms LFMIS.arity
#print axioms LFMIS.leaves
#print axioms LFMIS.wellFormed
#print axioms LFMIS.vertices
#print axioms LFMIS.edge
#print axioms LFMIS.cart_append
#print axioms LFMIS.tensor_append
#print axioms LFMIS.edge_vertices
#print axioms LFMIS.reverse
#print axioms LFMIS.reverse_arity
#print axioms LFMIS.reverse_leaves
#print axioms LFMIS.reverse_wf
#print axioms LFMIS.reverse_edge
