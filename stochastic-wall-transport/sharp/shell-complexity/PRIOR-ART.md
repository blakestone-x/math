# Literature boundary

The physical starting point is F. Flandoli, T. Lange and C. Nobili,
*Wall-to-wall heat transport by stochastic velocity fields*,
[arXiv:2611.41078v1](https://arxiv.org/abs/2611.41078) (30 November
2026). That paper treats fixed covariance shape and does not formulate the
varying-shape radius-complexity theorem proved here.

The lower proof is adjacent to classical numerical-rank results for
positive semidefinite Hankel matrices. See B. Beckermann and A. Townsend,
*On the singular values of matrices with displacement structure*,
[arXiv:1609.09494](https://arxiv.org/abs/1609.09494), and M. Kapralov,
C. Musco and K. Sheth, *Sublinear Time Low-Rank Approximation of Hankel
Matrices*, [arXiv:2511.21418](https://arxiv.org/abs/2511.21418), SODA
2026. Those works give broad \(O(\log n\log(1/\varepsilon))\) upper
bounds and explicitly leave a lower-bound gap. The present proof uses one
specific sampled \(\operatorname{sech}^3\) Gram family inside the heat
design problem; it does not claim a universal PSD-Hankel lower bound.

Positive exponential-sum approximation by transformed Gaussian quadrature
is studied, for example, by Y. M. Koyama,
*Exponential sum approximations of finite completely monotonic functions*,
[arXiv:2301.08931](https://arxiv.org/abs/2301.08931), and by G. Plonka,
Y. Riebe and A. Cuyt, *Approximation by short exponential sums with
geometric error decay based on Gauss quadrature*,
[arXiv:2606.03855](https://arxiv.org/abs/2606.03855). These support the
general plausibility of logarithmic accuracy costs but do not supply the
coupled fourth-order profile compression or the matching heat-transport
lower bound used here.

A search of these primary sources and their cited lines of work found no
direct statement of the two-sided theorem for enstrophy-constrained
stochastic wall transport. This is a scope assessment, not a priority
determination. The source preprint was still at version 1 when checked on
13 December 2026.
