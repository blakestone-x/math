# Sparse tangent lifting of parabolic caps
January 2, 2027. Source Móricz–Nagy arXiv:2612.50041v1. This is a new quantitative strengthening of their Lemma 4.1/Theorem 1.8, not the original proof of exponent above 5/3.

- For a cap of size M in AG(d,q), q≥7 prime, the source's tangent lift needs q^(2d+2) independent six-dimensional blocks. A sparse detecting-pair family needs only O(q² d log q), preserving exact size M q^(4m) in dimension d+6m.
- Exact detecting probability ≥(q−6)(q−1)^2/q^5; greedy deterministic selection exists. Direct coordinate-projection alternative uses at most binom(d,2)q²(q+1) blocks.
- Any one flag family detecting every planar five-subset of every cap needs at least 6q² flags. This is method-specific, not an obstruction for arbitrary lifts.
- Applied to the source's q⁴+q²−1 cap in d=6, the new guaranteed exponent gain above 5/3 is Ω(q^-4/log²q), hence Ω(r^-20/log²(2r)) for all fixed r≥4. For r=4,q=7, explicit bound (log_7 2449−4)/35286. This is not an optimal-exponent or full Gowers–Long conjecture claim.

The source tangent obstruction, original positive-gain theorem, cap-to-hypergraph geometry and earlier ordinary cap constructions are all credited. Proof is analytic and finite-incidence; no numerical or solver dependency.

Files: paper.tex, paper.pdf, VERIFICATION.md.