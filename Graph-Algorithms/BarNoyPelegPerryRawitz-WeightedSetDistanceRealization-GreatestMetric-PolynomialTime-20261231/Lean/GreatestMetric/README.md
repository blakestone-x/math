# Weighted Set Distance Realization: exact greatest-matrix algorithm in Lean

This formalization accompanies Blake Stone, *Polynomial-time set distance realization on arbitrary weighted graphs*, immutable public commit `d53c608a876803d4aca17e754a78186b619f19a2`, path `Graph-Algorithms/BarNoyPelegPerryRawitz-WeightedSetDistanceRealization-GreatestMetric-PolynomialTime-20261231/manuscript.tex`. The byte-identical manuscript is included as `source.tex` (Git blob `1ce7911ba34e7b34d4677ffcdbe97e68832ce14f`; SHA-256 `7e40bc3e9bd432fb210fec5d0a9727dfb68fb128a565240acdb28a5839a33623`).

## Full main mathematical algorithm

`SetDR.source_directed_setdr` and `SetDR.source_undirected_setdr` prove the complete decision and greatest-realizable-matrix statements for explicit finite allowable distance lists on labeled vertices, over rational distances with an actual infinity sentinel (`WithTop ℚ`). The directed case uses ordered pairs. The undirected case uses a canonical sorted pair type, storing one coordinate per unordered pair, so every intermediate and final matrix is symmetric. Both nonnegative and strictly positive off-diagonal inputs are covered.

* The executable `solve` algorithm initializes each coordinate at the actual maximum of its allowed finite set, finds a violated sum/triangle constraint in an explicit list, and replaces the left-hand coordinate by the greatest allowed predecessor at most the current right-hand sum. Empty allowable lists and empty predecessor lists yield NO. A successful replacement strictly decreases the sum of the number of allowed values below each coordinate. `initial_budget` proves that the initial measure is total list cardinality minus the number of coordinates, exactly the source bound on successful repairs (the diagonal singleton lists contribute zero). `counted_initial_correct` explicitly counts successful repairs and bounds their number; `countedRun_same` proves that the counted loop has the identical result.
* `run_correct`, `solve_correct`, and `solve_iff_feasible` establish no exhaustion, exact YES/NO soundness and completeness, and the invariant that every feasible selection remains dominated. Thus the resulting matrix is actually greatest, not merely maximal. `greatest_unique`, `solution_order_independent`, and `greatest_realizable_unique` prove uniqueness and order independence.
* `solveMatrix_correct` and the two source graph-correctness theorems implement literal matrix triangle constraints and connect the solver to the actual distance-realization task. A weighted graph has an optional rational edge weight, no self-loops, and nonnegative weights. Its walks are inductively defined edge sequences carrying actual sums. `Realizes` means every walk has length at least the specified matrix entry and every finite entry is attained by a walk; `realizes_top_iff` proves infinity iff there is no walk. Conversely `complete_realizes` builds the actual graph with an edge of exactly the chosen finite non-diagonal matrix weight and proves the lower bound for every walk and attainment by a direct edge (or the zero-length diagonal walk). `metric_iff_graph`, `metric_iff_undirected_graph`, and `metric_iff_positive_graph` prove the exact graph/metric criteria.
* `directed_positive_pruned` and `undirected_positive_pruned` prove that discarding off-diagonal zero choices for positive-weight graphs preserves precisely the realizable matrices; an empty pruned list rejects. `max_closed` and `greatest_monotone_objective` verify the maximum-closure and monotone-objective corollaries.

This is the mathematical predecessor algorithm and complete realization theorem for the specified graphs and explicit input domains. The paper's optimized worklist data structure, arithmetic-operation and storage counts, rational bit-complexity estimates, and sorting complexity are not claimed as formally verified here. The actual recursive scan loop is executable and its total successful update count is formally bounded. The classical Hakimi–Yau, Jeavons–Cooper and Woeginger antecedents credited in the manuscript remain credited.

## Ordinary computation diagnostics

`SetDR/Examples.lean` executes the actual solver on the source four-vertex recheck example (YES), an infeasible triangle (NO), and a graph with a finite rational half-unit distance and disconnected infinity pairs (YES). The expected exact output is in `diagnostics.txt`. These are ordinary evaluation diagnostics, not native_decide proof dependencies.

## Reproduction

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`.

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script validates exact source hashes, builds six theorem modules into a fresh temporary directory, reimports the completed objects, compares all 71 theorem axiom reports byte-for-byte, then executes the three ordinary diagnostics and checks their exact output. Only standard axioms propext, Classical.choice, Quot.sound are permitted. No custom axioms, admissions, native_decide, or precompiled local object files are used.
