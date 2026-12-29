import Objective
import Mathlib.Data.List.OfFn
import Mathlib.Data.List.FinRange
import Mathlib.Algebra.BigOperators.Fin
open scoped BigOperators
namespace MSVC
variable {V : Type} [Fintype V] [DecidableEq V]

theorem listSum_ofFn {n : ℕ} (f : Fin n → ℕ) : (List.ofFn f).sum = ∑ i,f i := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.ofFn_succ,List.sum_cons,Fin.sum_univ_succ,ih]

theorem weighted_ofFn {n : ℕ} (f : Fin n → ℕ) : weighted (List.ofFn f) = ∑ i,(i.val+1)*f i := by
  induction n with
  | zero => simp [weighted]
  | succ n ih =>
    rw [List.ofFn_succ,weighted,Fin.sum_univ_succ,listSum_ofFn,ih]
    simp only [Fin.val_zero,zero_add,one_mul,Fin.val_succ,add_mul]
    simp_rw [Finset.sum_add_distrib]
    omega

abbrev Order (V : Type) [Fintype V] := Fin (Fintype.card V) ≃ V

def pos (o : Order V) (v : V) : ℕ := (o.symm v).val+1

def coverCost (E : Finset (Edge V)) (o : Order V) : ℕ := ∑ e∈E,min (pos o e.1) (pos o e.2)

def assignmentCost (E : Finset (Edge V)) (a : Assignment V) (o : Order V) : ℕ := ∑ e∈E,pos o (endpoint a e)

def earlier (o : Order V) : Assignment V := fun e => decide (pos o e.1≤pos o e.2)

