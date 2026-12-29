import Mathlib.Tactic
namespace GenealogySplitFormal
mutual
inductive Tree where
 | terminal : Bool → Tree
 | branch : Forest → Tree
inductive Forest where
 | nil : Forest
 | cons : Tree → Forest → Forest
end
structure Counts where
 terminals : Nat
 roots : Nat
 excess : Nat
def add (x y : Counts) : Counts :=
 ⟨x.terminals+y.terminals,x.roots+y.roots,x.excess+y.excess⟩
mutual
def treeStats : Tree → Counts
 | .terminal chosen => if chosen then ⟨1,1,0⟩ else ⟨0,0,0⟩
 | .branch c =>
   let s := forestStats c
   ⟨s.terminals, if s.roots=0 then 0 else 1, s.excess+(s.roots-1)⟩
def forestStats : Forest → Counts
 | .nil => ⟨0,0,0⟩
 | .cons t f => add (treeStats t) (forestStats f)
end
def valid (s : Counts) : Prop :=
 s.terminals = s.roots+s.excess ∧ (s.roots=0 ↔ s.terminals=0)
mutual
theorem tree_invariant (t : Tree) :
 valid (treeStats t) ∧ (treeStats t).roots ≤ 1 := by
 cases t with
 | terminal b => cases b <;> simp [treeStats,valid]
 | branch c =>
   have h := forest_invariant c
   unfold valid at h
   change valid ⟨(forestStats c).terminals, if (forestStats c).roots=0 then 0 else 1,
       (forestStats c).excess+((forestStats c).roots-1)⟩ ∧
       (if (forestStats c).roots=0 then 0 else 1) ≤ 1
   unfold valid
   dsimp
   by_cases hz : (forestStats c).roots=0
   · simp [hz]
     have ht := h.2.mp hz
     omega
   · simp [hz]
     have ht : (forestStats c).terminals ≠ 0 := fun he => hz (h.2.mpr he)
     omega
theorem forest_invariant (f : Forest) : valid (forestStats f) := by
 cases f with
 | nil => simp [forestStats,valid]
 | cons t f =>
   have ht := (tree_invariant t).1
   have hf := forest_invariant f
   unfold valid at ht hf
   change valid (add (treeStats t) (forestStats f))
   unfold valid add
   dsimp
   constructor
   · omega
   · constructor
     · intro h
       have h1 : (treeStats t).roots=0 := by omega
       have h2 : (forestStats f).roots=0 := by omega
       rw [ht.2.mp h1,hf.2.mp h2]
     · intro h
       have h1 : (treeStats t).terminals=0 := by omega
       have h2 : (forestStats f).terminals=0 := by omega
       rw [ht.2.mpr h1,hf.2.mpr h2]
end
theorem exact_duplicate_loss (f : Forest) :
 (forestStats f).excess=(forestStats f).terminals-(forestStats f).roots := by
 have h := (forest_invariant f).1
 omega
theorem bounded_duplicate_loss (f : Forest) :
 (forestStats f).excess≤(forestStats f).terminals := by
 rw [exact_duplicate_loss]
 exact Nat.sub_le _ _
theorem tree_active_iff (t : Tree) :
 (treeStats t).roots=1 ↔ 0<(treeStats t).terminals := by
 have h := tree_invariant t
 have h1 := h.1.2
 omega
def occupied : List Nat → Nat
 | [] => 0
 | h::t => (if h=0 then 0 else 1)+occupied t
def crossPairs : List Nat → Nat
 | [] => 0
 | h::t => h*t.sum+crossPairs t
theorem occupied_le_sum (cs : List Nat) : occupied cs≤cs.sum := by
 induction cs with
 | nil => simp [occupied]
 | cons h t ih =>
   simp only [occupied,List.sum_cons]
   by_cases hz : h=0 <;> simp [hz] <;> omega
theorem pairs_bound (cs : List Nat) : (occupied cs).choose 2 ≤ crossPairs cs := by
 induction cs with
 | nil => decide
 | cons h t ih =>
   by_cases hz : h=0
   · simpa [occupied,crossPairs,hz] using ih
   · simp only [occupied,crossPairs,hz,if_false]
     rw [show 1+occupied t=occupied t+1 by omega,Nat.choose_succ_succ]
     simp only [Nat.choose_one_right]
     change occupied t + (occupied t).choose 2 ≤ h*t.sum+crossPairs t
     have h1 : 1≤h := by omega
     have hm := Nat.mul_le_mul_right t.sum h1
     simp only [one_mul] at hm
     have ho := occupied_le_sum t
     omega
theorem excess_le_choose (r : Nat) : r-1≤r.choose 2 := by
 cases r with
 | zero => decide
 | succ r =>
   rw [Nat.choose_succ_succ]
   simp
theorem local_excess_bounds (cs : List Nat) :
 occupied cs-1≤cs.sum ∧ occupied cs-1≤crossPairs cs := by
 exact ⟨le_trans (Nat.sub_le _ _) (occupied_le_sum cs),le_trans (excess_le_choose _) (pairs_bound cs)⟩
def childCounts : Forest → List Nat
 | .nil => []
 | .cons t f => (treeStats t).terminals :: childCounts f
theorem child_sum (f : Forest) : (childCounts f).sum = (forestStats f).terminals := by
 induction f using Forest.recOn (motive_1 := fun _ => True) with
 | terminal b => trivial
 | branch c ih => trivial
 | nil => rfl
 | cons t f iht ihf => simp [childCounts,forestStats,add,ihf]
theorem child_occupied (f : Forest) : occupied (childCounts f) = (forestStats f).roots := by
 induction f using Forest.recOn (motive_1 := fun _ => True) with
 | terminal b => trivial
 | branch c ih => trivial
 | nil => rfl
 | cons t f iht ihf =>
   simp only [childCounts,occupied,forestStats,add,ihf]
   have h := tree_invariant t
   by_cases hz : (treeStats t).terminals=0
   · have hr := h.1.2.mpr hz
     simp [hz,hr]
   · have hr := (tree_active_iff t).mpr (Nat.pos_of_ne_zero hz)
     simp [hz,hr]
theorem actual_branch_excess_bound (f : Forest) :
 (forestStats f).roots-1 ≤ (forestStats f).terminals ∧
 (forestStats f).roots-1 ≤ crossPairs (childCounts f) := by
 simpa only [child_occupied,child_sum] using local_excess_bounds (childCounts f)
end GenealogySplitFormal
#print axioms GenealogySplitFormal.tree_invariant
#print axioms GenealogySplitFormal.forest_invariant
#print axioms GenealogySplitFormal.exact_duplicate_loss
#print axioms GenealogySplitFormal.bounded_duplicate_loss
#print axioms GenealogySplitFormal.tree_active_iff
#print axioms GenealogySplitFormal.occupied_le_sum
#print axioms GenealogySplitFormal.pairs_bound
#print axioms GenealogySplitFormal.excess_le_choose
#print axioms GenealogySplitFormal.local_excess_bounds
#print axioms GenealogySplitFormal.child_sum
#print axioms GenealogySplitFormal.child_occupied
#print axioms GenealogySplitFormal.actual_branch_excess_bound
