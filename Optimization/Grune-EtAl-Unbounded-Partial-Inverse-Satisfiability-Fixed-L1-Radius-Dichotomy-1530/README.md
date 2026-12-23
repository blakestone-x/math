# The fixed-radius threshold for unbounded ℓ₁ partial inverse satisfiability

A companion to [the input-radius result](../Grune-EtAl-Unbounded-Partial-Inverse-Satisfiability-All-Fixed-Norms-1520/README.md) and to [Grüne et al., arXiv:2612.35701](https://arxiv.org/abs/2612.35701), Section 9.

In the source's weighted SAT literal-universe model, with integral nonnegative baseline costs and signed modified costs, the two versions have the same sharp fixed-radius classification:

- Every fixed rational radius 0 ≤ t ≤ 1: Δ₂ᴾ-complete with binary-encoded baseline costs.
- Every fixed rational radius t > 1: Σ₂ᴾ-complete even with zero-one baseline costs.

The proof includes the exact small-radius endpoint characterization and a polynomial-size high-distance code combined with replicated bad-witness blocks for the high radius. This is a complexity classification, not an unconditional separation of complexity classes or all-LOP hardness theorem.

- [Manuscript PDF](paper.pdf)
- [TeX source](paper.tex)
- [Independent mathematical audit](audit-1.md)
- [Complementary independent cold audit](audit-2.md)
- [Prior-art gate and scope](prior-art.md)
- [SHA-256 manifest](SHA256SUMS)

Two independent internal mathematical reviews passed the exact source. Classical coding and lexicographic optimization tools and the earlier partial inverse results are credited. No external peer review, Lean verification or exhaustive priority assertion.
