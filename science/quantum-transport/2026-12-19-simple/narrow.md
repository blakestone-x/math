# A narrow-line obstruction uniform in the pole center

The [anchored price bound](anchor.md) is strongest near the lead chemical potentials. The following complementary estimate applies at every pole center, including arbitrarily far in either tail. Use reciprocal one-mode transmissions (1) there, one mode per terminal, zero particle and energy currents at each probe, and no extra heat links. Let $n$ be the finite number of probes. The unit of energy is the cold temperature, the hot temperature is two, and the two chemical potentials are zero and $v>0$.

**Proposed upper bound.** At a single simple matrix pole of half-width $b$ and arbitrary center $a$ put
$$
 L_n=\log(2+v)+n\log64+\log4+1/2,\qquad M=(n+2)/2.
$$
Then the gross power satisfies
$$
 \boxed{\displaystyle P\le M\left[\pi b v+
                         \frac{b^2}{4}(\pi+2L_n)^2\right].}         \tag{1}
$$
No heat cap is used. This controls the narrow-line limit even when the background, probe temperatures and probe chemical potentials vary with the linewidth. For $n=2$, the following sufficient exclusions of the direct optimum are checked in [the rational replay](narrow.py).

| Bias range | Upper limit on $b$ |
|---:|---:|
| $0<v\le1$ | 0.022 |
| $0<v\le1.5$ | 0.019 |
| $0<v\le2$ | 0.016 |
| $0<v\le4$ | 0.010 |
| $0<v\le10$ | 0.0048 |

An additional consequence is a uniform two-sided bound on the probe states' energy scales relative to the resonance, independent of every transmission coefficient, provided the probes are connected to the leads.

## 1. Five scalar functions of a state

Write $x=E-a$ and represent each transmission as
$$
 t_{ij}=\frac{k_{ij}x^2+2l_{ij}b x+m_{ij}b^2}{x^2+b^2}.
$$
Then $k,m\ge0$, $l^2\le km$ on each edge. At infinity and at the center the capacities give row sums of $k$ and of $m$ at most one. In particular the sums of these coefficients over unordered edges are at most $M$.

For a logistic random variable $Z$ with survival function $(1+e^z)^{-1}$ define $X_i=\mu_i-a+T_i Z$. Then $f_i(E)=\Pr(X_i>x)$. Use
$$
 r_i=\sqrt{b^2+\mathbb E X_i^2},\qquad
 u_i=\mathbb E\arctan(X_i/b),\qquad
 w_i=\tfrac12\mathbb E\log(1+X_i^2/b^2),
$$
$$
 d_i=\mathbb E X_i=\mu_i-a,\qquad
 e_i=\mathbb E X_i^2/2=\tfrac12 d_i^2+\tfrac{\pi^2}6 T_i^2 .
$$
For a pair write $\Delta d=d_i-d_j$ and likewise for other quantities. Integrating the rational basis functions against differences of survival functions gives the outward particle and centered energy flows from $i$ to $j$,
$$
 J_{ij}=k\Delta d+b(m-k)\Delta u+2b l\Delta w,                       \tag{2}
$$
$$
 H_{ij}=k(\Delta e-b^2\Delta w)+2l b(\Delta d-b\Delta u)+m b^2\Delta w.
                                                                         \tag{3}
$$
Indeed the two basic primitives are $\arctan(x/b)$ for $b/(x^2+b^2)$ and $\tfrac12\log(1+x^2/b^2)$ for $x/(x^2+b^2)$. Integrating a function between the two random thresholds gives the difference of expected primitives. Finite first and second moments justify the calculation. The centered energy current still vanishes at every probe because the particle current does.

## 2. Widely separated radii force an energy direction

First we show
$$
                   \log(r_i/b)-(\log4+1/2)\le w_i\le\log(r_i/b).     \tag{4}
