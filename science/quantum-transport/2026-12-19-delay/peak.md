# A sharper peak certificate for the one-ppm switch

The [42-pole example](finite.md) admits a tighter comparison without changing any design parameter. In the notation of the [phase analysis](delay.md), the two normalized delay peaks satisfy
$$
 1635.63758465<\sup_x d_-(x)<1635.63758466,
 \qquad
 415.42343668<\sup_x d_+(x)<415.42343669 .
$$
Every power-maximizing profile at its own order that meets the one-ppm target has normalized peak above $2697.15$. The reduction therefore exceeds **39.35%**. This compares the new design with the family of power-optimal shapes, leaving open the smallest possible delay among all shapes meeting the target.

## Exact comparison on the whole real axis

Use the verified disks and moment enclosures of the [finite certificate](finite.py). With $Z=10^{40}$, write each supplied center as $(u+iv)/Z$ for integers $u,v$. For a real argument $z$ before standardization put $y=(Zz)^2$. The delay from a center and its reflected partner with $u>0$ is
$$
 \frac{4Zv(y+u^2+v^2)}{y^2+2(v^2-u^2)y+(u^2+v^2)^2}.
$$
For the single center with $u=0$ use $2Zv/(y+v^2)$. Sum these separately by sign, writing the result as $p(y)/q(y)$ with integer coefficients and strictly positive denominator. The even indices starting at zero belong to $A_-$ because they solve $P-iQ=0$. The odd indices belong to $A_+$. The phase kernel at an upper root $w$ equals $2\operatorname{Im}(1/(z-w))$. Both the center and the true root have imaginary part above $10^{-3}$ and differ by less than $10^{-32}$, so the total absolute kernel error on either branch is below
$$
 E=42\cdot10^6\cdot10^{-32}.
$$
The normalization multiplies each delay by $b=\sqrt{3M_2/M_0}$. The [sharper checker](peak.py) verifies $b_-<b<b_+$ with $b_-=1.00104800152449$ and $b_+=1.00104800152451$.

To prove an upper bound $U$ on the normalized peak, the checker proves positivity of
$$
 (U/b_+-E)q(y)-p(y)
$$
for $y\ge0$. Clear the positive scalar denominator, obtaining coefficients $c_j$ of a degree-$d$ polynomial. Substitute $y=Z^2t/(1-t)$ and multiply by $d!(1-t)^d$. Its Bernstein coefficients on $[0,1]$ are $c_j Z^{2j}j!(d-j)!$. If every coefficient is positive the polynomial is positive. Otherwise subdivide at the midpoint by repeated adjacent averaging, keeping the first and last entries at each averaging level for the two new coefficient arrays. This follows by expanding the Bernstein basis on each half, or by the de Casteljau identity. Multiplication of both new arrays by $2^d$ keeps all entries integral. The tests terminate with 28 and 25 positive subintervals on the two branches. To certify lower bounds evaluate $b_-(p/q-E)$ at unscaled arguments $z=1.00104183731$ and $z=1.00097567545$ respectively.

## An improved all-order bound

Keep the notation of Section 3 of the [finite example](finite.md). Retaining the first two terms of $\vartheta_3$ gives
$$
 m\le\frac{16q_0}{[(1-q_0^2)(1+2q_0)]^4}.
$$
The bound increases for $0<q_0<1/6$ since $q_0/(1+2q_0)^4$ increases there. Also $\kappa^2=16m^2(1-m)/(2-m)^4$ increases for $0<m\le1/2$ by differentiation. The checker verifies $\kappa<K=0.000606786$ at the largest allowed nome bound, hence at every $n\ge21$.

Put $\chi=\sqrt{1-\kappa/u}$ and use the integrals $I,\mathcal B,A$ of the [real-axis estimates](../2026-12-19-geometry/roots.md). The period relation and $2\chi\le1+\chi$ give
$$
 \int_\kappa^1\frac{A(u)}{u(1+\chi)}\,du
 \le\frac12\int_\kappa^1\frac{A(u)}{u\chi}\,du
 =\tfrac12(n-1)\mathcal B.
$$
The elliptic factor in the integrals for $I(1)$ and $\mathcal B$ lies between $\pi/2$ and $\pi/(2\sqrt{1-\kappa^2})$. The remaining weights integrate to $\pi/4$ and $\pi/2$, respectively. Thus $I(1)\ge\tfrac12\sqrt{1-\kappa^2}\,\mathcal B$. In identity (10) of those estimates, the contribution to $\pi/2-\gamma$ beyond the first integral is at most
$$
 \frac{\kappa}{\pi}(1-\sqrt{1-\kappa^2})
 \int_\kappa^1\frac{A(u)}{u\chi}\,du
 \le\frac{\kappa}{\pi}\int_\kappa^1\frac{uA(u)}{\chi}\,du
 \le\kappa .
$$
Here $1-\sqrt{1-\kappa^2}\le\kappa^2\le u^2$, $uA(u)\le(\pi/2)u(1+\log(1/u))\le\pi/2$, and $1/\chi\le1/\sqrt{u-\kappa}$. The first integral costs at most $\kappa(2+\log(1/\kappa))$. Hence $0<\pi/2-\gamma<11K$, using $\log(1/K)<8$ and the monotonicity of $\kappa(3+\log(1/\kappa))$. At $x=1$ the minimum possible largest delay is therefore at least
$$
 \frac{1-(11K)^2/2+2(1-10^{-6})/\pi}{K}>2697.15 .
$$
The [integer output](peak.txt) records the checks. Run `python3 -B peak.py` in this directory with the sibling elliptic calculator available.

## Independent numerical replay

The separate [mpmath check](lag_check.py) reads only the integer [witness](witness.json). It integrates both moments directly on the real line by folding the exterior through inversion. The 48- and 80-node Gauss rules on each panel agreed within $7\times10^{-61}$ in this run. It computes the polynomial roots without the stored centers as seeds, solves separately for all numerical stationary points in $z^2$, differentiates the four-port matrix and compares its proper delays to the scalar phase kernels.

For the power-optimal comparison it evaluates the elliptic power expression using complete integrals, and differentiates the Cauchy integral at one independently. In particular at order 21 the direct edge evaluation gives approximately $2697.19150044$. This is a value at one energy. The numerical calculation alone does not certify the supremum. Run `python3 -B lag_check.py` with mpmath for the [numerical output](lag_check.txt).
