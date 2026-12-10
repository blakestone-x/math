# Fathom proof batch 822 · 2026-12-10 UTC

## Erdős–Pach #132: only five of the twenty tree types remain

In the 17-point, 15-strict-hull, single ten-edge diameter-tree case without a second-distance pair between two diameter-isolated vertices, an isosceles trapezoid forces an impossible inequality on its two bases. This excludes eight more canonical tree types after batch 821, leaving only bypass masks 0, 1, 5, 21, and 85. The four nonzero masks require both nonextreme vertices to be rigid doubles; the path mask requires at least one. This is not a closure of the entire case.

[Proof](../Erdos-132-convex-lattice/n17-diameter-cover/two-caps-822/two-caps-tree-exclusions.md) · [exact checker](../Erdos-132-convex-lattice/n17-diameter-cover/two-caps-822/verify-two-caps.cjs) · [independent Python audit](../Erdos-132-convex-lattice/n17-diameter-cover/two-caps-822/audit-trapezoid.py) · [replay](../Erdos-132-convex-lattice/n17-diameter-cover/two-caps-822/replay.txt). Both enumerations agree on the hull maxima for all twenty masks.

## Franel: explicit prime cutoff at every depth and for every multiplier

For each multiplier $a$, the standard rational-root classification holds at depth one for every eligible prime $p\ge(a+2)^{a^2+3}$, and uniformly at every depth for $p\ge(a+2)^{2a^2+3}$. Together with batch 821 this puts all possible exceptions in an explicitly bounded parameter region for each fixed multiplier. The new depth-one ingredient compares an exact alternating binomial convolution with the last outer block and lower-bounds the resulting rate separation by an algebraic-integer norm. Only rational roots are classified in the stated ranges, and no exceptional parameter inside the bounds is asserted to exist.

[Uniform theorem](../Franel-prime-power-rows/odd-exponent-transfer/first-depth-prime-height.md) · [arithmetic regressions](../Franel-prime-power-rows/odd-exponent-transfer/first-depth-prime-height.out). A [separate analytic argument](../Franel-prime-power-rows/odd-exponent-transfer/signed-parent-families.md) gives a smaller depth-one prime threshold for all even multipliers and three infinite odd-multiplier families.

The review branch contains complete proofs and matching native replays. No change was made to main.
