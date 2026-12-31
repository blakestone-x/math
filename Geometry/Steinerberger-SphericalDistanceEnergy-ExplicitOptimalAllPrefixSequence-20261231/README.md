# One explicit spherical sequence with optimal distance energy at every prefix

A single deterministic infinite sequence of distinct points on S² achieves optimal-order distance energy and spherical-cap discrepancy for **every prefix**, not merely separately optimized fixed-size sets. Its first N points have L² cap discrepancy O(N^-3/4) and pairwise-distance sum at least (4/3)N² − C√N. The same sequence works simultaneously for distance powers 0<α<2 and Sobolev H^s, 1<s<2. A counterpart on S³ achieves sharp H^s quadrature for 3/2<s≤2, including optimal cap discrepancy.

The construction uses reflected smooth equal-area cube charts and base-2^d digit reversal. The reflection cancels the first-order integration error even for arbitrary grid shifts. Every aligned block is a shifted grid; every prefix decomposes into geometrically summable aligned blocks.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Detailed frozen proof](freeze.md)

**Source and attribution.** Answers the second construction question in [Steinerberger's March 2026 open-problem list, §15 p18](https://faculty.washington.edu/steinerb/openproblems.pdf#page=18). The separate fixed-N explicit problem was solved by [Beltrán–Marzo–Ortega-Cerdà, arXiv:2609.27708v1](https://arxiv.org/pdf/2609.27708v1). Classical generalized-distance Sobolev kernels, Stolarsky invariance, Wagner/Beck sharp bounds, and earlier spherical digital constructions are credited. The result concerns a new all-prefix construction, not the behavior of Steinerberger's prescribed greedy iteration.
