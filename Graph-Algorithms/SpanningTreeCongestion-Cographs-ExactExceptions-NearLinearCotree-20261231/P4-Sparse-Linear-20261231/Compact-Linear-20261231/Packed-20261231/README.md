# Packed spanning-tree congestion on compact decompositions

**[Verified compression and a lower bound for spanning-tree congestion search](Unified-20261231/Jump.pdf)** · 1 January 2027. Lean verifies cached jumps and an adaptive choice of rounding. An alternating cograph forces superlinear rebuilding in this variant. A separate [verified online cache](Unified-20261231/Root.pdf) skips whole mixed-price portions at the root and bounds lookup comparisons by 75N. [Interior jumps](Unified-20261231/Inside.pdf) preserve every adaptive decision. Lean bounds packet preparation and directory work and proves that rebuilding the cotree at each precision costs (2N − 1)w visits on binary cotrees.

**[Verified packed scans for spanning-tree congestion](Unified-20261231/Machine.pdf)** · 1 January 2027. Lean checks packed PAY in the adaptive search and proves a superlinear scalar expansion on cliques. The full RAM proof remains open.

**[Verified rounded search for spanning-tree congestion](Unified-20261231/Dyadic.pdf)** · 31 December 2026. Lean verifies the adaptive search, incremental packet tables and a linear count of scheduled events across all scales. Pricing the operations inside each event remains open.

**[Verified decomposition interpreter for spanning-tree congestion](Unified-20261231/Interpreter.pdf)** · 31 December 2026. Lean derives the minimum pair threshold from compact input and checks a linear packed cursor count per decision. The full runtime proof remains open.

**[Spanning-tree congestion on compact cographs and P₄-sparse graphs](Unified-20261231/README.md)** · 31 December 2026. Consolidated preprint, revised histogram construction, Lean proofs of packed matching and a conditional linear work bound. The complete solver-to-model proof remains open. The new regression logs supersede the historical counters below.

**31 December 2026** · [Complexity and implementation audit](Audit.pdf) · [Source](Audit.tex) · [Original manuscript](../Compact-STC.pdf) · [C++ entry point](main.cpp) · [Test log](run.log) · [Lean replay](lean.log)

This release implements the complete optimization and witness path for connected simple unweighted cographs and P₄-sparse graphs given compact decompositions. The solver never expands the graph. It uses the direct structural cases from the [cograph](../../../Cograph-STC.pdf) and [spider](../../P4-Sparse-STC.pdf) papers. All other cases run the packed algorithm. There is no call to the Python solver or the exponential verifier in the C++ executable.

The manuscript proposes an O(n) word-RAM bound. The implementation uses fixed coordinate tiles with variable-length packed streams, demand-built tables and bottom-up merging of successive precision levels. The audit explains the changes and the distinction between a scalable word-RAM argument and this finite-width C++ implementation. Independent review of the time argument remains appropriate.

## Build and input

Use GNU C++20 on a 64-bit system. Do not disable assertions when reproducing the checks.

~~~bash
g++ -O2 -std=c++20 -Wall -Wextra -Werror main.cpp -o stc
printf '%s\n' 'V V U V V J V V J U J' 'V V U V V U V U J V V U V U J' | ./stc --stats
~~~

Read one whitespace-separated postfix decomposition per line. Supply valid, connected input. Recognition and validation are outside the interface.

| Token | Meaning |
| --- | --- |
| V | Vertex |
| J | Complete join of the last two subexpressions |
| U | Disjoint union of the last two subexpressions |
| E | Empty head used only as the operand of a spider |
| Tk or Fk | Thin or thick spider on the preceding head, with k bodies and k legs. Use an integer suffix such as T3 or F4 |

Binary operands keep their original left-to-right order for vertex numbering. Each spider numbers its bodies first, then its legs, then its head, regardless of the postfix placement. Use k at least two. Numbering starts at zero. A singleton is allowed. The output on each line is the congestion followed by n − 1 endpoint pairs. The two examples have values 4 and 8.

