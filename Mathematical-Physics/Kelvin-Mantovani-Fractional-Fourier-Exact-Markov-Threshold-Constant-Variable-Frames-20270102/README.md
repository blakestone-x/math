# Exact positivity thresholds for the fractional Fourier law

Companion to Francesco Mantovani, [Spectral properties of the Fourier operator with nonsymmetric thermal conductivity tensor](https://arxiv.org/abs/2612.34953), arXiv:2612.34953v1, December 21, 2026.

The mathematical issue is that a fractional vector-valued flux and a dissipative scalar multiplier do not automatically imply preservation of nonnegative temperatures. This package gives the exact threshold and sharp counterexamples.

For constant real invertible conductivity K and physical fractional order 0<α<1, set s=1+α and C=sym(K⁻¹). The heat evolution is Markov/positivity preserving exactly when

**(n+s) λ_min(C) ≥ tr(C).**

The proof identifies the complete signed jump density. Even strictly positive symmetric conductivity can fail this criterion. For symmetric K, sharp uniform condition-number threshold is 1+s/(n−1), while some tensor at condition number κ qualifies iff κ≤1+s. For K=I+A with rank-two skew A of magnitude a, the symmetric part is unchanged and positivity holds exactly for a²≤s/(n−2). In order α=1 this skew family is ordinary heat, showing a sharp discontinuity in positivity as fractional order approaches the classical value.

The package also gives a genuine variable class: smooth global bi-Lipschitz coordinate frames. The fractional flux maps real scalars to vector fields by bounded similarity with the standard Dirac operator. The same pointwise conductivity criterion is equivalent to existence of a conservative Feller realization on the smooth compact test core, with an explicit compensated Poisson construction, including equality. Volume preservation is not needed. No self-adjointness on physical Lebesgue space, arbitrary noncommuting variable conductivity, or invariant Lebesgue total-temperature mass is claimed. Conservative means probability transitions and nonexplosion.

The constant multiplier is fully classified for all α>0; no real-world material, experimental measurement, bounded domain or universal fractional heat assertion is made. Classical stable angular transforms and Markov SDE existence are credited.

## Files
- `paper.tex`: complete proof source
- `paper.pdf`: compiled manuscript after verified build
- `diagnostic.js`: exact finite rational checks, run `node diagnostic.js`
- `VERIFICATION.md`: independent audit and source/priority scope
- `MANIFEST.sha256`: generated after final packaging

Independent internal mathematical checks passed. External review and priority remain provisional; no Lean formalization is asserted.
