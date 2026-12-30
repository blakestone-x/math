# Asymmetric traveling salesman below average

A deterministic single-exponential fixed-parameter algorithm for the directed problem posed by Gutin and Patel (2016, Problem 7.1) and reiterated by Gutin and Mnich (arXiv:2207.12278v2, Open Problem 8).

For arbitrary binary-encoded integer weights on a complete directed graph, the algorithm decides and constructs a tour of weight at most the average minus k in time 2^O(k) polynomial in input bit length. The proof combines directed label swaps, integral potential normalization, a negative matching, and exact color-coded path-forest optimization with zero-cost Hamiltonian completion. No metric or nonnegative-weight assumption.

[Paper](manuscript.pdf) · [LaTeX](manuscript.tex) · [Source manuscript](manuscript.md) · [Exact diagnostic](verify.py) · [Technical record](VERIFICATION.md)

Sources: [Gutin–Patel, Problem 7.1](https://pure.royalholloway.ac.uk/files/25786892/ParaTSPJourRev1a.pdf) · [Gutin–Mnich, Open Problem 8](https://arxiv.org/html/2207.12278v2)

[Lean dense completion](Lean/DenseZeroCycle/README.md)

[Lean path forest and dense completion (71 declarations)](Lean/DenseZeroCycle/README.md) · [Lean normalization (38 declarations)](Lean/ATSPNormalize/README.md)

[Lean simultaneous directed swap gain (16 declarations)](Lean/ATSPSwap/README.md)
