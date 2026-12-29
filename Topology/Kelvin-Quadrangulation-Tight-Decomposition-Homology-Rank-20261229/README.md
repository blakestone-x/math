# Unrestricted quadrangulation homology rank and Petersen obstructions via tight-cut decomposition

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For every simple triangulation of a closed connected surface in the setting of [Endo–Noguchi–Sano, arXiv:2612.44559v1](https://arxiv.org/abs/2612.44559), the affine dimension of the homology classes of spanning quadrangulations has an exact formula in a tight 3-cut decomposition of the cubic dual:

d(G) = (2 − χ(Σ)) − b − p + rank over F₂(O),

where b counts nonbipartite terminal bricks, p counts Petersen leaves, and O records odd degrees of primal vertices in their capped nonbipartite pieces.

Rank zero permits projective K₆ leaves in addition to spherical and three-colorable projective pieces; any such Petersen dual leaf forces q-odd even when rank is positive. The q-even criterion is retained as an independently derived corollary, not a separate new result.

Lovász's characteristic-two matching span dimension and source's prior surface-specific results are credited. This concerns tight cuts, not arbitrary separating triangles, and does not claim all affine classes realized or classify q-odd versus mixed without a Petersen leaf when rank is positive. Two independent audits passed. Run `node checker.js` for direct exact enumeration.

**Concurrent repository overlap:** The [canonical all-separating-triangle terminal-path classification](https://github.com/blakestone-x/math/tree/20249040b1c87964e16a5ca2ae2f1fd066704379/Topology/Endo-Noguchi-Sano-Spanning-Quadrangulations-All-Closed-Surfaces-QEven-Classification-20261229) independently gives the same all-surface q-even conclusion and a rank/path-realization formula under its spherical/three-colorable-projective prime condition. This companion's distinct scope is the unrestricted binary odd-incidence rank formula for arbitrary tight-cut terminal piece types and the Petersen rank-zero/q-odd obstruction. The two internal commit dates record concurrent development, not external priority.

