# Local ℓ₁ geometry of binary-code quotient cubes

This manuscript determines the exact radius of individually isometric balls for every nonzero proper binary linear code of minimum weight ≥4; the exact simultaneous distortion at every radius for folded cubes; an exact character-cut LP for arbitrary codes; and dual minimum-weight lower bounds at radii two and three with fractional-design equality criteria. At radius three the necessity direction requires δ<m/2; design sufficiency includes δ=m/2, and the primal minimum weight must be ≥6.

- manuscript.tex: complete analytic proofs.
- checker.py: exact integer diagnostics, run with Python 3.10+.
- VERIFICATION.md: independent review and computational scope.

Motivation: Guangfu Wang, [arXiv:2612.46679v1](https://arxiv.org/abs/2612.46679v1), §2.1, §11, and Prop. 12.1. The local versus simultaneous distinction and Möbius ladder calculations are prior. Khot–Naor, [Nonembeddability theorems via Fourier analysis](https://doi.org/10.1007/s00208-005-0745-0), Lemma 3.3 and Theorem 3.4, already establish Fourier dual-code support techniques and global distortion bounds. Results here are local exact refinements; priority remains provisional. The known complete bipartite distortion is used only as illustration. No arbitrary-code closed formula for all radii or polynomial-time claim; no general graph classification.
[Compiled manuscript](manuscript.pdf) · [Verification](VERIFICATION.md).
