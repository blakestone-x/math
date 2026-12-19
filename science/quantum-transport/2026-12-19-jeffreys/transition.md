# A finite-voltage bypass before matched heat

Take $T_H=2$, $T_C=1$. Write $p_\infty(q)$ for the zero-charge scalar root of [the frontier equation](frontier.md), continued away from small heat. At
$$
 q=1.066,\qquad V=3.11
$$
there is a finite reciprocal realization, with individually balanced probes, of
$$
 p=0.37273030>0.37273019>p_\infty(q).
$$
This heat is below the direct maximum-power operating heat $1.520925\ldots$. The same strict gain holds against the infinite-bias curve under the cap $q\le1.066$. The witness exploits a direct interval together with separate contacts. The gain certified here is small because the chosen heat is near the apparent onset. No finite resource bound is claimed.

## 1. The reference curve

With $M=\pi^2/3$, the [affine comparison](contact.md) gives $J(u)\le u((1-2u/M)^{-1/2}-1)$. For $0<q\le1.066$ put
$$
 R(q,p)=q/2-p-2J(q/4)-J(p-q).
$$
It is strictly decreasing in $p$ since $J'>-1$. We have $R(q,q/2)<0$ and $R(q,0.33 q)>0$. For the latter, divide the two affine cost bounds by $q$ and evaluate their increasing ratios at $1.066$. Their sum is less than $0.17$. The [certificate](transition.py) gives $A_0'(0.20)>0.269$ and $A_0'(-0.30)<-0.760$. Thus $t_H=J'(q/4)<0.20$ and $t_C=J'(p_\infty(q)-q)>-0.30$. In particular
$$
 p_\infty'(q)=\frac{1-t_H+2t_C}{2(1+t_C)}>0 .
$$
At $q=1.066$ use the supporting slopes $t=0.19727761$, $s=-0.28238690$. The checker gives
$$
 q/2-p_0-(t q/2-2A_0(t))-(s(p_0-q)-A_0(s))<-2\cdot10^{-9},
 \qquad p_0=0.37273019.
$$
Each parenthesis is a lower bound on the corresponding contact cost. This proves the strict upper bound on the reference.

## 2. A finite-bias witness

On the direct swap interval use $y=x_C-x_H$ with $x_H=V+y$, $x_C=V+2y$, $dE=2\,dy$. Its endpoints are
$$
 l=0.33603923920853,\qquad h=3.61623630635806 .
$$
Write $i_0,q_0,c_0$ for the particle flow, hot heat and entropy from this interval. They are the integrals over $[l,h]$ of
$$
 (2,4(V+y),2y)(F(V+y)-F(V+2y)).
$$
Use the two separate contacts everywhere else. At each lead use its own coordinate $x$, transmission one and the logit $z=x+\ell$ maximizing $H(x,t x+d)$ from the frontier paper.

| Lead | $t$ | $d$ |
|---|---:|---:|
| Hot | $0.158659936424712$ | $0.111588039510727$ |
| Cold | $-0.259782788154070$ | $-0.177791084282943$ |

Let $(n_i,u_i,c_i)$ be the integrals of $(1,x,\ell)(F(x)-F(z))$ in the lead coordinate outside the direct interval. The checker gives each component error below $2\cdot10^{-11}$ against the following targets:
$$
 (n_H,u_H)=((p/V-i_0)/2,(q-q_0)/4),\qquad
 (n_C,u_C)=(-p/V+i_0,p-q+q_0-Vi_0).
$$
It gives $q/2-p-c_0-2c_H-c_C>3.5\cdot10^{-7}$.

On each contact, correct the two moments by adding constants to the contacted occupation on $[-1.5,-0.5]$ and $[0.5,1.5]$. Both have length one and their means are $-1,1$. The absolute corrections needed are at most $2\cdot10^{-11}$. On these intervals $|z|\le1.5+0.3(1.5)+0.2=2.15$ before correction, so the corrected occupations remain between $0.05$ and $0.95$. The absolute derivative of the entropy density with respect to that occupation is below 25 there along the correction, from $|z-x|+1/[F(z)(1-F(z))]$. The total cost increase is at most $3\cdot10^{-9}$. This leaves a strict entropy reserve with all four prescribed moments exact.

