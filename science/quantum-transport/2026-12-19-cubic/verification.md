# Certifying the optimal shape without comparing a grid of filters

The [comparison argument](symmetry.md) proves a useful converse. Any pair of polynomials satisfying the root conditions, the degree bounds and the spectral identity at endpoints $-1,1$ must equal the normalized optimal pair. Indeed compare it to an optimizer, which exists by [compactness](structure.md). The comparison uses only the stated polynomial properties for both pairs. Thus there is no need to bound competing profiles by a numerical search or impose moment normalization a second time.

## Equations

Write $P,D$ monic of degree $n$ and parity $n$, $E$ of degree $n-1$ and the opposite parity, $Q$ even of degree $2\lfloor n/2\rfloor-2$. Set $\Delta=D+iE$ and use $G,J$ of degrees below $n$ and respective parities of $D,E$. Solve

$$
 \begin{aligned}
  P^2+Q^2&=D^2+E^2,\\
  (x^2-1)PQ&=c
  \begin{cases}
  D^2-E^2 & n\text{ even},\\
  2DE & n\text{ odd},
  \end{cases}\\
  Q^2&=2(GD+JE).
 \end{aligned}
$$

The middle equation follows from the spectral identity by parity. The last is the $j=0$ partial fraction identity in [the spectral argument](identity.md), with numerator $G+iJ$. If the root conditions hold, $R_n=\pi [x^{n-1}]J$. The system is square. Terms of the appropriate parity run to degree $2n-2$ in the first and third residuals and at most $2n$ in the second. The leading terms of the first cancel. [system_eq.py](system_eq.py) produces these sparse coefficient equations, with the free coefficients of the unknown vector listed in order $P,Q,D,E,G,J,c$ and increasing powers within each, omitting the fixed monic terms.

## Validated solution

The [box data](boxes.json) contain an integer vector $x$, an integer matrix $A$ and real-root brackets for each order. Use $S=10^{82}$, $T=10^{46}$. Write $z_0=x/S$, $R=A/S$ in this section only, and $F$ for the system. On the closed infinity-norm ball about $z_0$ of radius $T/S$, consider the map $z\mapsto z-RF(z)$.

The [checker](certify.py) evaluates $S^3 F(z_0)$ and $S^2 F'(z_0)$ by integer arithmetic. If $W$ is the largest sum of absolute monomial coefficients in any row and $H=\max(S,\|x\|_\infty+T)$, the row sum of the absolute second derivatives is bounded by $6WH/S$ throughout the ball. This sums over both derivative indices. Every monomial has degree at most three. The proof checks
$$
 \|RF(z_0)\|_\infty<T/(2S),\qquad
 \|e_i^T(I-RF'(z_0))\|_1+\|e_i^TR\|_1\,6WHT/S^2<1/2
$$
with the second inequality evaluated one row at a time, using that row's norm in each summand. Thus the map contracts the ball into itself. The matrix $RF'(z_0)$ is invertible, hence $R$ is invertible. Its fixed point solves the system.

## Signs and causality

Every listed integer $r$ specifies a bracket $[(r-1)10^{-8},(r+1)10^{-8}]$. The checker uses the coefficient uncertainties $T/S$ to verify opposite endpoint signs for all coefficients in the box. The disjoint brackets exhaust the polynomial degree. The $P$ roots are interior to the pass interval, the $Q$ roots exterior, and $Q(0)>0$. The $n-1$ roots of $E$ interlace the $n$ roots of $D$, with positive leading coefficient of $E$. Thus $E/D$ is a sum of simple fractions with positive residues, since $E(r)/D'(r)>0$ at each root of $D$. In the upper half-plane its imaginary part is negative. It cannot equal $i$, so $D+iE$ has no upper or real zero. This verifies the spectral factor condition.

Finally, Machin's formula $\pi=16\arctan(1/5)-4\arctan(1/239)$ and alternating series bound the conversion of $[x^{n-1}]J$ to $R_n$. Candidate generation used [earlier search results](../2026-12-19-resonances/filters.json), moment quadrature and high-precision Newton iteration. No iteration history or accuracy assumption on the approximate inverse enters the certificate.
