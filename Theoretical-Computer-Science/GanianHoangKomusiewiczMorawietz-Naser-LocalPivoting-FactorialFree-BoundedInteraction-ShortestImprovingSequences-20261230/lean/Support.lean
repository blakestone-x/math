import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Basic

namespace PivotSupport

variable {A B : Type*} [DecidableEq A]

abbrev Assignment (A B : Type*) := A → B
abbrev Move (A B : Type*) := A×B

def applyMove (x : Assignment A B) (m : Move A B) : Assignment A B :=
  Function.update x m.1 m.2

def endState (x : Assignment A B) (l : List (Move A B)) : Assignment A B :=
  l.foldl applyMove x

def support (l : List (Move A B)) : Finset A := (l.map Prod.fst).toFinset

def LegalPath (ok : Assignment A B → Move A B → Prop) (x : Assignment A B) :
    List (Move A B) → Prop
  | [] => True
  | m::l => ok x m ∧ LegalPath ok (applyMove x m) l

def LocalOptimum (ok : Assignment A B → Move A B → Prop) (x : Assignment A B) : Prop :=
  ∀ m, ¬ok x m

def Closed (N : A → Finset A) (v : A) : Finset A := insert v (N v)

def LocalDependency (N : A → Finset A) (ok : Assignment A B → Move A B → Prop) : Prop :=
  ∀ x y (m : Move A B), (∀ w∈Closed N m.1, x w=y w) → (ok x m ↔ ok y m)

def SymmetricN (N : A → Finset A) : Prop := ∀ u v, u∈N v → v∈N u

theorem support_nil : support ([] : List (Move A B))=∅ := rfl

theorem support_cons (m : Move A B) (l : List (Move A B)) :
    support (m::l)=insert m.1 (support l) := by simp [support]

theorem support_append (l r : List (Move A B)) :
    support (l++r)=support l∪support r := by simp [support]

theorem support_card (l : List (Move A B)) : (support l).card ≤ l.length := by
  induction l with
  | nil => simp [support]
  | cons m l ih =>
    rw [support_cons]
    have h := Finset.card_insert_le (a:=m.1) (s:=support l)
    simp only [List.length_cons]
    omega

theorem support_single (m : Move A B) : support [m]={m.1} := by simp [support]

theorem endState_append (x : Assignment A B) (l r : List (Move A B)) :
    endState x (l++r)=endState (endState x l) r := by simp [endState,List.foldl_append]

theorem endState_cons (x : Assignment A B) (m : Move A B) (l : List (Move A B)) :
    endState x (m::l)=endState (applyMove x m) l := rfl

theorem endState_unchanged (x : Assignment A B) (l : List (Move A B)) (v : A)
    (hv : v∉support l) : endState x l v=x v := by
  induction l generalizing x with
  | nil => rfl
  | cons m l ih =>
    rw [support_cons,Finset.mem_insert,not_or] at hv
    rw [endState_cons,ih _ hv.2]
    exact Function.update_of_ne hv.1 _ _

theorem legalPath_append {ok : Assignment A B → Move A B → Prop} (x : Assignment A B)
    (l r : List (Move A B)) :
    LegalPath ok x (l++r) ↔ LegalPath ok x l ∧ LegalPath ok (endState x l) r := by
  induction l generalizing x with
  | nil => simp [LegalPath,endState]
  | cons m l ih =>
    rw [List.cons_append,LegalPath,LegalPath,ih,endState_cons]
    tauto

theorem closed_symmetric {N : A → Finset A} (hN : SymmetricN N) {a b : A} :
    a∈Closed N b → b∈Closed N a := by
  simp only [Closed,Finset.mem_insert]
  rintro (h|h)
  · exact Or.inl h.symm
  · exact Or.inr (hN _ _ h)

noncomputable def InitialRoots [Fintype A] (ok : Assignment A B → Move A B → Prop)
    (x : Assignment A B) : Finset A := by
  classical
  exact Finset.univ.filter fun a => ∃ b : B, ok x (a,b)

omit [DecidableEq A] in
theorem mem_roots [Fintype A] (ok : Assignment A B → Move A B → Prop) (x : Assignment A B) (a : A) :
    a∈InitialRoots ok x ↔ ∃ b : B, ok x (a,b) := by
  classical
  simp [InitialRoots]

theorem roots_covered [Fintype A] {N : A → Finset A} (hN : SymmetricN N)
    {ok : Assignment A B → Move A B → Prop} (hlocal : LocalDependency N ok)
    (x : Assignment A B) (l : List (Move A B)) (hopt : LocalOptimum ok (endState x l)) :
    InitialRoots ok x ⊆ (support l).biUnion (Closed N) := by
  intro a ha
  obtain ⟨b,hb⟩ := (mem_roots ok x a).mp ha
  by_contra hn
  have hunch : ∀ w∈Closed N a, x w=endState x l w := by
    intro w hw
    apply Eq.symm
    apply endState_unchanged
    intro hs
    exact hn (Finset.mem_biUnion.mpr ⟨w,hs,closed_symmetric hN hw⟩)
  exact hopt (a,b) ((hlocal x (endState x l) (a,b) hunch).mp hb)

