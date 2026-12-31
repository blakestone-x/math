import Factored.Cartesian

open Relation
namespace Factored
universe u

inductive Walk {α : Type u} (E : α → α → Prop) : ℕ → α → α → Prop
  | nil (x) : Walk E 0 x x
  | cons {n x y z} : E x y → Walk E n y z → Walk E (n+1) x z

theorem Walk.append {α : Type u} {E : α → α → Prop} {m n x y z}
    (h : Walk E m x y) (k : Walk E n y z) : Walk E (m+n) x z := by
  induction h with
  | nil => simpa using k
  | @cons m x y w he hw ih =>
    rw [Nat.succ_add]
    exact .cons he (ih k)

theorem Walk.recToClosure {α : Type u} {E : α → α → Prop} {n x y}
    (h : Walk E n x y) : ReflTransGen E x y := by
  induction h with
  | nil => exact .refl
  | cons he _ ih => exact ih.head he

theorem closure_to_walk {α : Type u} {E : α → α → Prop} {x y}
    (h : ReflTransGen E x y) : ∃ n, Walk E n x y := by
  induction h with
  | refl => exact ⟨0,.nil _⟩
  | tail _ he ih =>
    obtain ⟨n,hn⟩ := ih
    exact ⟨n+1,hn.append (.cons he (.nil _))⟩

def Length {α : Type u} (G : Graph α) (n : ℕ) (x y : α) : Prop :=
  x ∈ G.V ∧ y ∈ G.V ∧ Walk G.E n x y

theorem length_reach {α : Type u} (G : Graph α) (x y : α) :
    Reach G x y ↔ ∃ n, Length G n x y := by
  constructor
  · intro h
    obtain ⟨n,hn⟩ := closure_to_walk h.2.2
    exact ⟨n,h.1,h.2.1,hn⟩
  · rintro ⟨n,hx,hy,hw⟩
    exact ⟨hx,hy,hw.recToClosure⟩

def BinCart {α β : Type u} (A : Graph α) (B : Graph β) : Graph (α × β) where
  V := {x | x.1 ∈ A.V ∧ x.2 ∈ B.V}
  E := fun x y =>
    (x.1 ∈ A.V ∧ x.2 ∈ B.V) ∧ (y.1 ∈ A.V ∧ y.2 ∈ B.V) ∧
      ((A.E x.1 y.1 ∧ x.2 = y.2) ∨ (x.1 = y.1 ∧ B.E x.2 y.2))
  valid := fun h => ⟨h.1,h.2.1⟩

def Tensor {α β : Type u} (A : Graph α) (B : Graph β) : Graph (α × β) where
  V := {x | x.1 ∈ A.V ∧ x.2 ∈ B.V}
  E := fun x y => A.E x.1 y.1 ∧ B.E x.2 y.2
  valid := fun h => ⟨⟨(A.valid h.1).1,(B.valid h.2).1⟩,⟨(A.valid h.1).2,(B.valid h.2).2⟩⟩

theorem cart_walk_split {α β : Type u} {A : Graph α} {B : Graph β}
    {n x y} (h : Walk (BinCart A B).E n x y) :
    ∃ m k, n = m+k ∧ Walk A.E m x.1 y.1 ∧ Walk B.E k x.2 y.2 := by
  induction h with
  | nil x => exact ⟨0,0,rfl,.nil _, .nil _⟩
  | @cons n x y z he _ ih =>
    obtain ⟨m,k,hn,hm,hk⟩ := ih
    rcases he.2.2 with ⟨ha,hb⟩ | ⟨ha,hb⟩
    · refine ⟨m+1,k,by omega,.cons ha hm,?_⟩
      rw [hb]; exact hk
    · refine ⟨m,k+1,by omega,?_,.cons hb hk⟩
      rw [ha]; exact hm

theorem cart_walk_left {α β : Type u} {A : Graph α} {B : Graph β}
    {n x y} (h : Walk A.E n x y) {b : β} (hb : b ∈ B.V) :
    Walk (BinCart A B).E n (x,b) (y,b) := by
  induction h with
  | nil => exact .nil _
  | @cons n x y z he _ ih =>
    exact Walk.cons (y := (y,b)) ⟨⟨(A.valid he).1,hb⟩,⟨(A.valid he).2,hb⟩,Or.inl ⟨he,rfl⟩⟩ ih

theorem cart_walk_right {α β : Type u} {A : Graph α} {B : Graph β}
    {n x y} (h : Walk B.E n x y) {a : α} (ha : a ∈ A.V) :
    Walk (BinCart A B).E n (a,x) (a,y) := by
  induction h with
  | nil => exact .nil _
  | @cons n x y z he _ ih =>
    exact Walk.cons (y := (a,y)) ⟨⟨ha,(B.valid he).1⟩,⟨ha,(B.valid he).2⟩,Or.inr ⟨rfl,he⟩⟩ ih