$$
The upper bound follows by Jensen. If $r_i\le2b$ the lower bound is immediate from $w_i\ge0$. Otherwise the density of $X_i$ at $|x|\le r_i/4$ is at most $1/r_i$. Indeed for $T_i\ge r_i/4$ use the maximum logistic density $1/(4T_i)$. For smaller $T_i$ we have $|d_i|/r_i\ge\sqrt{3/4-\pi^2/48}>0.7$. The density is then at most $T_i^{-1}e^{-0.45r_i/T_i}\le1/(0.45e r_i)<1/r_i$. Thus $\Pr(|X_i|<t r_i)\le2t$ for $0<t\le1/4$. Integrating the positive part of $\log(r_i/\sqrt{b^2+X_i^2})$ by its level sets gives at most $\log4+\int_{\log4}^\infty2e^{-s}\,ds$, as required.

Suppose $r_i\ge64 r_j$. The matrix
$$
 \begin{pmatrix}
       \Delta e-b^2\Delta w & b(\Delta d-b\Delta u)\\
       b(\Delta d-b\Delta u) & b^2\Delta w
 \end{pmatrix}
$$
is positive definite. Its first diagonal entry exceeds $0.49 r_i^2$, since $\Delta e=(r_i^2-r_j^2)/2$ and $b^2\Delta w\le b^2\log(r_i/b)\le r_i^2(\log64)/64^2$. The second is at least $b^2(\log16-1/2)>2.2 b^2$ by (4). Finally $|d_i-bu_i|\le|d_i|$ since $x-b\arctan(x/b)$ is odd and 1-Lipschitz and $T_i Z$ is symmetric. Hence the absolute off-diagonal entry is at most $(1+1/64)b r_i$. As $0.49\cdot2.2>(1+1/64)^2$, the determinant is positive. By (3) and nonnegativity of the numerator quadratic, every nonzero edge across this gap sends strictly positive centered energy from the larger to the smaller radius.

Positive power requires a connected component containing both leads, by particle conservation. Discard other components. Order its radii from smallest to largest. A gap of ratio at least 64 between consecutive radii must leave a lead on each side. Otherwise the centered energy balances on the probe-only side would sum to a strict inequality because at least one edge crosses the gap. Thus all consecutive gaps below the smaller lead radius and above the larger lead radius have ratio below 64. In particular
$$
 \frac{\max_i r_i}{\min_i r_i}
 \le64^n\max\{r_H/r_C,r_C/r_H\}\le64^n(2+v).
$$
For the final inequality use the triangle inequality for the vectors with components $b,\mu_i-a,\pi T_i/\sqrt3$, that the lead temperatures differ by a factor two, and both radii exceed one. Together with (4) this gives $|\Delta w|\le L_n$ on every edge of the component. The conclusion controls radii and does not give a separate lower bound on a probe temperature.

## 3. Removing the constant background

On the graph of conductances $k$ assign potentials $p_H=1$, $p_C=0$, harmonic at all probes. Components without a lead can take an arbitrary constant in $[0,1]$. The discrete maximum principle gives $0\le p_i\le1$. Write $G=\sum k_{ij}(p_i-p_j)^2$ for the effective conductance, with unordered sums. By particle balances the hot current is $\sum(p_i-p_j)J_{ij}$. For the first term of (2), symmetry and harmonicity of $p$ give
$$
 \sum k_{ij}(p_i-p_j)(d_i-d_j)=G(d_H-d_C)=-vG.
$$
Use $|\Delta u|\le\pi$ and $|\Delta w|\le L_n$ in the other terms. Since $\sum m_{ij}|p_i-p_j|\le M$, $\sum k_{ij}|p_i-p_j|\le\sqrt{M G}$ and $\sum |l_{ij}||p_i-p_j|\le\sqrt{M G}$ by Cauchy–Schwarz,
$$
                       P\le-v^2G+\pi b v M+
                               b v(\pi+2L_n)\sqrt{M G}.
$$
Completing the square in $v\sqrt G$ proves (1).

The estimate uses only row capacities at the center and at infinity, positivity of each numerator and the two exact balances at every probe. It does not assert sharpness of the coefficient of $b$.