omit [DecidableEq V] in
theorem earlier_exact (E : Finset (Edge V)) (o : Order V) : assignmentCost E (earlier o) o=coverCost E o := by
  unfold assignmentCost coverCost
  apply Finset.sum_congr rfl
  intro e _
  unfold endpoint earlier
  by_cases h : pos o e.1≤pos o e.2
  · simp [h]
  · have h' := Nat.le_of_lt (Nat.lt_of_not_ge h)
    simp [h,min_eq_right h']

omit [DecidableEq V] in
theorem cover_le_assignment (E : Finset (Edge V)) (a : Assignment V) (o : Order V) : coverCost E o≤assignmentCost E a o := by
  unfold coverCost assignmentCost
  apply Finset.sum_le_sum
  intro e _; unfold endpoint; split_ifs
  · exact min_le_left _ _
  · exact min_le_right _ _

theorem assignment_load_cost (E : Finset (Edge V)) (a : Assignment V) (o : Order V) :
    assignmentCost E a o=∑ v,pos o v*load E a v := by
  unfold assignmentCost load
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e _
  simp_rw [mul_ite,mul_one,mul_zero]
  symm; exact Finset.sum_ite_eq_of_mem _ _ _ (Finset.mem_univ _)

def loadList (E : Finset (Edge V)) (a : Assignment V) (o : Order V) : List ℕ := List.ofFn (fun i => load E a (o i))

theorem assignment_weighted (E : Finset (Edge V)) (a : Assignment V) (o : Order V) : assignmentCost E a o=weighted (loadList E a o) := by
  rw [assignment_load_cost,loadList,weighted_ofFn]
  symm
  apply Fintype.sum_equiv o
  intro i; simp [pos]

def vertices (o : Order V) : List V := List.ofFn o

omit [DecidableEq V] in
theorem vertices_nodup (o : Order V) : (vertices o).Nodup := by
  apply List.nodup_iff_injective_get.mpr
  intro i j h
  simp [vertices] at h
  exact Fin.ext h

omit [DecidableEq V] in
theorem vertices_mem (o : Order V) (v : V) : v∈vertices o := by
  simp [vertices,List.mem_ofFn]; exact ⟨o.symm v,o.apply_symm_apply v⟩

omit [DecidableEq V] in
theorem vertices_length (o : Order V) : (vertices o).length = Fintype.card V := by simp [vertices]

omit [DecidableEq V] in
theorem vertices_perm (o p : Order V) : (vertices o).Perm (vertices p) :=
  List.perm_ext_iff_of_nodup (vertices_nodup o) (vertices_nodup p) |>.mpr (fun v => ⟨fun _ => vertices_mem p v,fun _ => vertices_mem o v⟩)

theorem loadList_map (E : Finset (Edge V)) (a : Assignment V) (o : Order V) : loadList E a o=(vertices o).map (load E a) := by simp [loadList,vertices,List.map_ofFn,Function.comp_def]

theorem loadList_perm (E : Finset (Edge V)) (a : Assignment V) (o p : Order V) : (loadList E a o).Perm (loadList E a p) := by
  rw [loadList_map,loadList_map]
  exact (vertices_perm o p).map _

theorem loadList_bound (E : Finset (Edge V)) (a : Assignment V) (o : Order V) : ∀ d∈loadList E a o,d≤E.card := by
  intro d hd
  rw [loadList,List.mem_ofFn] at hd
  obtain ⟨i,rfl⟩ := hd
  unfold load
  have hh : ∑ e∈E,(if endpoint a e=o i then 1 else 0) ≤ ∑ _e∈E,1 := Finset.sum_le_sum (fun e _ => by split_ifs <;> omega)
  simpa using hh

theorem sort_order (E : Finset (Edge V)) (a : Assignment V) : ∃ o : Order V,(loadList E a o).Pairwise (· ≥ ·) := by
  classical
  let p : Order V := (Fintype.equivFin V).symm
  let s := (vertices p).mergeSort (fun v w=>load E a v≥load E a w)
  have hp : s.Perm (vertices p) := List.mergeSort_perm _ _
  have hs : s.Pairwise (fun v w=>load E a v≥load E a w) := by
    have hh : s.Pairwise (fun v w=>decide (load E a v≥load E a w)=true) := by
      apply List.pairwise_mergeSort (fun a b c => ?_) (fun a b=>?_) (vertices p)
      · simp only [decide_eq_true_eq]; exact fun hab hbc=>Nat.le_trans hbc hab
      · simp only [Bool.or_eq_true,decide_eq_true_eq]; exact Nat.le_total _ _
    simpa using hh
  have hn : s.Nodup := hp.nodup_iff.mpr (vertices_nodup p)
  have hm : ∀ v,v∈s := fun v=>hp.mem_iff.mpr (vertices_mem p v)
  have hl : s.length=Fintype.card V := hp.length_eq.trans (vertices_length p)
  let o : Order V := (finCongr hl.symm).trans (Equiv.ofBijective s.get ⟨hn.injective_get,List.get_surjective_iff.mpr hm⟩)
  have hvs : vertices o=s := by
    apply List.ext_get
    · simp [vertices,hl]
    · intro i hi hj
      simp [vertices,o]
  refine ⟨o,?_⟩
  rw [loadList_map,hvs,List.pairwise_map]
  exact hs

-- For every orientation, a real vertex order attains its sharp histogram value; all orders have no smaller assignment cost.
theorem histogram_exact_order (E : Finset (Edge V)) (a : Assignment V) (p : Order V) :
    ∃ o : Order V, assignmentCost E a o=histCost (loadList E a p) E.card ∧
      ∀ q : Order V,histCost (loadList E a p) E.card≤assignmentCost E a q := by
  obtain ⟨o,ho⟩ := sort_order E a
  refine ⟨o,?_,?_⟩
  · rw [assignment_weighted,←hist_sorted _ _ (loadList_bound E a o) ho,hist_perm (loadList_perm E a o p)]
  · intro q
    rw [assignment_weighted,←hist_perm (loadList_perm E a q p) E.card]
    exact hist_lower _ _ (loadList_bound E a q)
end MSVC

#print axioms MSVC.listSum_ofFn
#print axioms MSVC.weighted_ofFn
#print axioms MSVC.Order
#print axioms MSVC.pos
#print axioms MSVC.coverCost
#print axioms MSVC.assignmentCost
#print axioms MSVC.earlier
#print axioms MSVC.earlier_exact
#print axioms MSVC.cover_le_assignment
#print axioms MSVC.assignment_load_cost
#print axioms MSVC.loadList
#print axioms MSVC.assignment_weighted
#print axioms MSVC.vertices
#print axioms MSVC.vertices_nodup
#print axioms MSVC.vertices_mem
#print axioms MSVC.vertices_length
#print axioms MSVC.vertices_perm
#print axioms MSVC.loadList_map
#print axioms MSVC.loadList_perm
#print axioms MSVC.loadList_bound
#print axioms MSVC.sort_order
#print axioms MSVC.histogram_exact_order
