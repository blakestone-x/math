# Arbitrary bounded-degree Cartesian factors: mixed-fault additive-two spanners

Companion to the existing #1115 hypercube and product spanner project. Extends the binary cloned-syndrome fault construction to arbitrary finite connected nontrivial simple Cartesian factors with degree bounded by D, including nonbipartite factors and unbounded factor orders and diameters.

The construction gives f+1 internally vertex-disjoint and edge-disjoint paths of length d or d+2 for every distinct pair, where d is the original product distance. It therefore tolerates any total of f failed individual edges and vertices if endpoints survive. Fixed f gives optimal order n/log n; growing f=o(n) gives O_D(n/log(n/(f+1))), optimal order uniformly for f≤n^(1−ε). Explicit upper constants transfer the previous compressed catalog. No exact leading constant, whole-fiber fault claim, or optimal dependence on f in every regime.

The main proof treats off-geodesic parking, cyclic elementary-step routes, and a necessary direct-geodesic rescue when a single control coordinate differs and the data agree.

Prior base product and compression companions, binary fault predecessor (45e7c76b390cb5e18d8ea7e88e753d09e83b5cab), NSSW, Saad–Schultz, FLSS, Camby et al., and Ma–Xu–Zhu credited in manuscript. Earlier full-product disjoint-path results are not claimed as new.

Run the included dependency-free raw checker with `node checker.js`. See VERIFICATION.md for exact counts and limitations.


A [separate machine-checked component packet](Lean-Product-VERIFICATION.md) formalizes nine local control-progress, disjointness and exceptional-repair lemmas, not the full graph theorem.
