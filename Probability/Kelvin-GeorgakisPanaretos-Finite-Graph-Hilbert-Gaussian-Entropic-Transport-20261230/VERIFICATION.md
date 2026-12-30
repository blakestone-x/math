# Verification and scope

Two independent analytical reviews passed the full finite-graph theorem, including normalized covariance construction, finite-coordinate Gaussian entropy decomposition, coercivity and Hilbert–Schmidt characterization, existence and strict convexity, exact precision stationarity, KL projection identity for arbitrary couplings, strong finite-section convergence and cost Lipschitz estimate. No computational experiment or formal proof-assistant verification is represented.

Direct source: https://arxiv.org/html/2612.46966v1 (latest v1, 29 December 2026). The source's pair result, general Gaussianization Lemma 2.6, determinant derivative Proposition 2.8, pair projection identity, pair finite-dimensional approximation and Markov-tree assembly Theorem 5.4 are prior. The finite arbitrary-graph extension does not rely on tree factorization.

Older primary checks:
- Freulon–Georgakis–Panaretos https://arxiv.org/abs/2507.01709v2: finite Euclidean nonproduct pair.
- Minh https://arxiv.org/abs/2011.07489v3: infinite-dimensional Gaussian pair with product reference.
- Akyildiz–Del Moral–Miguez https://arxiv.org/abs/2412.18432v5: finite-dimensional Gaussian Sinkhorn.
- Waghmare–Masak–Panaretos https://arxiv.org/html/2306.02347v2, §4.1: functional graphical lasso under equivalence to product or Hilbert–Schmidt cross-correlation and spectral gap. Its determinant and inverse-correlation machinery are prior; fixed-marginal transport with potentially non-Hilbert–Schmidt reference cross-blocks is distinct.

Rolling 90-day and older equivalent-terminology screening returned these neighboring results, not an exact match to the finite correlated-reference Hilbert graph theorem. Direct public research registry pagination screened 151/151 source-ID, 0/0 author-pair and 2057/2057 semantic records with no exact matches or failed pages. Current canonical repository and historical scopes were checked. These checks do not certify priority.

Precise restrictions: finite number of marginals, centered injective trace-class marginal covariance, normalized coercive Gaussian reference, trace-class covariance costs. The normalized perturbation is Hilbert–Schmidt; no trace-class result for arbitrary graph or noncoercive reference is asserted. Finite truncations simultaneously project the original marginal coordinates, reference and costs; convergence of lifted measures is weak (and covariance convergence in trace norm), not a claim that truncated laws have exactly the original marginal distributions.