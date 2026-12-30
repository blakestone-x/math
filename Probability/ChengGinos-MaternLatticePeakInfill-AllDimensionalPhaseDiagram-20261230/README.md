# The Matérn lattice-peak phase diagram in every dimension

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

For stationary isotropic Matérn Gaussian fields in any dimension d, sampled with any fixed finite symmetric stencil containing the coordinate axes, this paper computes the exact peak probability asymptotics in all four rough regimes and proves standard Gaussian conditional peak heights in total variation.

Peak probability:
- 0 < ν < 1: positive limiting orthant probability.
- ν = 1: positive constant times log(1/h)^(-d/2).
- 1 < ν < 2: positive constant times h^{d(ν−1)}.
- ν = 2: positive constant times h^d log(1/h)^{d/2}.

The constants are explicit finite-dimensional Gaussian expectations. The two logarithmic endpoints involve different projected tangent laws and are treated directly. The smooth regime ν>2 follows from the separately verified companion on fixed-stencil Hessian polytopes and the primitive-direction recovery criterion.

Primary source: Dan Cheng and John Ginos, [arXiv:2610.27687v1](https://arxiv.org/abs/2610.27687v1), §5.3 and Table 1 (all one-dimensional phase regimes already prior), §6 (multidimensional extension). Lin–Schwartzman–Davenport finite-grid inference and Taylor–Worsley–Gosselin high-threshold analysis are credited. No new claim for 1D; no arbitrary rough covariance, growing rough stencil, relative tail or count concentration claim. Expected counts and marginal peak height laws only.

Two independent mathematical proof reconstructions passed; see verification. No Lean/peer-review claim. Direct exact prior gate found no matching multidimensional rough theorem; priority provisional.
