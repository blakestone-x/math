# Two mesh-smoothing questions from Amenta–Bern–Eppstein (1998/1999)

[Original paper](https://arxiv.org/pdf/cs/9809081), *Optimal Point Placement for Mesh Smoothing*, §4 and §6. Two explicit open geometric convexity questions receive affirmative proofs in the stated orientation-preserving domains.

- [Quadrilateral inradius](Quadrilateral-Inradius.md): for three fixed vertices and one moving vertex, every inradius superlevel is convex, including weakly convex closure. Uses projective offset wedges, local active-boundary curvature and a connectedness argument. This establishes the geometric premise for the source's quasiconvex optimization framework.
- [Fixed-vertex solid angle](Fixed-Vertex-Solid-Angle.md): in every dimension, adding a movable ray to a fixed convex cone gives convex solid-angle superlevels in the admissible halfspace. Stronger reciprocal convexity and convex perspective. Classical BBL and gnomonic geometry (including Licht arXiv2610.05883) are credited. No claim of constant-time high-dimensional exact angle computation.

[Independent source and mathematical audit](Audit-Prior.md) · [Second mathematical audit](Audit-Hypercube.md) · [Additional inradius check](Audit-Root-Inradius.md). Internal audit only; neither peer review nor settled priority. The original paper's existing LP framework is prior; no claim of a new general mesh-smoothing solver or new hardware application.

- [All convex planar polygons](All-Convex-Polygons-Inradius.md): the single-movable-vertex inradius superlevel theorem holds for an arbitrary number of fixed sides, not just quadrilaterals. New facet-fan reduction and active curvature proof; recent BGR simplex/gauge prior credited. [Audit 1](Audit-All-Polygons-Energy.md) · [Audit 2](Audit-All-Polygons-Geometry.md). No arbitrary norm, nonplanar polytope, or multiple moving vertices claim.

- [37 actual Lean declarations](OffsetCurvature-Lean/README.md): generalized secant curvature, real inverse-function local active branch with actual strict concavity, exact projective offset wedge and parallel-slack algebra. Independent fresh local replay passed. The global polygon tangency/facet/topological proof remains dual-audited prose; no full polygon formalization claim.