To pass from profiles to finite actions, use the following preparation before the [contact completion](../2026-12-19-contacts/contact.md). Select two separated compact intervals of nonzero strict current sign for each lead away from the direct interval and the corrections. On those intervals lower transmission to $1-\delta$ while replacing the occupation $F(z)$ by $F(x)-(F(x)-F(z))/(1-\delta)$. For sufficiently small $\delta>0$ these remain interior, keep both moments unchanged and preserve strict reserve by continuity. Their transmission controls now give two independent moment columns per lead. Truncation, fine affine cell approximation, restoration by the four controls, and internal completion proceed as in Section 4 of [the frontier proof](frontier.md). Keep the direct interval fixed. It contributes zero total particle and energy moments to the sum over leads, so the contact balances and reserve have the required form. The same four controls also permit the distinct-state and passive rational versions there.

## 3. Error bounds for transition.py

Run **python3 -B transition.py** with assertions enabled. It uses only the Python standard library. The full-line integrals use a rapidly converging trapezoidal rule. Finite bands use an interpolatory rule with rational weights. A tolerance $10^{-14}$ per integral suffices.

### Analytic strip

The following bounds apply for real $|t|\le0.30$, $|d|\le0.20$. At a real base point $x_0$ let $\ell_0$ solve
$$
 G(\ell,x)=\ell+(1-F(x))(e^\ell-1)+F(x)(1-e^{-\ell})-tx-d=0.
$$
Set $m=(1-F(x_0))e^{\ell_0}+F(x_0)e^{-\ell_0}$, so $D=1+m=G_\ell(\ell_0,x_0)$. For $|x-x_0|\le0.1$ the two factors $F,1-F$ are bounded by $1/\cos(0.1)<1.006$. Their logarithmic derivatives satisfy the same bound. Thus the factors change by at most $e^{0.101}-1<0.107$ relative to their real values. We get $|G(\ell_0,x)|/D\le0.107+0.03=0.137$. For $|\ell-\ell_0|\le0.30$ one has $|1-G_\ell(\ell,x)/D|\le e^{0.401}-1<0.494$. The map $\ell\mapsto\ell-G(\ell,x)/D$ is a contraction preserving that disk. Hence the root is analytic throughout the strip $|\operatorname{Im}x|\le0.1$ by local uniform convergence and uniqueness along the real axis.

There $|\ell|\le0.30|\operatorname{Re}x|+0.50$, $|\operatorname{Im}(x+\ell)|\le0.4$ and $|F(x)-F(x+\ell)|\le4e^{-0.7|\operatorname{Re}x|}$ by the exponential tails, using complements on the left. Every whole-line integrand in the code is bounded by $10(1+|\operatorname{Re}x|)e^{-0.7|\operatorname{Re}x|}$.

### Quadrature

With mesh $0.01$, each infinite trapezoidal error is at most $140/(e^{20\pi}-1)$. Indeed the Fourier transform at angular frequency $\xi$ is bounded by $70e^{-0.1|\xi|}$ by contour shifting, and summing at the nonzero mesh harmonics gives the bound by periodization. Truncation to $[-64,64]$ costs below $10^{-16}$ by the decreasing envelope.

On each finite panel of half-width at most $0.01$, the program integrates the degree-20 interpolant at 21 equispaced points. On the complex disk of radius $0.1$ about its center each integrand is bounded by 100, by the strip estimates or directly for the elementary direct terms. The degree-20 Taylor remainder is at most $100(0.1)^{21}/0.9$. The computed sum of absolute quadrature weights on $[-1,1]$ is less than 2000. Polynomial exactness bounds the error by the remainder times $(2000+2)$ times the sum of panel half-widths, below $10^{-15}$.

### Rounding

Python Decimal uses 46 significant digits with nearest rounding, including correctly rounded exponentials. The weights are formed as exact fractions before conversion. All stored nodes differ from their intended values by less than $10^{-40}$ from the displayed operations on magnitudes at most 100. For the implicit root, the program checks the real residual at the stored iterate and $|\ell|\le21$. To bound rounding, the ratios $1/(1+e^x)$ and $e^x/(1+e^x)$ use only positive additions, products and divisions, so each has relative error below $10^{-43}$ at the stored node. After multiplication by $e^{\pm\ell}$, each absolute error is below $10^{-33}$. This allows $10^{-31}$ total roundoff in the residual. All exponents are in $[-86,86]$. The checked residual and $G_\ell\ge1$ on the real line imply root error below $2\cdot10^{-29}$ at the stored node. The resulting integrand errors are below $10^{-24}$, including node errors by the strip bound and Cauchy estimates. There are under $10^5$ accumulation operations per scalar quadrature sum, with summands below $10^6$ and partial sums below $10^{11}$. Accumulation and weight rounding contribute less than $10^{-25}$, and propagation of integrand errors contributes less than $10^{-19}$. The tolerances above cover these errors.
