# Independent numerical and rational tests

## 1. Rational enclosures for the limiting curve

[The bracket checker](bracket.py) gives the following results with 2,048 cells in each calculation.

| $\lambda$ | Lower bound on $C(\lambda)$ | Upper bound |
|---:|---:|---:|
| 1 | 2.235760718 | 2.235761341 |
| 2 | 0.995192357 | 0.995192458 |
| 6 | 0.696215388 | 0.696215406 |

These enclose the limiting coefficient only. They give no finite-loss estimate. The code uses floating-point arithmetic to propose positive rational sample densities and a rational price, then verifies both sides with integers.

For $u=1/(2\rho)$, $w=e^{-u}$, set $s=S(2u)$ and $D=-ds/du$. Sum the positive series of the lattice kernel over the sites first to get
$$
 s=4\sum_{j\ge1,\ j\ {\rm odd}}\frac{w^j}{j(1-w^{2j})},\qquad
 D=4\sum_{j\ge1,\ j\ {\rm odd}}\frac{w^j(1+w^{2j})}{(1-w^{2j})^2}.
$$
Then $G=\rho/s$ and $J=-G'=(uD-s)/s^2$. For the exponential calculation halve the argument into $[0,1]$, sum the positive Taylor series to degree 33 and add twice the first omitted term on the upper side. Take the reciprocal, then square back. All divisions in the enclosures round outwards at scale $10^{33}$. The code checks $w^2\le3/4$. At the first omitted odd power with upper bound $b\le10^{-32}$ the multipliers of all subsequent powers, including that term, are at most eight. Each series tail is therefore at most $32b$.

For the lower bound take the dual minimum $J_\eta(t)$ in Section 1 of the [transition proof](transition.md), using $J$ without a subscript for the derivative above. At nodes $t=j^2/2048^2$ check that the trial $x$ for each positive node satisfies $\eta\ge tJ(x)$. By convexity, $tG(\rho)+\eta\rho$ is bounded below for every positive $\rho$ by the intercept $t(G(x)+xJ(x))$ of that trial's tangent, since its slope is nonnegative. Use zero at $t=0$. The pointwise infimum $J_\eta(t)$ of affine functions of $t$ is concave. The trapezoid sum of the certified lower values is thus a lower integral bound. Multiply by six and subtract $\eta\lambda$.

For the upper bound scale a positive step density based on trial midpoints to fit the mass budget. Round down to integer multiples of $10^{-13}$ and verify the actual total mass. Integrate $t$ exactly on each cell and multiply by the corresponding upper bound for $G$, then sum and multiply by six. Unspent mass can only improve the optimum. See [the replay](bracket.txt).

## 2. Testing the circle reduction

[The numerical test](circle.py) compares 201 direct midpoint sums with the elliptic integral formula using the arithmetic-geometric mean. It also checks the predicted minimum for 1,980 equal lattices with 2 to 12 sites, then searches for values below that minimum in weighted alternatives. These include highly unequal weights, small perturbations and alternating masses. Alternating masses on an even lattice can preserve the value at every midpoint yet move the minima away from those points. Testing the gap interiors is useful here. An early implementation of the kernel lost relative precision in the far tail. Using $2\operatorname{atanh}(e^{-|x|})$ there resolved the discrepancy. The [recorded results](circle.txt) are floating-point diagnostics. The analytic inequality covers all numbers of sites and positive masses.
