import Factored.Overlap

open Relation
namespace Factored

def TensorFamily {ι : Type*} {α : ι → Type*} (G : ∀ i, Graph (α i)) :
    Graph (∀ i, α i) where
  V := {x | ∀ i, x i ∈ (G i).V}
  E := fun x y => ∀ i, (G i).E (x i) (y i)
  valid := fun h => ⟨fun i => ((G i).valid (h i)).1,fun i => ((G i).valid (h i)).2⟩

inductive Trace {α : Type*} (E : Bool → α → α → Prop) : List Bool → α → α → Prop
  | nil (x) : Trace E [] x x
  | cons {b w x y z} : E b x y → Trace E w y z → Trace E (b::w) x z

theorem trace_closure {α : Type*} {E : Bool → α → α → Prop} {x y} :
    ReflTransGen (fun a b => ∃ c, E c a b) x y ↔ ∃ w, Trace E w x y := by
  constructor
  · intro h
    induction h using ReflTransGen.head_induction_on with
    | refl => exact ⟨[],.nil _⟩
    | head he _ ih =>
      obtain ⟨b,hb⟩ := he
      obtain ⟨w,hw⟩ := ih
      exact ⟨b::w,.cons hb hw⟩
  · rintro ⟨w,h⟩
    induction h with
    | nil => exact .refl
    | @cons b w x y z hb hw ih => exact ih.head ⟨b,hb⟩

theorem trace_nil_eq {α : Type*} {E : Bool → α → α → Prop} {x y} (h : Trace E [] x y) : x = y := by cases h; rfl

theorem trace_tensor {ι : Type*} {α : ι → Type*}
    (G : Bool → ∀ i, Graph (α i)) (w : List Bool) (x y : ∀ i, α i) :
    Trace (fun b => (TensorFamily (G b)).E) w x y ↔
      ∀ i, Trace (fun b => (G b i).E) w (x i) (y i) := by
  constructor
  · intro h
    induction h with
    | nil => exact fun _ => .nil _
    | cons hb _ ih => exact fun i => .cons (hb i) (ih i)
  · intro h
    induction w generalizing x with
    | nil =>
      have e : x = y := by
        funext i
        have hi := h i
        exact trace_nil_eq hi
      subst y; exact .nil _
    | cons b w ih =>
      classical
      have H (i : ι) : ∃ z : α i, (G b i).E (x i) z ∧
          Trace (fun b => (G b i).E) w z (y i) := by
        have hi := h i
        cases hi with
        | cons he hw => exact ⟨_,he,hw⟩
      choose z hz hw using H
      exact .cons hz (ih z hw)

-- Shared full vertex universe is the premise of the source construction.
theorem single_union_tensor_synchrony {ι : Type*} {α : ι → Type*}
    (G : Bool → ∀ i, Graph (α i)) (hfull : ∀ b i (x : α i), x ∈ (G b i).V)
    (s t : ∀ i, α i) :
    Reach (Union (fun b => TensorFamily (G b))) s t ↔
      ∃ w : List Bool, ∀ i, Trace (fun b => (G b i).E) w (s i) (t i) := by
  constructor
  · intro h
    obtain ⟨w,hw⟩ := trace_closure.1 h.2.2
    exact ⟨w,(trace_tensor G w s t).1 hw⟩
  · rintro ⟨w,hw⟩
    exact ⟨⟨false,fun i => hfull false i (s i)⟩,⟨false,fun i => hfull false i (t i)⟩,
      trace_closure.2 ⟨w,(trace_tensor G w s t).2 hw⟩⟩
end Factored

#print axioms Factored.trace_closure
#print axioms Factored.trace_nil_eq
#print axioms Factored.trace_tensor
#print axioms Factored.single_union_tensor_synchrony
