# Sharp regularity of spherical convex-hull surface area

For any number n ≥ 4 of distinct points on the unit sphere in three dimensions whose convex hull is full-dimensional, the surface area of that hull is locally C²,¹ in the vertex positions: twice continuously differentiable, with locally Lipschitz Hessian.

This statement remains true when a polygonal facet changes triangulation. The mechanism is that cyclic polygon triangulations have the same cotangent Dirichlet energy, and hence the same quadratic normal correction to the area.

**The regularity is sharp.** The surface area is analytic for tetrahedra, but for every n ≥ 5 there is an origin-interior spherical configuration with a quadrilateral diagonal flip at which the right and left third derivatives differ. For the explicit square-pyramid path in the manuscript the jump is −3h/[2(1−h²)].

The proof also gives a necessary spherical Hessian trace condition for maximal-area inscribed polytopes, even when polygonal facets are present.

- [Full proof](manuscript.pdf) ([LaTeX](manuscript.tex))
- [Verification and prior art](VERIFICATION.md)

The result concerns the manifold of distinct spherical vertex configurations with full-dimensional hulls. It does not assert ambient second differentiability for arbitrary nonspherical configurations, nor solve the maximal-area problem for general vertex counts. Internal independent mathematical checks have passed; external expert review and priority remain provisional.

**Converse companion:** [Cyclic-facet pointwise criterion and five-point characterization of balls](Cyclic-Facet-Five-Point-Ball-Converse/README.md). Ambient and strictly convex boundary pointwise second differentiability occurs exactly for cyclic polygonal facets; the five-point test characterizes round balls. No nearby nonspherical C² claim.

**All-dimensional companion:** [Weighted spherical Voronoi integrals and sharp V1/V2 regularity](All-Dimensional-Weighted-Voronoi-Intrinsic-V1-V2/README.md). Explicit Hessian, Hölder stability and sharp non-C³ examples for both first intrinsic volumes.

**All-order companion:** [Exact intrinsic-volume increments and joint differentiability](All-Intrinsic-Volumes-Point-Addition-Differentiability/README.md). Exact mixed-area hinge formula, affine-face criterion, and simultaneous higher-volume non-C1 examples on the same small-site curves.
