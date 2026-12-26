# Independent local fresh object importer PASS: Ha–Neri–Annibale finite MEC equivalence

26 December 2026 UTC. Independently inspected exact actual root fresh wrapper files in fresh object directory HaMEC.lean 10263 bytes SHA b3da2b018d3518e48e450cd1a3fe0bb4c1f7649435fa2e63f932d3a76b1f651f, Check.lean 829 bytes SHA 477484c68857731d9c788a1f1a92e59fdc72fd14e421549776a96746c5996bcb. Fresh HaMEC.olean 208280 bytes SHA c57bb4f6f9b9f2c0c30d5d2bdd5c9da0ba6717e8ca1dc09be817145f68b31648; proof log822 bytes SHA 5d8c043d0c04aff43f6e0f65d83b63b82011f27d589bd600623e002557973367; Check.log2815 bytes SHA 3a94bf5a09b106ff6b491711818cae27d33032f6da33bfe4a3d7f32585465b76. All match frozen author or root receipt.

Independently piped frozen exact separate Check.lean bytes to `lean -j1 --stdin`, with sole HaMEC object library path fresh object directory, followed by existing pinned dependency cache. EXIT0, actual ten signatures printed, ten theorem axiom reports standard-only (two or three actual std axioms). Actual graph theorem includes nontrivial internal-move condition, sink-loop-invariant reversed strong connectivity, literal original tail closure iff random-state closure, nontrivial maximal iff, finite any-EC-enclosed-by-MEC proof, and exact ANDComponent iff MEC or singleton vertex outside all MECs. No probability model, stochastic limit, complexity hardness, logspace, algorithm runtime or B-reachability formalization. Independent local object source checked; immutable public replay pending, pristine network dependency bootstrap untested, not external peer review.

Actual standalone importer output:
```text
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
'HaMEC.total_reverse_strong' depends on axioms: [propext, Quot.sound]
'HaMEC.closure_iff' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_internal_move' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_and_iff_ec' depends on axioms: [propext, Quot.sound]
'HaMEC.nontrivial_components_iff' depends on axioms: [propext, Quot.sound]
'HaMEC.singleton_and_iff_no_nontrivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.singleton_mec_is_and' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.exists_mec_containing' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.singleton_leftover_is_and' depends on axioms: [propext, Classical.choice, Quot.sound]
'HaMEC.and_components_iff_mec_or_leftover' depends on axioms: [propext, Classical.choice, Quot.sound]
HA IMPORTER EXIT0

```

