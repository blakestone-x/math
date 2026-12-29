# Learning a single tree transformation in a single step is NP-complete

**Status:** full proof of the stated complexity theorem, independently reconstructed by two internal mathematical auditors. Partial Lean formalization. Priority provisional and no external peer review. Substantial AI assistance.

[Neider–Sabellek–Schmidt–Vehlken–Zeume (ICDT 2025), §5](https://arxiv.org/abs/2410.07708) explicitly asks if the transformation-learning problem is polynomial for s=r=1. We show NP-completeness even when input and output are full ordered binary combs over a fixed two-symbol alphabet. A logarithmic collection of anchor examples forces a common hidden assignment via complementary label signatures; clause pairs then encode monotone NAE-3SAT. The source's root-only polynomial branch and other hardness cases are prior. No claim about first NP membership.

[Paper](manuscript.pdf) · [TeX](manuscript.tex) · [frozen proof](proof.md) · [audit](audit.md) · [Lean finite core](lean/README.md).
