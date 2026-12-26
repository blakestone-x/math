# Dense digon retraction iff pure moves: author direct elaboration PASS

Exact source 4648 bytes SHA9dae29fd5e6b95d3e5d693f2916cf0497aa1133c99f55b46c337e06437b6d5d3 Zhao-Zhao-Dense-Digon-Retraction-Classification-Lean-PASS-20261226.lean. Exact separate Check 462 bytes SHA986ef8cf60785d9d0b352a582917f25b40cb7c741c4e8fdef8da5bb45174f069 Zhao-Zhao-Dense-Digon-Retraction-Classification-Lean-Check-20261226.lean. Wrapper 1638 bytes SHA558c0cb02501426e4ee31b441a52d4d58d778ac5956cc6675aeaab6384b3d236 Zhao-Zhao-Dense-Digon-Retraction-Classification-Lean-Build-20261226.sh. Wrapper expects ZhaoZhaoDense.lean and Check.lean, ZHAO_ZHAO_DEPS and LEAN_BIN, same exact pins as Energy.

Actual Lean4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a with existing Mathlib pinned a090f46da78e9af11fee348cd7ee47bf8dd219d2 and other eight existing pinned dependencies. Two direct stdin elaborations EXIT0, no warnings, one independent theorem axiom-free, four others standard-only. Author sandbox read-only; no fresh olean produced by author; separate importer prepared pending root independent object/importer and public replay.

Scope: deterministic dense digraph source candidate section, general vertex type V and loopless arc relation A of *present* arcs. Digon means distinct pair with neither arc present; UniqueMates means missing digons disjoint; CrossPresent means all cross arcs between distinct disjoint digons present; NoCommonMissing means each third vertex has both arcs to at least one digon endpoint (equiv no common third neighbor in underlying missing graph). Retr defines Hom plus idempotence (equivalent retraction onto own image). Exact iff: for every moved x, its image y forms a missing digon with x, y has all arcs both directions to third vertices, and y fixed. Unique move target per pair and no simultaneous double collapse proved. This is both necessary and sufficient for all retractions as local choices, not merely single move witness. Does not formalize combinatorial rank count, random geometry event, asymptotic Poisson split or all arbitrary dense endomorphisms.

Actual Lean output:
```text
'ZhaoZhaoDense.moved_digon' does not depend on any axioms
'ZhaoZhaoDense.necessary_pure_target' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.retraction_iff_pure_moves' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.unique_move_target' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoDense.no_double_collapse' depends on axioms: [propext, Classical.choice, Quot.sound]
ZhaoZhaoDense.moved_digon.{u_1} {V : Type u_1} {A : V → V → Prop} {f : V → V} (loopless : ∀ (x : V), ¬A x x)
  (hr : ZhaoZhaoDense.Retr A f) (x : V) (hx : f x ≠ x) : ZhaoZhaoDense.Digon A x (f x)
ZhaoZhaoDense.necessary_pure_target.{u_1} {V : Type u_1} {A : V → V → Prop} {f : V → V} (loopless : ∀ (x : V), ¬A x x)
  (hu : ZhaoZhaoDense.UniqueMates A) (hc : ZhaoZhaoDense.CrossPresent A) (hn : ZhaoZhaoDense.NoCommonMissing A)
  (hr : ZhaoZhaoDense.Retr A f) (x : V) (hx : f x ≠ x) : ZhaoZhaoDense.PureTarget A x (f x)
ZhaoZhaoDense.retraction_iff_pure_moves.{u_1} {V : Type u_1} (A : V → V → Prop) (f : V → V)
  (loopless : ∀ (x : V), ¬A x x) (hu : ZhaoZhaoDense.UniqueMates A) (hc : ZhaoZhaoDense.CrossPresent A)
  (hn : ZhaoZhaoDense.NoCommonMissing A) :
  ZhaoZhaoDense.Retr A f ↔
    ∀ (x : V), f x ≠ x → ZhaoZhaoDense.Digon A x (f x) ∧ ZhaoZhaoDense.PureTarget A x (f x) ∧ f (f x) = f x
ZhaoZhaoDense.unique_move_target.{u_1} {V : Type u_1} (A : V → V → Prop) (f : V → V) (loopless : ∀ (x : V), ¬A x x)
  (hu : ZhaoZhaoDense.UniqueMates A) (hr : ZhaoZhaoDense.Retr A f) (x y : V) (h : ZhaoZhaoDense.Digon A x y) :
  f x = x ∨ f x = y
ZhaoZhaoDense.no_double_collapse.{u_1} {V : Type u_1} (A : V → V → Prop) (f : V → V) (loopless : ∀ (x : V), ¬A x x)
  (hu : ZhaoZhaoDense.UniqueMates A) (hr : ZhaoZhaoDense.Retr A f) (x y : V) (h : ZhaoZhaoDense.Digon A x y) :
  f x = x ∨ f y = y

```
