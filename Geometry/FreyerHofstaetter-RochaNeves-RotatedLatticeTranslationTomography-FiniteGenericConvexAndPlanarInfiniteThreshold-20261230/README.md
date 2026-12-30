# Rotated lattice-count tomography at fixed scale

[Manuscript PDF](manuscript.pdf) | [LaTeX source](manuscript.tex) | [Verification](VERIFICATION.md)

For any full-rank lattice in dimension d≥2, almost every tuple of d+1 rotations determines **every full-dimensional compact convex body up to real translation**, and almost every tuple of 2d+1 rotations determines it exactly, using translation counts known almost everywhere. These are sufficient numbers of rotations, not asserted optimal.

A second theorem treats arbitrary compactly supported L¹ functions: in the plane **any infinite set of distinct rotations is necessary and sufficient**; in all d≥2 positive Haar measure suffices. Every finite set fails even on compact finite unions of disjoint balls, while infinite angles alone need not suffice above dimension two. This does not conflict with the finite generic convex result.

Primary context: [Freyer–Hofstätter, arXiv:2610.26523v2](https://arxiv.org/abs/2610.26523) and [Rocha–Neves, arXiv:2608.11078v1](https://arxiv.org/abs/2608.11078). Pointwise one-lattice convex uniqueness and real-dilation Fourier sampling are earlier results and credited. The companion [one-lattice strictly convex theorem](https://github.com/blakestone-x/math/tree/8b58f7b8e5ad1821162b7e8bc40bff178988e291/Geometry/FreyerHofstaetter-TranslationCounts-AEUniqueness-AllStrictlyConvexBodies-SurfaceAreaDominance-20261230) addresses a distinct regime.

Both proof components independently internally audited twice. No external peer review or full Lean formalization claimed.

