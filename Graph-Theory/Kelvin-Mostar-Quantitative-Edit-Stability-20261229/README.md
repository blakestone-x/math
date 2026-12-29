# Quantitative edit stability for extremal Mostar indices

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

Quantitative closeness to maximizing split graphs in the ordinary and additively degree-weighted Mostar index. The ordinary index deficit Δ controls edit distance by O(nΔ^(1/3)+√(nΔ)+n). For small weighted deficit Δ₊, the edit distance to a near-optimal-size split is linear in Δ₊/n², while distance to an exactly maximizing split is O(√Δ₊+n). The square-root normalized exponent is sharp in the weighted maximizing-size problem.

The exact extremizers are **prior**: [Chen–Liu–Ren–Wang, arXiv:2612.45132v1](https://arxiv.org/abs/2612.45132), and [Li, December 26](https://hexagonmath.org/pdf/2612.08418v1) for the ordinary maximum. No optimal ordinary deficit exponent or new maximum theorem claimed. Two independent audits passed; run `node checker.js` for exact graph diagnostics.