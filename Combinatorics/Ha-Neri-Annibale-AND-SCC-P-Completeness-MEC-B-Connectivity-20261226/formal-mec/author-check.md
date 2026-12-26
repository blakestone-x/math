# Author Lean direct elaboration PASS: exact finite AND-components and reversed MDP MECs

Source 10,263 bytes SHA b3da2b018d3518e48e450cd1a3fe0bb4c1f7649435fa2e63f932d3a76b1f651f frozen source; Check 829B SHA477484c68857731d9c788a1f1a92e59fdc72fd14e421549776a96746c5996bcb frozen source; build wrapper 1,618B SHA17ff4dc74c1945cc26f371e709d67d88fc232f0c5d74e2db556dc6ff4878e450 frozen source, expects HaMEC.lean and Check.lean with HA_MEC_DEPS and LEAN_BIN, same pins as Energy/Zhao.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and existing pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 (other eight dependencies same exact pins in wrapper). Two author direct stdin elaborations EXIT0, ten standard-only axiom outputs (five propext/Quot.sound, five additionally Classical.choice). Separate importer prepared, not compiled here because read-only author sandbox cannot create fresh olean. Independent root fresh object/importer and immutable public replay pending.

Actual mathematical scope matches Section 4 of Ha–Neri–Annibale manuscript candidate SHA7898138228c2780a3fecbd11cf3ad6043c28749f350c4ba65973b7e2db8464c4. A directed relation R on arbitrary type V, S finite incidence-vertex set (Finset), W predicate identifying hyperedge/random states. Original incidence condition restricts R bipartite, which need not be assumed because theorem holds for arbitrary digraph; incoming original arcs at hyperedge states exactly their tails in source incidence graph. Strong connectivity via reflexive transitive closure of literal restricted relation with both endpoints in S. TotalReverse reverses arcs and adds self-loop exactly at vertices with no outgoing reversed arc. ANDStrong = reflexive singleton OR nontrivial strong+tail-closed; EndComponent = nonempty reversed-total strong+all random outgoing edges internal+internal move every state. Maximality is literal inclusion maximal. Proves reversal and sink-loop strong equivalence, tail closure iff random closure, automatic internal move on nontrivial strong sets, nontrivial AND iff EC and nontrivial component iff MEC. Proves singleton AND iff no larger nontrivial EC contains it, singleton MEC implies singleton AND. With Fintype V, any EC sits inside a MEC via maximal cardinality among containing ECs, and exact full partition correspondence: AND component iff MEC or singleton of vertex not belonging to any MEC. Does not formalize complexity class, logspace circuit reduction, execution-time MEC algorithm, B-reachability refinement, probabilities, or stochastic dynamics. This graph-model equivalence is actual source structural theorem, not an abstract tautological wrapper.

Actual output:
```text
'HaMEC.exists_mec_containing' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.singleton_leftover_is_and' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.and_components_iff_mec_or_leftover' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.total_reverse_strong' depends on axioms: [propext, Quot.sound]
'HaMEC.closure_iff' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_internal_move' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_and_iff_ec' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_components_iff' depends on axioms: [propext, Quot.sound]
'HaMEC.singleton_and_iff_no_nontrivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.singleton_mec_is_and' depends on axioms: [propext, Classical.choice, Quot.sound]
HaMEC.total_reverse_strong.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (S : Finset V) :
  HaMEC.Strong R S ↔ HaMEC.Strong (HaMEC.TotalReverse R) S
HaMEC.closure_iff.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (S : Finset V) :
  HaMEC.TailClosed R W S ↔ HaMEC.RandomClosed R W S
HaMEC.nontrivial_internal_move.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (S : Finset V)
  (hne : HaMEC.Nontrivial S) (h : HaMEC.Strong (HaMEC.TotalReverse R) S) : HaMEC.InternalMove R S
HaMEC.nontrivial_and_iff_ec.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (S : Finset V)
  (hne : HaMEC.Nontrivial S) : HaMEC.ANDStrong R W S ↔ HaMEC.EndComponent R W S
HaMEC.nontrivial_components_iff.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (S : Finset V)
  (hne : HaMEC.Nontrivial S) : HaMEC.ANDComponent R W S ↔ HaMEC.MEC R W S
HaMEC.singleton_and_iff_no_nontrivial.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (a : V) :
  HaMEC.ANDComponent R W {a} ↔ ¬∃ T, a ∈ T ∧ HaMEC.Nontrivial T ∧ HaMEC.EndComponent R W T
HaMEC.singleton_mec_is_and.{u_1} {V : Type u_1} [DecidableEq V] (R : V → V → Prop) (W : V → Prop) (a : V)
  (h : HaMEC.MEC R W {a}) : HaMEC.ANDComponent R W {a}
HaMEC.exists_mec_containing.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (R : V → V → Prop) (W : V → Prop)
  (S : Finset V) (hS : HaMEC.EndComponent R W S) : ∃ T, HaMEC.MEC R W T ∧ S ⊆ T
HaMEC.singleton_leftover_is_and.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (R : V → V → Prop) (W : V → Prop)
  (a : V) (h : ¬∃ S, HaMEC.MEC R W S ∧ a ∈ S) : HaMEC.ANDComponent R W {a}
HaMEC.and_components_iff_mec_or_leftover.{u_1} {V : Type u_1} [DecidableEq V] [Fintype V] (R : V → V → Prop)
  (W : V → Prop) (S : Finset V) :
  HaMEC.ANDComponent R W S ↔ HaMEC.MEC R W S ∨ ∃ a, S = {a} ∧ ¬∃ T, HaMEC.MEC R W T ∧ a ∈ T

```
