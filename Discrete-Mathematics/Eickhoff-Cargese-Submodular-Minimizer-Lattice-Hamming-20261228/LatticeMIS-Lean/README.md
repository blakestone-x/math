# Eickhoff–Cargèse actual finite lattice Hausdorff equivalence in Lean

Exact source manuscript: Eickhoff-Cargese-Submodular-MinimizerLattice-Problem3-Hamming-Exact-NearestPair-MinCut-Universal-Hausdorff-WitnessIndependentSet-LinearSize-NestedPerturbation-Hardness-Review-20261229.md (18,933 bytes; prose result independently audited and published). This package verifies the actual universal directed Hausdorff witness graph characterization and reverse independent-set construction. It does not merely certify illustrative instances.

## Checked scope

* `LatticeMIS`: arbitrary finite simple graph G with decidable adjacency. Actual submodular cut cost on the doubled ground set V ⊕ V, with positive arbitrarily small diagonal penalty. Nonnegativity, submodularity, common empty/full minimizers and exact nested feasible/minimizer families are proved; pointwise perturbation bound. For every base minimizer the explicit repair attains exact nearest Hamming distance, equal to the count of oriented witnesses, and those witnesses form an independent set. Any independent set realizes exactly its size via the constructed lift. The theorem `reverse_reduction` proves directed maximum-of-minimum distance exactly G.indepNum, including attainment, with no optimization oracle as a premise.
* `FiniteLattice`: actual finite nonempty union- and intersection-closed set families; all common positive and negative bits and binary implications provide an exact characterization, with explicit extension from partial assignments. `pairwise_extend` proves simultaneous compatibility from each individual and each pair. Actual finite real submodular function minimizer family is nonempty and union/intersection closed.
* `BipartiteCover`: actual finite bipartite neighbor family, injective matching defined on a subset of the left side, vertex cover on the two sides. Hall deficiency, augmented dummy right vertices, injective matching via Mathlib Hall, matching/cover equality and minimality; all finite across arbitrary side sizes (empty cases included).
* `LatticeWitness`: actual Hamming distance (cardinality of symmetric difference); freeing mismatched coordinates iff covering mandatory unary discrepancies and all conflicting directed implications. Unary or two-coordinate contradiction witness, valid in target lattice and fitted by a source set; any disjoint packing lower bounds Hamming distance. `nearest_packing` proves attainment of exact fixed-source nearest distance by a disjoint witness packing using Kőnig. The actual finite simple witness graph has one vertex per valid unary/pair witness feasible individually in the source lattice; adjacent iff distinct and overlap coordinates or are jointly infeasible. `witness_set_realization` proves an arbitrary independent set simultaneously extendible, giving its size as lower bound on distances to every target. `nearest_witness_set` gives an independent set attaining any source's nearest distance. The final `directedHausdorff_iff_independent` is the exact threshold equivalence for all nonnegative integer thresholds, arbitrary nonempty source/target finite lattices; this is equivalent to the exact directed max-min/independence number equality. Symmetric distance follows by applying the theorem in both directions and taking the maximum.

Not formalized in this packet: actual oracle computation complexity (submodular minimization oracle or min-cut algorithm runtime), the source workshop statement's bibliography, NP-complexity classes, approximation hardness transport as a complexity theorem, comparisons with other metrics. The deterministic finite mathematical reductions and exact witnesses are literal, not conditional on the central conclusions.

## Reproduction and provenance

Rename the three provided files to LatticeMIS.lean, Check.lean, build.sh. Run the build script from any working directory, supplying LEAN_BIN and LATTICEMIS_DEPS pointing to the pinned Lean executable and a package directory with each pinned built dependency (the package directory contains mathlib itself plus its dependency checkouts; a symlink to pinned mathlib is acceptable). The script verifies every git revision, compiles a fresh separate olean in mktemp, then independently elaborates Check.lean importing the object. Requires real prebuilt pinned dependencies, does not claim a public CI workflow.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Exact remaining revisions embedded in script. Author fresh standalone build EXIT0, object directory /tmp/lattice-mis-build.gmHnxd. 65 distinct theorem reports twice = 130: 126 reports use only [propext, Classical.choice, Quot.sound]; four use only [propext, Quot.sound]. No custom axioms, compiler warnings, errors or admissions. Independent parent replay pending.

```
47966  725e54f1f5aad8ce40ae0051e7622bbe7f62e5b7239bdc01d6f8e7e42a96db08  LatticeMIS.lean
5232   c6b68084ebc8d8149a63107bee340030924bf86be31b14eecb127bfc062cfeeb  Check.lean
1632   3b534b58ebff58b162950dab68bd647ed154c852de3cc5096f081993b5d195f1  build.sh
e8dc08bd0c86145c6263eda6a643adb601bff9edc394044186b73e3ff1244147  LatticeMIS.log
8ac6f4cc4e7237715d979ad5ba044c79073bd887c31c7ad19fa448d07dc5d081  Check.log
```

## Independent fresh replay

Source SHA-256 `725e54f1f5aad8ce40ae0051e7622bbe7f62e5b7239bdc01d6f8e7e42a96db08`, Check `c6b68084ebc8d8149a63107bee340030924bf86be31b14eecb127bfc062cfeeb`. The module and separate importer returned exit zero with 65 checked declarations each. Across 130 axiom reports, 126 use exactly propext, Classical.choice, Quot.sound; four use only propext, Quot.sound. No warnings, errors, admissions or extra axioms. [Module log](LatticeMIS.log), [importer log](Check.log). This is actual finite directed-Hausdorff/independent set equivalence and reverse nested cut construction, not formal complexity/oracle runtime.
