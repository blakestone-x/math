# Convex-order extremality and sharp gauge stability

For a convex function on any bounded open convex domain, normalized to infimum zero and mean one, the law of a normalized Minkowski gauge is least in convex order. Equality at any interior stop-loss threshold determines the function exactly: all minimizers are gauges with a unique apex in the closure of the domain. Nonconstant affine equality occurs precisely for pyramids.

The paper also gives explicit quantitative stability: writing b=(n+1)/n and δ for the normalized L1 deficit,

- Wasserstein-1 distance from the least law is at most b^(n+1) δ;
- L1 distance to the minimizing-point gauge is at most b^(n+1) δ + 4 sqrt(b^n δ/n).

The square-root exponent is optimal in every dimension, even for distance to the whole family of gauges. The dimension factor is optimal in order for the actual-minimizer-apex bound.

The sharp scalar L1 constant in MO286619 was previously Lean-checked by connoranderson (Left to Solve, PR27424); this paper concerns the stronger law, equality classification and stability.

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)
