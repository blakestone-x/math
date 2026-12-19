# A finite simple-pole benchmark

The [rotation demonstration](gate_demo.py) uses the exact polynomial form from Section 5 of the [directional filter proof](../2026-12-19-directional-maximum/cost.md) and computes the complex lower spectral factor from the real phase equations. It multiplies amplitudes, retaining the relative phases, at the decimal state. It adjusts the positions of cuts 1, 3, 9, 10 and 11 directly for the four probe moments and heat, choosing those controls by the condition number of the ideal moment derivative. This choice of numerical controls is separate from the existence argument in its Section 4.

| $\ell$ | Degree | Simulated power | Loss | Largest residual |
|---:|---:|---:|---:|---:|
| 10 | 204 | 0.374255282326 | $2.90\cdot10^{-5}$ | $1.83\cdot10^{-14}$ |
| 12 | 240 | 0.374280264059 | $3.98\cdot10^{-6}$ | $1.71\cdot10^{-15}$ |
| 16 | 348 | 0.374284170500 | $7.41\cdot10^{-8}$ | $4.21\cdot10^{-15}$ |

The [recorded results](gate_demo.txt) use double precision on $[-100,100]$, subdividing geometrically about the ideal cuts. The nonlinear solve uses 12 Gauss points per panel and the reported values use 21. The residual is the largest absolute value among the five equations in its Section 4. These are floating-point diagnostics. No finite-degree performance or feasibility guarantee follows from the table.

## A separate check on the repeated-pole construction

[The interpolation check](interpolate.py) treats the nonstandard integral in Section 4 of the [construction](splice.md). It takes $R=17/12$, $a=R/4$, $W=12$, $M=2$, with four widths $R,27/10,5,9$ each used twice and ten compensation terms beyond the constant. These are small test data. Every point of $[R,W]$ has a nearest width on the log axis within a factor $\sqrt2$, so at least one squared ratio in $A_0$ is at most $1/9$ there. This supplies (5) in that section directly.

Write $y=x^2$, $z=t^2$. The numerator of the integrand after clearing the two denominators is $D_0(y)N_0(-z)-N_0(y)D_0(-z)$. The script divides exactly by $y+z$ and integrates the resulting coefficients against $1/N_0(-z)$ in normalized arcsine measure on $[0,W^2]$. For an inverse linear factor the moment is $1/\sqrt{b(b+W^2)}$ at $z+b$. Differentiation in $b$ gives all higher inverse powers. The test widths make all ten required moments rational. A polynomial root count verifies the compensated bound $|H(x)|<1$ for all real $x$ in this example. The [log](interpolate.txt) also records eight independent direct numerical quadratures. This checks the repeated profile before any splice with simple poles.
