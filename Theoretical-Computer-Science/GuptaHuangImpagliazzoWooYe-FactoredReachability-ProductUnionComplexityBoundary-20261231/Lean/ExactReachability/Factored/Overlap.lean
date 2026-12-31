import Factored.Cartesian

open Relation
namespace Factored

def Union {α} (G : Bool → Graph α) : Graph α where
  V := {x | ∃ b, x ∈ (G b).V}
  E := fun x y => ∃ b, (G b).E x y
  valid := fun ⟨b,h⟩ => ⟨⟨b,(G b).valid h |>.1⟩,⟨b,(G b).valid h |>.2⟩⟩

def Overlap {α} (G : Bool → Graph α) (x : α) : Prop :=
  ∀ b, x ∈ (G b).V

def Middle {α} (G : Bool → Graph α) : Graph α where
  V := {x | Overlap G x}
  E := fun x y => Overlap G x ∧ Overlap G y ∧ ∃ b, Reach (G b) x y
  valid := fun h => ⟨h.1,h.2.1⟩

theorem overlap_pair {α} {G : Bool → Graph α} {x : α} {b c : Bool}
    (h : x ∈ (G b).V) (k : x ∈ (G c).V) (ne : b ≠ c) : Overlap G x := by
  intro d
  cases b <;> cases c <;> cases d <;> simp_all

theorem reach_mono {α} {A B : Graph α} (hv : A.V ⊆ B.V)
    (he : ∀ {x y}, A.E x y → B.E x y) {x y} (h : Reach A x y) : Reach B x y := by
  refine ⟨hv h.1,hv h.2.1,?_⟩
  exact h.2.2.mono fun _ _ => he

theorem union_lift {α} {G : Bool → Graph α} {b x y} (h : Reach (G b) x y) :
    Reach (Union G) x y :=
  reach_mono (A := G b) (B := Union G) (fun _ hx => ⟨b,hx⟩) (fun he => ⟨b,he⟩) h

theorem middle_lift {α} {G : Bool → Graph α} {x y} (h : Reach (Middle G) x y) :
    Reach (Union G) x y := by
  refine ⟨⟨false,h.1 false⟩,⟨false,h.2.1 false⟩,?_⟩
  have hh := h.2.2
  clear h
  induction hh with
  | refl => exact .refl
  | tail _ he ih =>
    obtain ⟨_,_,b,hw⟩ := he
    exact ih.trans (union_lift (b := b) hw).2.2

def Cross {α} (G : Bool → Graph α) (x y : α) : Prop :=
  ∃ l r a b, Reach (G l) x a ∧ Reach (Middle G) a b ∧ Reach (G r) b y

def Criterion {α} (G : Bool → Graph α) (x y : α) : Prop :=
  (∃ b, Reach (G b) x y) ∨ Cross G x y

theorem criterion_tail {α} {G : Bool → Graph α} {x y z}
    (h : Criterion G x y) (step : (Union G).E y z) : Criterion G x z := by
  obtain ⟨c,hc⟩ := step
  rcases h with ⟨b,hb⟩ | ⟨l,r,a,d,hl,hm,hr⟩
  · by_cases e : b = c
    · subst c; exact Or.inl ⟨b,hb.trans (Reach.edge hc)⟩
    · have v := overlap_pair hb.2.1 ((G c).valid hc).1 e
      exact Or.inr ⟨b,c,y,y,hb,Reach.refl (G := Middle G) v,Reach.edge hc⟩
  · by_cases e : r = c
    · subst c; exact Or.inr ⟨l,r,a,d,hl,hm,hr.trans (Reach.edge hc)⟩
    · have v := overlap_pair hr.2.1 ((G c).valid hc).1 e
      have hnew : (Middle G).E d y := ⟨hm.2.1,v,r,hr⟩
      exact Or.inr ⟨l,c,a,y,hl,hm.trans (Reach.edge hnew),Reach.edge hc⟩

theorem union_criterion {α} (G : Bool → Graph α) (x y : α) :
    Reach (Union G) x y ↔ Criterion G x y := by
  constructor
  · intro h
    have hv := h.1
    have hw := h.2.2
    clear h
    induction hw with
    | refl =>
      obtain ⟨b,hb⟩ := hv
      exact Or.inl ⟨b,Reach.refl hb⟩
    | tail _ he ih => exact criterion_tail ih he
  · rintro (⟨b,h⟩ | ⟨l,r,a,b,hl,hm,hr⟩)
    · exact union_lift h
    · exact (union_lift hl).trans ((middle_lift hm).trans (union_lift hr))

