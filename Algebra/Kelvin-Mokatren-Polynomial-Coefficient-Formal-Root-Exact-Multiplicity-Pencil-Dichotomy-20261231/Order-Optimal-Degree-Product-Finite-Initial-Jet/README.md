# Order-optimal finite initial-jet cutoff for polynomial-coefficient formal roots

For polynomial input of t-degree D and maximum coefficient x-degree L, the analytic proof gives a uniform cutoff (4D−2)L+1 for deciding whether the prescribed formal kth root has polynomial coefficients. An input-sensitive formula uses resultant valuations divided by the total positive root valuation of a primitive squarefree multiplicity group. The explicit lower family has its first obstruction at 1+DL/2 for k=2 (D even), establishing optimal order DL, not a sharp upper numerical constant.

The result is a companion to the [immutable multiplicity criterion](https://github.com/blakestone-x/math/tree/16e1d2bb8d6d885ce698d01cb9b4ab98f1da150c/Algebra/Kelvin-Mokatren-Polynomial-Coefficient-Formal-Root-Exact-Multiplicity-Pencil-Dichotomy-20261231). It converts a polynomial-degree-bounded problem into a finite coefficient test and applies directly to homogeneous scalar-leading pencils. Mokatren's arbitrary-degree delayed obstructions remain valid.

- Source: [arXiv:2612.18716v1](https://arxiv.org/html/2612.18716v1), Theorem 4.1, Proposition 4.2, Theorem 6.1 and Section 8.
- Classical valuation, resultant and formal factorization tools are credited.
- Run `python check_delay.py` for exact rational lower-family corroboration. The proof is analytic and does not rely on exhaustive checking.
