# Unitary equivalence and complex symmetry for all finite-frequency parabolic Toeplitz symbols

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For real trigonometric polynomials ρ, the parabolic Hardy-space Toeplitz operators with symbol ρ+iρ² are unitarily equivalent exactly when their generators differ by a rotation of the circle. Complex symmetry, unitary equivalence to transpose and the generator reflection condition are equivalent. The gcd of the nonzero frequency support gives the number of identical primitive irreducible summands and the common commutant matrix algebra.

This extends [Ferreira, arXiv:2612.44836v1](https://arxiv.org/abs/2612.44836) from the recent two-frequency scope. Earlier block flag, fixed conjugation and inner-composition decomposition credited. One older trigonometric irreducibility criterion (Huang et al., 2025) was not fully accessible; no priority claim over it. No arbitrary continuous/all Toeplitz or general nowhere-winding characterization is asserted.

Two independent proof audits passed. Run `node checker.js` and `node independent-checker.js` for exact modular diagnostics.

**Concurrent repository overlap:** An independently developed [canonical parallel manuscript](https://github.com/blakestone-x/math/tree/6ff606aebc60e8a8460caef5f879f815d8e44982/Analysis/Ferreira-Parabolic-Toeplitz-All-Finite-Fourier-Exact-Block-Unitary-Tests-20261229) also extends Ferreira’s defect flag and bounded block-polynomial argument to all finite generators. It gives finite linear-space determinant tests and antiunitary parameterizations, and obtains the rotation and reflection classification for top-adjacent nonzero coefficients. These shared block and top-adjacent statements are not counted as separate discoveries. The distinct scope of this manuscript is the all-frequency rotation/reflection classification, including gaps, and exact gcd reducing multiplicity through the Bloch Laurent-product and primitive Vandermonde argument. Internal chronology does not establish external priority.

