# Spanning-tree congestion on compact cographs and P₄-sparse graphs

31 December 2026 · [Consolidated preprint](Unified-STC.pdf) · [TeX](Unified-STC.tex) · [Updated solver](../solver.hpp) · [Lean replay](lean.log) · [Regression log](regression.log)

The preprint combines the structural classification, sharp loss for quasi-stars, spider extension, packed algorithm, exact witness construction and engineering audit. It supersedes the earlier descriptions for the current solver. The problem is minimum spanning-tree congestion on simple, unweighted, connected graphs given a valid compact decomposition. The word-RAM result concerns a family of machines with logarithmic word size. The C++20 solver implements finite widths and input guards.

## Interior jumps, shared packet records and an exact compiler count · 1 January 2027

[Six-page supplement](Inside.pdf) · [TeX](Inside.tex) · [Lean replay](word-final.log) · [Differential tests](word-audit.log)

**The eagerly rebuilding interpreter cannot run in linear time.** On every binary cotree its pricing compiler visits exactly (2N − 1)w nodes, where w is the bit length of N. This count holds even when every decision is cheap. The proof gives connected examples with an optimal answer, a linear directory charge and more than KN compiler visits for any fixed K. This finding concerns the pricing compiler used by the Lean reference search. It gives no problem lower bound and does not analyze the runtime of the C++ solver.

The decision interpreter now generates mixed join and union portions in the interior of the tree. On a hit it can return success, return failure or jump straight to the remaining subtree with an exact continuation. Incoming partners may have arbitrarily many distinct support values. The new key uses eight clipped integers and five bits in addition to the steps. The return uses four signed integers. Given normalized color tails, a fixed number of samples suffices to form the key and recover a requested outgoing count.

| Result | Checked scope |
| --- | --- |
| [InteriorKey](InteriorKey.lean), [NormI](NormI.lean), [ReturnI](ReturnI.lean) | Clipping preserves all exits. The returned red tail is the suffix maximum for the remaining prices. |
| [JumpPlan](JumpPlan.lean), [VisitTree](VisitTree.lean), [SearchI](SearchI.lean) | Generate portions from actual prices, transfer the state and preserve the full adaptive transcript and minimum feasible pair threshold P. |
| [InsideRAM](InsideRAM.lean), [InsideBound](InsideBound.lean), [TagBill](TagBill.lean) | For w ≥ 512 and b = ⌊w/512⌋, at most 10,240N requests and a paged directory charge at most 40,964N. A separate evaluator examines at most 2b steps per miss. |
| [Splice](Splice.lean), [WordBank](WordBank.lean) | Concatenate encoded blocks with fixed-width operations. A cache with word keys and four word fields per return tag gives the same decisions. The executable simulates the store with a list. |
| [RopeTower](RopeTower.lean), [SeedRope](SeedRope.lean), [CutRope](CutRope.lean), [RopeInvariant](RopeInvariant.lean), [RopeBudget](RopeBudget.lean), [RopeRun](RopeRun.lean) | Share the pricing records across levels. Every enumerated piece has mass at most b or is a singleton. Preparation, up to five enumerations and the paged directory have a combined partial charge at most 205,000N. |
| [CompileBill](CompileBill.lean) | Instrument the consumer and prove the exact superlinear compiler count, including the same execution's answer and directory bound. |

**What remains.** The pricing records and the portions selected by the decision interpreter are distinct. The reference consumer explicitly expands the records and rebuilds the code. A linear consumer must carry both uniform capacities with each step, account for fusions across parcel boundaries, and avoid rescanning the steps to build each key. It must also bound ordinary forks and implement and price the histogram samples, packed scans and tile updates. None of the partial charges is a count of all RAM instructions. The formal optimization target here is P. The reduction to graph congestion and witness extraction are separate.

~~~sh
bash check-inside.sh /tmp/stc-inside
bash check-dyadic.sh /tmp/stc-reference
python3 audit_inside.py /tmp/stc-inside /tmp/stc-reference 10 96
~~~

The [executable](InsideCLI.lean) takes a capacity followed by one postfix decomposition per line. The [audit](audit_inside.py) uses synthetic word widths of 58b + 209 at b = 0, 1, 3, 8 and 32. It compares each decision against the previous Lean transcript and explicit graph matching. It also checks optimality at unit precision and several cost invariants. The zero-capacity run disables jumps. These are semantic and accounting tests. The projected tail functions and sparse directory in the executable do not provide a machine timing benchmark.

