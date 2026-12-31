# Lean 4: saturated two-layer sorting-network universal implication antichain

This package formalizes the exact Boolean implication characterization and the complete inclusion-to-equality theorem in Sections 3–4 of the [Bundala et al. saturated sorting-network paper](https://github.com/blakestone-x/math/blob/7e7e5713712b460ed451be8db70d81694c642fbe/Theoretical-Computer-Science/BundalaCodishCruzFilipe-SchneiderKampZavodny-SaturatedSortingNetworks-FullImplicationAntichainConjecture-20261231/paper.md). Exact immutable parent 32,436 UTF-8 bytes, Git blob `2d7e9a247be1c674e101205f2723ed441e73c99e`, SHA256 `f420b667cf10e68fb8868cefc913b5936794100dfdda9999b10192d01524b91b`.

## Actual mathematical theorems

`Sorting.complete_local_rule` formalizes the literal two-layer Boolean comparator composition and the exact universal strict implication relation. Its proof constructs admissible intermediate assignments from forced bits and proves every such intermediate assignment is realized. The rule handles all singleton and paired blocks, including the two aligned-arrow case giving a four-element diamond.

`Sorting.saturated_implication_relation_antichain` proves for every finite channel set and two pairs of layers satisfying the source's explicit necessary structural saturation restrictions (`Structural`), inclusion of their complete strict universal implication relations forces equality. All exceptional cases are handled. `Sorting.saturated_output_inclusion_relation` starts directly from literal Boolean output-set inclusion and concludes equality of universal implication relations. There is no assumption of relation equality in these proofs.

The source restrictions formalized by `Structural` are:

- no comparator repeated between the two layers;
- at most one free first-layer channel;
- if there is a channel free in both layers, the two free sets have size one;
- if there is a first comparator on two second-layer-free channels, the first free set is empty and the second free set has size two;
- otherwise all second-layer-unmatched channels have the same first-layer endpoint type;
- no four-channel stick, expressed directly as a second pair with its two distinct first partners free in the second layer.

The source's saturation classification (Bundala et al. Corollary 3) implies these restrictions; its original derivation is cited in the prose paper, not formalized here.

## Proof organization

- `Layers`, `Local`, `Exact`: actual Boolean semantics, forced-bit extensions, local implication formulas.
- `Projection`, `Counts`, `Ordinary`: actual first-arrow projection injection, source/sink type recovery, edge counts, ordinary inclusion equality.
- `Exceptional`, `Stick`, `Crossing`, `NoDiamond`: isolated head and two-vertex stick cases. The latter uses an exact local two-crossing-edge argument to contradict the single-edge difference when compared against a perfect two-layer network.
- `Closure`, `Diamond`: a literal aligned four-channel block is closed under both matchings, and has precisely the five specified directed implication pairs.
- `Restrict`, `FourBlock`, `Cancel`: exact restriction of actual layers and output implication semantics to a closed channel subset. A closed four-vertex subset of the other saturated network must have both matchings perfect. A nonaligned one has the complete directed K2,2 implication relation, which has two branching vertices and cannot embed in the diamond. The aligned case gives exactly the same diamond implication pairs.
- `Remove`: all diamonds agree on both sides, restriction to their closed complement preserves all remaining necessary saturation restrictions, and the no-diamond theorem gives equality on the complement.

The final §5 reconstruction of the colored layered graph up to the source equivalence is **not** formalized by this package. Thus this package establishes the full implication-relation inclusion-to-equality part, not a kernel-verified claim of the complete original saturation-subsumption conjecture. The original characterization and reconstruction remain prose unless accompanied by separate formal results.

The first ten modules are byte-identical to the previous frozen no-diamond packet (148 declarations); the six new modules have 77 declarations.

## Build

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script validates the source hashes, builds all 16 modules into a fresh temporary directory and replays all 225 named declaration axiom reports in a fresh import. The reports must match exactly with standard axioms only. Source linter options suppress only unused section parameters, unused simplifier arguments, and unnecessary sequential-tactic style diagnostics.
