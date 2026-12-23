# Exact and exceedance counts of large leaf-heights in size-conditioned Bienaymé trees

**Blake Stone — December 23, 2026**

This proof addresses both explicit count-limit proposals in Igor Kortchemski and Leonard Vetter, [arXiv:2607.22291v1](https://arxiv.org/abs/2607.22291v1), §7.4, pp.42–43. Leaf-height (also called protection number) of a vertex is the graph distance to its closest descendant leaf.

For any critical offspring law in a stable domain of attraction with index α∈(1,2], let q be its probability of exactly one child, and let ℓ_k be the probability that the root of an unconditioned tree has leaf-height exactly k. If k grows and nℓ_k stays bounded, the joint vector of counts of exact-height-k vertices and height-at-least-k vertices in the size-conditioned n-vertex tree has a total-variation approximation by a compound Poisson law of rate nℓ_k with mark (1,H), where H is positive geometric with success parameter 1−q. When q=0, H=1 and the two counts asymptotically equal the same Poisson variable.

Thus the exact and exceedance marginal predictions are both proved, along with their joint coupling in the comparison distribution. No convergence of the varying Poisson parameter is required. No additional restriction on k is needed in the bounded-mean regime; beyond the microscopic scale the counts vanish.

The key observation is that rare highly protected vertices, when q>0, form isolated strings of unary vertices. A boundary witness identifies their top; independent thinning by the string length lets a scalar Poisson approximation determine the joint generating function. For q=0, a different nested-descendant bound proves raw non-clustering. The proof verifies the stable bridge-removal estimate for marks and allows periodic offspring laws along admissible sizes.

**Credit and scope:** Kortchemski–Vetter already established the level tail asymptotics, microscopicity, boundary witness overlap estimates, declumped Poisson and sharp maxima. We use those results explicitly to prove their §7.4 count proposals. This is not a divergent-mean CLT for general protection-number counts and not a new claim about maximum leaf-height. The unrelated unary-subtree raw-count theorem concerns a different statistic.

- [Proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior-art assessment](PRIOR-ART.md)

Reproduce with `pdflatex paper.tex` twice and verify `sha256sum -c SHA256SUMS`. Internal independent mathematical review is not external peer review or formal verification.
