# A PTAS for Emergency Vertex Cover

A solution with sufficiently many, but only a constant number of, stations achieves arbitrary relative accuracy in ordinary discrete Emergency Vertex Cover. Specifically, for any (0<\varepsilon\le1), at most (\lceil K(1+4/\varepsilon)\rceil) stations suffice for a (1+\varepsilon) approximation, where (H_K\ge4/\varepsilon^2). The previously known exact fixed-support enumeration consequently gives a PTAS.

This proves that the actual worst-case finite-station ratio tends uniformly to one, rather than the limiting upper bound (\sqrt5-1) in [Niu–Jia, arXiv:2610.19537v1](https://arxiv.org/abs/2610.19537). It does not determine exact ratios for fixed small support or settle fault-tolerant coverage.

The main argument simultaneously deletes edges unsupported by any light station, uses the existing local diameter and single-station estimates, and selects a heavy-budget cutoff by a harmonic inequality. The expanded-graph, exclusive-edge and enumeration antecedents are explicitly credited.

[Paper PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact rational diagnostic](verify.py) · [Output](checker.log) · [Verification](VERIFICATION.md).

AI-assisted independent research, dual internally checked, priority provisional.
