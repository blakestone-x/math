import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Prod
open scoped BigOperators
namespace MSVC
variable {V : Type*} [DecidableEq V]
abbrev Edge (V : Type*) := V × V
abbrev Assignment (V : Type*) := Edge V → Bool

def endpoint (a : Assignment V) (e : Edge V) : V := if a e then e.1 else e.2

def load (E : Finset (Edge V)) (a : Assignment V) (v : V) : ℕ := ∑ e ∈ E, if endpoint a e=v then 1 else 0

def noIncident (E : Finset (Edge V)) (v : V) : Prop := ∀ e ∈ E, e.1≠v ∧ e.2≠v

theorem load_zero {E : Finset (Edge V)} {v : V} (h : noIncident E v) (a : Assignment V) : load E a v = 0 := by
  unfold load
  apply Finset.sum_eq_zero
  intro e he
  have hh := h e he
  unfold endpoint
  split_ifs <;> simp_all

theorem load_congr {E : Finset (Edge V)} {a b : Assignment V} (h : ∀ e ∈ E, a e=b e) (v : V) : load E a v = load E b v := by
  unfold load endpoint
  apply Finset.sum_congr rfl
  intro e he; rw [h e he]

theorem load_union (E F : Finset (Edge V)) (h : Disjoint E F) (a : Assignment V) (v : V) : load (E∪F) a v = load E a v+load F a v := by
  exact Finset.sum_union h

theorem load_insert (E : Finset (Edge V)) (e : Edge V) (he : e∉E) (a : Assignment V) (v : V) :
    load (insert e E) a v = load E a v+(if endpoint a e=v then 1 else 0) := by
  unfold load
  rw [Finset.sum_insert he,Nat.add_comm]

theorem load_total [Fintype V] (E : Finset (Edge V)) (a : Assignment V) : ∑ v, load E a v = E.card := by
  unfold load
  rw [Finset.sum_comm]
  simp

def histogram (F : Finset V) (E : Finset (Edge V)) (a : Assignment V) : Multiset ℕ := (F.val.map (load E a)).filter (· ≠ 0)

theorem hist_congr {F : Finset V} {E E' : Finset (Edge V)} {a a' : Assignment V}
    (h : ∀ v ∈ F, load E a v = load E' a' v) : histogram F E a = histogram F E' a' := by
  unfold histogram
  congr 1
  apply Multiset.map_congr rfl
  exact fun x hx => h x hx

theorem hist_union (F G : Finset V) (h : Disjoint F G) (E : Finset (Edge V)) (a : Assignment V) :
    histogram (F∪G) E a = histogram F E a + histogram G E a := by
  unfold histogram
  rw [Finset.union_val, ← Multiset.add_eq_union_iff_disjoint.mpr (Finset.disjoint_val.mpr h), Multiset.map_add,Multiset.filter_add]

theorem hist_insert (F : Finset V) (v : V) (h : v∉F) (E : Finset (Edge V)) (a : Assignment V) :
    histogram (insert v F) E a = (if load E a v=0 then 0 else {load E a v}) + histogram F E a := by
  unfold histogram
  rw [Finset.insert_val_of_notMem h,Multiset.map_cons,Multiset.filter_cons]
  split_ifs <;> simp_all

theorem hist_pos (F : Finset V) (E : Finset (Edge V)) (a : Assignment V) {r : ℕ} (hr : r ∈ histogram F E a) : 0<r := by
  exact Nat.pos_of_ne_zero (Multiset.mem_filter.mp hr).2

theorem hist_mass (F : Finset V) (E : Finset (Edge V)) (a : Assignment V) : (histogram F E a).sum = ∑ v ∈ F, load E a v := by
  unfold histogram
  let m := F.val.map (load E a)
  have h0 : (m.filter (· = 0)).sum = 0 := by simp [Multiset.sum_eq_zero_iff]
  change (m.filter (· ≠ 0)).sum = _
  calc
    _ = (m.filter (· ≠ 0)).sum+(m.filter (· = 0)).sum := by rw [h0,add_zero]
    _ = m.sum := by rw [←Multiset.sum_add]; congr 1; simpa using Multiset.filter_add_not (· ≠ 0) m
    _ = _ := rfl

theorem hist_mass_bound [Fintype V] (F : Finset V) (E : Finset (Edge V)) (a : Assignment V) : (histogram F E a).sum ≤ E.card := by
  rw [hist_mass,← load_total E a]
  exact Finset.sum_le_sum_of_subset (Finset.subset_univ F)

-- A positive histogram of total weight m is literally a Mathlib integer partition of m.
def histPartition (F : Finset V) (E : Finset (Edge V)) (a : Assignment V) : Nat.Partition (histogram F E a).sum :=
  ⟨histogram F E a, fun h => hist_pos F E a h,rfl⟩
end MSVC

#print axioms MSVC.Edge
#print axioms MSVC.Assignment
#print axioms MSVC.endpoint
#print axioms MSVC.load
#print axioms MSVC.noIncident
#print axioms MSVC.load_zero
#print axioms MSVC.load_congr
#print axioms MSVC.load_union
#print axioms MSVC.load_insert
#print axioms MSVC.load_total
#print axioms MSVC.histogram
#print axioms MSVC.hist_congr
#print axioms MSVC.hist_union
#print axioms MSVC.hist_insert
#print axioms MSVC.hist_pos
#print axioms MSVC.hist_mass
#print axioms MSVC.hist_mass_bound
#print axioms MSVC.histPartition
