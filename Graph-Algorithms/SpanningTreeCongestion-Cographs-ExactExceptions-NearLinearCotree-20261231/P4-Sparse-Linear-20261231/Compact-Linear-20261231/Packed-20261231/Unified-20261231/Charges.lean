import Interpreter
namespace Compact.Engine
open Packed

structure Evidence (q H n : Nat) (r : Log) : Prop where
  walk : Walk 0 4 q H n r.bulk
  nodes : r.forks < n
  cursor : r.ticks ≤ 2*r.bulk + 4*r.forks

variable {q H n m : Nat} {x y : Log} {l r : Tree} {a b : Job}
theorem combine (left : Evidence q n n x) (right : Evidence q H m y)
    (la : Sized n H a) (lb : Sized n H b) (pos : 0<n) (lt : n ≤ m) :
    Evidence q H (n+m) (mergeLog q a b x y) := by
  constructor
  · unfold mergeLog
    dsimp only
    by_cases h : b.cost q - 2 ≤ a.cost q - 2
    · rw [Nat.max_eq_left h]
      exact .fork pos lt la left.walk right.walk
    · rw [Nat.max_eq_right (by omega : a.cost q - 2 ≤ b.cost q - 2)]
      exact .fork pos lt lb left.walk right.walk
  · have := left.nodes
    have := right.nodes
    simp only [mergeLog];omega
  · have := left.cursor
    have := right.cursor
    simp only [mergeLog];omega

theorem guarded {t : Tree} {u : Tail} {B : Bag} {T : Int} {base : Nat}
    (d light : Bool) (h : State (desk (labels t) B) u)
    (ih : ∀ v, State (qty (labels t)) v → Evidence q H (size t) (evaluate q T t base v)) :
    Evidence q H (size t)
      (gate q d (labels t) (side d light T (labels t) B u) (evaluate q T t base)) := by
  unfold gate
  split
  · next ok => exact ih _ ((project (.stop [] (labels t)) q d light T h rfl).1 ok)
  · exact ⟨.stop _ _,positive t,Nat.le_refl _⟩

theorem emitted (t : Tree) (q : Nat) (T : Int) (base H : Nat) (u : Tail)
    (o : Oriented t) (s : State (qty (labels t)) u) (h : size t ≤ H) :
    Evidence q H (size t) (evaluate q T t base u) := by
  induction t generalizing H u base with
  | tip x c sp =>
    exact ⟨.stop _ _,positive (.tip x c sp),Nat.le_refl _⟩
  | fork d l r il ir =>
    obtain ⟨lt,ol,orr⟩ := o
    have g : State (desk (labels l) (labels r)) u := by rw [desk_swap];exact s
    have e : size (.fork d l r) = size l + size r := List.length_append
    rw [e] at h ⊢
    have left := guarded (q:=q) (T:=T) (base:=base) (H:=size l) d true g
      (fun v ev => il _ _ _ ol ev (Nat.le_refl _))
    have right := guarded (q:=q) (T:=T) (base:=base+size l) (H:=H) (t:=r) (B:=labels l)
      d false s (fun v ev => ir _ _ _ orr ev (by omega))
    have a := (resources d true T _ _ u g H h).2
    have b := (resources d false T (labels r) (labels l) u s H
      (by change size r+size l ≤ H;omega)).2
    exact combine left right a b (positive l) lt

/-- The non-constant part of both cursor traversals is bounded by
twice the larger trace at each fork. This is charged even for a failed
child. n counts the labels, including the contents of every terminal. -/
theorem cursor_bound {t : Tree} (o : Oriented t) (T : Int) (q : Nat)
    (bits : rank (size t) ≤ 128*q) (pos : 0 < q) :
    (execute q T t).ticks ≤ 20484 * size t := by
  have e := emitted t q T 0 (size t) _ o (root_state t) (Nat.le_refl _)
  have u := decision e.walk bits pos
  have a := e.nodes
  have b := e.cursor
  simp only [Nat.pow_zero,Nat.one_mul] at u
  unfold execute;omega

theorem simultaneous {t : Tree} (o : Oriented t) (T : Int) (q : Nat)
    (bits : rank (size t) ≤ 128*q) (pos : 0 < q) :
    let z := execute q T t
    (∀ i, i ∈ z.hits ↔ ∃ p, RouteAt T t 0 i p ∧ Run false p.2 []) ∧
    Evidence q (size t) (size t) z ∧ z.ticks ≤ 20484 * size t :=
  ⟨all_centers q T t,emitted t q T 0 _ _ o (root_state t) (Nat.le_refl _),
    cursor_bound o T q bits pos⟩
end Compact.Engine
#print axioms Compact.Engine.emitted
#print axioms Compact.Engine.simultaneous