def CartesianBranches {ι : Type*} {α : ι → Type*}
    (G : Bool → ∀ i, Graph (α i)) : Bool → Graph (∀ i, α i) :=
  fun b => Cart (G b)

def CoordinateMiddle {ι : Type*} {α : ι → Type*}
    (G : Bool → ∀ i, Graph (α i)) (i : ι) : Graph (α i) :=
  Middle (fun b => G b i)

theorem middle_cart_forward {ι : Type*} {α : ι → Type*}
    {G : Bool → ∀ i, Graph (α i)} {x y}
    (h : Reach (Middle (CartesianBranches G)) x y) :
    ∀ i, Reach (CoordinateMiddle G i) (x i) (y i) := by
  intro i
  refine ⟨fun b => h.1 b i,fun b => h.2.1 b i,?_⟩
  have hw := h.2.2
  clear h
  induction hw with
  | refl => exact .refl
  | tail _ step ih =>
    obtain ⟨h1,h2,b,hb⟩ := step
    exact ih.tail ⟨fun c => h1 c i,fun c => h2 c i,b,cart_forward hb i⟩

theorem coordinate_middle_cart_edge {ι : Type*} [Fintype ι] {α : ι → Type*}
    {G : Bool → ∀ i, Graph (α i)} {x y}
    (h : (Cart (CoordinateMiddle G)).E x y) :
    (Middle (CartesianBranches G)).E x y := by
  rcases h with ⟨hx,hy,i,hi,he⟩
  obtain ⟨_,_,b,hb⟩ := hi
  refine ⟨fun c j => hx j c,fun c j => hy j c,b,cart_backward ?_⟩
  intro j
  by_cases e : j = i
  · subst j; exact hb
  · rw [← he j e]
    exact Reach.refl (hx j b)

theorem middle_cart_iff {ι : Type*} [Fintype ι] {α : ι → Type*}
    (G : Bool → ∀ i, Graph (α i)) (x y : ∀ i, α i) :
    Reach (Middle (CartesianBranches G)) x y ↔
      ∀ i, Reach (CoordinateMiddle G i) (x i) (y i) := by
  refine ⟨middle_cart_forward,?_⟩
  intro h
  exact reach_mono (A := Cart (CoordinateMiddle G)) (B := Middle (CartesianBranches G)) (fun _ hv b i => hv i b) coordinate_middle_cart_edge (cart_backward h)

theorem two_cartesian_components {ι : Type*} [Fintype ι] {α : ι → Type*}
    (G : Bool → ∀ i, Graph (α i)) (s t : ∀ i, α i) :
    Reach (Union (CartesianBranches G)) s t ↔
      (∃ b, ∀ i, Reach (G b i) (s i) (t i)) ∨
      (∃ l r : Bool, ∀ i, ∃ a d : α i,
        Reach (G l i) (s i) a ∧ Reach (CoordinateMiddle G i) a d ∧
          Reach (G r i) d (t i)) := by
  rw [union_criterion]
  constructor
  · rintro (⟨b,hb⟩ | ⟨l,r,a,d,hl,hm,hr⟩)
    · exact Or.inl ⟨b,cart_forward hb⟩
    · exact Or.inr ⟨l,r,fun i => ⟨a i,d i,cart_forward hl i,middle_cart_forward hm i,cart_forward hr i⟩⟩
  · rintro (⟨b,h⟩ | ⟨l,r,h⟩)
    · exact Or.inl ⟨b,cart_backward h⟩
    · classical
      choose a d ha hd ht using h
      exact Or.inr ⟨l,r,a,d,cart_backward ha,(middle_cart_iff G a d).2 hd,cart_backward ht⟩
end Factored

#print axioms Factored.overlap_pair
#print axioms Factored.reach_mono
#print axioms Factored.union_lift
#print axioms Factored.middle_lift
#print axioms Factored.criterion_tail
#print axioms Factored.union_criterion
#print axioms Factored.middle_cart_forward
#print axioms Factored.coordinate_middle_cart_edge
#print axioms Factored.middle_cart_iff
#print axioms Factored.two_cartesian_components
