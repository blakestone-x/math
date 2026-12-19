# Eight finite one-location engines

Use temperatures 2 and 1 and heat $q=0.75$. The two probes have free but finite mode counts. Put a constant full contact swap between the hot lead and probe $A$, and another between the cold lead and $B$. For power $p$ and bias $V$, set $I=p/V$ and choose the [exact contact states](affine.md) of Section 4. Each of the $k$ remaining modes on each probe forms one internal pair. All pairs have the same transmission shape multiplied by the same weight $0<w<1$,
$$
 K_n(E;s,\Gamma)=\left(\frac{\Gamma^2}{(E-s)^2+\Gamma^2}\right)^n,\qquad
 T_{AB}^{\rm pair}= w K_n.
$$
The center $s$ is shared across all pairs in a row. It lies within $10^{-8}$ of the listed value for the first five rows, within $10^{-9}$ for the last three. All other table entries are exact.

| Power | Bias | Order $n$ | $\Gamma$ | Center estimate | Pairs $k$ |
|---:|---:|---:|---:|---:|---:|
| .22 | 2 | 1 | .0229 | 6.33933435 | 247 |
| .27 | 3.1 | 1 | .001 | 8.45267722 | 28,800 |
| .29 | 4.84 | 1 | .000015 | 12.46390566 | 28,250,000 |
| .295 | 6.386 | 1 | .000000589 | 16.20751053 | 7,400,000,000 |
| .22 | 2.07 | 2 | .5 | 6.78565092 | 22 |
| .27 | 3.33 | 4 | .5 | 9.155132913 | 175 |
| .29 | 5.25 | 4 | .203 | 13.528940994 | 7,250 |
| .295 | 6.79 | 4 | .108 | 17.235664821 | 141,000 |

## Circuit and exact feasibility

Put $x=E-s$ and let $A(x)$ be a monic polynomial with
$A A^\#=(x^2+\Gamma^2)^n-w\Gamma^{2n}$, where $\#$ conjugates coefficients. Such a choice exists by strict positivity on the real axis and pairing conjugate roots. Each channel pair uses the symmetric block
$$
 \frac{1}{(x+i\Gamma)^n}
 \begin{pmatrix}
 A(x)&i\sqrt{w}\Gamma^n\\
 i\sqrt{w}\Gamma^n&A^\#(x)
 \end{pmatrix}.
$$
It is unitary on the real axis by multiplication and contractive above it by the maximum principle for matrix elements against fixed unit vectors. Its determinant is $((x-i\Gamma)/(x+i\Gamma))^n$. Thus each full engine has $k+1$ modes on each probe, **one distinct pole** and determinant degree $nk$.

At a proposed center define
$$
 (J,L)(s)=\int_{\mathbb R} (1,E-q/I) (f_A-f_B) K_n(E;s,\Gamma)\,dE .
$$
The [checker](poles.py) verifies $L(s_-)<0<L(s_+)$ at the endpoints of each center bracket and
$J(s_-)-\Gamma(s_+-s_-)>I/k$. In fact $|J'|\le\Gamma$: translate the integration variable with the center. Then $|f_A'-f_B'|\le1/4$ by the common sign and temperatures above one, and $\int K_n\le\pi\Gamma$. Choose a zero $s$ of $L$ in the bracket by continuity. With $w=I/(kJ(s))$, all weights are strictly interior and the internal moments are exactly $(I,q)$. Thus both probe balances are exact. The tabulated centers themselves are only estimates.

## Integration certificate

Allow $10^{-20}$ absolute error per scalar integral. On the omitted tails $|E|>164$, both absolute integrands are bounded by $2(|E|+18)e^{-(|E|-7)/2}$, using complements on the left, $1<T_B<T_A<2$ and the chemical potentials in $[-1,7]$. The integral of this bound over both tails is below $10^{-29}$.

