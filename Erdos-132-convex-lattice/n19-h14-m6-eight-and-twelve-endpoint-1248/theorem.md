# Six diameter pairs at hull fourteen: eight and twelve active endpoints excluded

**Theorem (computer-assisted).** No nineteen-point counterexample to
[Erdős–Pach #132](https://www.erdosproblems.com/132) with exactly
fourteen strict convex-hull vertices and exactly six diameter pairs
has exactly eight or exactly twelve diameter-active vertices.
A diameter-active vertex belongs to some diameter pair. The
twelve-endpoint case is precisely six disjoint diameter pairs.

The global 9,409-shape six-edge census and geometric necessity tests
are those of [1186](../n19-h14-m6-six-endpoint-complete-1186/theorem.md)
and [1205](../n19-h14-m6-seven-active-1205/theorem.md).
The source engines for the masks, caps, and terminal proofs are
byte-identical to 1205 except for the endpoint selector in the census;
only the scope selector and fresh-run checkpointing change. The
Python and JavaScript cyclic orbit sets agree, including per-type
mask counts for the eight-endpoint run. Earlier theorems exclude six
or seven active endpoints. Exactly nine, ten, or eleven active
endpoints are outside this result.

## Exact proof totals

| Count | Eight endpoints | Twelve endpoints |
|---|---:|---:|
| Diameter types | 3,485 | 7 |
| Raw second-distance masks | 18,220,356 | 101,248 |
| Grouped visits | 15,929,884 | 253,288 |
| Remaining rows | 2,253,030 | 48,886 |
| Distinct terminal masks within types | 1,063,022 | 26,975 |
| Exact disjoint-nine-cycle certificates | 688 | 0 |
| Solver terminal inputs | 1,062,334 | 26,975 |
| First-pass solver visits | 121,754,446 | 2,832,266 |
| Retry inputs | 438 | 0 |
| Retry visits | 1,575,697 | 0 |
| Final unresolved cases or cutoffs | 0 | 0 |

The simultaneous spoke caps removed 5,029,100 eight-endpoint masks.
The remaining terminal search uses all ten strict rank chambers. A
first-pass cutoff is only scheduling: all such inputs were retried
and closed. The independent C9 certificates and the rank deductions
are inherited necessary exclusions, not assumptions of realizability.

All 3,930 expected terminal chunks in the eight-endpoint run and
all 55 in the twelve-endpoint run have fresh ordered checkpoint
receipts. None relied on a cached chunk. Independent review
matched all type IDs and raw counts, the closure accounting, and
the twelve-endpoint case u9402 in a fresh cache-free sample. Three
eight-endpoint samples replayed from empty caches, including a C9
certificate and a retry. The record eight/receipts.csv uses the same
columns as 1205. The file eight/freshness.txt gives the six source
C9-ledger hashes and chunk tally; twelve/receipt.txt is the full
seven-type receipt. Finite replay is not a Lean formalization.

## Reproduction

Use Python 3.10+ and Node with assertions enabled. In either the eight
or twelve directory, start from a clean copy without terminal-cache.
Run the following:
~~~
node independent.cjs 6 > regenerated.json
cmp regenerated.json masks.json
python3 verify-durable.py
~~~
The full eight-endpoint replay is computationally intensive.
Use --indices 1083,6482,7491 in eight or --indices 9402 in
twelve for small checks. The driver creates a scratch cache
during a run; use a new directory to repeat it independently.

In eight, the following verify the independent orbit and mask tables,
normalized receipts, and the spoke-cap accounting:
~~~
python3 audit.py . --recount
python3 filter-receipt.py analytic.txt
~~~
The freeze-receipts.py normalizer for the original six-shard logs is
included to make the receipt construction explicit. The proof replay
does not use the receipt CSV as an input.
