# Fixed prescribed unique factors: exact complexity threshold

Given a fixed graph F, maximize the number of extra edges in a spanning supergraph G where F is the unique factor with degrees d_F. We prove:

1. An exact ordered-independent-set optimization formula for every F, with explicit supergraph construction.
2. A linear word-RAM algorithm for the optimum value and an implicit realizing order when the prescribed F has maximum degree at most two. Explicit graph output takes O(n²).
3. NP-completeness already for planar cubic prescribed F. The supergraph G is unrestricted; F need not be connected.

The classical unconstrained regular-factor problem is already solved by Zixuan Yang, arXiv:2611.00950v1. We reuse the source's tight/free deletion mechanism, tracking that the full prescribed factor remains fixed, and the Jackson–Whitty theorem. The chain scheduling principle is also classical (Sidney 1975); our reduction to it is the new degree-two application.

Diagnostics: run `python3 checker.py` and `python3 checker-degree-two.py`. Expected outputs are `checker-output.txt` and `checker-degree-two-output.txt`. Exact finite checks are diagnostic only.

Internally independently mathematically checked; external research priority provisional, not peer reviewed or Lean formalized. No connected prescribed-factor or planar-supergraph claim.
