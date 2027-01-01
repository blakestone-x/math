# Sharp entropy loss and optimal deterministic sampling in the Brödinger problem

This manuscript establishes the exact leading coefficient of the entropy loss when a continuous family of prescribed marginals is observed only on a finite time grid.

- **Source:** Tangpi–Wong–Zhang, [arXiv:2612.49370v1](https://arxiv.org/html/2612.49370v1), Theorems 2.1 and 2.2. Their upper bound is (O(n^{-\min(s,2)})).
- **Sharp coefficient:** for smooth strictly positive densities on the torus, reference drift (b\in H^1_t H^s_x), (s\ge2), (s>d/2+1), the uniform-grid entropy loss is ((24n^2)^{-1}\int_0^1c(t)dt+o(n^{-2})), where (c(t)=\int p_t|\nabla F_t|^2dx) and (F) is the source marginal dual potential. The corresponding squared drift error has twice this coefficient. The proof also treats all deterministic grids with maximum spacing (O(1/n)), without smoothness in time.
- **Optimal deterministic sampling:** the minimum attainable leading constant among all (n)-interval grids is (\frac1{24}(\int_0^1 c^{1/3})^3), including profiles that vanish or are merely integrable. The proof uses quasiuniform refinement for the lower bound and continuous positive approximating sampling densities for the upper bound.
- **Smooth-data refinement:** a local entropy expansion at interval length (h) has leading term (h^3c/24) with (O(h^{7/2})) error, uniformly in interval position. The leading entropy loss is conditional bridge entropy; the sampled joint coupling contributes only the smaller remainder.

The coefficient comes from the variance (1/12) of an integrated Brownian bridge. The proof transfers conditional projection errors between Brownian and drifted path laws and uses a time-integrated endpoint test to avoid differentiating the rough potential in time.

**Prior scope:** Yao–Kim–Schiebinger [2025](https://arxiv.org/html/2507.09151v1) previously gave the path/endpoint entropy decomposition and an (O(1/n)) bound; their [2026](https://arxiv.org/html/2604.15191v1) heat-kernel expansion implicitly determines higher coefficients for nearby Brownian-reference endpoints. The manuscript explicitly credits this and identifies the Brownian coefficient rather than claiming to introduce high-order Brownian expansions. The new scope is the explicit coefficient for general time-dependent reference drift, Sobolev-time treatment, and exact deterministic-grid optimization. No random grids, noncompact spaces, arbitrary variable diffusion matrices, nonsmooth or vanishing prescribed density, or all rougher source Sobolev exponents are claimed.

Evidence: full independent mathematical reviews of the smooth and Sobolev-time arguments; see VERIFICATION. This is research manuscript evidence, not external peer-review acceptance.