On a panel of center $x_0$ and half-width $a$ use a disk of radius
$$
 R=\min\{2,\tfrac12\sqrt{(x_0-s)^2+\Gamma^2}\}.
$$
Both complex pole factors stay at least half their central distances away, so $|K_n|\le4^n\le256$. The Fermi functions have magnitude below 2 by minimizing $|1+re^{i\theta}|$ over $r\ge0$ with $|\theta|\le2$. Each analytic integrand has modulus at most $4\cdot256\cdot200$. On the real panel $a/R\le1/48$ by the mesh. In particular the left-to-center displacement is $a$ and the initial step choice gives $a\le 1/26$ and $104a$ at most the pole distance at the left endpoint. Reducing the step for the last panel only helps.

Use degree-20 interpolatory quadrature at 21 equispaced points. Each weight on $[-1,1]$ is computed by integrating its Lagrange polynomial as an exact fraction, then converting to a decimal. The absolute weight sum is below 2000. Apply polynomial exactness to the degree-20 Taylor approximation at the center of each disk. With the sum of half-widths 164 the total quadrature error is bounded by
$$
 164\cdot2002\cdot4\cdot256\cdot200\cdot48^{-21}/(1-1/48)
 <4\cdot10^{-25}.
$$

The code uses Python Decimal with 64 significant digits and nearest rounding, including correctly rounded square roots and exponentials. Machin's formula with 60 terms has truncation error below $10^{-80}$ and the computed $\pi$ has error below $10^{-59}$ by summing the absolute operation errors. The contact temperatures and chemical potentials have errors below $10^{-55}$ by direct propagation through the displayed formulas, whose denominators exceed .01 and square root arguments exceed one.

For clarity treat the stored panel endpoints as exact decimals defining the mesh. They join exactly and the last one is 164. Rounding in step selection is immaterial by the slack between the factors 103 and 96 above. The stored center, half-step and nodes are within $10^{-57}$ of their intended values on these panels. At each node the computed logit differs by less than $10^{-50}$, including the errors accumulated when the real exponentials are formed by up to 20 multiplications of the step exponential. This gives absolute occupation error below $10^{-48}$ since the exponentials are positive, there is no exponent range issue and the logistic derivative has magnitude at most one. For the filter, $|(d/dE)\log K_n|\le n/\Gamma<10^7$. The difference $E-s$ is formed with absolute error below $10^{-56}$ and subsequent operations use a sum of squares and at most four powers. This bounds absolute filter error by $10^{-46}$. Even $10^{-42}$ absolute error per unweighted value suffices with the weight sum bound above. Fewer than 210,000 terms enter each sum, with partial sums bounded by $10^9$ from the absolute real integrand bound and weight sums. Weight conversion and accumulation errors are below $10^{-45}$ in total. The output signs and particle margins include the $10^{-20}$ acceptance test before display rounding.

## Search and independent diagnostic

An exploratory differential-evolution search (SciPy, seed 37, no optimality assumption) varied voltage, the fraction of the distance from the internal crossing to the required mean $q/I$, and for higher orders the width. For order one the width was solved from the mean constraint. Candidate parameters were rounded and adjusted before certification. These examples put no lower bound on the best possible mode count at any stated order.

The [audit](audit.py) recomputes the centers and weights by differentiating a digamma expression with mpmath at 54 digits. Write
$$
 Z=\psi\left(\frac12+\frac{\Gamma+i(s-\mu_A)}{2\pi T_A}\right)
   -\psi\left(\frac12+\frac{\Gamma+i(s-\mu_B)}{2\pi T_B}\right).
$$
For order one the diagnostic uses $J=-\Gamma\operatorname{Im}Z$ and energy moment $sJ+\Gamma^2(\operatorname{Re}Z+\log(T_A/T_B))$. For higher orders it applies $K_{n+1}=K_n-\Gamma\partial_\Gamma K_n/(2n)$. This is a numerical cross-check. The proof uses only the real integrals in the preceding section.
