# Polynomial-time random-graph reconstruction from small caterpillar counts

A deterministic polynomial-time decoder for the exact fixed family in **Lu, [Integral saturation of adjacency-degree lattices, arXiv:2611.01838v1](https://arxiv.org/abs/2611.01838v1)**. The family consists of unlabelled caterpillars of diameter at most seven and at most ceil(12√(n log n)+6) vertices, including K1.

The decoder recovers G(n,1/2) up to isomorphism with probability 1−o(1). On an exact promised simple-graph profile, success always returns an isomorphic graph; otherwise it can return failure. The alternative exact principal-moment oracle implementation uses O(n²) queries of length at most 2n−1. This concerns supplied exact count values, not the cost of computing them from the hidden graph.

**Mechanism.** The known Gram representation recovers the adjacency and degree operators up to rational isometry. A new system of Boolean quadratic equations identifies the full diagonal algebra in each degree eigenspace and thus the positive coordinate unit vectors. Robust binary feature rank, conditional cuts and a sequence of degree tails recover every vertex with high probability.

**Source and scope.** Lu's Corollary C.2 already proves uniqueness from this fixed family with high probability; Theorem B.1 supplies its initial rational span and Lemma B.6 supplies isolated extreme degrees. The discussion following Proposition A.7 explicitly leaves polynomial-time decoding open. The earlier [Lu–Li moment/caterpillar correspondence](https://arxiv.org/abs/2607.21494v2) is credited. This manuscript answers the stated algorithmic question, not a new identification family or smaller diameter bound. No worst-case reconstruction of arbitrary graphs, general edge-probability extension, or claim of obtaining the supplied counts is made.

**Verification.** Two independent internal analytic reviews passed. The exact supplementary checker tests the local rational algebra and Boolean polynomial support/bias inequalities; it is not an end-to-end random graph decoder or an empirical test of the asymptotic probability theorem. External peer review and exhaustive priority certification remain outstanding.

[Manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact local checker](checker.js)