# Quantum aggregation: embedding sensitivity and sharp dimension amplification

This note develops a discrete-time quantum counterpart of the embedding sensitivity question in [Sartori–Grigoletto–Ticozzi, arXiv:2612.48136v1](https://arxiv.org/abs/2612.48136v1), §VII.

For direct-sum partial-trace reduction R, section-induced channel diameter Δ, off-block coherence defect Ξ, and maximum environment dimension b, the full diamond-norm defect lies between max(Δ,Ξ)/2 and bΔ+Ξ. A binary measure-and-prepare channel has Δ=2/b and defect at least 2(1−1/b²), showing linear dimension amplification. Fourier conjugation exhibits Δ=0 with nonzero coherence defect even when b=1. A full ancillary-state reduction-fiber sensitivity gives a dimension-free factor-two comparison.

The manuscript includes complete finite-dimensional proofs, section characterization and direct-sum diamond estimates. It credits [Grigoletto–Ticozzi](https://arxiv.org/abs/2307.06319v2) for the factor-state reduction/section framework. The refined eigenvalue-dependent spectral coefficient is exactly sharp for every fixed reference for an appropriate single-block channel with equal system/environment dimensions. The maximally mixed reference uniquely minimizes that universal coefficient, at b−1/b. No general continuous-time analogue or computationally efficient optimization is claimed.

- `paper.tex`: complete manuscript.
- `VERIFICATION.md`: review record.

Status: complete analytical proof, independently reviewed twice.

[Manuscript PDF](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md)
