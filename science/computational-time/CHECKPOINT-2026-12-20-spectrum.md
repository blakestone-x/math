# Research checkpoint · 20 December 2026 · One eigenvalue at every radius

[Release 9](v9/README.md) · [Principal manuscript](v9/Inverse-spectrum.pdf) · [Checks](v9/verification.txt) · [Integrity manifest](v9/SHA256SUMS)

## Recommended review target

A proposed range and uniqueness theorem for the lowest Dirichlet eigenvalue as a function of moving endpoint or ball radius. The [geometric statement](v9/balls.md) and [underlying analytic bijection](v9/horn.md) are the highest priority. They stand independently of the earlier project. No claim of first discovery, external validation, or a derivation of time or gravity is made.

In dimension at least two, for a smooth rotationally symmetric metric with a pole, the proposed range consists exactly of positive smooth curves with strictly negative derivative and smooth even remainder after subtracting the Euclidean unit ball constant divided by squared radius. Every smooth manifold around any point gives such data before its injectivity radius. In that range it therefore has a unique rotationally symmetric representative for the first eigenvalue curve. On a complete manifold with a pole this holds for every radius at once. There is also a unique representation by a smooth radial potential on Euclidean space, allowing a smooth signed potential on the original space. In the signed case the positivity condition drops. This equivalence uses one center and one mode.

The same method characterizes the curves of ordinary smooth signed interval potentials with Dirichlet endpoints. It gives the [strength and location of singular mass](v9/measures.md) for a wider measure class, and a separate [sharp stability result](v9/inverse.md) for bounded inverse-square envelopes with monotonicity. Perfect information over a band of radii bounded away from zero allows infinitely many smooth completions.

## Proof strategy and possible failure points

- Work in log length with the natural left condition for a variable positive area. At zero trace the inverse derivative is a compact integral operator between fixed spaces. Uniform convergence of its kernel in Hilbert–Schmidt norm under weak local subsequences supplies a uniform gap.
- Remove the first pole from the boundary response. Pass from the remaining nonnegative Taylor coefficients to their cumulative tails. In the difference equation the troublesome first-coordinate term cancels. The energy inequality for the tail differences is central to both inverse manuscripts.
- Relative closedness requires a bound on input growth in terms of outputs alone. Compare first with the zero vector for each individual trajectory. Only after recovering the drift from the first Taylor coefficient can one invoke a common spectral gap. Invoking it earlier would be circular.
- At a cylinder differentiate the compact operator. Differentiating the energy at a fixed trial function is unreliable since changing the area can change the form domain. The derivative reduces to convolution. Factoring two first-order operators leaves a point mass and a remainder with strictly smaller absolute integral. Check the half-line inverse and the continuation of bounded-below derivatives. The range proof needs surjectivity, which does not follow from injectivity alone.
- The passage to a smooth center uses the full dilated past and a contour functional to avoid evaluation on an arbitrary square-integrable input. Check the representative, parity and zero-radius normalization. The inverse proof needs differentiated data. Its norm bounds do not justify numerical differentiation of sparse noisy frequencies.

## Direct speed problem and corrections

[Selection speed](v9/Selection-speed.pdf) proposes a relative equivalent for the speed deficit times the critical tilt. It is the lowest Dirichlet energy with diffusion coefficient half the tilted variance and potential equal to the tilted tail of log total family weight on an interval of length log capacity. See the [explicit assumptions and proof](v9/spectral.md) and [alternative route](v9/alternative.md). A long plateau can invalidate a normalization using capacity alone. Rescale instead by inverse square root of the energy. Restart a pruned trial at a retained rank. Preparation from a single leader could cost more than the useful trial itself. Check localization at a possible infinite wall, nonlinear clipping, biased deletion, pair splitting, rank recovery and the cost of failed trials with unbounded negative jumps.

[Hidden histories](v9/Hidden-histories.pdf) separates the elementary minimax range from an oscillatory classification conditional on older estimates. The separate adaptive decision obstruction for exponents has an argument independent of the sharp asymptotics. Collective quantum subdivision remains restricted to an isolated group of cuts.

**Prior work and corrections.** [Mallein, Theorem 1.1](https://www.math.univ-toulouse.fr/~bmallein/publications/brwalphaspine.pdf#page=2) covers the vanishing-tail sufficiency case under overlapping assumptions. See the [comparison](v9/literature.md) and the [corrected unequal-width estimate](v9/previous-audit.md) from the internal audit. The two direct proofs share ideas and cannot substitute for independent review.

## Literature and tests

[Lassaut et al.](https://arxiv.org/pdf/0710.3524#page=7) treat a single line of zeros under additional hypotheses including local constancy near zero. [Borisov and Freitas](https://arxiv.org/abs/1603.02399) study forward ball eigenvalues. [Gimeno and Sarrión-Pedralva](https://files.ele-math.com/articles/jmi-16-28.pdf) preserve geodesic sphere areas to obtain an eigenvalue bound. Here the preserved observable is the full first eigenvalue curve. [Horn reflectance](https://pmc.ncbi.nlm.nih.gov/articles/PMC3316681/) and [additional mass experiments](https://doi.org/10.1137/140992059) use different measurements. This search is preliminary. Other formulations in inverse spectral theory could subsume some or all of the results.

[Seven diagnostic programs](v9/verify.py) passed. The [designed horn](v9/horn-example.md) was checked with a separate wave equation solver at 32 lengths. Its maximum relative discrepancy was 1.201 parts per billion on the finest grid. Other tests include three signed point masses, Euclidean dimensions 2–6, spherical and hyperbolic slopes, 7,380 finite coefficient comparisons and 560 exact clipped-law checks. None verifies an infinite-dimensional theorem or a limiting random speed.

## Stronger result reached in this run

The question of separating an unknown geometry and an unknown radial potential led to [Section 5 of the geometry proof](v9/balls.md#5-two-curves-determine-geometry-and-potential-together). In the rotationally symmetric class the first eigenvalue and the lowest repeated eigenvalue for each radius determine both unknowns. Separation of variables gives two radial inverse problems in dimensions $n$ and $n+2$. The first repeated eigenvalue always picks out degree one, even at crossings. The second ordered eigenvalue need not do so.

For any fixed $m$, an explicit family has identical first $m$ levels at every radius and different geometry and potential. The deformation leaves all radial levels unchanged and moves the higher angular levels in a controlled direction where they already exceed the observed window. This negative result uses elementary conjugation and separation alone. It survives a common positive shift and small deformations preserving positive curvature. The positive result depends on the global inverse argument. In the three-dimensional example the numerical two-curve inversion recovered the warping function at three radii with absolute discrepancies below $3$ times $10^{-8}$. Compare [work on joint rigidity on a fixed domain](https://arxiv.org/abs/2503.19866), which uses different data.

## Next question

What can still be recovered with measurement error near a crossing, where exact multiplicity may be experimentally inaccessible? The proof gives no uniform upper bound on the index to search for the first repeated level. An informative positive result would require a specified geometric class or resolution model. Independent specialist review of the analytic bijection and a broader literature search take precedence over publication claims.
