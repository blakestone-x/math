# Verification

Two independent nonauthor analytical reviews reconstructed the mixed finite-query theorem and conditional empirical-law proof. Both passed the full mathematical scope, including arbitrary atoms and boundary queries. This is an analytic verification, not a machine-formalized or externally peer-reviewed result.

The principal proof checks are:

1. Separate finite inside witnesses (Carathéodory, at most dimension plus one per point) and outside witnesses (nearest point on an exposed face, at most dimension per point). The latter determine a cap avoiding every sample strictly.
2. For selected witnesses the inside-capture event is Borel, and almost every tuple in that event lies in the support of the corresponding restricted product measure. The data-dependent cap complement is an open neighborhood of this tuple. Thus its positive mass and positive conditional capture probability are established jointly, including atoms and boundary points.
3. A finite union over witness assignments, followed by conditional independence of remaining samples, proves the uniform polynomial upper bound. Fixed feasible restrictions prove the matching exponential base. Zero base is equivalent to impossibility at every positive sample size.
4. Near-maximal restrictions are uniformly dominated by a fixed multiple of the original law, hence relatively compact. Uniform bounded-Lipschitz concentration follows by a compact-set finite test net and a tail indicator. The small witness fraction contributes a deterministic error tending to zero. Dividing by a fixed feasible lower bound gives conditional exponential concentration near the cluster set.
5. For halfspace-boundary-null laws in the outside-only case the normal tuples form a compact parameter space and restrictions vary continuously; no such continuity is asserted for general measures.
6. The random-query rate is an essential supremum, using measurability from the pointwise probability limit and the uniform polynomial upper bound.

Direct sources checked: Pafis arXiv:2612.01179v1, Lemma 3.4 and Theorem 3.5; Hayakawa–Lyons–Oberhauser arXiv:2101.04250, Eq. (7), Proposition 13 and Theorem 14. The one-point estimate and original nearest-point witness argument are credited to the latter. Recent and older searches and the canonical category/archive check found no exact mixed-query/Gibbs counterpart; that is a bounded priority screen, not a proof that no earlier result exists. The polynomial degree is not claimed optimal. Neither a general hull-shape LDP nor convergence to one unique restriction is claimed.

