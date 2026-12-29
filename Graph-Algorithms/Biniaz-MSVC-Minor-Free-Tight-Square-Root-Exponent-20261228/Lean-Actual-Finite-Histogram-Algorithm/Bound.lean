import Root
import Mathlib.Data.Fintype.BigOperators
open scoped BigOperators
namespace MSVC
variable {V : Type} [Fintype V] [DecidableEq V]
noncomputable section
open Classical

def degree (E : Finset (Edge V)) (v : V) : ℕ := (E.filter (fun e=>e.1=v ∨ e.2=v)).card

omit [Fintype V] in
theorem load_degree (E : Finset (Edge V)) (a : Assignment V) (v : V) : load E a v≤degree E v := by
  unfold load degree
  rw [←Finset.sum_filter]
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one]
  apply Finset.card_le_card
  intro e he
  obtain ⟨he,hv⟩ := Finset.mem_filter.mp he
  apply Finset.mem_filter.mpr
  refine ⟨he,?_⟩
  unfold endpoint at hv
  split_ifs at hv
  · exact Or.inl hv
  · exact Or.inr hv

omit [Fintype V] in
theorem degree_mono {E H : Finset (Edge V)} (h : E⊆H) (v : V) : degree E v≤degree H v := by
  unfold degree
  exact Finset.card_le_card (Finset.filter_subset_filter _ h)

omit [Fintype V] in
theorem realizable_active_bound {B F : Finset V} {E H : Finset (Edge V)} (hEH : E⊆H) {s : State V} (hs : Realizable B F E s) (v : V) : s.active v≤degree H v := by
  obtain ⟨a,rfl⟩ := hs
  change (if v∈B then load E a v else 0)≤degree H v
  split_ifs
  · exact (load_degree E a v).trans (degree_mono hEH v)
  · exact Nat.zero_le _

omit [Fintype V] in
theorem realizable_outside_zero {B F : Finset V} {E : Finset (Edge V)} {s : State V} (hs : Realizable B F E s) {v : V} (hv : v∉B) : s.active v=0 := by
  obtain ⟨a,rfl⟩ := hs; simp [state,hv]

theorem realizable_hist_bound {B F : Finset V} {E H : Finset (Edge V)} (hEH : E⊆H) {s : State V} (hs : Realizable B F E s) : s.hist.sum≤H.card := by
  obtain ⟨a,rfl⟩ := hs
  exact (hist_mass_bound F E a).trans (Finset.card_le_card hEH)

omit [Fintype V] in
theorem realizable_hist_positive {B F : Finset V} {E : Finset (Edge V)} {s : State V} (hs : Realizable B F E s) {i : ℕ} (hi : i∈s.hist) : 0<i := by
  obtain ⟨a,rfl⟩ := hs; exact hist_pos F E a hi

-- Exact injection into active degree choices times the disjoint union of integer partitions.
theorem state_count_bound {B F : Finset V} {E H : Finset (Edge V)} (hEH : E⊆H) (t : Trace B F E) :
    (finiteTable t).card ≤ (∏ v : B, (degree H v.val+1)) * ∑ n : Fin (H.card+1),Fintype.card (Nat.Partition n.val) := by
  let A := {s : State V // s∈finiteTable t}
  let T := (∀ v : B, Fin (degree H v.val+1)) × (Σ n : Fin (H.card+1), Nat.Partition n.val)
  let f : A → T := fun s=>
    ((fun v=>⟨s.val.active v.val, Nat.lt_succ_of_le (realizable_active_bound hEH ((finiteTable_exact t _).mp s.property) v.val)⟩),
      ⟨⟨s.val.hist.sum,Nat.lt_succ_of_le (realizable_hist_bound hEH ((finiteTable_exact t _).mp s.property))⟩,
      ⟨s.val.hist,fun hi=>realizable_hist_positive ((finiteTable_exact t _).mp s.property) hi,rfl⟩⟩)
  have hinj : f.Injective := by
    intro s u he
    apply Subtype.ext
    apply State.ext'
    · funext v
      by_cases hv : v∈B
      · have hh := congrFun (congrArg Prod.fst he) ⟨v,hv⟩
        exact congrArg Fin.val hh
      · exact (realizable_outside_zero ((finiteTable_exact t _).mp s.property) hv).trans (realizable_outside_zero ((finiteTable_exact t _).mp u.property) hv).symm
    · have hh := congrArg (fun q : T => q.2.2.parts) he
      exact hh
  have hc := Fintype.card_le_of_injective f hinj
  simpa [A,T,Fintype.card_pi,Fintype.card_sigma] using hc
end
end MSVC

#print axioms MSVC.degree
#print axioms MSVC.load_degree
#print axioms MSVC.degree_mono
#print axioms MSVC.realizable_active_bound
#print axioms MSVC.realizable_outside_zero
#print axioms MSVC.realizable_hist_bound
#print axioms MSVC.realizable_hist_positive
#print axioms MSVC.state_count_bound
