import Mathlib.Data.List.Count
import Mathlib.Tactic
namespace Masopust
abbrev Counter := Bool
inductive Core (Q : Type) where
  | Qstate (q : Q)
  | C (c : Counter)
  | P (c : Counter)
  | A (c : Counter)
  | B (c : Counter)
  | D (c : Counter)
  | R (c : Counter)
  | S (c : Counter)
  | K (c : Counter)
  | L (c : Counter)
  | H (c : Counter)
  | Z (c : Counter)
  | M (c : Counter) (q : Q)
  | E (c : Counter) (q : Q)
  | F (c : Counter) (q : Q)
  deriving DecidableEq

abbrev Nonterminal (Q : Type) := Core Q ⊕ Core Q
abbrev Sym (Q T : Type) := Nonterminal Q ⊕ T
abbrev active {Q : Type} : Core Q→Nonterminal Q := Sum.inl
abbrev inert {Q : Type} : Core Q→Nonterminal Q := Sum.inr
def guard {Q : Type} : Nonterminal Q→Bool×Nonterminal Q
  | .inr w => (true,inert w)
  | .inl (.Qstate q) => (false,inert (.Qstate q))
  | .inl (.C c) => (true,active (.P c))
  | .inl (.P c) => (false,inert (.P c))
  | .inl (.A c) => (false,active (.B c))
  | .inl (.B c) => (true,active (.K c))
  | .inl (.D c) => (true,active (.L c))
  | .inl (.R c) => (true,active (.B c))
  | .inl (.S c) => (false,active (.A c))
  | .inl (.K c) => (true,active (.D c))
  | .inl (.L c) => (false,active (.D c))
  | .inl (.H c) => (false,inert (.H c))
  | .inl (.Z c) => (false,active (.C c))
  | .inl (.M c q) => (true,active (.F c q))
  | .inl (.E c q) => (true,active (.M c q))
  | .inl (.F c q) => (false,active (.M c q))

theorem source_guard_injective {Q : Type} : Function.Injective (guard : Nonterminal Q→Bool×Nonterminal Q) := by
  intro a b h
  cases a with
  | inl a =>
    cases b with
    | inl b => cases a <;> cases b <;> simp_all [guard]
    | inr b => cases a <;> simp_all [guard]
  | inr a =>
    cases b with
    | inl b => cases b <;> simp_all [guard]
    | inr b => simpa [guard] using h

def guardAllows {Q T : Type} (a : Nonterminal Q) (w : List (Sym Q T)) : Prop :=
  if (guard a).1 then Sum.inl (guard a).2∈w else Sum.inl (guard a).2∉w

def Rewrite {Q T : Type} (P : Nonterminal Q→List (Sym Q T)→Prop)
    (u v : List (Sym Q T)) : Prop :=
  ∃ a rhs left right,P a rhs ∧ u=left++Sum.inl a::right ∧ v=left++rhs++right ∧ guardAllows a u

theorem source_inert_unconditional {Q T : Type} (a i : Nonterminal Q)
    (w : List (Sym Q T)) (h : guard a=(false,i)) (hi : Sum.inl i∉w) :
    guardAllows a w := by simp [guardAllows,h,hi]

end Masopust

#print axioms Masopust.source_guard_injective
#print axioms Masopust.source_inert_unconditional
