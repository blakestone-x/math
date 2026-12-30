# Exact fixed-trunk finite-horizon correction

For a fixed trunk range, the optimal final error after a prescribed number of hybrid solver cycles is the uncorrected propagated error projected off the classical reachable subspace. If the smoothing block is normal, dimension and eigenvalue multiplicity determine the exact worst-case optimum. A time-independent linear feedback attains it, even for real normal matrices with complex-conjugate eigenvalues. Fixed orthogonal Galerkin correction for PSD self-adjoint smoothing blocks has a different sharp terminal bound.

This is a recovered same-lane companion to [van Beek–Dolean–Richard, arXiv:2612.46403v1](https://arxiv.org/abs/2612.46403v1), not a new source count or a novel classical control theorem. The control-theoretic prior is explicit. It makes no practical solver-performance, gain, conditioning or transient-stability claim.

Compile `manuscript.tex` twice with pdfLaTeX. Run the exact finite rational diagnostic with `python3 checker.py`. See `VERIFICATION.md`; the analytical proof, not the finite diagnostic, establishes the theorem.
