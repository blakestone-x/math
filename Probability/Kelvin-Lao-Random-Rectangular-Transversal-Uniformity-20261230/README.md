# A uniform hitting-time theorem for random rectangular transversal matroids

Let the edges of a complete bipartite graph with class sizes n>m be exposed in random order. Write d=n−m. We prove that, with probability tending to one **uniformly over all 1≤m<n**, the first time every m-subset of the larger class can be perfectly matched into the smaller class is the first time every smaller-class vertex has degree at least d+1.

Equivalently, the transversal matroid on the larger class becomes U_{m,n} at the minimum-right-degree hitting time. This identifies the onset of robustness against deleting an arbitrary d vertices from the larger class, not merely a matching of one selected m-subset.

The theorem implies the uniform additive approximation
`Pr(M(G_p) = U_{m,n}) = [Pr(Bin(n,p) ≥ d+1)]^m + o(1).`
The manuscript derives fixed-deficit and proportional-aspect-ratio Gumbel-type limits, as well as a fixed-m Poisson-tail limit. The approximation is not a relative rare-event estimate.

## Files
- manuscript.tex: complete proof and source references.
- manuscript.pdf: compiled manuscript.
- checker.js: exact finite Hall-equivalence and degree-necessity checker; run with Node.js.
- VERIFICATION.md: verification scope and exact diagnostic counts.

## Context and limitations
This extends threshold phenomena in the setting of Hin Lon Lao's *Dynamics of Transversal Matroids*, [arXiv:2611.02586v1](https://arxiv.org/abs/2611.02586). It does not claim an answer to Lao's separate uniform-minor problem. Deterministic k-critical bipartite graphs and the balanced perfect-matching hitting time are prior results, explicitly credited in the manuscript. No theorem for general underlying bipartite hosts is claimed.

The proof underwent two independent analytic reconstructions. The exact finite checker is corroboration of the deterministic Hall formulation, not a proof of the asymptotic probability statement. This is a research manuscript, not a claim of external peer review.
