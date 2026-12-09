# Rank-39 lower witness: nineteen square–pentagon modules

Start with a pentagon and append nineteen modules, each a square followed by a pentagon. Adjacent polygons meet only through a single bridge. Every bridge enters the next polygon at cyclic offset 0 and leaves the previous polygon at offset 1, except that the first pentagon uses offset 0. This adds one module to the [rank-37 witness](https://github.com/blakestone-x/math/tree/84999edf355862ef9f55c0c28077508a09d182c9/Line-graph-signature/rank37-witness).

The graph has 176 vertices and 214 edges, so its cyclomatic number is 39. Exact symmetric rational congruence gives its line graph inertia $(117,0,97)$, with signature **20**. A second verifier separately builds the incidence lists, computes the integer characteristic polynomial using SymPy, and applies the two exact sign-variation bounds to the real-rooted polynomial. It gives the same inertia.

Run `python3 verify_rank39_witness.py` or `python3 verify_rank39_witness_charpoly.py` and compare with `rational.txt` and `polynomial.txt`, respectively. The second verifier requires SymPy. The sorted graph edge stream SHA-256 is `3614c23280794321036a23667070dfb464b1c025772d2860185a0bb71097cb6b`; the characteristic polynomial coefficient stream SHA-256 is `4968b5198a5a9bca5c95b833535ef26af714d0cda231ea17acc0f6a7ec9be10d`.
