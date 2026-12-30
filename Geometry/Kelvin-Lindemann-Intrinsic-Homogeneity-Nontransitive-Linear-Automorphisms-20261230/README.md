# Intrinsic homogeneity without linear transitivity
**Status:** complete affirmative answer to Lindemann’s 2018 thesis Open Problem 3.37, internally audited by two nonauthor analyses; external review and priority provisional.

[Three-page proof (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification and source record](AUDIT.md)

For every (n\ge2), (1\le r\le\lfloor(n+1)/2\rfloor), (k\ge n+1+r), explicit closed connected degree-(k) generalised projective special real hypersurfaces are intrinsically Euclidean, but their connected linear automorphism orbits have dimension (n-r). The quartic (h=x(x+y)(x-y)z) answers the original question. A different Lorentz-quadric product works for every dimension (n\ge2), degree (k\ge5), with intrinsic geometry Euclidean two-space times rescaled hyperbolic space of dimension (n-2); the linear orbits have codimension one.

Original source: [Lindemann thesis](https://ediss.sub.uni-hamburg.de/handle/ediss/7761), Open Problem 3.37, p. 57, updated author version 2020. The earlier binary-curve example and logarithmic Hessian/Calabi product geometry are credited. No cubic classification, Problem 3.38 solution, or formal Lean verification is asserted.

Build: `pdflatex -interaction=nonstopmode -halt-on-error manuscript.tex` twice.

**Restricted curvature classification (Problem 3.38):** the separately audited [one-dependence companion](Split-Product-Flag-Curvature-One-Dependence-Classification/README.md) gives a converse to the binary block construction for completely split products with exactly one relation, and a zero-curvature flag limit for all essential split chambers. It does not resolve the general 3.38 classification.