## Generated mixed-price portions at the root · 1 January 2027

[Three-page supplement](Root.pdf) · [TeX](Root.tex) · [Lean replay](root.log) · [Comparison at five capacities](root-audit.log) · [Later-exit regressions](chain-audit.log)

The packet-price optimizer now builds a legal bounded portion at an eligible root, consults an online cache shared across levels and can return either decision directly. With empty initial supply, every join in this portion contributes partners of a single support T − H. After each successful continuation, the remaining partners still have that support. This permits an exact test at **every exit** in the portion. The proof allows either order of the two prices and ties. Once the portion runs out the program falls back to the verified decision on the original compressed code.

There are two selectable paths. The first derives the nine bands and eighteen color registers for the earlier clipped transition. It uses only a certified first exit. The second uses the common support invariant instead, with two clipped suffix counts and four bits in addition to the step sequence. Neither requires a supplied window, histogram, validity proof or cost trace from the caller.

| Lean proof | What it checks |
| --- | --- |
| [RootWindow](RootWindow.lean) and [RootPacket](RootPacket.lean) | Construct the band projection and legal volume-bounded steps. The first join's test equals the matching condition. |
| [RootSupply](RootSupply.lean), [RootFold](RootFold.lean), [FlowKey](FlowKey.lean) | Pay with identical supports, account for each continuation and prove both terminal decisions after clipping. |
| [RootMemo](RootMemo.lean), [RootSearch](RootSearch.lean) | Generate the keys online and preserve the entire adaptive packet transcript and optimum at any capacity. |
| [RootBill](RootBill.lean), [KeyBill](KeyBill.lean) | At most 5w requests and 75N key comparisons in the actual sparse lookup. At w ≥ 512 with b = ⌊w/512⌋ the paired address fits one word. A BitVec lookup preserves the returned answer and exact comparison count. |

**Scope of the root supplement.** These results apply at the root. The implementation still inspects the suffix to prepare each key and may fall back to a full decision. The interior supplement above extends the state and proves the return to the full histogram. The rebuilding lower bound below applies to a separate optimizer.

~~~sh
bash check-root.sh /tmp/stc-root
bash check-dyadic.sh /tmp/stc-reference
python3 audit_root.py /tmp/stc-root /tmp/stc-reference 10 96
python3 audit_chain.py /tmp/stc-root /tmp/stc-reference
printf 'M8 V V U V V J V V J U J\n' | /tmp/stc-root
tectonic Root.tex
~~~

The CLI accepts a capacity such as `8` for first-exit testing or `M8` for the entire root portion. Zero forces the baseline. The output gives pair threshold, requests, misses, bypassed decisions, requests containing a union, key comparisons and early negative answers. The remaining entries give level, threshold and Boolean answer. The audit chooses capacities independently of word size to exercise nontrivial portions on small graphs.

## Cached jumps and a verified rebuilding obstruction · 1 January 2027

[Five-page supplement](Jump.pdf) · [TeX](Jump.tex) · [Lean replay](jump.log) · [Search comparison](jump-audit.log) · [Adaptive rounding tests](phase-audit.log)

**The new optimizer generates its own uniform records and skips their interiors.** It can discard both subtrees and consecutive sides of a path. On a binary clique comb the compiler visits 2N − 1 records and the floor search makes zero probes. Adaptive rounding also collapses the entire union of spiders on the boundary family in one step.

**Repeated full rebuilding cannot give this optimizer linear time.** A connected alternating cograph of order N = 7·2ʳ + 10 forces at least r(4·2ʳ + 7) input record reads just to construct the floor candidates. Both rounding choices preserve the obstruction and the root shortcut misses it. This is a lower bound for a specific executable recursion. The graph problem and the preprint's mixed-packet algorithm remain separate.

