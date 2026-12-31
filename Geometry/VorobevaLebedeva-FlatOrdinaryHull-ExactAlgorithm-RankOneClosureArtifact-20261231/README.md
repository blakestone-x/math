# Ordinary flat convex hulls: exact algorithm and rank-one closure distinction

Two results for the geodesic hull formed by repeatedly adding all minimizing segments **without taking closure**:

- In any complete flat manifold, every point of the ordinary hull having rank at most one in its closure lies on an original minimizing geodesic. This explains the precise role of closure in the Lytchak–Petrunin counterexample of [Vorobeva–Lebedeva](https://arxiv.org/abs/2612.48072v1).
- For translational Euclidean quotients, including flat tori, a finite recursive subgroup algorithm computes the ordinary hull and its own closure through exact accessible-point witness tests and linear feasibility. A vertex-fiber criterion determines whether the ordinary hull is closed.

[Prior closed-strong hull algorithm](https://github.com/blakestone-x/math/tree/d3fc58fbd97636031463369b5deeeb151ae7bdeb/Geometry/VorobevaLebedeva-FlatStrongHull-ExactAllHolonomyAlgorithm-SemialgebraicIndividualPolyhedrality-20261231) addresses a distinct construction.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Technical record](VERIFICATION.md)
