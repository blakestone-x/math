# A dimension threshold for optimal stochastic heat flow · 12 December 2026

[Manuscript](../stochastic-wall-transport/dimension/Dimension.pdf) · [Proof source](../stochastic-wall-transport/dimension/Dimension.tex) · [Reproduction and transcripts](../stochastic-wall-transport/dimension/README.md) · [Prior art](../stochastic-wall-transport/dimension/prior-art.md)

**Status.** Proposed computer-assisted theorem in a specified elliptic model. Several exact implementations and adversarial checks agree. No external review or proof-assistant verification. Priority remains uncertain.

## What changes

For [prescribed random stirring](Stochastic-heat-2026-12-12.md), the optimization can be reduced to vertical profiles with an energy cost depending only on the squared horizontal frequency. Fix a slab of height one and period $2\pi$ in every horizontal direction. Count height in dimension $d$. The maximum normalized heat flux $N_d(B)$ at cost $B^2$ is continuous in $B$. Extra coordinates allow more squared lengths of integer wavevectors. By the four-square theorem, no new squared lengths appear after dimension five.

The first extra horizontal direction makes no difference for $0<B\le\sqrt{10}$. The two- and three-dimensional optima both use squared length 25. By $B=13.29$ the mixture of squared lengths 25 and 26 beats a rigorous upper bound for every planar design. For the infimum $\beta_*$ of positive budgets with $N_3>N_2$ this gives

$$
\sqrt{10}\le\beta_*<13.29,\qquad N_2(\beta_*)=N_3(\beta_*).
$$

The strict endpoint follows by continuity. Four comparisons are particularly easy to reproduce. Each lower bound in the last column exceeds the upper bound in its row. The first row uses the separate implementation with a different dual weight.

| Budget | Dimensions | Upper bound in smaller dimension | Lower bound in larger dimension |
|---:|---|---:|---:|
| 13.29 | 2 to 3 | 1.775781930664 | 1.775781940576 |
| 14 | 2 to 3 | 1.834571 | 1.834683 |
| 8 | 3 to 4 | 1.359067 | 1.359298 |
| 4 | 4 to 5 | 1.107090 | 1.107099 |

At budgets 100 and 1000 the respective gaps from dimension 2 to 3 are at least 0.006012 and 0.057432. The new bounds refine the [earlier enclosures](../transport-extensions/finite/README.md). At sufficiently small positive budgets, up to 1/20, the hierarchy is $N_2=N_3<N_4<N_5=N_6=\dots$. These comparisons apply to fixed periods and fixed total cost. They make no empirical prediction about a coupled physical fluid.

## Critical steps and failure analysis

- The clamped linear spectrum also appears in plate buckling. A sine-series test with two derivative constraints and a separate determinant calculation agree. The positive-budget step controls the nonlinear weight in the first variation.
- Squared length 20 looks competitive in a linear search. It can never win since every clamped unit profile has integrated squared curvature greater than 500. Using 25 strictly lowers the same profile's cost. A comparison with the quotient at 160 and a spectral gap on symmetric profiles extend the common optimum to $\sqrt{10}$.
- Treating every positive real wavelength as admissible loses the arithmetic distinction. Separate the primal and dual frequency sets. The dual function may come from an inadmissible design if it passes the form tests on all allowed frequencies. The residual estimate for cubic Hermite interpolation is essential. Testing just the spline matrix could miss a negative direction.
- The computational lower bounds use smooth approximation of clamped splines. The upper checks reduce the infinite frequency tail analytically and keep rounding errors in a known direction. Separate upper and lower programs reproduced separation at 13.29. Independent interpolation, quadrature and elimination verified the other examples. No finite scan alone proves the continuum claims.

## Next proof obligations

1. Continue the single-radius optimum at 25 by interval Newton estimates for its normalized clamped fourth-order equation. Use the reflection symmetry and the derivative of its weighted quotient to eliminate potential competitors over budget intervals. The numerical crossing of 26 near 13.28457 is a search target only. Exclude an earlier crossing and establish transversality before claiming a threshold.
2. Resolve dimension 3 versus 4 at budgets 100 and 1000. Restrict the dual to sums of two squares. The currently certified intervals overlap. Do not infer monotonicity of the difference from sampled gaps.
3. Compare the dimension dependence here with the [bounded correction](Heat-correction-2026-12-12.md) and the [two-way comparison](../stochastic-wall-transport/paper/Splicing.pdf). Reconcile their variables before comparing constants. A finite-budget separation does not imply distinct limiting constants.
