# Exact lattice walk and bridge absorption — KVZ Problem 7.1

Kabluchko, Vysotsky and Zaporozhets (GAFA 2017, [Problem 7.1](https://arxiv.org/html/1510.04073v4#S7)) asked for exact convex-hull absorption probabilities of the simple symmetric lattice walk and its bridge. These proofs give explicit finite coefficient formulas and fixed-dimensional polynomial-time exact algorithms for both, including ambient-interior probabilities and arbitrary rational finite-support laws via the separate cell-DP method. This is a constructive answer to the exact-computation formulation, not an elementary scalar closed form or an answer to high-dimensional Problem 7.2.

[Complete proof and exact formulas](proof.md) · [Audit and prior-art receipt](audit.md)

The method builds directly on Kabluchko's [2026 cycle-rank formulas](https://arxiv.org/html/2612.39201v1) and chamber correspondence, classical Möbius inversion and Euler characteristic. Independent exact recurrence computations reproduce the source planar table and separate exhaustive bridge tests. Internally audited by two readers; external priority and acceptance remain provisional.
