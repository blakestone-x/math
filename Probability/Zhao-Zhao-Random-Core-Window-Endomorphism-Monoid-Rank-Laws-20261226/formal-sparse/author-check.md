# Author source elaboration PASS: deterministic sparse rigid-core leaf endomorphism theorem

Exact Lean source 7,542 bytes SHA b1cabf24b954f9102d57de243cc49e9c7aece1a90f3d6a65bb14d73d81bc9598, Zhao-Zhao-Sparse-Rigid-Core-Endomorphism-Classification-Lean-PASS-20261226.lean. Exact separate Check.lean 629 bytes SHA e9418e3d8de53e7b41185c9aec86bf1ca02897091b7d20657736a47319a140bc, Zhao-Zhao-Sparse-Rigid-Core-Endomorphism-Classification-Lean-Check-20261226.lean. Exact wrapper 1,627 bytes SHA 16ccaaa5407bbc9f7906d03399a4331fbcdd939c0fe3ed4c83969b4fbd871b29, Zhao-Zhao-Sparse-Rigid-Core-Endomorphism-Classification-Lean-Build-20261226.sh. Wrapper expects ZhaoZhao.lean, Check.lean, ZHAO_ZHAO_DEPS and LEAN_BIN. Same compiler and dependency pins as earlier Energy packet; manifest/lakefile can be copied and package name adjusted separately.

Actual author direct Lean4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, all existing pinned cache libs as LEAN_PATH. Source exact bytes piped directly to `lean -j1 --stdin`. EXIT0. Only unnecessarySimpa lint at line136, no proof warnings. Seven axiom reports:
ZhaoZhao.exists_core_retraction [propext, Classical.choice, Quot.sound]
ZhaoZhao.sparse_endomorphism_iff [propext, Classical.choice, Quot.sound]
ZhaoZhao.sparse_image_iff_core_or_fixed_leaf [propext, Classical.choice, Quot.sound]
ZhaoZhao.fixes_core [propext, Classical.choice, Quot.sound]
ZhaoZhao.endomorphism_iff_leaf_choices [propext, Classical.choice, Quot.sound]
ZhaoZhao.leaf_choice_self_or_core [propext, Classical.choice, Quot.sound]
ZhaoZhao.all_maps_idempotent [propext, Classical.choice, Quot.sound]
No sorry/admit/explicit axioms. Separate importer prepared but not compiled here because selected executor is read-only, so no fresh proof olean by author.

Scope exactly deterministic Section Every-map proof of Zhao–Zhao audited random graph/digraph candidate SHAc0f7d04d6f1cc9ba744cf2cee5f25013cd9e816b3c85122cef75b1ae947dfaa7. Arbitrary vertex type V, oriented relation A, core H, unique underlying neighbor per leaf, parent in H, core internally min-degree≥2 (two distinct adjacent core vertices), core rigid (every relation hom on subtype identity). Per-leaf allowed image predicate uses both implications for arc orientations. Given each leaf has an allowed core target, construct retraction R by classical choice and prove it hom. Then every endomorphism fixes H and satisfies independent allowed-image condition, and converse. Distinct leaf parents and each own leaf adjacent to parent force each allowed image to be self or core. Each classified map idempotent, image iff core or fixed leaf. Relation need not be symmetric (undirected specialization), no random graphs, statistical limit, rank polynomial cardinalities, Poisson theorem, or dense digon classification formalized. Author pass only pending independent proof object/importer, public source replay.

