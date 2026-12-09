# Rank-36 lower witness: seventeen modules and a terminal square

Start with an initial pentagon and seventeen square–pentagon modules, arranged in a single chain by bridges. Attach a new square to the final pentagon by one bridge. In each noninitial polygon the entrance is at offset 0 and the exit, when present, is at offset 1. The initial pentagon's single bridge uses offset 0.

The resulting finite simple connected graph has 158 + 4 = 162 vertices and 192 + 5 = 197 edges, so its cyclomatic number is 36. Its line graph has adjacency inertia (107, 1, 89) in positive/zero/negative order, yielding signature **18**. This is a lower witness, not an upper bound.

* `verify_rank36_witness.py` uses only the Python standard library. It performs rational symmetric congruence using scalar pivots or two-by-two off-diagonal pivots and counts the residual nullity exactly.
* `verify_rank36_witness_charpoly.py` builds the cycle blocks and the line graph adjacency separately and uses SymPy's exact characteristic polynomial. After removing the single factor of the variable, Descartes' sign-variation bounds for positive and negative roots exhaust the nonzero degree because the adjacency matrix is real symmetric.

Replay (Python 3; SymPy needed only for the second command):

```sh
python3 verify_rank36_witness.py
python3 verify_rank36_witness_charpoly.py
```

The corresponding outputs are `rational.txt` and `polynomial.txt`. The canonical graph hash is SHA-256 of sorted endpoint pairs in ASCII format `a,b\\n`, one pair per line. The characteristic polynomial hash is SHA-256 of its full descending coefficient stream, **including the trailing zero**, as decimal integers joined by ASCII commas and followed by one newline.

The construction extends the square–pentagon chain from the [rank-33 witness](https://github.com/blakestone-x/math/tree/79bacce8f76c1ff187014c51cbb4e6291008cd9b/Line-graph-signature/rank33-witness).
