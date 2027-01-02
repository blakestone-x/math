# Cubic Gaussian cascades: sharp shell anisotropy, isotropic moment minimization, and all-volume Casimir transfer

[Seven-page manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification and prior-art record](VERIFICATION.md) · [Exact diagnostic](check_exact.py)

A Gaussian continuum matrix cascade with signed-permutation symmetry and fixed mean-square strain has a single anisotropy parameter. Its abstract admissible interval is closed, but smooth finite-range stationary Gaussian skew stream matrices realize precisely the **open** interval. For every even moment $2q\ge4$, the Lyapunov moment exponent is uniquely minimized by the isotropic covariance, with an explicit all-dimensional quadratic expansion; the sphere-averaged finite-time inequality is strict away from isotropy.

The paper also gives an exact continuum spectral/semigroup dictionary between the cubic Kraichnan generator and Tourigny's pure-strain generator, with the higher-volume Casimir scalar $m(d-m)(p+p^2/d)$. This addresses the precise representation questions in Section 7 and 7.3 of [Tourigny (2026)](https://doi.org/10.1007/s10955-026-03610-5). The recent [Armstrong–Zahedi source](https://arxiv.org/abs/2612.50939v1) supplies the isotropic one-shell mechanism; their actual PDE theorem is not extended to anisotropic shells here. The two-dimensional theory, cubic covariance classification, and low-order calculations are explicitly credited as prior.

This is a continuum mechanism theorem, not a claim about the full matrix diffusion law, finite-step transfer spectra, anisotropic PDE renormalization or external acceptance. All real volume orders are covered by the operator identity; the global isotropic minimum is proved for positive even integer orders only.

Build: run `pdflatex manuscript.tex` twice. Exact diagnostics: `python check_exact.py` (standard library only).