The compiled implementation uses 64-bit packed words, signed 32-bit indices and an input guard of 100 million vertices. This is an arithmetic guard, not a claim that such an instance will fit in memory. The lookup trie can also hit an explicit address limit. Use normal decimal integer suffixes. The intended input is the compact token representation, with O(n) total input symbols.

- `--stats` writes the counters described in the audit to standard error.
- `--force` uses small cutoffs for testing, so large-fork handling, clipping and deferred updates can run on modest graphs.
- `--threshold` expects a power of two g and a nonnegative limit T before a colon and a graph. It checks only the rounded pair-sum predicate and prints 0 or 1. Rounded grouping is specified in the audit. For example `1 10 : V V U V V U V U J V V U V U J` returns 1. The diagnostic mode bypasses direct STC cases and does not test singleton degree bounds.

## Reproduction

Run from this directory in a checkout containing the two parent packages. Dependencies include Python 3.10+, GNU coreutils, Bash, g++ and, for the formal proofs, Lean 4.19.0 with its standard library.

~~~bash
sha256sum -c MANIFEST.sha256
bash run.sh 12
ASAN_OPTIONS=detect_leaks=0 bash sanitizers.sh
bash check-lean.sh
~~~

The first script compiles the solver, tests the packed kernels and both cutoff configurations, invokes the parent's independent subset verifier on six batches, then runs constructed families through order 65,541. Use 9 for a shorter census. These tests use explicit graphs only as oracles. The sanitizer script checks address and undefined behavior instrumentation. The recorded [sanitizer log](sanitizer.log) was generated with leak checks disabled because LeakSanitizer could not run under the tracing environment. The formal check builds in a temporary directory with warnings fatal and prints axiom dependencies.

## What passed

- The 45,120 census graphs produced matching optima in both modes. Both sets of returned trees were checked by explicit routing. The separate subset DP accepted the result and excluded one less for every positive optimum.
- The census includes 157,240 comparisons of rounded thresholds through order ten per mode. Another 1,300 seeded examples add 6,394 threshold comparisons per mode. The new grouping changes some rounded instances relative to the earlier Python run.
- The packed tests include 12,000 randomized stream trials and 9,000 gap batches across three packing widths. They compare against materialized integer arrays. Deferred updates were exercised with both synthetic gaps and complete solver runs.
- The first local C++ prototype missed a reflected range on the complete tripartite graph with three parts of size two. The solver now exposes the reflected interval even when it lies outside the head's own cost range. The census includes this regression.

## Lean coverage

[Forward.lean](Forward.lean) proves `Compact.marked_correct` for every finite path plan. This equates a red/white execution beginning with all entries red to unrestricted use of distinct partners with the specified arrival order.

| Source | Result |
| --- | --- |
| [Assign.lean](Assign.lean) | Matching of list occurrences, sorted threshold criterion and preservation of future requests |
| [Scan.lean](Scan.lean) | Existence of greedy supply scans and exact extrema for each scan direction |
| [Path.lean](Path.lean) | Backward demand representation, greedy equivalence and suffix normalization |
| [Forward.lean](Forward.lean) | Forward color transitions across arbitrary paths |
| [Exit.lean](Exit.lean) | Uniform exit conditions and equivalence of light and continuing formulas |
| [Buckets.lean](Buckets.lean) | Individual bucket recurrences and full-chunk shortcut |
| [Bounds.lean](Bounds.lean) | Max/min error transfer, refinement width, clipping, two-pass update and charge telescoping |
| [Colors.lean](Colors.lean), [Gap.lean](Gap.lean) | Parent release's tail and prefix lemmas, included for standalone checking |

The formalization starts from lists of costs and supports. It does not certify the graph-to-plan mapping, the spider structure theorem, the C++ source, the memory layout or the entire asymptotic argument. The [earlier cograph classification](../../Lean/README.md) remains a separate formal development.

## Next review

A useful next proof would connect actual cotree paths to the abstract Lean plans and verify projection and lifting with clipping on arbitrary partitions. A separate engineering review should measure trie memory and the crossover with the simpler solver. This release makes no claim of benchmark superiority.
