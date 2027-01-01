# Spanning-tree congestion on compact cographs and P₄-sparse graphs

31 December 2026 · [Consolidated preprint](Unified-STC.pdf) · [TeX](Unified-STC.tex) · [Updated solver](../solver.hpp) · [Lean replay](lean.log) · [Regression log](regression.log)

The preprint combines the structural classification, sharp loss for quasi-stars, spider extension, packed algorithm, exact witness construction and engineering audit. It supersedes the earlier descriptions for the current solver. The problem is minimum spanning-tree congestion on simple, unweighted, connected graphs given a valid compact decomposition. The word-RAM result concerns a family of machines with logarithmic word size. The C++20 solver implements finite widths and input guards.

## Verified decomposition interpreter · 31 December 2026

[Verification supplement](Interpreter.pdf) · [TeX](Interpreter.tex) · [Lean build](interpreter.log) · [Optimization census](opt-cached.log) · [Threshold census](cached.log)

For a compact decomposition and an integer pair limit, the interpreter returns the feasible representative center IDs and its scan counts. Lean proves the decision against an independent specification in input order. The evaluator generates the fork evidence from its own child jobs. No external cost trace, orientation certificate or successful matching is required. For a connected root the optimizer returns the least nonnegative feasible pair limit.

| Proof entry point | What it establishes |
| --- | --- |
| [CompileTree](CompileTree.lean), [Independent](Independent.lean) | Degree multisets, size and orientation, then equivalence of nonempty output to unrestricted payment of distinct support occurrences on the original decomposition. |
| [Envelope](Envelope.lean), [Sparse](Sparse.lean), [Transition](Transition.lean) | Sparse critical positions determine the whole tail, including omitted positions. Reflected jobs implement the reverse direction. Both child transitions preserve the semantic state and meet the stream bounds. |
| [Interpreter](Interpreter.lean), [Charges](Charges.lean), [Measured](Measured.lean) | Each hit is characterized by a successful route and conversely. The same aligned block list supplies PAY and the recorded cursor length. The evaluator generates a walk with the required length and mass bounds. |
| [Threshold](Threshold.lean), [Optimize](Optimize.lean) | Monotonicity, a feasible upper endpoint of 2n for a connected root, least threshold, nonempty output and a logarithmic bound on calls. |
| [Exposure](Exposure.lean), [Cache](Cache.lean) | A quadratic boundary-list count on nested joins, a cache with exactly 2n boundary entries scanned per decision, equality of the complete logs, and the resulting theorems `cached_decision`, `solved` and `each_probe`. |

**Cost model.** Each threshold uses at most 20,484n aligned cursor iterations. The optimizer uses at most ⌊log₂(2n)⌋ + 2 decisions, including the final one. These counts exclude generating and sorting positions, bin and tail queries, list processing, compilation and decoding. Repeated sentinel scans alone would inspect 3(n−1)(n+2)/2 entries on a nested clique in the initial reference version. The cache removes that particular cost. The proof gives no linear bound on total Lean or C++ runtime.

**Decision versus congestion.** A connected root is a vertex, a join or a spider. The pair limit still requires the graph reduction and its direct cases. For the six-vertex two-hub example the pair limit is 7, the best quasi-star costs 5 and the optimum congestion is 4.

### Replay the interpreter

Use Lean 4.19.0. Run from this directory in the full checkout with Python assertions enabled. The first command checks all 39 modules in a fresh directory and builds a native command-line runner. Omit its absolute output path to skip native linking.

~~~bash
bash check-interpreter.sh /tmp/stc-lean
printf 'OPT V V U V V J V V J U J\n' | /tmp/stc-lean
g++ -O2 -std=c++20 -Wall -Wextra -Werror ../main.cpp -o /tmp/stc-updated
python3 check_opt.py /tmp/stc-lean /tmp/stc-updated 12
python3 compare.py /tmp/stc-lean /tmp/stc-updated 11 500
tectonic Interpreter.tex
~~~

The example prints `7 5 46 0 1 2 3 4 5` for limit, calls, total ticks and final hits. Supply an integer instead of `OPT` for one decision, which prints ticks, bulk, visited forks and hits. Postfix tokens are `V` for a vertex, `U` for union, `J` for join, and `Tk` or `Fk` for a thin or thick spider of size parameter k ≥ 2 applied to a head or the empty marker `E`. IDs are zero-based terminal starts after moving the smaller child first, retaining input order on ties. A spider contributes one body representative. The proofs start at the typed input. Parsing and printing in [Runner](Runner.lean) are outside the specification.

[check_opt.py](check_opt.py) tested 45,120 connected census representatives through order 12. [compare.py](compare.py) tested 317,010 thresholds across 14,795 inputs, including larger and nested examples. Both compare with explicit graph matching and both modes of the C++ threshold predicate. The suites overlap. The earlier uncached runs ([optimization](opt.log), [thresholds](census-interpreter.log)) and the cached runs have identical aggregate reports. The log equality for every input is a Lean theorem.

## Consolidated preprint and solver

A small histogram-building region on a large path can inherit large counts from earlier additions. The former solver only clipped during threshold decisions, leaving a gap in the short-field cost argument during preparation. The revised [solver.hpp](../solver.hpp) clips during both phases. Restoring the excess after any additive update is exact, as proved by `restore_add`. The fix addresses a proof obligation. We did not find an incorrect optimum from the old preparation step or a superlinear lower bound for that version.

