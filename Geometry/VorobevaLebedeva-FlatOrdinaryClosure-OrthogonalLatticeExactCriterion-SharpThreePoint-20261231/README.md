# Exact orthogonal-lattice criterion for ordinary convex hull closures

On a flat torus (or any translational Euclidean quotient), when does taking the closure of a finitely generated ordinary geodesic convex hull preserve strong convexity?

**Precisely when the lattice admits an orthogonal basis.** This holds in every dimension.

Every nonorthogonal lattice admits a three-point counterexample with all original minimizing geodesics unique; three is minimal under that requirement. In rank two the example has an open strip plus two boundary points as its ordinary hull, the closed strip as its closure, and the entire torus as its smallest closed strongly convex hull.

A twisted projected Voronoi facet provides a constructive certificate for the nonorthogonal case. This extends the ordinary-hull analysis and the source [Vorobeva–Lebedeva](https://arxiv.org/abs/2612.48072v1).

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Technical review](VERIFICATION.md)

**Formal proof:** [Lean 4 exact rational three-point torus witness](Lean/README.md): the actual ordinary hull, closed-strip closure, failure of strong convexity and entire closed strong hull, with unique original minimizing lifts. Scope is the projected minimizing-lift formulation, not the full intrinsic metric or all-dimensional classification.
