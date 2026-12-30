# Single-point surface-area increment and seven-vertex localization

This companion establishes a simple surface-area increment inequality for any compact convex (Q) contained in a radius-(R) ball in three dimensions, with (yin Q):

[
S(operatorname{conv}(Qcup{x}))-S(Q)le pi R|x-y|.
]

Here surface area uses the intrinsic Cauchy-projection convention, including degenerate convex sets. The added point need not lie in the ball.

For Freeman's seven-vertex inscribed polyhedron problem, any hull with surface area at least 7.5605 must have **all pairwise vertex distances greater than 0.2**, every triangular facet's signed support height below **0.983**, and every quadrilateral facet's signed support height below **0.973**. These restrictions can tighten a subsequent interval certificate.

The proof uses a planar visible-edge chain and the classical Cauchy projection formula. Exact smaller-vertex maxima are credited to Donahue–Hoehner–Li ([DOI](https://doi.org/10.1107/S2053273320015089), Theorem 1 and Table 1). The motivating problem is [Freeman, arXiv:2212.12778v2, Conjecture 1.2](https://arxiv.org/abs/2212.12778v2).

No claim is made that the increment constant is optimal or that this resolves the seven-vertex conjecture. The lemma is used as an elementary supporting estimate; standalone literature priority is not asserted.

The self-contained proof is in `manuscript.tex`; it can be typeset with a standard LaTeX installation.
