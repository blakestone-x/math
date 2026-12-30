# Deterministic construction of all three sharp judicious partition bounds

For every finite simple graph with (m) edges and every (k\ge2), the paper gives a deterministic polynomial-time algorithm constructing one partition satisfying the exact bottleneck, total internal-edge, and weighted bounds of the previously established simultaneous theorem.

**Contribution.** A balanced-color conditional-expectation initialization removes the need for a maximum-cut oracle. An integer-potential descent over at most three vertex reassignments supplies the local tight-boundary clique lemma; constructive weighted-independent-set, biased bipartition, and deletion repairs close the recursive proof.

- [Prior simultaneous existence proof (immutable)](https://github.com/blakestone-x/math/blob/7152455c7a53a49b0c5e8c447be221e3279682d8/Combinatorics/Kelvin-Lin-Judicious-Partitions-All-Three-Sharp-Simultaneous-Bounds-20261230/manuscript.tex).
- [Lin, arXiv:2612.46745v1](https://arxiv.org/abs/2612.46745), Sections 2–5; in particular the original Theorems 1.1–1.2 and the final Section 5.2 question.
- [Bollobás–Scott 1999](https://doi.org/10.1007/s004939970002), Theorems 1–3; sharp bipartition and biased bottleneck results are prior.

This companion does not solve global maximum cut, improve the individual constants, or count as a separate existence resolution. The proof is analytic and algorithmic; no runtime benchmark is asserted. Build the source with `pdflatex manuscript.tex` twice.

[Full proof PDF](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md). Two independent internal analytic reviews passed.