Actual direct source+signature replay also EXIT0. Output:
```text
<stdin>:136:6: warning: try 'simp' instead of 'simpa'

Note: This linter can be disabled with `set_option linter.unnecessarySimpa false`
'ZhaoZhao.exists_core_retraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.sparse_endomorphism_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.sparse_image_iff_core_or_fixed_leaf' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.fixes_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.endomorphism_iff_leaf_choices' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.leaf_choice_self_or_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhao.all_maps_idempotent' depends on axioms: [propext, Classical.choice, Quot.sound]
ZhaoZhao.fixes_core.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent r f : V → V)
  (rig : ZhaoZhao.RigidCore A H) (hrange : ∀ (x : V), H (r x)) (hrfix : ∀ (x : V), H x → r x = x)
  (hr : ZhaoZhao.Hom A r) (hf : ZhaoZhao.Hom A f)
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hdeg : ∀ (x : V), H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ ZhaoZhao.Adj A x y ∧ ZhaoZhao.Adj A x z) (x : V) : H x → f x = x
ZhaoZhao.exists_core_retraction.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent : V → V)
  (hparent : ∀ (x : V), ¬H x → H (parent x)) (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (htarget : ∀ (x : V), ¬H x → ∃ y, H y ∧ ZhaoZhao.Allowed A parent x y) :
  ∃ r, (∀ (x : V), H (r x)) ∧ (∀ (x : V), H x → r x = x) ∧ ZhaoZhao.Hom A r
ZhaoZhao.sparse_endomorphism_iff.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent f : V → V)
  (rig : ZhaoZhao.RigidCore A H) (hparent : ∀ (x : V), ¬H x → H (parent x))
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (htarget : ∀ (x : V), ¬H x → ∃ y, H y ∧ ZhaoZhao.Allowed A parent x y)
  (hdeg : ∀ (x : V), H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ ZhaoZhao.Adj A x y ∧ ZhaoZhao.Adj A x z) :
  ZhaoZhao.Hom A f ↔ (∀ (x : V), H x → f x = x) ∧ ∀ (x : V), ¬H x → ZhaoZhao.Allowed A parent x (f x)
ZhaoZhao.endomorphism_iff_leaf_choices.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent r f : V → V)
  (rig : ZhaoZhao.RigidCore A H) (hrange : ∀ (x : V), H (r x)) (hrfix : ∀ (x : V), H x → r x = x)
  (hr : ZhaoZhao.Hom A r) (hparent : ∀ (x : V), ¬H x → H (parent x))
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hdeg : ∀ (x : V), H x → ∃ y z, H y ∧ H z ∧ y ≠ z ∧ ZhaoZhao.Adj A x y ∧ ZhaoZhao.Adj A x z) :
  ZhaoZhao.Hom A f ↔ (∀ (x : V), H x → f x = x) ∧ ∀ (x : V), ¬H x → ZhaoZhao.Allowed A parent x (f x)
ZhaoZhao.leaf_choice_self_or_core.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent : V → V)
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hhas : ∀ (x : V), ¬H x → ZhaoZhao.Adj A x (parent x)) (hinj : ∀ (x y : V), ¬H x → ¬H y → parent x = parent y → x = y)
  (x y : V) (hx : ¬H x) (ha : ZhaoZhao.Allowed A parent x y) : y = x ∨ H y
ZhaoZhao.all_maps_idempotent.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent f : V → V)
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hhas : ∀ (x : V), ¬H x → ZhaoZhao.Adj A x (parent x)) (hinj : ∀ (x y : V), ¬H x → ¬H y → parent x = parent y → x = y)
  (hfix : ∀ (x : V), H x → f x = x) (hallowed : ∀ (x : V), ¬H x → ZhaoZhao.Allowed A parent x (f x)) (x : V) :
  f (f x) = f x
ZhaoZhao.sparse_image_iff_core_or_fixed_leaf.{u_1} {V : Type u_1} (A : V → V → Prop) (H : V → Prop) (parent f : V → V)
  (huniq : ∀ (x : V), ¬H x → ∀ (y : V), ZhaoZhao.Adj A x y → y = parent x)
  (hhas : ∀ (x : V), ¬H x → ZhaoZhao.Adj A x (parent x)) (hinj : ∀ (x y : V), ¬H x → ¬H y → parent x = parent y → x = y)
  (hfix : ∀ (x : V), H x → f x = x) (hallowed : ∀ (x : V), ¬H x → ZhaoZhao.Allowed A parent x (f x)) (x : V) :
  (∃ y, f y = x) ↔ H x ∨ ¬H x ∧ f x = x

```
