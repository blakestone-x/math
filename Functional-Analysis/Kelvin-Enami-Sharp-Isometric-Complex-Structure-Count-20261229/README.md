# The sharp number of isometric complex structures on a finite-dimensional real normed space

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For a real normed space of dimension 2m admitting compatible isometric complex structures (multiplication J with J²=−I and an isometric circle action), determine the exact maximum number of inequivalent such structures under **full real-isometry conjugation**:

- m=1: 1;
- m even: binomial(m,m/2);
- odd m≥3: 2 binomial(m−1,(m−3)/2).

The proof uses compact maximal tori, free-coordinate reflections, complement-closed antichains, an intersecting-family bound, and explicit norm constructions from circle-orbit convex hulls attaining the count. Also describes the connected components under the identity component of the isometry group.

Primary [Enami, arXiv:2612.43921v1](https://arxiv.org/abs/2612.43921); the earlier complex-structure decomposition and dimension-four example of Ferenczi–Galego are prior. No infinite-dimensional or smooth-norm assertion. Two independent audits passed. Run `node checker.js` and `node independent-checker.js`.

## Audited companion: analytic strongly convex extremizers

[Companion (PDF)](companion.pdf) · [LaTeX](companion.tex) · [Companion verification](companion-verification.md)

The earlier sharp count above is unchanged. The companion proves that the maximum is attainable by real-analytic strongly convex norms away from the origin and determines the exact maximum when conjugate-linear isometries are allowed. Two independent analytic audits passed; a new finite phase-sign diagnostic ran successfully. The count itself is not a new discovery.
