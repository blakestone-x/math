# Graph bootstrap percolation on Cartesian powers: logarithmic threshold for every fixed forest

Answers the entire fixed-forest family within Zakharov–Zhu–Zhukovskii Question 6.1 at logarithmic scale. For binary n-cube and every fixed forest F with at least two edges, s=min over edges of the larger endpoint degree, pc=exp(−Θ_F(n^{1/2^{max(s,2)−2}})). Arbitrary branching and disconnected components included. For general finite connected vertex-transitive Cartesian hosts, exact clean-edge/pendant-star comparison with ordinary vertex bootstrap; Hamming q≥3 logarithmic scale only for s≤3. Disjoint coordinate slices in saturated fibers give the upper comparison; source star lower comparison, Chen–Yang binary thresholds and earlier own linear forest/spectator/spider/radius-two results credited. Not full arbitrary minimum-degree-one classification or exact leading constant. Two independent hard audits and current direct WRS/90d topical gate no exact full-forest result; priority provisional.

[Standalone PDF](manuscript.pdf) · [LaTeX source](manuscript.tex)

PDF SHA-256: `69196068ca0a52db8a8a04d6e4f9e1619b921c4b9cb28a85baed90ee1e0fb3e0`.

Substantial AI assistance disclosed; no external peer review.


**Lean-verified deterministic pendant-path subcase.** [Exact graph-level finite-stage proof](lean-pendant/README.md) of percolation from a fully active Cartesian layer assuming an injective F-minus-leaf embedding, transitive first factor, connected second factor, and a leaf with degree-two support. 34 declarations/68 reports in two fresh pinned replays. This is not the full clean-edge or probabilistic all-forest theorem.


[Lean-checked clean-edge slice copy and activation](lean-pendant/CLEAN-SLICE.md) (49 combined theorem declarations/98 reports): explicit allocated blocks, translated graph embeddings, disjoint slices, actual injective copy and all remaining edges active. Existence of allocation from forest components and full threshold proof remain prose.
