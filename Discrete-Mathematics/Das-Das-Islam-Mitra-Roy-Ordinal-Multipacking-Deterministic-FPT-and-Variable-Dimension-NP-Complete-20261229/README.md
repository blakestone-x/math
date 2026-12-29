# Ordinal full multipacking: deterministic linear packing, FPT and variable-dimensional NP-completeness

**Status:** complete proofs of both stated scopes, each independently audited twice; priority provisional, no external peer review. AI-assisted.

For the center-order neighborhood notion in Das et al. [arXiv:2411.12351v2](https://arxiv.org/abs/2411.12351) and [arXiv:2602.07927v1](https://arxiv.org/abs/2602.07927), we prove deterministic multipacking size ≥137n/3000 for arbitrary center orders, approximation factor 1500/137<11, FPT parameterized by desired size with O(2^{22k} poly(n)) and at most 22k vertices in the ordinal kernel, plus polynomial-size ordinal rank encoding. Applies to all dimensions, including the original plane. Separately NP-complete in variable ambient dimension (not fixed dimension) even on rational-coordinate Euclidean points with globally distinct distances, via explicit Independent Set gadget, reservoir and rank-embedding. Squared distances are rational, not necessarily ordinary distances. The original planar P versus NP question remains open; ordinal compression is not a same-dimension coordinate-bit-size kernel.

[Six-page paper](manuscript.pdf) · [TeX](manuscript.tex) · [algorithm proof](algorithm-proof.md) · [hardness proof](hardness-proof.md) · [audit](audit.md).