| Proof | Scope |
| --- | --- |
| [Fusion](Fuse.lean), [uniform records](Uniform.lean), [compiler](CacheTree.lean), [execution](JumpRun.lean) | Preserve threshold feasibility and produce compressed code directly from the decomposition. [Repricing](Reprice.lean) permits further changes of cost without reopening discarded children. |
| [Packet search](JumpSearch.lean), [refinement](Refine.lean), [construction](LinearBuild.lean), [cliques](ProbeCost.lean) | Compare with the previous adaptive decisions and verify the separate floor search. |
| [Boundary family](Boundary.lean), [adaptive choice](Phase.lean), [repair](Repair.lean) | Choose floor or ceiling by compressed size. At most two decisions per refinement suffice. |
| [Alternating example](Alternating.lean), [root certificate](Pivot.lean), [escaping family](Stress.lean) | A shortcut solves the first alternating family. An extra outer layer defeats it. |
| [Record layout](SlotWord.lean), [word_optimal](WordJump.lean), [exact_but_superlinear](Metered.lean) | Four w-bit fields round-trip in a 4w-bit register. The instrumented search returns the same result and decision log. For every K there is a connected input where it computes the minimum feasible pair threshold and reads more than KN records. |

The formal objective is the pair threshold in the typed model. The graph reduction, exceptional cases and tree construction are treated in the consolidated preprint. This extension leaves the C++ solver unchanged. It does not derive legal mixed-price windows for [cached_raw](Raw.lean). Unequal-price forks can still materialize scalar lists. A linear implementation needs to keep mixed portions across levels, generate their clipped keys and histogram projections, lift the resulting state and bound memory operations including setup and witness replay.

Run from this directory with Lean 4.19.0 and Python 3.10 or later, assertions enabled. The two test sets overlap.

~~~sh
bash check-jump.sh /tmp/stc-jump
bash check-dyadic.sh /tmp/stc-reference
python3 audit_jump.py /tmp/stc-jump /tmp/stc-reference 10 96
python3 audit_phase.py /tmp/stc-jump 10 96
printf 'PHASE V V U V V J V V J U J\n' | /tmp/stc-jump
tectonic Jump.tex
~~~

`PHASE` reports the adaptive limit before and after the pivot, the pivot bit, adaptive and fixed rebuild counts before the pivot, adaptive probe visits, initial record count and rounding bits (0 floor, 1 ceiling). Each following probe reports level, threshold, decision, slots, forks and cursor ticks. `JUMP` runs the floor search and `PACKET` replays the earlier price schedule on compressed code. The six-vertex example above has pair limit 7, quasi-star congestion 5 and unrestricted congestion 4.

## Packed execution and the cost of scalar expansion · 1 January 2027

[Four-page supplement](Machine.pdf) · [TeX](Machine.tex) · [Lean replay](machine.log) · [Differential results](machine-audit.log)

**The optimizer now uses a verified encoded PAY scan.** The complete adaptive transcript agrees with the earlier compact interpreter. **Full word-RAM time remains open.** On the binary comb for an N-vertex clique, the final confirmations alone expand exactly (N − 1)⌊log₂ N⌋ small forks on their heavy paths at positive levels. [Lower](Lower.lean) proves this count for a counter following the right continuation. Shrinking the hit list cannot remove this work. This obstruction concerns the scalar interpreter. It leaves the packed jump algorithm in the consolidated preprint intact.

| Lean result | What the statement covers |
| --- | --- |
| [priced_pay](ExecuteRAM.lean) | Optimal threshold, successful representative, original charge ≤ 1,843,557N and setup plus inner scan allowance ≤ 274,689,994N on the same run. The last two bounds overlap. |
| [pay_scan and cell_space](StreamRAM.lean) | Scalar meaning and exact output word count on encoded streams, plus bounds for stored results even on malformed table cells. See [register loops](WordCore.lean), [direct lookup](Direct.lean) and [width proofs](CellSafety.lean). |
| [cached_raw](Raw.lean) | On legal supplied windows, all results equal unclipped execution, including the stop index, fills and colors. With w = 1 + ⌊log₂ N⌋ ≥ 512 and volume at most ⌊w/512⌋, m queries cost at most 4m + 4N in the stated page and transition model. See [directory](RadixRAM.lean), [keys](PacketCode.lean) and [interpreter](Portion.lean). |
| [exact_cover, tile_cost and project_exact](TileRAM.lean) | A range visits at most 1 + 4d directory nodes at depth d. Every selected tile occurs exactly once. Restricting a legal update is exact given boundary counts. |
| [across_search](DirectoryCost.lean) | ≤ 25N visits for one arbitrary range per binary fork with both sides ≥ w² in each actual probe, stopping at spiders. This is a separate traversal policy. |

### Reproduce from this directory

