# Sharp minimax root finding at every finite Hölder smoothness and jet order

For a decreasing concave scalar function with known two-sided slope bounds, a fixed initial error radius, and a uniformly Hölder-smooth inverse near the root, we identify the exact minimax exponent for deterministic algorithms using simultaneous derivative jets.

If a query supplies the value and derivatives through order q≥1 and the inverse smoothness is any finite s>q, put h=q+1, m=ceil(s/h), λ=s−(m−1)h. The optimal worst-case normalized error after n queries is exp(−Θ(p^n)), where p>1 uniquely solves

    h Σ(i=1,...,m−1) p^(−i) + λ p^(−m) = 1.

This gives query complexity log log(1/ε)/log p + O(1). A finite-memory inverse-Hermite method maintains a certified root interval, and an indistinguishability adversary proves the matching lower bound for any deterministic history-dependent algorithm and scalar output.

## Source and scope
[Wang–Chen–Xia, arXiv:2612.46638v1](https://arxiv.org/abs/2612.46638v1), Theorem 4.3 already solves the first-order problem through smoothness 4 and gives unknown-smoothness adaptation in that range. Remark 3.2 expressly restricts their minimax analysis to that range. The new scope is uniform global minimax rates for all finite Hölder orders and higher simultaneous derivative jets, with an explicit known-parameter certificate. Classical local integer-multiplicity characteristic equations and the q+2 infinite-memory local limit are credited to Brent–Winograd–Wolfe and generalized interpolation literature. No stochastic, finite precision, unknown-smoothness, analytic-class, or fractional-programming extension is claimed.

See manuscript.tex and VERIFICATION.md. Priority is provisional, not externally adjudicated.