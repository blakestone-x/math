# Rank-35 lower witness: seventeen square–pentagon modules

Take an initial pentagon and append seventeen square–pentagon modules. The modules are joined in a chain by bridges: each square is connected to the previous pentagon, and each square is connected to its own following pentagon. The two bridge endpoints on an intermediate polygon are adjacent vertices (the entrance at offset 0, the exit at offset 1); the initial pentagon uses offset 0 for its only bridge.

The graph is finite, simple, and connected. Its counts are 5 + 17(4 + 5) = 158 vertices and 5 + 17(4 + 5 + 2) = 192 edges, so its cyclomatic number is 35. Its line graph has adjacency inertia (105, 0, 87) in positive/zero/negative order, yielding signature **18**. This is a lower witness, not an upper bound.

* `verify_rank35_witness.py` uses only the Python standard library. It computes exact rational symmetric congruence using scalar pivots and two-by-two off-diagonal pivots when needed.
* `verify_rank35_witness_charpoly.py` builds all cycle blocks and the adjacency separately and uses SymPy's exact characteristic polynomial. Symmetry ensures real roots. Descartes' sign-variation upper bounds for positive and negative roots sum to the degree of the nonzero factor, so both bounds are exact, including multiplicity.

Replay (Python 3; SymPy needed only for the second command):

```sh
python3 verify_rank35_witness.py
python3 verify_rank35_witness_charpoly.py
```

The corresponding outputs are `rational.txt` and `polynomial.txt`. The canonical graph hash is SHA-256 of sorted endpoint pairs in the ASCII format `a,b\\n`, one pair per line. The characteristic polynomial hash is SHA-256 of its full descending coefficient stream as decimal integers joined by ASCII commas and followed by one newline.

Construction extends the rank-33 witness from [commit 79bacce8f76c1ff187014c51cbb4e6291008cd9b](https://github.com/blakestone-x/math/tree/79bacce8f76c1ff187014c51cbb4e6291008cd9b/Line-graph-signature/rank33-witness).
