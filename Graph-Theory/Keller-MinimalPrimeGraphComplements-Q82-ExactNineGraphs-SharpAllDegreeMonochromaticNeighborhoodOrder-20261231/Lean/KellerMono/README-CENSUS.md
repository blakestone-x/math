# Keller Q8.2: exact typed-graph census and sharp all-degree bound (Lean)

The two modules formalize the finite graph theorem in the companion Keller paper (source arXiv:2612.46338v1, Question 8.2). The graph is represented by its actual finite adjacency predicate; no graph-isomorphism oracle is assumed. The correspondence with the source's group-theoretic phrase “minimal prime graph complement” uses its graph-theoretic characterization.

* `KellerMono.lean` proves the arbitrary-degree type reduction and sharp order bound, including the attaining full type graph and uniqueness at maximum order.
* `KellerCensus.lean` specializes to degree three: the 16 full vertices are explicitly indexed and the 16 adjacency rows are proved equal to the full type graph. Twelve typed permutations are proved injective and preserve every adjacency. Induced subgraphs retain the hub and three neighbors and choose a subset of the remaining 12 vertices. Actual finite adjacency and minimum degrees are used.
* `gen_complete` proves the pruning recursion never drops a feasible set: a forced vertex with fewer than three neighbors in the union of forced and undecided vertices cannot have degree three in any completion. `candidate_exact` checks the output equals the 157 explicit active sets. `witness_valid` verifies every candidate's permutation to one of 26 canonical masks.
* `bad_certificate` verifies a proper three-coloring separating each formerly unblockable nonedge for the 17 rejected masks; `bad_not_maximal` concludes nonmaximality. `checkAll_sound` proves the normalized exhaustive recursive coloring test sound, with both initial color renaming and all extensions justified; `good_early`, `good_middle`, and `good_full` prove the nine survivors maximal.
* `arbitrary_census_upper` proves every finite graph satisfying the literal finite assumptions (symmetric irreflexive adjacency, triangle-free, maximal among triangle-free three-colorable graphs, twin-free, minimum degree at least three, a degree-three vertex with monochromatic neighborhood in a proper three-coloring) admits an actual adjacency-preserving equivalence to one of the nine graphs. `good_representative` proves each graph has all those properties and is nonbipartite. `good_nonisomorphic` proves distinct listed masks cannot be isomorphic as unrooted graphs, using order and degree-three counts, not just typed-root equivalence. These are exactly nine classes. The equivalence of these graph hypotheses to the source's MPGC terminology and complement connectivity consequence are explained in the mathematical manuscript, outside the Lean source.

The masks are `248,360,504,715,1530,2031,2046,2047,4095`, corresponding respectively to orders 9,8,10,10,12,14,14,15,16. All finite computation is kernel `decide`, not `native_decide`. The source's Petersen and Wagner examples occur at masks 715 and 360; identification by those proper names is mathematical exposition, not a Lean library isomorphism theorem.

## Build and verification

Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a), Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Build Mathlib normally or use its pinned official cache before running.

```sh
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean ./build-census.sh
```

The clean builder checks exact source hashes, compiles named modules in a fresh temporary directory, then compiles independent import-only axiom reporters and matches every source report. It checks that all reported axioms are among the three standard Lean axioms (or fewer). The finite census kernel checks may take a few minutes; no external optimization or graph-isomorphism software is needed.

Fresh independent named replay: all 90 source and 90 matching import reports passed; see `census-replay.log`.
