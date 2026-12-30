# Two-scale fluctuations of fixed-area random spherical cap occupancy

This is a companion to Mao and Xue, *Multi-Set Allocation Occupancy on Measure Spaces*, [arXiv:2612.46365v1](https://arxiv.org/abs/2612.46365), particularly the dimension-dependent variance and approximation directions in Section 8. It assumes a fixed number $T\ge2$ of independent uniformly rotated spherical caps of arbitrary fixed areas $p_i\in(0,1)$, as the ambient dimension $d\to\infty$.

## Results

- The entire occupancy spectrum (the vector of measures covered by exactly $k$ caps) has a joint Gaussian fluctuation at scale $\sqrt d$, with explicit limiting covariance.
- If there are $r$ distinct area values and $s$ of those occur at least twice, the limiting covariance has rank exactly $r+s-1$.
- Every linear direction annihilating the Gaussian coefficients has an explicit centered quadratic Gaussian-chaos limit at scale $d$, possibly zero. Its covariance is also explicit.
- In the homogeneous model, each threshold coverage has a complete three-way phase. At nonexceptional areas it has Gaussian fluctuations; at $p=(t-1)/(T-1)\ne1/2$ for an internal threshold $t$, the fluctuations instead have a nondegenerate, non-Gaussian quadratic limit; and at the odd hemispherical majority threshold it is exactly one-half for every configuration.

The proof uses a centered second-order expansion with an $L^2$ remainder of order $d^{-3/2}$. It incorporates the deterministic spherical density correction before exact centering, rather than treating finite-dimensional spherical projections as exactly Gaussian.

## Files

- `manuscript.tex`: standalone statement and complete proofs.
- `checker.py`: exact rational coefficient-rank and binomial-degeneracy diagnostics. Run `python3 checker.py`.
- `VERIFICATION.md`: scope and internal analytic and computational checks.

## Prior scope

Mao–Xue's occupancy moment and covariance identities, classical spherical projection asymptotics, and Price's Gaussian covariance derivative theorem are prior and are credited in the manuscript. Hoehner–Thäle [arXiv:2604.07711](https://arxiv.org/abs/2604.07711), and related ordinary and antipodal covering studies in this repository, consider a growing number of rare caps. The fixed number, fixed-area, full-spectrum rank and projected second-chaos statements here concern a different regime. No growing-number or rare-area uniformity is asserted.

Three internal independent analytic reconstructions passed the principal theorem; two independently checked the homogeneous phase. The exact algebraic diagnostic passed all 490 rank cases and 741 threshold-degeneracy cases. No external peer-review or formal proof-assistant certification is claimed. Priority is provisional.

[Compiled manuscript](manuscript.pdf).
