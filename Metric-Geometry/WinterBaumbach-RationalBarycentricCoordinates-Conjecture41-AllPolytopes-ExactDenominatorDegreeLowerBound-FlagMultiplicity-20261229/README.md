# A flag lower bound for rational barycentric coordinate denominators

**Result:** complete affirmative proof of Winter–Baumbach Conjecture 4.1, arXiv:2611.02110v1, for every convex polytope of every dimension. If a d-polytope has m facets and b(P) is the minimum number of steps with a parallel opposite facet along a complete descending flag, every common polynomial denominator q of rational generalized barycentric coordinates satisfies

deg(q) ≥ m − d − b(P) ≥ m − 2d.

This is not merely a bound on the Wachspress denominator: the older Baumbach–Freyer–Weigert–Winter theorem already treats that specific denominator. The proof retains all original facet indices, including repeated restrictions, and uses affine precision and polynomial leading-coefficient transfer to telescope degree losses. No simplicity or genericity is required.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and scope](VERIFICATION.md)
- [Open problem source](https://arxiv.org/abs/2611.02110)
- [Prior Wachspress-denominator result](https://arxiv.org/abs/2508.04275)

AI-assisted result with independent internal mathematical review, not external peer review. Separate residual-flat Conjecture 2.14 is not claimed.


[Lean 4 local algebra and complete flag degree telescope](lean/README.md) verified, with actual polynomial leading-coefficient and repeated-factor results; geometric inputs remain prose.