theorem roots_card_bound [Fintype A] {N : A → Finset A} (hN : SymmetricN N) (D : ℕ)
    (hD : ∀ a, (N a).card ≤ D)
    {ok : Assignment A B → Move A B → Prop} (hlocal : LocalDependency N ok)
    (x : Assignment A B) (l : List (Move A B)) (hopt : LocalOptimum ok (endState x l)) :
    (InitialRoots ok x).card ≤ (D+1)*l.length := by
  calc
    _ ≤ ((support l).biUnion (Closed N)).card := Finset.card_le_card (roots_covered hN hlocal x l hopt)
    _ ≤ ∑ a ∈ support l, (Closed N a).card := Finset.card_biUnion_le
    _ ≤ ∑ a ∈ support l, (D+1) := by
      apply Finset.sum_le_sum
      intro a _
      exact (Finset.card_insert_le (a:=a) (s:=N a)).trans (by have := hD a; omega)
    _ = (support l).card*(D+1) := by simp
    _ ≤ l.length*(D+1) := Nat.mul_le_mul_right _ (support_card l)
    _ = _ := Nat.mul_comm _ _

/-- Constructive rooted connectivity, restricted to the included support. -/
inductive RootReach (N : A → Finset A) (R S : Finset A) : A → Prop
  | root {v} : v∈S → v∈R → RootReach N R S v
  | step {u v} : RootReach N R S u → v∈S → v∈N u → RootReach N R S v

def Rooted (N : A → Finset A) (R S : Finset A) : Prop :=
  ∀ v∈S, RootReach N R S v

omit [DecidableEq A] in
theorem rootReach_mem {N : A → Finset A} {R S : Finset A} {v : A} (h : RootReach N R S v) : v∈S := by
  cases h <;> assumption

omit [DecidableEq A] in
theorem rootReach_mono {N : A → Finset A} {R S T : Finset A} (hST : S⊆T) {v : A}
    (h : RootReach N R S v) : RootReach N R T v := by
  induction h with
  | root hs hr => exact .root (hST hs) hr
  | step h hu hv ih => exact .step ih (hST hu) hv

omit [DecidableEq A] in
theorem rooted_empty (N : A → Finset A) (R : Finset A) : Rooted N R ∅ := by simp [Rooted]

theorem rooted_insert {N : A → Finset A} {R S : Finset A} {v : A}
    (h : Rooted N R S) (hv : v∈R ∨ ∃ u∈S, v∈N u) : Rooted N R (insert v S) := by
  intro w hw
  rcases Finset.mem_insert.mp hw with he|he
  · subst w
    rcases hv with hv|⟨u,hu,hv⟩
    · exact .root (Finset.mem_insert_self _ _) hv
    · exact .step (rootReach_mono (Finset.subset_insert _ _) (h u hu)) (Finset.mem_insert_self _ _) hv
  · exact rootReach_mono (Finset.subset_insert _ _) (h w he)

/-- At the first occurrence of a moved variable, either it is a root or some
    earlier moved neighbour accounts for its newly available improvement. -/
theorem next_move_root_or_neighbor [Fintype A] {N : A → Finset A} (hN : SymmetricN N)
    {ok : Assignment A B → Move A B → Prop} (hlocal : LocalDependency N ok)
    (x : Assignment A B) (l : List (Move A B)) (m : Move A B) (hm : ok (endState x l) m)
    (hfresh : m.1∉support l) :
    m.1∈InitialRoots ok x ∨ ∃ v∈support l, m.1∈N v := by
  classical
  by_cases hn : ∃ v∈support l, m.1∈N v
  · exact Or.inr hn
  · left
    apply (mem_roots ok x m.1).2
    refine ⟨m.2,?_⟩
    have hagree : ∀ w∈Closed N m.1, x w=endState x l w := by
      intro w hw
      apply Eq.symm
      apply endState_unchanged
      intro hs
      rcases Finset.mem_insert.mp hw with h|h
      · exact hfresh (h ▸ hs)
      · exact hn ⟨w,hs,hN _ _ h⟩
    exact (hlocal x (endState x l) m hagree).mpr hm

theorem legal_support_rooted [Fintype A] {N : A → Finset A} (hN : SymmetricN N)
    {ok : Assignment A B → Move A B → Prop} (hlocal : LocalDependency N ok)
    (x : Assignment A B) (l : List (Move A B)) (hl : LegalPath ok x l) :
    Rooted N (InitialRoots ok x) (support l) := by
  induction l using List.reverseRecOn with
  | nil => exact rooted_empty _ _
  | append_singleton l m ih =>
    have hp := (legalPath_append x l [m]).mp hl
    have hm : ok (endState x l) m := hp.2.1
    rw [support_append,support_single,Finset.union_comm,Finset.singleton_union]
    by_cases he : m.1∈support l
    · rw [Finset.insert_eq_of_mem he]
      exact ih hp.1
    · exact rooted_insert (ih hp.1) (next_move_root_or_neighbor hN hlocal x l m hm he)

#print axioms support_nil
#print axioms support_cons
#print axioms support_append
#print axioms support_card
#print axioms support_single
#print axioms endState_append
#print axioms endState_cons
#print axioms endState_unchanged
#print axioms legalPath_append
#print axioms closed_symmetric
#print axioms mem_roots
#print axioms roots_covered
#print axioms roots_card_bound
#print axioms rootReach_mem
#print axioms rootReach_mono
#print axioms rooted_empty
#print axioms rooted_insert
#print axioms next_move_root_or_neighbor
#print axioms legal_support_rooted

end PivotSupport
