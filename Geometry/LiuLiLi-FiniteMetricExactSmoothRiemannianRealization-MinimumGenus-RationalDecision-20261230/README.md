# Exact finite-metric realization on smooth surfaces

This independent research candidate gives a finite classification and exact topological decision procedure for finite metric spaces embedded into abstract smooth Riemannian surfaces. It addresses the exact-realization motivation in Liu–Li–Li, [Almost-Isometric Embeddings of Graphs into Riemannian Manifolds](https://arxiv.org/abs/2611.29469v1), while distinguishing their approximate embedded-in-R³ result.

## Main results

1. **Exact local criterion.** A finite metric embeds into some complete smooth Riemannian manifold if and only if, at each point, the additive continuations of its primitive edges form a matching. This is equivalent to unequal-length nonbranching and can be recognized in cubic arithmetic time.
2. **Exact orientable genus decision.** A finite crossing arrangement of primitive minimizing segments and a polynomial-size linear program characterize the least genus. For rational metrics the decision problem is in NP, and deterministic enumeration computes the exact minimum in singly exponential time in a polynomial of the number of points.
3. **Constructive topology.** A matching-compatible weighted ribbon with caps realizes the marked distances exactly. Its genus is bounded by half the primitive graph's cyclomatic number, rounded down, with every larger genus possible.
4. **Unweighted graph metrics.** Exactly paths, cycles, and complete multipartite graphs with parts of size at most two are realizable. The least genus is the minimum compatible ribbon rotation genus.
5. **Sharp strict-class corollary.** The worst least genus among strict-triangle n-point metrics equals the usual genus of the complete graph. This uses earlier equilateral crossing and classical graph-genus results; no first qualitative strict realization is claimed.

## Scope and attribution

Eilat–Klartag's 2021 qualitative nonbranching realization observation is explicit prior art. The thick-graph and equilateral arguments of Petrunin and Henriques, Olariu's graph characterization, Ringel–Youngs, Sanki's essential metric-graph embeddings and the shortest-path embedding work of Hubard et al. are credited. The claims here are the explicit finite criterion, exact marked-ribbon geometry, topological characterization and polynomial-size LP decision. The surface metric may vary freely: no induced R³ metric, prescribed curvature, fixed geometric metric, reach, volume, network-coding cost transfer, NP-hardness or nonorientable genus claim.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Internally audited AI-assisted candidate research, not outside peer review or fully formal verification.
