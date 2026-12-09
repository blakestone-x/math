# Rank-38 lower witness: eighteen modules and a terminal square

Start with an initial pentagon and append eighteen square–pentagon modules in a chain by bridges. Attach a final square to the last pentagon by a single bridge. Each noninitial polygon receives the bridge at vertex offset 0 and, if followed by another polygon, sends the next bridge from offset 1. The initial pentagon's only bridge uses offset 0.

This finite simple connected graph has 5 + 18(4 + 5) + 4 = 171 vertices and 5 + 18(4 + 5 + 2) + 5 = 208 edges. Its cyclomatic number is 38. The adjacency inertia of its line graph is (113, 1, 94), listed as positive, zero, negative, so its signature is **19**. This proves attainment only, not an upper bound.

* `verify_rank38_witness.py` uses only Python's standard library. It performs exact symmetric congruence via nonsingular rational scalar or two-by-two pivot blocks.
* `verify_rank38_witness_charpoly.py` constructs all polygon blocks and the line graph adjacency separately, then computes the characteristic polynomial exactly with SymPy. After stripping its single zero root, Descartes' two sign-variation bounds exhaust the degree of the nonzero factor because the adjacency is real symmetric. This certifies both root counts with multiplicities.

Replay (Python 3; SymPy needed only for the second verifier):

```sh
python3 verify_rank38_witness.py
python3 verify_rank38_witness_charpoly.py
```

The exact outputs are `rational.txt` and `polynomial.txt`. The graph hash uses canonical sorted endpoint pairs, one ASCII line `a,b\\n` per edge. The polynomial hash uses all descending decimal coefficients, **including the trailing zero**, joined by ASCII commas and followed by a newline.

This construction continues the square–pentagon construction of the [immutable rank-33 amplifier](https://github.com/blakestone-x/math/tree/79bacce8f76c1ff187014c51cbb4e6291008cd9b/Line-graph-signature/rank33-witness).
