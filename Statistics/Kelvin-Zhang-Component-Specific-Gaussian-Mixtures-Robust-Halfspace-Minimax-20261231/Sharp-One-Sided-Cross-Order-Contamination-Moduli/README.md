# Sharp one-sided Gaussian mixture moduli across orders

For compact fixed-dimensional Gaussian mixtures with component-specific covariance, the exact latent Wasserstein modulus under density domination (P_H\ge(1-\epsilon)P_G) is (\Theta(\epsilon^{1/\max(p,q)})). For support bounds (i<j):

| Comparison | Mean/joint (q) | Covariance (q) |
|---|---:|---:|
| Singleton vs two | 2 | 2 |
| All others | (2(i+j)-2) | (i+j-1) |

The ordinary collision can be strengthened to pointwise one-sided domination without an extra component, by forcing positive leading moment and exploiting multiplicity-aware zero control and global density-ratio estimates. The singleton–two-component case is exceptional: a global moment-generating-function argument sharpens the ordinary mean/joint fourth-order comparison to second order. These exact moduli force nonadaptation to both unknown mixture order and unknown contamination whenever the cross-order exponent strictly exceeds the oracle order; for singleton truth this holds for every fixed Wasserstein power. Known contamination permits optimal unknown-order robust adaptation from order two onward.

**Scope:** fixed dimension, bounded means and uniformly positive bounded covariances, fixed finite orders and fixed Wasserstein power. No efficient algorithm, live application, full adaptive Pareto curve, or sharper exceptional two-sided fit is asserted. The result is internally independently audited, not externally reviewed.

**Prior:** Haocheng Zhang [2612.49006v1](https://arxiv.org/abs/2612.49006) supplies ordinary sharp unequal-order transport, sign polynomial, collision induction and clean adaptive selector. Yuyang Zhang and Qihuang Zhang [2610.27265v1](https://arxiv.org/abs/2610.27265) already establish ordinary singleton cancellation order; their Gauss–Hermite witness does not supply the positive first unmatched moment used here. [Zhang–Ren 2023](https://doi.org/10.1093/imaiai/iaad045) supplies general adaptation-incompatibility precedent. The [robust halfspace companion](https://github.com/blakestone-x/math/tree/f6977130beb28115c12d882626055a3c30817cc5/Statistics/Kelvin-Zhang-Component-Specific-Gaussian-Mixtures-Robust-Halfspace-Minimax-20261231) supplies deterministic observable moment control. No claim to novelty for these prior mechanisms.

[Manuscript PDF](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md) · [Independent exact checker](verify_exact.py)
