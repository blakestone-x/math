import GraphCost
open scoped BigOperators
namespace MSVC
variable {V : Type} [Fintype V] [DecidableEq V]
noncomputable section
open Classical

def multiCost (m : Multiset ℕ) (M : ℕ) : ℕ := ∑ j∈Finset.range M,triangle ((m.filter (fun d => j<d)).card)

theorem multiCost_list (l : List ℕ) (M : ℕ) : multiCost (l : Multiset ℕ) M=histCost l M := by rfl

theorem multiCost_pos (m : Multiset ℕ) (M : ℕ) : multiCost (m.filter (· ≠ 0)) M=multiCost m M := by
  unfold multiCost
  apply Finset.sum_congr rfl
  intro j _
  congr 2
  rw [Multiset.filter_filter]
  apply Multiset.filter_congr
  intro i _
  simp only [and_iff_left_iff_imp]
  omega

theorem vertices_val (o : Order V) : (Finset.univ : Finset V).val = (vertices o : Multiset V) := by
  have h : (vertices o).toFinset=Finset.univ := by ext v; simp [vertices_mem]
  have hh := congrArg Finset.val h
  rw [List.toFinset_val,List.dedup_eq_self.mpr (vertices_nodup o)] at hh
  exact hh.symm

theorem root_score (E : Finset (Edge V)) (a : Assignment V) (o : Order V) :
    multiCost (histogram (Finset.univ : Finset V) E a) E.card = histCost (loadList E a o) E.card := by
  rw [histogram,multiCost_pos,vertices_val,loadList_map,←multiCost_list]
  rfl

-- The minimum histogram state at an actual all-edge empty-bag root yields an optimal vertex order.
theorem root_optimal (E : Finset (Edge V)) (t : Trace ∅ (Finset.univ : Finset V) E) :
    ∃ s ∈ finiteTable t, ∃ o : Order V,
      coverCost E o = multiCost s.hist E.card ∧
      (∀ q : Order V,coverCost E o≤coverCost E q) ∧
      (∀ r∈finiteTable t,multiCost s.hist E.card≤multiCost r.hist E.card) := by
  let p : Order V := (Fintype.equivFin V).symm
  let f : State V → ℕ := fun s=>multiCost s.hist E.card
  have hn : (finiteTable t).Nonempty := ⟨state ∅ Finset.univ E (fun _=>false), (finiteTable_exact t _).mpr ⟨_,rfl⟩⟩
  have hh : ((finiteTable t).image f).Nonempty := hn.image f
  let best := ((finiteTable t).image f).min' hh
  have hb : best∈(finiteTable t).image f := Finset.min'_mem _ _
  obtain ⟨s,hs,he⟩ := Finset.mem_image.mp hb
  have hmin : ∀ r∈finiteTable t, f s≤f r := by
    intro r hr; rw [he]; exact Finset.min'_le _ _ (Finset.mem_image.mpr ⟨r,hr,rfl⟩)
  obtain ⟨a,ha⟩ := (finiteTable_exact t s).mp hs
  obtain ⟨o,ho,_⟩ := histogram_exact_order E a p
  have hsco : assignmentCost E a o=f s := by
    rw [ho,←root_score E a p,←ha]
    rfl
  have hupper : coverCost E o≤f s := (cover_le_assignment E a o).trans (le_of_eq hsco)
  have hlower : ∀ q : Order V, f s≤coverCost E q := by
    intro q
    let b := earlier q
    let r := state ∅ Finset.univ E b
    have hr : r∈finiteTable t := (finiteTable_exact t r).mpr ⟨b,rfl⟩
    have h1 := hmin r hr
    have h2 : f r≤assignmentCost E b q := by
      change multiCost (histogram (Finset.univ : Finset V) E b) E.card≤_
      rw [root_score E b q,assignment_weighted]
      exact hist_lower _ _ (loadList_bound E b q)
    exact h1.trans (h2.trans (le_of_eq (earlier_exact E q)))
  have hopt : coverCost E o=f s := le_antisymm hupper (hlower o)
  exact ⟨s,hs,o,hopt,fun q=>hupper.trans (hlower q),hmin⟩
end
end MSVC

#print axioms MSVC.multiCost
#print axioms MSVC.multiCost_list
#print axioms MSVC.multiCost_pos
#print axioms MSVC.vertices_val
#print axioms MSVC.root_score
#print axioms MSVC.root_optimal