theorem binary_cart_lengths {α β : Type u} (A : Graph α) (B : Graph β)
    (n : ℕ) (x y : α × β) :
    Length (BinCart A B) n x y ↔
      ∃ m k, n = m+k ∧ Length A m x.1 y.1 ∧ Length B k x.2 y.2 := by
  constructor
  · intro h
    obtain ⟨m,k,hn,hm,hk⟩ := cart_walk_split h.2.2
    exact ⟨m,k,hn,⟨h.1.1,h.2.1.1,hm⟩,⟨h.1.2,h.2.1.2,hk⟩⟩
  · rintro ⟨m,k,rfl,hm,hk⟩
    exact ⟨⟨hm.1,hk.1⟩,⟨hm.2.1,hk.2.1⟩,
      (cart_walk_left hm.2.2 hk.1).append (cart_walk_right hk.2.2 hm.2.1)⟩

theorem tensor_walk_split {α β : Type u} {A : Graph α} {B : Graph β}
    {n x y} (h : Walk (Tensor A B).E n x y) :
    Walk A.E n x.1 y.1 ∧ Walk B.E n x.2 y.2 := by
  induction h with
  | nil => exact ⟨.nil _,.nil _⟩
  | cons he _ ih => exact ⟨.cons he.1 ih.1,.cons he.2 ih.2⟩

theorem tensor_walk_join {α β : Type u} {A : Graph α} {B : Graph β}
    {n a a' b b'} (h : Walk A.E n a a') (k : Walk B.E n b b') :
    Walk (Tensor A B).E n (a,b) (a',b') := by
  induction h generalizing b with
  | nil => cases k; exact .nil _
  | @cons n x y z he _ ih =>
    cases k with
    | cons ke kw => exact .cons ⟨he,ke⟩ (ih kw)

theorem tensor_lengths {α β : Type u} (A : Graph α) (B : Graph β)
    (n : ℕ) (x y : α × β) :
    Length (Tensor A B) n x y ↔
      Length A n x.1 y.1 ∧ Length B n x.2 y.2 := by
  constructor
  · intro h
    obtain ⟨hm,hk⟩ := tensor_walk_split h.2.2
    exact ⟨⟨h.1.1,h.2.1.1,hm⟩,⟨h.1.2,h.2.1.2,hk⟩⟩
  · rintro ⟨hm,hk⟩
    exact ⟨⟨hm.1,hk.1⟩,⟨hm.2.1,hk.2.1⟩,tensor_walk_join hm.2.2 hk.2.2⟩

inductive Expr : Type u → Type (u+1)
  | leaf {α : Type u} : Graph α → Expr α
  | cart {α β : Type u} : Expr α → Expr β → Expr (α × β)
  | tensor {α β : Type u} : Expr α → Expr β → Expr (α × β)

def Expr.graph {α : Type u} : Expr α → Graph α
  | .leaf G => G
  | .cart A B => BinCart A.graph B.graph
  | .tensor A B => Tensor A.graph B.graph

def Expr.feasible {α : Type u} : Expr α → ℕ → α → α → Prop
  | .leaf G,n,x,y => Length G n x y
  | .cart A B,n,x,y => ∃ m k, n = m+k ∧ A.feasible m x.1 y.1 ∧ B.feasible k x.2 y.2
  | .tensor A B,n,x,y => A.feasible n x.1 y.1 ∧ B.feasible n x.2 y.2

theorem Expr.length_iff_feasible {α : Type u} (e : Expr α) (n : ℕ) (x y : α) :
    Length e.graph n x y ↔ e.feasible n x y := by
  induction e generalizing n with
  | leaf => rfl
  | cart A B ihA ihB =>
    simp only [Expr.graph,Expr.feasible,binary_cart_lengths,ihA,ihB]
  | tensor A B ihA ihB =>
    simp only [Expr.graph,Expr.feasible,tensor_lengths,ihA,ihB]

theorem Expr.reach_iff_feasible {α : Type u} (e : Expr α) (x y : α) :
    Reach e.graph x y ↔ ∃ n, e.feasible n x y := by
  rw [length_reach]
  simp only [Expr.length_iff_feasible]

end Factored

#print axioms Factored.Walk.append
#print axioms Factored.Walk.recToClosure
#print axioms Factored.closure_to_walk
#print axioms Factored.length_reach
#print axioms Factored.cart_walk_split
#print axioms Factored.cart_walk_left
#print axioms Factored.cart_walk_right
#print axioms Factored.binary_cart_lengths
#print axioms Factored.tensor_walk_split
#print axioms Factored.tensor_walk_join
#print axioms Factored.tensor_lengths
#print axioms Factored.Expr.length_iff_feasible
#print axioms Factored.Expr.reach_iff_feasible
