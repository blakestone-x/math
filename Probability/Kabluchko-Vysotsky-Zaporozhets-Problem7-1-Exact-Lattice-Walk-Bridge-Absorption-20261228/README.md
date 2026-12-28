# Exact lattice walk and bridge absorption — KVZ Problem 7.1

Kabluchko, Vysotsky and Zaporozhets (GAFA 2017, [Problem 7.1](https://arxiv.org/html/1510.04073v4#S7)) asked for exact convex-hull absorption probabilities of the simple symmetric lattice walk and its bridge. These proofs give explicit finite coefficient formulas and fixed-dimensional polynomial-time exact algorithms for both, including ambient-interior probabilities and arbitrary rational finite-support laws via the separate cell-DP method. This is a constructive answer to the exact-computation formulation, not an elementary scalar closed form or an answer to high-dimensional Problem 7.2.

[Complete proof and exact formulas](proof.md) · [Audit and prior-art receipt](audit.md)

The method builds directly on Kabluchko's [2026 cycle-rank formulas](https://arxiv.org/html/2612.39201v1) and chamber correspondence, classical Möbius inversion and Euler characteristic. Independent exact recurrence computations reproduce the source planar table and separate exhaustive bridge tests. Internally audited by two readers; external priority and acceptance remain provisional.


## Standalone and exact reproduction

[Eight-page PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact Python checker](check_planar.py) (run `python check_planar.py`; no dependencies). Root independently reproduced all counts. SHA-256 PDF `f1b1a018b1e054d6f44db300593c9ca44576f1da0638fc06beeb79ef02a35578`, TeX `745bb9f73d939dabf6f713ee9b74741398704afbcc839d78dda848163aad61fe`, checker `a996be7917aa9788cb5a3317322edae90ba0f57cfb3a6ea707f2f18d51914f55`.


**High-dimensional follow-up:** [Problem 7.2: critical and lower exact phase laws and sharp supercritical closed absorption](../Kabluchko-Vysotsky-Zaporozhets-Problem7-2-High-Dimensional-Lattice-Phase-20261228/README.md).
