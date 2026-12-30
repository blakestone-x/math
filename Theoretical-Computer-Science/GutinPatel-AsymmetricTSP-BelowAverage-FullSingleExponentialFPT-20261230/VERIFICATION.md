# Technical verification

The directed normalization, conditional expectation construction, negative matching, special set and path-forest completion, and the single-exponential color-coded DP were independently reconstructed and checked. The source is the integer-weight complete-digraph problem of Gutin–Patel (2016) Problem 7.1 and Gutin–Mnich arXiv:2207.12278v2 Open Problem 8, not the unrestricted optimization complexity of asymmetric TSP. The undirected proof architecture, conditional expectations, color coding, deterministic splitters and Held–Karp are explicitly credited. A focused historical and recent literature search did not identify an exact prior solution; research priority remains subject to literature and expert review.

Exact finite diagnostic: 120,960 tours for swap/normalization/gain, 510 conditional descriptors, 45 color-coded forest comparisons and 615,690 exhaustive tour evaluations. Python 3, standard library only: run python3 verify.py.

The proof of the general theorem is analytic/combinatorial, not inferred from the finite tests. The separate Lean dense-cycle module, when included, covers the dense completion lemma and block-contraction corollary, not the entire parameterized algorithm or its complexity.

Independent coordinator replay passed all diagnostics; the dense-completion module separately passed 18 source declarations and 36 source/import reports.
