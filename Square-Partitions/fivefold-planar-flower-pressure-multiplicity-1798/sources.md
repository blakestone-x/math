# Scope, dependencies and verification

Literature check: 2026-12-13 UTC. No assertion of priority or external peer review.

## Exact dependency

The [six-petal reference family](../stable-planar-flowers-noninjective-pressure-coordinates-1792/theorem.md), repository revision [d6cdfc1](https://github.com/blakestone-x/math/commit/d6cdfc1c10cf1f7238c7f8f189e10d4a13d00d7d), supplies the compatible-field and chart proofs of strict fixed-area second variation, the local equilibrium graph over areas, and the rank-six negative semidefinite pressure derivative at the reference members. We use these for openness and inertia. The new multiplicity computation does not assume that any of these equilibria are global minimizers.

## Related literature

* F. Morgan, [*The Space of Planar Soap Bubble Clusters*](https://arxiv.org/pdf/1605.07423), especially §1 and p. 3 for pressure coordinates and §5 for the de Sitter description attributed to A. Fenyes. The previous reference-family calculation addresses local pressure parametrization by a continuous equal-pressure ambiguity. Here the five **regular** preimages separately have valid local pressure coordinates but overlap in pressure space.
* C. Moukarzel, [*Geometrical consequences of foam equilibrium*](https://arxiv.org/abs/cond-mat/9701006), [Phys. Rev. E 55, 6866 (1997)](https://doi.org/10.1103/PhysRevE.55.6866). Reciprocal and generalized Voronoi descriptions of foams are established ideas.
* N. Noll, S. J. Streichan and B. I. Shraiman, [*Geometry of epithelial cells provides a robust method for image based inference of stress within tissues*](https://arxiv.org/pdf/1812.04678), [Phys. Rev. X 10, 011072 (2020)](https://doi.org/10.1103/PhysRevX.10.011072), especially the geometric construction and Appendix A on generalized Voronoi diagrams.
* M. A. Fortes, M. Fátima Vaz, S. J. Cox and P. I. C. Teixeira, [*Instabilities in two-dimensional flower and chain clusters of bubbles*](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf), especially Appendix A on symmetric flower geometry.

We derive the coefficient potentials directly on the spherical dual and use **local** arc reconstruction rather than a global envelope theorem. The scoped claims are the sharp nearby count for one labelled pressure assignment, its realization on open sets with pairwise distinct pressures, and the alternating inertia calculation. We did not locate these conclusions in the works above; that is not a comprehensive priority determination.

## Reproduction

Use Python 3 with SymPy, tested on 1.14, and assertions enabled:

~~~sh
python3 -IB check.py
~~~

Compare [replay.txt](replay.txt). The code constructs $C_1,\ldots,C_6$ by expanding the derivative of $B$ at $\epsilon=0$ and integrating. It checks the fivefold Jacobian and splitting correction, reduces the symmetric-triple formulas using direct substitutions, and checks (9)–(12) by exact rational polynomial divisions and Euclidean gcds. The degree bound in the Taylor expansion comes from the analytic form of the closure equation. No finite floating-point sampling of pressures, central radii, or equilibria is used. The algebra check is not a formal proof of the analytic, geometric or topological arguments.
