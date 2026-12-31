import VT.TypeClass
import Mathlib.GroupTheory.Index

open Relation
namespace VT
universe u v

def cayley {V M : Type*} [Group M] (G : Graph V) (p : V → M)
    (hne : ∀ x y, G.Adj x y → p x ≠ p y) : Graph M where
  Adj := fun x y => ∃ a b, G.Adj a b ∧ y = p b * (p a)⁻¹ * x
  symm := by
    rintro x y ⟨a,b,h,rfl⟩
    refine ⟨b,a,G.symm h,?_⟩
    simp [mul_assoc]
  loopless := by
    rintro x ⟨a,b,h,he⟩
    apply hne a b h
    have H : 1 = p b * (p a)⁻¹ := by
      have hh := congrArg (· * x⁻¹) he
      simpa [mul_assoc] using hh
    have hh := congrArg (· * p a) H
    simpa [mul_assoc] using hh

theorem cayley_right {V M : Type*} [Group M] {G : Graph V} {p : V → M}
    {hne : ∀ x y, G.Adj x y → p x ≠ p y} (x y g : M) :
    (cayley G p hne).Adj (x*g) (y*g) ↔ (cayley G p hne).Adj x y := by
  constructor
  · rintro ⟨a,b,h,he⟩
    refine ⟨a,b,h,?_⟩
    exact mul_right_cancel (by simpa [mul_assoc] using he)
  · rintro ⟨a,b,h,rfl⟩
    exact ⟨a,b,h,by simp [mul_assoc]⟩

theorem cayley_transitive {V M : Type*} [Group M] (G : Graph V) (p : V → M)
    (hne : ∀ x y, G.Adj x y → p x ≠ p y) : Transitive (cayley G p hne) := by
  intro x y
  let g := x⁻¹*y
  refine ⟨⟨Equiv.mulRight g,fun a b => cayley_right a b g⟩,?_⟩
  change x*(x⁻¹*y)=y
  simp

theorem cayley_embedding {V M : Type*} [Group M] (G : Graph V) (p : V → M)
    (hne : ∀ x y, G.Adj x y → p x ≠ p y) : Nonempty (Hom G (cayley G p hne)) :=
  ⟨⟨p,fun {a b} h => ⟨a,b,h,by simp⟩⟩⟩

theorem cayley_degree_bound {V M : Type*} [Group M] [Finite V]
    (G : Graph V) (p : V → M) (hne : ∀ x y, G.Adj x y → p x ≠ p y) (x : M) :
    Nat.card {y : M // (cayley G p hne).Adj x y} ≤
      Nat.card {ab : V × V // G.Adj ab.1 ab.2} := by
  let f : {ab : V × V // G.Adj ab.1 ab.2} → {y : M // (cayley G p hne).Adj x y} :=
    fun ab => ⟨p ab.val.2 * (p ab.val.1)⁻¹ * x,ab.val.1,ab.val.2,ab.property,rfl⟩
  apply Nat.card_le_card_of_surjective f
  rintro ⟨y,a,b,hab,rfl⟩
  exact ⟨⟨(a,b),hab⟩,rfl⟩

def generated {M V : Type*} [Group M] (p : V → M) : Subgroup M :=
  Subgroup.closure (Set.range p)

def generator {M V : Type*} [Group M] (p : V → M) (v : V) : generated p :=
  ⟨p v,Subgroup.subset_closure ⟨v,rfl⟩⟩

theorem gen_ne {M V : Type*} [Group M] {G : Graph V} {p : V → M}
    (hne : ∀ x y, G.Adj x y → p x ≠ p y) :
    ∀ x y, G.Adj x y → generator p x ≠ generator p y := by
  intro x y h he
  exact hne x y h (congrArg Subtype.val he)

theorem cayley_walk_right {V M : Type*} [Group M] {G : Graph V} {p : V → M}
    {hne : ∀ x y, G.Adj x y → p x ≠ p y} {x y : M} (g : M)
    (h : ReflTransGen (cayley G p hne).Adj x y) :
    ReflTransGen (cayley G p hne).Adj (x*g) (y*g) :=
  ReflTransGen.lift (fun x => x*g) (fun a b => (cayley_right a b g).2) h

theorem generated_connected {V M : Type*} [Group M] {G : Graph V} {p : V → M}
    (hne : ∀ x y, G.Adj x y → p x ≠ p y) (v₀ : V) (h0 : p v₀ = 1)
    (hg : Connected G) : Connected (cayley G (generator p) (gen_ne hne)) := by
  let C := cayley G (generator p) (gen_ne hne)
  have hgen (v : V) : ReflTransGen C.Adj 1 (generator p v) := by
    have H := ReflTransGen.lift (generator p)
      (fun a b h => show C.Adj (generator p a) (generator p b) from ⟨a,b,h,by simp⟩)
      (hg v₀ v)
    have he : generator p v₀ = 1 := Subtype.ext h0
    rwa [he] at H
  have hevery (x : generated p) : ReflTransGen C.Adj 1 x := by
    rcases x with ⟨x,hx⟩
    induction hx using Subgroup.closure_induction with
    | mem x hx =>
      obtain ⟨v,rfl⟩ := hx
      exact hgen v
    | one => exact .refl
    | @mul a b ha hb ia ib =>
      have H := cayley_walk_right (G := G) (p := generator p) (hne := gen_ne hne)
        (⟨b,hb⟩ : generated p) ia
      change ReflTransGen C.Adj _ _ at H
      simpa using ib.trans (by simpa using H)
    | @inv a ha ia =>
      have H := cayley_walk_right (G := G) (p := generator p) (hne := gen_ne hne)
        (⟨a,ha⟩ : generated p)⁻¹ ia
      change ReflTransGen C.Adj _ _ at H
      have hh : ReflTransGen C.Adj (⟨a,ha⟩ : generated p)⁻¹ 1 := by simpa using H
      exact ReflTransGen.symmetric (fun _ _ => C.symm) hh
  intro x y
  exact (ReflTransGen.symmetric (fun _ _ => C.symm) (hevery x)).trans (hevery y)

end VT

#print axioms VT.cayley_right
#print axioms VT.cayley_transitive
#print axioms VT.cayley_embedding
#print axioms VT.cayley_degree_bound
#print axioms VT.gen_ne
#print axioms VT.cayley_walk_right
#print axioms VT.generated_connected
