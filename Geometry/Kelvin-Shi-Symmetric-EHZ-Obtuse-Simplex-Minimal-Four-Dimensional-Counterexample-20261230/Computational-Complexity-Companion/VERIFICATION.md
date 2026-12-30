# Verification

Two independent analytic reviews checked the new weighted/unweighted MaxCut reduction and the rational-coordinate realization. The cubic identity is independently proved in the manuscript and is explicitly prior in Kelk et al., Appendix Lemma 1 and Corollary 1. The connected-cubic reduction and its exact cut offset were independently checked. Separate reviews of the underlying capacity formula verified the factors in the two primary polytope formulas, the weighted ordering and orientation maximization, and the family hypotheses.

## Exact diagnostic replay

Run `python3 checker.py` (Python standard library only). It uses exact rational arithmetic throughout; no floating-point solver or numerical optimization is used.

Expected output:
```
PASS heavy leaf/rational 54 29096 96032
PASS cubic 16 54336
```

- 54 connected simple base graphs: 29,096 exhaustive weighted heavy-leaf orientations, exact integer MaxCut comparisons, and exact rational LDL/square-root approximation, Gram-sign and zero-sum checks.
- 96,032 subset-order dynamic-programming transitions on the perturbed rational complete graphs, comparing the exact loss and rounding margins.
- 16 cubic fixtures: 54,336 exhaustive orientations, checked against direct MaxCut.

Checker SHA-256: `78027d442cf182bb7bf414542799cf81a7843675f47eccf6a6baca8c4f90c175`.

These are finite corroborating diagnostics. The proofs cover arbitrary input size and are not conditioned on the tests.

## Mathematical scope and primary sources

The capacity formula uses [Shi 2026, Theorem 2.2](https://arxiv.org/html/2612.46715v1) (reciprocal maximum under the real balance condition) and [Haim-Kislev 2019, Theorem 1.1](https://arxiv.org/abs/1712.03494v3) (reciprocal of twice the maximum under full balance). The source already has a six-dimensional real-invariant cut counterexample. Ordinary EHZ capacity hardness is prior [Leipold–Vallentin 2024](https://doi.org/10.1090/bproc/250); the graph identity and hardness are prior [Kelk et al. 2019](https://doi.org/10.1007/s00285-018-1282-2). Simple and cubic MaxCut hardness use the primary Garey–Johnson–Stockmeyer and Alimonti–Kann papers cited in the manuscript. The new transfer gives NP-completeness of the symmetric threshold decision on rational-normal strictly obtuse simplex products, with polynomial-size rational coordinates and an orientation certificate. The classical capacity of this family remains easy. No claim of fixed-dimension hardness, arbitrary-body NP membership, or first ordinary-capacity/graph hardness.

The TeX was compiled twice with pdfLaTeX; six-page PDF rendered and visually inspected. No undefined references or overfull warnings in final log. External peer review and exhaustive priority are not claimed.

Independent root replay on December 30 exactly matched both output lines; the unchanged checker SHA-256 was verified. The final manuscript was independently compiled twice and rendered.