Use Lean 4.19.0, Python 3.10 or later and a C++20 compiler with UBSan. Keep the parent directories in place.

~~~sh
bash check-machine.sh /tmp/stc-machine
bash check-dyadic.sh /tmp/stc-reference
g++ -std=c++20 -O1 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all tiny-test.cpp -o /tmp/stc-tiny
python3 audit_machine.py /tmp/stc-machine /tmp/stc-tiny /tmp/stc-reference 10
tectonic Machine.tex
~~~

[MachineCLI](MachineCLI.lean) accepts `RUN` followed by the existing postfix decomposition grammar. The [audit](audit_machine.py) compares all serialized reports against `SHORT` on the order-10 census and additional adversarial inputs. It covers 4,745 inputs, 89,259 probes and 272,752 cursor ticks. These are differential checks against the prior interpreter. The older matching audit below supplies an independent oracle on its own sample.

The [C++ harness](tiny-test.cpp) invokes the parent header's `Tiny::test` on 16,384 synthetic programs with enough mass at active sites. All 27 counters and status agreed, including 816 failures and 948 complete runs without an early stop. These windows need not be graph-realizable. The standalone checks also exercised 6,000 stream pairs with oversized counts, unequal lengths and large carries, and 512 directory requests with 64 misses. Eager lookup is exercised at artificial small widths. Ordinary test graphs use q = 12 and direct evaluation. No giant directory is allocated in the tests.

**Failed approach and repair.** Returning an array-backed function directly let native code rebuild the array on every read, stalling a synthetic batch. A separate frozen record now forces the snapshot, with a proof of extensional equality. Native comparisons passed after the change. This is an engineering repair, without a theorem about compiler performance.

**Next proof obligation.** Derive the exact projected window and mass preconditions from a reachable graph state. Prove a cached segment consumes precisely the corresponding scalar prefix, lifts the live histogram and resumes at the right vertex. The current search still expands that prefix. A full proof must also charge key generation, small-width fallback, partial tiles, stream construction and extraction, histogram maintenance, replay and word-bounded memory operations. The two-digit directory is an alternative to the C++ trie. Its theorem prices logical accesses and miss work, without a persistent-array copying guarantee.

## Rounded interpreter and adaptive schedule · 31 December 2026

[Six-page supplement](Dyadic.pdf) · [TeX](Dyadic.tex) · [Lean replay](dyadic.log) · [Adaptive audit](audit-dyadic.log) · [Compact log comparison](short.log) · [Sharp examples](sharp.log)

**New result.** For every connected typed input the executable [compact_schedule](Concise.lean) returns the minimum pair threshold and a successful representative. The proof needs no caller-provided work trace. It covers the incremental packet index, binary decisions at each scale, and the sum of scheduled events over the entire adaptive search. A separate written result in Section 5 shows the sharp worst-case change between adjacent scales for nested packets.

| Quantity | Verified bound |
| --- | --- |
| Decisions at one dyadic scale, including final confirmation | 5 |
| Decisions and retained hit entries over the search | At most 5(⌊log₂ n⌋ + 1) each |
| Stored packet and head records | 16n |
| Total charge for two record allowances, packed cursor iterations, fork slots and portion slots | 1,843,557n |

The charge is the [executable sum](Indexed.lean) of two times the number of stored slots and the [measured decision costs](EndToEnd.lean). Every decision charges `ticks + (forks + 1) + (closed + 1)`. The portion count groups scalar steps. This is **a linear schedule theorem**. Full RAM time remains open in Lean. The reference expands scalar runs and uses explicit lists. The theorem does not price payload copying, list-key lookup, producing tail values and bins, deduplicating sites, decoding, or implementing the local frame and table operations. The C++ solver continues to use its original cutoff and bracket. The new search starts at the largest dyadic scale no greater than n. We test agreement at identical thresholds.

### Proof map

