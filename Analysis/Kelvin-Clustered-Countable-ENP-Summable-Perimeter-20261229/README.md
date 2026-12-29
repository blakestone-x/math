# Enhanced Neumann Pólya inequalities for clustered perforations with arbitrary summable perimeter

**Status:** complete analytic placement theorem, independently internally audited.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and literature comparison](VERIFICATION.md)

For every dimension n≥2, there are positive constants A*(n), C(n) such that every finite or countably infinite collection of positive cube side lengths with sum of (n−1)st powers ≤A*(n) admits a separated triple-collar placement in the unit cube, accumulating only at a corner in the infinite case. The perforated domain has compact Neumann resolvent and satisfies the enhanced Neumann Pólya inequality at every positive spectral threshold. No extra decay on the size sequence is required. The proof replaces the countably many lost zero modes by a rank bound from local harmonic lifts, even reflection, and solid polynomial approximation.

This strengthens the geometry-dependent [earlier separated-perforation theorem](../../Analysis/Kelvin-Countably-Perforated-Enhanced-Neumann-Polya-20261229/README.md) by choosing locations appropriately. It does not show that arbitrary positions preserve ENP. The primary obstruction for Neumann holes is discussed by He–Jiang–Lin–Wang [arXiv:2610.19455v1](https://arxiv.org/html/2610.19455v1).

Compile `pdflatex manuscript.tex` twice with standard AMS and microtype packages. The proof is analytic and does not rely on numerical eigenvalues.
