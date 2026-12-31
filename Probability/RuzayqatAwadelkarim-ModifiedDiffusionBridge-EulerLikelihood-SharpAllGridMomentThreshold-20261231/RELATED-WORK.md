# Related source and exact scope

Hamza Ruzayqat and Elsiddig Awadelkarim, *Stochastic differential equations with coupled boundary conditions: solution paths, conditioned laws and their simulation*, [arXiv:2612.48303v1](https://arxiv.org/abs/2612.48303v1), Section 5.4 and Proposition 5.6 (continuous-time obstruction and an MDB discrete-grid sufficient divergence example), and Section 5.5 (Euler-transition quotient weights). The present claim is the exact scalar covariance contrast threshold for **all finite uniform grids** for the explicit quotient of Euler densities by the standard MDB proposal, with divergence on every sufficiently fine grid beyond threshold. No continuous-time likelihood or left-point weight threshold is claimed; no generic matrix necessity or uniform moment bound is asserted.

Classical antecedents: Durham–Gallant (2002), standard modified diffusion bridge, and Whitaker–Golightly–Boys–Sherlock (2017), [DOI 10.1007/s11222-016-9660-3](https://doi.org/10.1007/s11222-016-9660-3), §2.2.

The exact arithmetic diagnostic (python check_grid_sign.py) compares the linear recurrence with exhaustive extreme precision tuples via exact principal minors on 1,344 rational parameter grids (including 16 singular actions). The proof is analytic and does not depend on the diagnostic.
