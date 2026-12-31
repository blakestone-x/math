# Deterministic orientation for eventual mixed Turán spectral attainment

Given an already supplied sufficiently large support graph (S) on (n+1) vertices with (lambda(S)>n-2), this companion finds deterministically an orientation for which no one-sided split in either direction increases the adjacency spectral radius. It replaces the random orientation step of the [pinned eventual-attainment proof](https://github.com/blakestone-x/math/blob/218c9f18dc15d58ce62d06cd703fba4c44a119a6/Graph-Theory/Kelvin-Wang-Hou-Single-Mixed-Graph-Turan-Spectrum-Exact-Split-Classification-20261231/All-Sufficiently-Large-Supports-Attained/paper.tex) by exact conditional expectations using a fourth trace moment. Complexity (O(n^6)) rational arithmetic operations, polynomial bit complexity. There is no practical numerical cutoff, no prescribed-radius graph search, and no polynomial-size forbidden graph assertion.

- paper.tex: complete algorithmic reduction to the pinned spectral argument.
- check-estimator.js: exact small-case trace and probability-distribution checker; run with Node.js.
- VERIFICATION.md: audit and scope.

Source: Wang–Hou, [arXiv:2612.47663v1](https://arxiv.org/abs/2612.47663v1). Conditional expectation and matrix trace moments are classical; related modern matrix derandomization: [Wang–Lau–Zhou, STOC 2026](https://doi.org/10.1145/3798129.3800763).


[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

