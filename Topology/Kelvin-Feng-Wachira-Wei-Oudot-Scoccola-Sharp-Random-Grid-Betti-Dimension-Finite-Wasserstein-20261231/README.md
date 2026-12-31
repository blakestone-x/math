# Sharp random-grid Betti stability and high-dimensional finite-Wasserstein counterexamples

This manuscript establishes exact dimension-dependent stability constants for randomly translated lattice samples of multiparameter persistence modules, and answers the high-dimensional finite-exponent sector of Oudot–Scoccola's Question 9.1 negatively.

## Results

For grid spacing s > 0, the optimal constants relative to the 1-presentation distance are the same for expected common-translation Betti-table differences and total variation between their mean measures:

| Number of parameters | Resolution degree | Optimal constant |
|---|---:|---:|
| arbitrary | 0 | 2/s |
| 1 | 1 | 2/s |
| 2 | 1, 2 | **3/s** |
| at least 3 | every positive degree up to the parameter dimension | **no finite constant; no uniform continuity** |
| arbitrary | above the parameter dimension | 0 |

For the signed alternating mean measure, the optimal constant is 2n/s for n = 1, 2; uniform continuity fails for n ≥ 3.

A single-relation thin-staircase example also proves that for every n ≥ 3 and finite 1 ≤ p < ∞, there is no module-independent comparison of the signed Betti p-Wasserstein dissimilarity with the p-presentation distance. For any integer K ≥ 1 and 0 < ε ≤ s, the example has

$$
d_{\mathcal I}^p(0,N)\le\epsilon,\qquad
\widehat W_p(\beta B(0),\beta B(N))=\epsilon[2^{n-2}(K+1)]^{1/p}.
$$

It can be realized by reduced zeroth homology of two filtrations of the same finite simple graph, with only one edge grade changed.

The proof is elementary graded homological algebra: a unit presentation-grade move has a cyclic quotient killed by one variable; exact Tor sequences bound Betti changes. Explicit two-variable monomial examples attain the sharp finite constants. In high dimensions tensoring a two-variable staircase with Koszul resolutions gives the exact counterexamples.

## Relationship to previous work

- Feng–Wachira–Wei, [arXiv:2612.47414v1](https://arxiv.org/abs/2612.47414), Theorems 4.3, 4.7 and Corollary 4.9: the degree-zero upper bound, random-grid sampling mechanism, and signed upper bound in one and two parameters are theirs. Their separate-degree bipersistence bound is 4/s; the manuscript sharpens it to 3/s.
- Oudot–Scoccola, [arXiv:2112.11901v4](https://arxiv.org/abs/2112.11901), SIAM J. Appl. Algebra Geom. (2024), [DOI](https://doi.org/10.1137/22M1489150), Question 9.1 and Theorems 1.1 and 1.5: the high-dimensional finite-p sector is answered negatively. Their all-dimensional bottleneck theorem and one/two-dimensional signed 1-Wasserstein theorem are unaffected.
- Bjerkevik–Lesnick, [arXiv:2106.13589](https://arxiv.org/abs/2106.13589), define the presentation distances used throughout.

We make no claim about the remaining two-parameter 1 < p < ∞ signed Wasserstein question, no claim concerning ordinary H₀ beyond the stated reduced-H₀ construction, and no claim that this invalidates stability of capped or bounded numerical features.

## Files

- paper.tex: standalone proof manuscript.
- paper.pdf: compiled manuscript.
- VERIFICATION.md: independent proof-review scope and exact source attribution.

The results are analytical and do not depend on numerical computations. They have received two independent internal mathematical reviews, not external peer review.

