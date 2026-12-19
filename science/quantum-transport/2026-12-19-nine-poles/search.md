# How the nine-pole design was found

This is exploratory numerical work. The [recorded search](search.txt) uses deterministic starts in a nonconvex problem.

## Four initial two-port filters

The [ideal directional solution](../2026-12-19-directional-heat/directional.md) has thirteen constant routing regions. Reproducing every transition at high precision was expensive in the [earlier repeated-pole construction](../2026-12-19-repeated-poles/demo.md). The narrow pairs of reversals near $x=-5.2$ and $x=-2.5$ and the far positive tail have a small price-weighted cost. We kept only the central changes for initialization.

Use words in output order $H,A,B,C$ naming the input for each output. Start at BCHA. The three swaps $AB,HB,AC$ give BHCA, CHBA and CABH. The remaining important excursion to CBAH and back is a band on $AB$. The four digits of a seed specify the individual determinant degrees of these four filters. They add to the total.

For each of the first three swaps form polynomials
$$
               X(x)=\prod_j(x-c-s_j),\qquad
               Y(x)=\prod_j(x-c+s_j)
$$
with geometrically spaced $s_j$. Use $(c,\min s_j,\max s_j)$ equal to $(0,0.1,9)$, $(0.29,0.3,8)$ and $(0.8,0.28,8)$, respectively. A single-point sequence uses the minimum. The fourth factor is initialized from
$$
 X(x)=\prod_{j=1}^n \left(x-3.35-2.08\cdot0.83\cos\frac{(j-1/2)\pi}{n}\right),
 \qquad Y(x)=2.08^n\,0.6^{n-1}.
$$
The two-row numerator has first row $(X,Y)$ and second row $(-Y,X)$. Divide by the stable spectral factor of $X^2+Y^2$. Its constant eigenvectors $(1,\pm\mathrm i)/\sqrt2$ give scalar allpasses. Each root of $X+\mathrm iY$ provides the corresponding lower-half-plane pole directly or by conjugation. Absorb constant rotations into the background, transporting earlier rank-one vectors through later rotations. This yields the starting form (1) in [the device proof](design.md).

## Optimization and rounding

The [search script](search.py) and [adjoint kernel](gate.cpp) vary all pole positions, positive widths, complex four-dimensional lines and the background unitary. The final factors generally mix **all four** channels. Positive widths use exponentials, vectors are normalized, and the background uses a Cayley transform.

During optimization the energy coordinate tracks the bias, $x=E-2v$. A short L-BFGS-B run first maximizes the ideal price-weighted objective at the ideal state. The subsequent runs solve the two balances of each probe and the heat equality by a five-dimensional Newton iteration at each circuit trial. If $F(y,s)=0$ denotes these equations with circuit parameters $s$, a row multiplier $\lambda$ from
$$
                         \lambda F_y=-P_y
$$
gives the constrained gradient $P_s+\lambda F_s$. Reverse differentiation through the rank-one matrix product computes this gradient at nearly the cost of a few forward evaluations. The quadrature uses Gauss–Legendre nodes on a fixed piecewise grid. Increasing the number of nodes checks the candidates.

| Determinant degree | Seed | Numerical power before final rounding |
|--:|:--|--:|
| 7 | 2221 | 0.36472315 |
| 8 | 3221 | 0.36841056 |
| 9 | 3222 | 0.37043180 |
| 10 | 3322 | 0.37161544 |
| 11 | 3332 | 0.37234102 |
| 13 | 4333 | 0.37283931 |

Other degree-eight starts in the log stop below 0.368411. Among degree-nine starts some fall short of the reciprocal optimum and some exceed it. These comparisons do not exclude a better solution at any degree.

For the three delivered examples, choose the phase and scale of each vector so its largest component is one. Round the centers, widths, vectors and the background Cayley coordinates to thousandths. Normalization in (1) and skew-Hermitian symmetry preserve exact unitarity. Solve for the state again, then freeze the resulting energy origin. Recompute the inverse Jacobian for varying bias at this **fixed** energy origin. The rounded data files define the physical designs. This rounding procedure does not certify a full box of component tolerances around the resulting circuit.

The [reproduction guide](README.md) uses fast floating-point optimizations for exploration only. Other compiler flags and platforms can follow different local paths, changing even the final rounded parameters. The integer checkers require no optimizer or search library.