1. [Tariff](Tariff.lean) and [Transfer](Transfer.lean) give ordered matching semantics under general vertex costs and transport distinct partner occurrences between tariffs.
2. [Dyadic](Dyadic.lean) builds the endpoint suggestions, guards their error and proves exactness at unit precision. [Adjacent](Adjacent.lean) proves that the next minimum lies in [max(0, 2k − 6), 2k + 8]. [Bracket](Bracket.lean) checks all binary search branches.
3. [Span](Span.lean), [Narrow](Narrow.lean) and [Survey](Survey.lean) remove repeated positions, verify the scalar and packed transitions, and derive scale-dependent field, mass, portion and cursor bounds from the same evaluation.
4. [Sweep](Sweep.lean) and [EndToEnd](EndToEnd.lean) prove minimum correctness and sum the adaptive calls. [Preparation](Preparation.lean), [Catalog](Catalog.lean), [Book](Book.lean) and [Indexed](Indexed.lean) prove ordered coarsening, lookup equivalence, storage bounds and correctness with the incrementally built tables.
5. [Limits](Limits.lean) proves that retaining all successful centers on nested cliques costs at least n(⌊log₂ n⌋ + 1) logical list entries. [Concise](Concise.lean) truncates at each merge, preserves the first witness and proves the same charge bound. A separate native slowdown on nested examples exposed repeated tail computations. The scalar branch now constructs the difference scan in the finish record.

**Sharpness.** Join two copies of the disjoint union of G−1 isolates and two G-cliques, using the precise binary encoding in [sharp.py](sharp.py). For dyadic G ≥ 4, the exact pair limit is 8G−4, the scale-G minimum is 4 and the scale-G/2 minimum is 14. The family attains the upper rounding error 4(G−1). A radius smaller than six around twice the previous minimum fails. Sufficiency of radius six uses packet nesting and is a written argument. The executable uses the slightly wider proved interval above.

### Reproduce the rounded search

Run in this directory with Lean 4.19.0, a C++20 compiler and Python assertions enabled. The script builds 55 modules in a fresh directory and optionally produces an executable at an absolute path.

~~~bash
sha256sum -c MANIFEST.sha256
bash check-dyadic.sh /tmp/stc-dyadic
g++ -O2 -std=c++20 -Wall -Wextra -Werror ../main.cpp -o /tmp/stc-updated
printf 'SHORT V V U V V J V V J U J\n' | /tmp/stc-dyadic
python3 audit_dyadic.py /tmp/stc-dyadic /tmp/stc-updated 12 180
python3 check_short.py /tmp/stc-dyadic 10
python3 sharp.py /tmp/stc-dyadic /tmp/stc-updated
tectonic Dyadic.tex
~~~

[DyadicCLI](DyadicCLI.lean) accepts the same postfix grammar as the exact runner below. `SHORT` prints storage, combined charge, optimum pair threshold, probes and decision charge, then one comma-separated report per probe. The example starts with `22 221 7 14 177`. Report fields are exponent, threshold, ticks, bulk, large forks, closed portions, front weight and hit count. `RUN` retains all hits for diagnostics. Supplying a nonnegative exponent followed by a nonnegative threshold prints one report and the input-order costs. Parsing, printing and native compilation are outside the kernel theorem.

The [adaptive audit](audit_dyadic.py) covered 45,340 inputs, including the connected census through order 12 and 220 additional cases. It checked 844,516 probes over 181,562 levels. Both C++ threshold modes agreed with explicit graph matching. The [short-log audit](check_short.py) compared 86,790 probes over 4,656 inputs, reducing retained hit entries from 234,800 to 77,302 while preserving the tested schedules. [Sharpness tests](sharp.log) cover G from 2 through 32. These suites overlap.

**Remaining proof obligation.** Replace the scalar expansion of one portion with a verified implementation that charges its actual payload operations. Then derive the depth and local rate conditions for projected updates and table access. The theorem already fixes the order, scale and number of the adaptive calls.

## Earlier exact decomposition interpreter · 31 December 2026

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

## Remaining limits of the solver proof

- The interpreter now generates the costs, releases and terminal requests. The reduction from arbitrary graph witnesses to this input specification, including spider representative sufficiency, still needs a formal bridge.
- The current proofs give a clipping theorem for bulk gap edits and a separate interleaving theorem. A simulation proof for the complete projected frame, including all light-child exits, is still needed.
- The solver must generate the work traces used in [Linear.lean](Linear.lean). The proof takes the fork length and mass bounds, local depth and rate bounds, call limits, machine constraints and table key budget as hypotheses. Record generation discharges part of this interface. No theorem prices actual C++ memory accesses or proves trie, tile or witness code correct.
- The dyadic supplement verifies the search and event counts for the rounded interpreter. It leaves local payload costs, projection data structures and the translation to the C++ implementation open.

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
