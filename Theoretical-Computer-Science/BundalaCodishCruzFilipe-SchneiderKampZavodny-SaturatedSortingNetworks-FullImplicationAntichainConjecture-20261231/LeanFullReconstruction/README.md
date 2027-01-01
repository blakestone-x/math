# Lean 4: complete saturated two-layer sorting-network implication antichain and reconstruction

This formalization establishes the mathematical theorem of the [Bundala et al. saturated sorting-network paper](https://github.com/blakestone-x/math/blob/7e7e5713712b460ed451be8db70d81694c642fbe/Theoretical-Computer-Science/BundalaCodishCruzFilipe-SchneiderKampZavodny-SaturatedSortingNetworks-FullImplicationAntichainConjecture-20261231/paper.md) under the source's explicit necessary saturation characterization. Exact immutable parent 32,436 UTF-8 bytes, Git blob `2d7e9a247be1c674e101205f2723ed441e73c99e`, SHA256 `f420b667cf10e68fb8868cefc913b5936794100dfdda9999b10192d01524b91b`.

## Main result

`Sorting.saturated_network_equivalence` proves that inclusion of the actual universally valid strict coordinate implications of two finite two-layer Boolean comparator networks implies an equivalence of their directed first matchings and undirected second matchings, under the explicit source structural restrictions. `Sorting.saturated_boolean_subsumption_antichain` starts instead from literal Boolean output-set inclusion and proves the same network equivalence. The formal equivalence is an actual bijection of channels conjugating both matching involutions and preserving first-comparator directions at every paired channel. It is exactly the colored layered-graph criterion attributed to the source. The source's separate derivation of its saturation characterization and its equivalence criterion are cited in prose, rather than reproved here.

The six `Structural` assumptions are no repeated comparator; at most one free first-layer channel; when an isolated head exists both free sets have size one; when a two-vertex stick exists the first free set is empty and the second has size two; otherwise all second-layer-free endpoint types agree; no four-channel stick, expressed by the local matching pattern. These are the paper's necessary source restrictions.

## Proof

The first sixteen modules are byte-identical to the earlier full implication-relation package (225 declarations): literal Boolean semantics and forced-bit extension, complete local implication relation, edge counts, isolated/head/stick cases, exact diamond cancellation, and inclusion forces equality on all channels.

The new modules formalize the reconstruction:

- `Reconstruct`, `FixedMatching`: for fixed diagonal matching, injective signatures of the projected first edge, its endpoint type, and block give the actual bijection of intermediate channels, including their free-channel status. Equal second involutions determine the required low/high directions on paired channels.
- `Degrees`, `Ambiguity`: derive degree bounds from actual strict implication projections. Unmatched vertices have degree at most one, all degrees at most three, matched-pair degree sum at most four. A degree-three ambiguity switches two leaf partners; otherwise the two distinct matching edges exhaust all incidences.
- `Orbit`, `Reflect`, `ReflectColor`, `ComponentReflect`, `Components`: exact alternating-path and alternating-cycle reflections using integer powers of the product of matching involutions. These interchange the two matchings and preserve the bipartition; the path endpoints have the same type by an exact fixed-point count.
- `PureComponent`, `LocalAutomorphism`, `Glue`, `Relabel`: apply the reflections to the genuine nonbranching matching-difference components, perform the local sibling-leaf swaps at degree-three vertices, assemble the global directed graph automorphism, align the diagonal matchings and recover actual network equivalence in the no-diamond case.
- `DiamondReconstruct`: normalize each aligned four-channel diamond to a common explicit pair of matching involutions on four labels, preserving the first comparator direction.
- `FinalReconstruct`: partitions the channel set into the matched diamond components and the residual no-diamond set, constructs the local equivalences and glues them into the actual global channel bijection.

The finite structural proof is formalized, not a finite-state numerical screen. No claim is made about higher-depth networks, optimal-depth bounds beyond the source, or an implementation runtime theorem.

## Build

Lean 4.30.0-rc1 and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`.

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script validates the source hashes, builds every module in a fresh temporary directory, and repeats all named declaration axiom reports through fresh imports. Identical reports and standard axioms only are required. Source linter options suppress narrowly named style diagnostics where needed; no math warnings or extra axioms are accepted.
