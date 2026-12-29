# Exact quadrangulation homology rank and bipartiteness via tight-cut decomposition

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For every simple triangulation of a closed connected surface in the setting of [Endo–Noguchi–Sano, arXiv:2612.44559v1](https://arxiv.org/abs/2612.44559), the affine dimension of the homology classes of spanning quadrangulations has an exact formula in a tight 3-cut decomposition of the cubic dual:

d(G) = (2 − χ(Σ)) − b − p + rank over F₂(O),

where b counts nonbipartite terminal bricks, p counts Petersen leaves, and O records odd degrees of primal vertices in their capped nonbipartite pieces.

The theorem also characterizes q-even triangulations on any closed surface in terms of those terminal pieces: all must be spherical or three-colorable projective-plane triangulations. Rank zero permits projective K₆ leaves too; any such Petersen dual leaf forces q-odd even when rank is positive.

Lovász's characteristic-two matching span dimension and source's prior surface-specific results are credited. This concerns tight cuts, not arbitrary separating triangles, and does not claim all affine classes realized or classify q-odd versus mixed without a Petersen leaf when rank is positive. Two independent audits passed. Run `node checker.js` for direct exact enumeration.