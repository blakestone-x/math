# Author direct Lean elaboration PASS: Mehrdad component-local parity-switch inverse counting

Exact Lean source 9283B SHAe4675101e22fc155a3605573b8f03d63d112a57d77e5f94505d82691b55774f5 frozen source; Check902B SHA642185402941f8daf44bdcc382774a209177be5d0621f9c12d829e1a30fbc607 frozen source; wrapper1642B SHAc96a3726a3a828c760fe2fd49259adc51a5e3ce4713f8bd4d87aba86276aea40 frozen source Wrapper expects MehrdadParity.lean/Check.lean, MEHRDAD_PARITY_DEPS, LEAN_BIN; same exact nine dependency pins as prior packets.

Actual Lean4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, existing eight other pinned deps. Two final exact source stdin elaborations EXIT0, nine standard-only axiom reports, one unused Fintype-section-variable lint only. No sorry/admit/explicit axiom. Standalone Check prepared; author read-only sandbox cannot fresh-build object, root independent object/importer and immutable public replay pending.

Scope precisely the *second new sharpening* of Mehrdad exact candidate SHA6701bd21910f5897a78ad832160e859f71a47510ce92b2f7d25f149cd161b51a, Section 4. Finite directed arc sets E⊆V×V. Explicit oriented-part filter e∈D', swapped e absent; component labeling C, component arc set requires both endpoints same final label. Actual patch code records two newly singly oriented arcs a→e,c→b and one Boolean choosing the source's empty or reciprocal old cross-pair type. Empty forward removes a→b,c→e and adds a→e,c→b; reciprocal forward removes b→c,e→a and adds b→a,e→c. Inversion swaps removed/added sets. If removed subset original D and added disjoint D, concrete inverse restores D; code-restricted patches supported on respective final component labels, distinct component patch supports disjoint and forward operations commute. Simultaneous inverse of globally applied component patches recovers D under precise local validity conditions. Exact cardinality of local code type is product of Option Bool×Arc_i×Arc_i, hence ∏(1+2m_i²); fibre of valid predecessor directed edge sets lies in image of restore, finite cardinal bound. Global map from finite source family into finite target family whose each predecessor admits valid component code gives explicit double counting `src.card ≤ ∑ D'∈dst ∏(1+2m_i²)`. Component oriented arc mass sum ≤ all oriented arcs. This is a substantive finite inverse-count argument, not a stand-alone AMGM lemma; no proof every Eulerian input admits compatible parity switch, degree-preserving switch, canonical odd-component pairing, BEST last-exit bound, trail-colouring bijection, graph enumeration asymptotic or full conjecture formalized. Their proofs are distinct classical/prose components. No external review.

