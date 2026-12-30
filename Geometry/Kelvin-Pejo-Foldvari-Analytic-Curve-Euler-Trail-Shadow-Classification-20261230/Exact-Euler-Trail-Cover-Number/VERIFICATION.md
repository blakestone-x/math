# Independent verification

Two nonauthor analytical reviews passed the exact minimum-family theorem on December 30, 2026. The checks were mathematical, not computational or formal theorem-prover certification.

- Both verified that the shared analytic half-germ matching applies across distinct parameter maps, with finite preimage families, consistent pairs, folds, endpoints, and continuous lifts onto the split graph.
- The number of connected split-graph components is at most the number of connected parameter maps. The two-endpoint bound for each component implies the odd-valence lower bound.
- The classical matching-addition and Euler-circuit removal procedure gives exactly the claimed number of nonempty edge-disjoint trails, including loops and parallel edges.
- Independent vector parameters make within-trail and cross-trail difference maps submersive unless both parameters are prescribed marks. The argument excludes all extra collisions and derivative zeros simultaneously, not merely almost every source parameter. The quotient is compact and its image Hausdorff, yielding the exact graph topology.
- Global interpolation of separated heights across all marked occurrences proves no inter-curve collisions. Nonzero derivative at cosine extrema and injectivity within each curve prove genuine analytic embeddings.
- Disconnected components and isolated-point restrictions were checked separately.

**Prior and scope.** Classical graph-theoretic trail decomposition is not new. The local analytic and semialgebraic normalization context is credited to Kurdyka, Fernando–Gamboa, Fernando, and Santos. The current contribution is the exact parameter-component characterization and simultaneous polynomial, disjoint-shadow realization. The December 2026 Pejó–Földvári source is at v1; the older Dobbins question for unrestricted embeddings and higher spheres is not resolved. Separate recent-90-day and older searches on analytic curve unions, minimum Euler trail decomposition, and polynomial graph image realization found related classical normalization and graph-drawing literature but no exact stated combination. Absolute priority and external expert review remain provisional.

No numerical tests or Lean compilation are claimed.
