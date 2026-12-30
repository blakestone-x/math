# Verification and prior-art record

## Mathematical audit scope

Two independent nonauthor internal analytic reviews passed the common quadratic Taylor-jet argument, the closed compatibility and finite-choice differentiability step, local Hessian Lipschitz regularity, the explicit cubic flip and extension to all (n\ge5), and the spherical trace consequence. No computer-assisted proof or numerical experiment is required for the theorem. The manuscript includes all essential derivations; no unpublished theorem is used.

The audits checked:
- Strict exposure of distinct unit vertices, noncollinearity of every triple, and persistence of an interior point.
- Closedness of supporting triangulations by radial projection from a persistent interior point and absence of overlapping triangle interiors.
- Exact first and second jet agreement, using the cyclic cotangent energy on every polygonal facet.
- Differentiability of both the area and its gradient via finitely many active analytic branches, and local Lipschitz Hessian via finite determinant-sign intervals along stereographic coordinate segments.
- Explicit supporting planes for the square-pyramid diagonal flip and the area-difference identity
  [
  A_{13}^2-A_{24}^2=r^2t^2\left(1-\frac{2r}{r_t+\sqrt{r^2-2ht}}\right).
  ]
  This yields (-h t^3+O(t^4)) for the squared difference and a nonzero jump in the third derivative of the area.
- Generic additional vertices below the square preserve the same flip for every larger vertex count.
- The spherical Hessian trace correction and homogeneity summation.

These reviews are independent internal mathematical checks, not external peer review.

## Prior literature

- Samuel Rippa, [Minimal roughness property of the Delaunay triangulation](https://doi.org/10.1016/0167-8396(90)90011-F), Computer Aided Geometric Design 7 (1990), 489–497.
- Alexander I. Bobenko and Boris A. Springborn, [A discrete Laplace–Beltrami operator for simplicial surfaces](https://doi.org/10.1007/s00454-007-9006-1), Discrete & Computational Geometry 38 (2007), 740–756; [arXiv:math/0503219](https://arxiv.org/abs/math/0503219).

The cotangent Dirichlet formula and its invariance under cyclic Delaunay flips are classical and credited explicitly. Searches on December 30, 2026 included recent work (rolling 90 days) as well as older sources on spherical convex-hull area smoothness, nonsimplicial second derivatives, and cyclic facet flips. They did not identify this exact sharp regularity statement. That is a provisional literature-screening outcome, not a claim of first priority.

The theorem does not require or assert an eight-vertex global optimality result.