Actual output:
```text

<stdin>:169:0: warning: automatically included section variable(s) unused in theorem `MehrdadParity.component_forward_commute`:
  [Fintype I]
consider restructuring your `variable` declarations so that the variables are not in scope or explicitly omit them:
  omit [Fintype I] in theorem ...

Note: This linter can be disabled with `set_option linter.unusedSectionVars false`
'MehrdadParity.global_component_local_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'MehrdadParity.disjoint_patch_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'MehrdadParity.component_forward_commute' depends on axioms: [propext, Classical.choice, Quot.sound]
'MehrdadParity.component_arc_mass_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'MehrdadParity.inverse_patch_forward' depends on axioms: [propext, Classical.choice, Quot.sound]
'MehrdadParity.distinct_component_patches_disjoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'MehrdadParity.valid_switches_restore' depends on axioms: [propext, Classical.choice, Quot.sound]
'MehrdadParity.code_cardinality' depends on axioms: [propext, Classical.choice, Quot.sound]
'MehrdadParity.inverse_fibre_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
MehrdadParity.inverse_patch_forward.{u_1} {V : Type u_1} [DecidableEq V] (D : Finset (MehrdadParity.Arc V))
  (p : MehrdadParity.RawPatch V) (hr : MehrdadParity.forwardRemoved p ⊆ D)
  (ha : Disjoint D (MehrdadParity.forwardAdded p)) : MehrdadParity.inversePatch (MehrdadParity.forwardPatch D p) p = D
MehrdadParity.distinct_component_patches_disjoint.{u_1, u_2} {V : Type u_1} {I : Type u_2} [DecidableEq V]
  [DecidableEq I] (D' : Finset (MehrdadParity.Arc V)) (C : V → I) (i j : I) (hij : i ≠ j)
  (p : MehrdadParity.LocalCode D' C i) (q : MehrdadParity.LocalCode D' C j) :
  Disjoint
    (MehrdadParity.forwardRemoved (MehrdadParity.raw D' C i p) ∪
      MehrdadParity.forwardAdded (MehrdadParity.raw D' C i p))
    (MehrdadParity.forwardRemoved (MehrdadParity.raw D' C j q) ∪
      MehrdadParity.forwardAdded (MehrdadParity.raw D' C j q))
MehrdadParity.component_forward_commute.{u_1, u_2} {V : Type u_1} {I : Type u_2} [DecidableEq V] [DecidableEq I]
  [Fintype I] (D D' : Finset (MehrdadParity.Arc V)) (C : V → I) (i j : I) (hij : i ≠ j)
  (p : MehrdadParity.LocalCode D' C i) (q : MehrdadParity.LocalCode D' C j) :
  MehrdadParity.forwardPatch (MehrdadParity.forwardPatch D (MehrdadParity.raw D' C i p)) (MehrdadParity.raw D' C j q) =
    MehrdadParity.forwardPatch (MehrdadParity.forwardPatch D (MehrdadParity.raw D' C j q)) (MehrdadParity.raw D' C i p)
MehrdadParity.valid_switches_restore.{u_1, u_2} {V : Type u_1} {I : Type u_2} [DecidableEq V] [DecidableEq I]
  [Fintype I] (D D' : Finset (MehrdadParity.Arc V)) (C : V → I) (p : MehrdadParity.Codes D' C)
  (h : MehrdadParity.ValidSwitches D D' C p) : MehrdadParity.restore D' C p = D
MehrdadParity.component_arc_mass_bound.{u_1, u_2} {V : Type u_1} {I : Type u_2} [DecidableEq V] [DecidableEq I]
  [Fintype I] (D' : Finset (MehrdadParity.Arc V)) (C : V → I) :
  ∑ i, (MehrdadParity.componentArcs D' C i).card ≤ (MehrdadParity.oriented D').card
MehrdadParity.code_cardinality.{u_1, u_2} {V : Type u_1} {I : Type u_2} [DecidableEq V] [DecidableEq I] [Fintype I]
  (D' : Finset (MehrdadParity.Arc V)) (C : V → I) :
  Fintype.card (MehrdadParity.Codes D' C) = ∏ i, (1 + 2 * (MehrdadParity.componentArcs D' C i).card ^ 2)
MehrdadParity.inverse_fibre_bound.{u_1, u_2} {V : Type u_1} {I : Type u_2} [DecidableEq V] [DecidableEq I] [Fintype I]
  (D' : Finset (MehrdadParity.Arc V)) (C : V → I) (pre : Finset (Finset (MehrdadParity.Arc V)))
  (hpre : ∀ D ∈ pre, ∃ p, MehrdadParity.ValidSwitches D D' C p) :
  pre.card ≤ ∏ i, (1 + 2 * (MehrdadParity.componentArcs D' C i).card ^ 2)
MehrdadParity.global_component_local_count.{u_1, u_2} {V : Type u_1} {I : Type u_2} [DecidableEq V] [DecidableEq I]
  [Fintype I] (src dst : Finset (Finset (MehrdadParity.Arc V)))
  (f : Finset (MehrdadParity.Arc V) → Finset (MehrdadParity.Arc V)) (C : Finset (MehrdadParity.Arc V) → V → I)
  (hf : ∀ D ∈ src, f D ∈ dst) (hv : ∀ D ∈ src, ∃ p, MehrdadParity.ValidSwitches D (f D) (C (f D)) p) :
  src.card ≤ ∑ D' ∈ dst, ∏ i, (1 + 2 * (MehrdadParity.componentArcs D' (C D') i).card ^ 2)
MehrdadParity.disjoint_patch_order.{u_1} {V : Type u_1} [DecidableEq V] (D R A R' A' : Finset (MehrdadParity.Arc V))
  (h1 : Disjoint A R') (h2 : Disjoint A' R) : (D \ R ∪ A) \ R' ∪ A' = (D \ R' ∪ A') \ R ∪ A

```
