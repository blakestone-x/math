# Exactly half of large unlabelled trees violate the Game of Cycles parity conjecture

An unconditional affirmative answer to Muchen Xu's Question 11.5 (arXiv:2610.15145v1, p. 34), precisely for a uniform isomorphism class of unrooted unlabelled trees as in the source's Table 2.

The central proof uses equal-size rooted patterns preserving Grundy value while flipping the parity of the number of markable edges, a uniform mixing theorem on **automorphism orbits** of hole colorings, and a weighted Pólya--Otter generating function. Conditional on the collapsed centroid-rooted skeleton, Grundy is fixed and the edge parity becomes asymptotically uniform. The limiting fraction of violations is exactly 1/2, regardless of whether attainable Grundy values are bounded. Every finite low-bit projection of the joint Grundy and edge parity converges to uniform on the attainable subgroup times F2. Unbounded Grundy values themselves (source Conjecture 11.1) are not established here.

- [Manuscript PDF](manuscript.pdf), [LaTeX](manuscript.tex).
- [Independent exact checker](verify.py) and [output](verification.log). Run `python3 verify.py` using the Python standard library. It rechecks the source's spider g=0, m=11 at order15 by literal raw game rules (27,737 states), and checks 12,296 exact multiset-bias cases. Analytical proof, not extrapolation from finite tests.
- Primary source: https://arxiv.org/abs/2610.15145v1 ; Richard Otter, *The number of trees*, Ann. Math. 49 (1948), 583–599, DOI:10.2307/1969046.

The source's fixed finite counterexample, game decomposition and gluing, and classical Pólya and Otter enumeration are antecedents and explicitly credited. Independently internally audited; external priority remains provisional. No external peer review or formal Lean claim. Substantial AI assistance disclosed.

- [Quantitative orbit parity mixing](QuantitativeRate/README.md): separate dual-audited O(n^−1/20) convergence rate for parity counterexamples and every fixed finite projection, not optimal exponent.