The [previous commit](https://github.com/blakestone-x/math/commit/95762a6d82ab37a3d146900e4cce9a42903b7c05) retains the earlier implementation and measurements. The new logs here come from the revised code. Clipping adds work on some inputs, so the historical counters differ.

## Verification map

| Main result | Scope |
| --- | --- |
| [concrete_classification](../../../Lean/Rooted.lean) | Cographs with explicit rooted-tree cuts, including the two-hub formula. See the [separate replay](classification.log). The extension to spiders remains a written proof. |
| [roundtrip and word_fits](Codec.lean), [word_pay](Word.lean) | Gamma fields and sentinel, exact concatenation, split safety, storage in fixed-width bit vectors, decoded PAY output and carry. Intermediate arithmetic uses mathematical integers. |
| [seam](Seams.lean), [packed_scan](Aligned.lean) | Left-to-right merging, validity and density, alignment on packed words, equality with scalar scans, iteration bound. The cursor model can retain an extra empty suffix on ties. |
| [cursor_calls, inject_key and outgoing](Lookup.lean) | Whole-block shortcut, a 3Q + 2 bit bound on the PAY argument triple, at most three returned blocks and a Q + 1 bit outgoing carry on multi-field lookup misses. The cost per missed key is still a hypothesis. |
| [encoded](Intervals.lean), [packed_correct](PackedPath.lean) | Both scan directions on arbitrary integer intervals. Zero-initialized packed calls determine a unique residual tail. Fixed-plan acceptance agrees with unrestricted consumption of distinct offers. This is a relational specification. |
| [recover](Hidden.lean), [nested](Nested.lean), [realize and size](History.lean) | Clipping under a volume budget, arbitrary nested intervals, preservation of the prefix action and parameter bounds under arbitrary interleaving of splits and composition. |
| [records](Records.lean), [issue](Issue.lean) | Pruning on oriented binary trees, greedy packing of whole pieces, record and boundary budgets at three cutoffs given conservation of mass and run counts. |
| [walk_cost](Windows.lean), [region_cost](Resources.lean) | Packed scan cost for arbitrary reflected-window pairs satisfying fork bounds and for local computations meeting depth and per-node rates. |
| [linear_time](Linear.lean) | Explicit linear bound after summing coarse calls and all refinements, including table construction under a bit budget. [Schedule.lean](Schedule.lean) also isolates the geometric summation. |

The new package includes the nine earlier matching and arithmetic modules for standalone replay. The full dependency chain here uses Lean 4.19.0 and its standard library. The scripts build from source in fresh directories with warnings fatal. The logs give the dependencies of the named theorems. No proof holes, custom axioms or native decision shortcuts are used.

## What could still fail

- The interpreter now generates the costs, releases and terminal requests. The reduction from arbitrary graph witnesses to this input specification, including spider representative sufficiency, still needs a formal bridge.
- The current proofs give a clipping theorem for bulk gap edits and a separate interleaving theorem. A simulation proof for the complete projected frame, including all light-child exits, is still needed.
- The solver must generate the work traces used in [Linear.lean](Linear.lean). The proof takes the fork length and mass bounds, local depth and rate bounds, call limits, machine constraints and table key budget as hypotheses. Record generation discharges part of this interface. No theorem prices actual C++ memory accesses or proves trie, tile or witness code correct.
- Next, implement the rounded region and tile updates against the verified child transitions. Charge the operations that generate the streams and derive the local costs and call schedule in [Linear.lean](Linear.lean) from execution. The new interpreter discharges the exact cursor part of the program described in Sections 16 and 17 of the preprint.

## Breaking attempts

The revised solver passed the [independent subset DP](../../exact.cpp) on all 45,120 connected representatives through order 12 in the repository generator. Both modes produced the same optimum and witnesses checked by explicit routing. The DP checks the common value and excludes one less when positive. Each mode also passed 157,240 small and 6,394 larger rounded comparisons. The kernel tests exercised 12,000 stream trials and 9,000 gap batches. See [regression.log](regression.log) and the [sanitizer run](sanitizer.log), which used address and undefined-behavior instrumentation with leak detection disabled.

The [new stress test](attack.py) changes binary associations and sibling order, tests spiders inside joins and compares both cutoff modes with direct matching at rounded thresholds. Per mode, 5,359 base cases produced 17,895 decompositions and 154,544 threshold checks. These counts overlap the census and include alternative encodings of the same graphs. The [log](attack.log) reports successful completion. Testing does not establish an asymptotic bound.

## Reproduce

Run from this directory in the full repository. The packed Lean check can also run on a standalone copy of this directory. For solver dependencies, input conventions and diagnostics see the [parent README](../README.md).

~~~bash
sha256sum -c MANIFEST.sha256
bash check-lean.sh
bash ../../../Lean/run.sh
bash ../run.sh 12
ASAN_OPTIONS=detect_leaks=0 bash ../sanitizers.sh
g++ -O2 -std=c++20 -Wall -Wextra -Werror ../main.cpp -o /tmp/stc-updated
python3 attack.py /tmp/stc-updated
tectonic Unified-STC.tex
~~~

Run Python without optimization so assertions are enabled. TeX metadata may change when rebuilding the PDF. The manifest covers the distributed bytes.
