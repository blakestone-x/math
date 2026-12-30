# Zero-power intersection measures: rounded and polyhedral limits

This research note gives an exact analysis of the zero-power regime of the intersection measures introduced by [Meng–Xi–Yang–Zhang, arXiv:2612.03201v1](https://arxiv.org/abs/2612.03201).

## Results

For dimension $n\ge2$, every $1\le k<n$, and $d=n-k$:

- Every convex body with a positive-radius ball as a Minkowski summand has total-variation convergence to $c_{n,k}S_{d-1}$, where $c_{n,k}=d\omega_d/(n\omega_n)$. Positive-curvature $C^{2,\alpha}$ boundaries have a uniform $O(q)$ density error.
- Every full-dimensional polytope, including nonsimple ones, instead has an explicit atomic total-variation limit on the original facet normals. The weights are obtained from transverse auxiliary polytopes in generic projections and satisfy an exact barycentric identity. In particular, the limit differs from the classical lower-order area measure.
- An affine-support-path derivative estimate gives a uniform $O(\sqrt q)$ dual-$C^2$ bound for bounded rounded bodies, and a corresponding total-variation rate for simple polytopes. The simple-polytope formula reduces to linear normal-fan coordinates. No rate for nonsimple polytopes is asserted.

The two limiting operations, rounding a polytope and sending $q$ to zero, do not commute in the stated sense.

## Prior work and caveats

The source's Section 7.1 announces the positive-curvature smooth limit; its extra inverse binomial in the prefactor agrees with our calculation if the curvature sum there is unnormalized. This note uses the normalized curvature convention explicitly set out earlier in that source. This is a normalization clarification, not a claim that its existence theorem is false. The established chord case and the question of unrestricted continuity are credited to [Lutwak–Xi–Yang–Zhang, CPAM 2024](https://doi.org/10.1002/cpa.22190), [arXiv:2502.08082](https://arxiv.org/abs/2502.08082); that paper already records discrete facet-normal support. The weak failure on fixed polytopes follows directly from this known support fact. The stronger exact polyhedral limit and quantitative/rounded conclusions are the substantive contributions of this packet.

The paper uses the source's variation theorem and homogeneity identity, as well as classical mixed-volume, area, and BBL formulas. It does not solve the Christoffel–Minkowski problem, general uniqueness, or the zero-power limit for arbitrary nonrounded nonpolyhedral bodies. No simultaneous rounding-scale theorem or sharpness of the $O(\sqrt q)$ rate is claimed.

See `manuscript.tex`, `manuscript.pdf`, and `VERIFICATION.md`. All three scopes passed two independent internal analytical reviews. The evidence is analytic; no numerical checker is needed. Priority remains provisional pending external expert review.