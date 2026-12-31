import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Logic.Relation
import Mathlib.Logic.Function.Basic

open Relation
namespace Factored
structure Graph (α : Type*) where
  V : Set α
  E : α → α → Prop
  valid : ∀ {x y}, E x y → x ∈ V ∧ y ∈ V

def Reach {α} (G : Graph α) (x y : α) : Prop :=
  x ∈ G.V ∧ y ∈ G.V ∧ ReflTransGen G.E x y

theorem Reach.refl {α} {G : Graph α} {x} (hx : x ∈ G.V) : Reach G x x :=
  ⟨hx,hx,.refl⟩

theorem Reach.edge {α} {G : Graph α} {x y} (h : G.E x y) : Reach G x y :=
  ⟨(G.valid h).1,(G.valid h).2,.single h⟩

theorem Reach.trans {α} {G : Graph α} {x y z} (h : Reach G x y) (k : Reach G y z) :
    Reach G x z := ⟨h.1,k.2.1,h.2.2.trans k.2.2⟩

def Cart {ι : Type*} {α : ι → Type*} (G : ∀ i, Graph (α i)) : Graph (∀ i, α i) where
  V := {x | ∀ i, x i ∈ (G i).V}
  E := fun x y => (∀ i, x i ∈ (G i).V) ∧ (∀ i, y i ∈ (G i).V) ∧
    ∃ i, (G i).E (x i) (y i) ∧ ∀ j, j ≠ i → x j = y j
  valid := fun h => ⟨h.1,h.2.1⟩

theorem cart_forward {ι : Type*} {α : ι → Type*} {G : ∀ i, Graph (α i)}
    {x y : ∀ i, α i} (h : Reach (Cart G) x y) :
    ∀ i, Reach (G i) (x i) (y i) := by
  intro i
  refine ⟨h.1 i,h.2.1 i,?_⟩
  have H := h.2.2
  clear h
  induction H with
  | refl => exact .refl
  | @tail a b _ step ih =>
    rcases step with ⟨_,_,j,hj,hrest⟩
    by_cases e : i = j
    · subst j; exact ih.tail hj
    · rw [← hrest i e]; exact ih

theorem cart_one {ι : Type*} [DecidableEq ι] {α : ι → Type*}
    {G : ∀ i, Graph (α i)} {x : ∀ i, α i} (hx : ∀ j, x j ∈ (G j).V)
    (i : ι) {b : α i} (h : Reach (G i) (x i) b) :
    Reach (Cart G) x (Function.update x i b) := by
  have hu (a : α i) (ha : a ∈ (G i).V) : Function.update x i a ∈ (Cart G).V := by
    intro j
    by_cases e : j = i
    · subst j; simpa using ha
    · simpa [Function.update_of_ne e] using hx j
  refine ⟨hx,hu b h.2.1,?_⟩
  have H : ReflTransGen (Cart G).E (Function.update x i (x i)) (Function.update x i b) := by
    have hwalk := h.2.2
    clear h
    induction hwalk with
    | refl => exact .refl
    | @tail a c _ step ih =>
      exact ih.tail ⟨hu a ((G i).valid step).1,hu c ((G i).valid step).2,i,
        by simpa using step,fun j e => by simp [Function.update_of_ne e]⟩
  simpa using H

noncomputable def patch {ι : Type*} [DecidableEq ι] {α : ι → Type*}
    (x y : ∀ i, α i) (S : Finset ι) : ∀ i, α i :=
  fun i => if i ∈ S then y i else x i

theorem patch_insert {ι : Type*} [DecidableEq ι] {α : ι → Type*}
    (x y : ∀ i, α i) (S : Finset ι) (i : ι) :
    patch x y (insert i S) = Function.update (patch x y S) i (y i) := by
  funext j
  by_cases e : j = i
  · subst j; simp [patch]
  · simp [patch,e]

theorem cart_backward {ι : Type*} [Fintype ι] {α : ι → Type*} {G : ∀ i, Graph (α i)}
    {x y : ∀ i, α i} (h : ∀ i, Reach (G i) (x i) (y i)) :
    Reach (Cart G) x y := by
  classical
  have H (S : Finset ι) : Reach (Cart G) x (patch x y S) := by
    induction S using Finset.induction_on with
    | empty =>
      simpa [patch] using Reach.refl (G := Cart G) (x := x) (fun i => (h i).1)
    | @insert i S hi ih =>
      rw [patch_insert]
      apply ih.trans
      apply cart_one ih.2.1
      simpa [patch,hi] using h i
  have heq : patch x y Finset.univ = y := by funext i; simp [patch]
  rw [← heq]
  exact H Finset.univ

theorem cart_reach_iff {ι : Type*} [Fintype ι] {α : ι → Type*}
    (G : ∀ i, Graph (α i)) (x y : ∀ i, α i) :
    Reach (Cart G) x y ↔ ∀ i, Reach (G i) (x i) (y i) :=
  ⟨cart_forward,cart_backward⟩
end Factored

#print axioms Factored.Reach.refl
#print axioms Factored.Reach.edge
#print axioms Factored.Reach.trans
#print axioms Factored.cart_forward
#print axioms Factored.cart_one
#print axioms Factored.patch_insert
#print axioms Factored.cart_backward
#print axioms Factored.cart_reach_iff
