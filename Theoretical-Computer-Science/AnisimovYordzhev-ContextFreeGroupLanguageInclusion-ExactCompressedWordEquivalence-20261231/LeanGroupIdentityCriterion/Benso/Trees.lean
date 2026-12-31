import Mathlib.Tactic
namespace Benso
universe u v
variable {V : Type u} {T : Type v}
inductive Tree (V : Type u) (T : Type v) where
  | leaf : T → Tree V T
  | node : V → List (Tree V T) → Tree V T
def symbol : Tree V T → V ⊕ T
  | .leaf a => .inr a
  | .node A _ => .inl A
def yield : Tree V T → List T
  | .leaf a => [a]
  | .node _ ts => ts.flatMap (fun t => yield t)
termination_by t => sizeOf t
decreasing_by all_goals simp_wf; have := List.sizeOf_lt_of_mem ‹_›; omega
def labels : Tree V T → List V
  | .leaf _ => []
  | .node A ts => A :: ts.flatMap labels
termination_by t => sizeOf t
decreasing_by all_goals simp_wf; have := List.sizeOf_lt_of_mem ‹_›; omega
abbrev Grammar (V : Type u) (T : Type v) := V → List (V ⊕ T) → Prop
def valid (P : Grammar V T) : Tree V T → Prop
  | .leaf _ => True
  | .node A ts => P A (ts.map symbol) ∧ ∀ t ∈ ts, valid P t
termination_by t => sizeOf t
decreasing_by all_goals simp_wf; have := List.sizeOf_lt_of_mem ‹_›; omega
@[simp] theorem yield_leaf (a : T) : yield (Tree.leaf (V := V) a) = [a] := by rw [yield]
@[simp] theorem yield_node (A : V) (ts : List (Tree V T)) :
    yield (.node A ts) = ts.flatMap yield := by rw [yield]
@[simp] theorem labels_leaf (a : T) : labels (Tree.leaf (V := V) a) = [] := by rw [labels]
@[simp] theorem labels_node (A : V) (ts : List (Tree V T)) :
    labels (.node A ts) = A :: ts.flatMap labels := by rw [labels]
@[simp] theorem valid_leaf (P : Grammar V T) (a : T) : valid P (.leaf a) := by rw [valid]; trivial
@[simp] theorem valid_node (P : Grammar V T) (A : V) (ts : List (Tree V T)) :
    valid P (.node A ts) ↔ P A (ts.map symbol) ∧ ∀ t ∈ ts, valid P t := by rw [valid]
theorem subtree_size (A : V) (ts : List (Tree V T)) {t : Tree V T} (ht : t ∈ ts) :
    sizeOf t < sizeOf (Tree.node A ts) := by
  have := List.sizeOf_lt_of_mem ht
  simp_wf
  omega
def noRepeat (forbidden : Set V) : Tree V T → Prop
  | .leaf _ => True
  | .node A ts => A ∉ forbidden ∧ ∀ t ∈ ts, noRepeat (insert A forbidden) t
termination_by t => sizeOf t
decreasing_by all_goals simp_wf; have := List.sizeOf_lt_of_mem ‹_›; omega
@[simp] theorem noRepeat_leaf (F : Set V) (a : T) : noRepeat F (Tree.leaf a) := by rw [noRepeat]; trivial
@[simp] theorem noRepeat_node (F : Set V) (A : V) (ts : List (Tree V T)) :
    noRepeat F (.node A ts) ↔ A ∉ F ∧ ∀ t ∈ ts, noRepeat (insert A F) t := by rw [noRepeat]
end Benso

#print axioms Benso.Tree
#print axioms Benso.symbol
#print axioms Benso.yield
#print axioms Benso.labels
#print axioms Benso.Grammar
#print axioms Benso.valid
#print axioms Benso.subtree_size
#print axioms Benso.noRepeat
