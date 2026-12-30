# Exact finite vector-refinable spline classification

A prescribed compact piecewise-polynomial C^r profile admits inclusion in a finite stationary matrix-refinable family with the same total degree and smoothness **if and only if** each genuine break hyperplane is rational in lattice coordinates and its normal line is periodic under the transpose of the expansive lattice dilation.

For continuous piecewise-affine profiles this is exactly: some power of the dilation is a scalar integer times the identity, and all genuine break hyperplanes are rational. This completes the finite auxiliary-family forcing-absorption criterion discussed in [Gantumur, arXiv:2612.46564v1, Remark 6.1](https://arxiv.org/html/2612.46564v1). The source already identifies scalar-power necessity and special-grid sufficiency.

We also prove that if a power of the dilation is rationally diagonalizable with positive integer eigenvalues and ℓ distinct eigenvalues, the least possible total degree for a nonzero finite compact C^r refinable vector family is (r+1)ℓ. The admissible dilation condition is classical for scalar refinable splines (Dai–Wang); classical box-spline construction and Goodman’s planar rational-mesh generators are credited. The new scope is prescribed-profile embedding and the unrestricted vector-family minimum degree, not scalar spline classification.

## Contents
- manuscript.tex: complete analytic proof, including rational Laurent-module construction and minimal degree.
- VERIFICATION.md: independent review and exact diagnostic evidence.
- checker.js: standalone exact integer and rational diagnostics; run with Node.js.

The claim concerns finite compact refinable vector families, not scalar refinement of each profile, independent or stable translates, optimal family size, or exact ReLU realization of higher-degree polynomials. No complexity bound or external priority/acceptance claim.