# Four common invertible translates and the exact three-test threshold

Every four arbitrary translates of the binary invertible matrices intersect in dimension at least four. This follows from an exhaustive dimension-four certificate, verified independently by an integer Walsh transform, and a common Schur pivot. It settles the dimension-four case of [MathOverflow 495323](https://mathoverflow.net/questions/495323/) and resolves the uncertain case discussed at the end of [Handelman, Appendix C](https://arxiv.org/abs/2511.17383v2). Earlier computational positive assertions reported by Handelman are credited; this is a reproducible certificate, not a first-assertion claim.

For a prime p, elementary abelian groups have the universal three-test property exactly in rank zero, or:
- p = 2: rank at least four;
- p = 3: rank at least two;
- p ≥ 5: any positive rank.

The binary and ternary finite bases have independent exact certificates. The ternary result was already asserted by Handelman (Corollary A.7, p. 27); our dimension-three certificate corroborates it. Negative results hold even for arbitrary nonlinear permutations, while positive results allow arbitrary endomorphism tests with linear witnesses. More generally, a family of (p−1)d automorphism tests rules out every simultaneous permutation on F_p^d.

A semilocal ring satisfies the four-unit-translate property iff it has no simple quotient F₂, M₂(F₂), M₃(F₂), F₃ or F₄. This includes all left and right Artinian rings. The ring theorem applies the prior machinery of Handelman to the binary result and other already known finite-field cases.

See manuscript.tex and VERIFICATION.md for precise proofs, prior credit, and runnable certificates. The general d-translate conjecture, mixed-group nonlinear necessity, and arbitrary higher test counts are not claimed.