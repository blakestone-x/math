# An explicit global stability estimate for the dodecagon

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**[Complete paper, PDF](../FourierZeros-GlobalComparison-20270101/manuscript/review.pdf)** · [LaTeX and figure sources](../FourierZeros-GlobalComparison-20270101/manuscript/README.md) · Includes the quantitative stability estimate and the prerequisite arguments.

**Proposed theorem.** Let $K$ be an origin-symmetric convex body of area $\pi$ in the plane, and let $P$ be a regular dodecagon of area $\pi$ centered at zero. With $\kappa$ the first real Fourier zero distance in angular frequency units, put $k=\kappa(P)$ and $h_K=\min_{\alpha} d_H(K,R_\alpha P)$, using Hausdorff distance and rotations. Then

$$
k-\kappa(K)\ \ge\ \min\left(4.2\cdot10^{-10},\ 1.2\cdot10^{-8} h_K^2\right).
$$

The bound is strict for $h_K>0$. In particular if the loss is less than $4.2\cdot10^{-10}$ then

$$
h_K\le\sqrt{\frac{k-\kappa(K)}{1.2\cdot10^{-8}}}.
$$

This is a quantitative version of the [proposed global comparison](../FourierZeros-GlobalComparison-20270101/README.md) for [Open Problem 1.6 of Georgiev et al.](https://arxiv.org/abs/2609.10517v2). It uses that proof's interval estimates and the new [margin checks](stability.py). Neither the [earlier local stability theorem](../FourierZeros-Dodecagon-LocalStability-20270101/README.md) nor an unknown neighborhood radius is needed. Taking closures gives the version for bounded open convex sets.

## 1. Retaining localization for near-maximizers

Write $\delta=k-\kappa(K)\ge0$ by the global comparison. We need consider only $0\le\delta\le \delta_0=4.2\cdot10^{-10}$. Let $k_0=k-\delta_0$ and use $T_K$ as in that proof, normalized by $\pi$. The transform is nonnegative on the disk of radius $k-\delta$. The section argument of [global localization](../FourierZeros-GlobalLocalization-20270101/README.md) gives $R_K\le2\pi/k_0<1.64$ for the circumradius. Consequently

$$
T_K(k,\phi)\ge -1.64\delta\ge -7\cdot10^{-10}
$$

because the absolute frequency derivative is at most $R_K$. Denote the positive shift $7\cdot10^{-10}$ by $\epsilon$.

We specify why the earlier estimates, with their original constants, apply when $T_K(k,\phi)$ is replaced by $T_K(k,\phi)+\epsilon$.

1. In the initial covariance reduction the eccentricity parameter is at most $4\pi/(k_0\sqrt3)<1.9$. The two test vectors used to exclude the interval $[1.2,1.9]$ have length below $k_0$ after pullback, by the same convex endpoint test with $k_0$ in place of $k$. The two tests therefore need no shift. All remaining scalar calculations are at the **original** $k$.
2. Use $T+\epsilon$ in place of the angular mean $T$. The other Fourier coefficients are unchanged. In the first localization step, $2J_1(k)/k+\epsilon<0$. Thus $T+\epsilon\le E P_0(Y)(Y-1)^2$ just as before, and the determinant, variance and interpolation iterations are unchanged.
3. For [the refinement](../FourierZeros-GlobalLocalization-20270101/refinement.md), replace the mean function $F_0(y)+\lambda(1-y)$ by $F_0(y)+\lambda(1-y)+\epsilon$. Only its constant coefficient changes. On both $0\le1-1/M\le.004$ and the later interval ending at $.001$, the new constant is below $-1.318\cdot10^{-6}$. In particular the bounds on the mean in both iterations remain valid for $T+\epsilon$.
4. Apply the first [sixth moment cover](../FourierZeros-SixthMoment-20270101/README.md) with lower bound zero for the shifted transform. The mean update is the same one from the refinement. No other update uses the constant term except through the mean bound, its nonnegativity and the angular estimates. This gives all the absolute inputs of Section 1 of the global comparison, with $T+\epsilon$ in place of $T$.

The [new checks](results.txt) give strict enclosures for these transfers. The argument uses positive slack in the earlier inequalities. Applying an exact optimality result to a nearby body without checking this slack would not justify these inputs.

## 2. A smaller shift and the loss on the scale of the moments

We can now improve the derivative bound. As in [the sixth moment proof](../FourierZeros-SixthMoment-20270101/README.md), let $Y=\rho^2$, $v_Y=E(Y-1)^2$, $c=\cos(\theta-\phi)$, $g(y)=\sqrt y\,c\sin(k\sqrt y\,c)$. Write $y_-$ for our lower bound on $Y$, with $y_->.974$. The difference between the frequency derivatives of $K$ and the disk at $k$ is $-E\int_1^Y g(y)\,dy$. We use

$$
v_Y\le\frac{4\cdot.0001076}{(1-.0247)^6},\quad
E g(1)^2=\frac{1-J_0(2k)+J_2(2k)}4,\quad
|g'(y)|\le (1/\sqrt{y_-}+k)/2 .
$$

The disk derivative is $-2J_2(k)/k$. Since $|\partial_t^2 T_K|\le E Y^2/2<1$, Taylor expansion in $Y$ and Cauchy–Schwarz bound the absolute derivative on $[k_0,k]$ by

$$
2J_2(k)/k+\sqrt{v_Y E g(1)^2}+(1/\sqrt{y_-}+k)v_Y/4+\delta_0<.22 .
$$

Thus we may use the smaller constant shift $\tau=.22\delta$ at $k$. The absolute estimates still hold since $\tau\le\epsilon$. In particular $0\le T+\tau\le341\cdot10^{-9}$.

Rotate so $u=\mu_6=|\mu_6|$. Use the notation of [the normalization proof](../FourierZeros-GlobalComparison-20270101/angular.md), in particular

$$
D^2=1-u^2,\quad s=\max(D,|x_1|/b_1,\ldots,|x_4|/b_4),\qquad
(b_1,\ldots,b_5)=(.0005,.002,.003,.005,.0106).
$$

For this $s$, $|x_j|\le b_js$ holds through $j=5$ by the phase estimate there. If $s=0$, Fourier inversion gives $K=P$ in these coordinates. We claim that otherwise

$$
\tau>3.6\cdot10^{-10}s^2 . \tag{S1}
$$

Suppose the opposite. Replace $S_0,T$ in the global comparison by $S_0+\tau,T+\tau$. The tests (2) and (3) hold for the shifted transform because they use probability measures and the nonconstant harmonics do not change. The [block inequalities](../FourierZeros-GlobalComparison-20270101/blocks.md) have no shift. Two upper comparisons in [Section 3](../FourierZeros-GlobalComparison-20270101/comparison.md) require attention.

* For the relative bound, the phase cost before rounding up to $84\cdot10^{-9}D^2$ is below $83.624\cdot10^{-9}D^2$. Even after adding $\tau$ this costs less than $84\cdot10^{-9}s^2$. In the inflated-scale argument this fits the charge to $s^2$ in (5), including if $D=0$. Thus the same strict inequalities force $s=D$. From that point onwards the combined cost fits the original charge to $D^2$ in (15).
* For the direct bound, the mean constant at $0\le1-1/M\le.000335$ stays below $-1.3188\cdot10^{-6}$ after adding $.22\delta_0$. Thus (17) and the resulting upper estimate in (16) apply with the shift.

All subsequent identities and inequalities in (18)–(21) concern the shifted normal average or nonconstant coefficients. They are unchanged. The [same interval cover](../FourierZeros-GlobalComparison-20270101/verification.md) would exclude every positive $D$. This proves (S1).


## 3. Comparing the moment scale with Hausdorff distance

Use doubled angles. Move each point $\psi$ of $\mu$ to a nearest multiple of $\pi/3$, choosing either neighbor consistently in case of a tie. Call the resulting probability measure $\nu$ and the mean angular displacement $a$. Since $0\le6\,\mathrm{dist}(\psi,(\pi/3)\mathbb Z)\le\pi$, the chord bound and Cauchy–Schwarz give

$$
a\le\frac{\pi}{12}\mathbb E_\mu |1-e^{6i\psi}|
\le\frac{\pi}{12}\sqrt{2(1-u)}
\le\frac{\pi}{12}\sqrt{2/1.86}\,s=:a_0s .
$$

For $j=1,2,3$ we have $|\nu_j|\le |\mu_j|+ja\le (b_j/a_j+ja_0)s$, with $a_j=1/(4j^2-1)$. Let $\eta_0$ be the maximum of the three multipliers. By periodicity and conjugation $|\nu_j|\le \eta_0s$ for all $j$ not divisible by six. At the multiples of six $\nu$ agrees with the reference.

We bound the low part of $X-X_*$ directly by $2s\sum_{j=1}^5 b_j$. For the tail consider the kernel

$$
L(t)=1-\frac\pi2|\sin(t/2)|-2\sum_{j=1}^5 a_j\cos(jt).
$$

Its Fourier coefficients are zero through order five and equal to $a_{|j|}$ above it. It is $.79$-Lipschitz. Indeed by symmetry we need only bound its derivative on $0<t<\pi$. Write $x=\cos(t/2)$ and use $\sin(jt)=\sqrt{1-x^2}\,U_{2j-1}(x)$, where $U_i$ are Chebyshev polynomials of the second kind. [stability.py](stability.py) encloses the derivative on 512 equal closed intervals in $x$ using the three-term recurrence, with one-sided values at the endpoints. Continuity gives the global Lipschitz bound.

Transport from $\mu$ to $\nu$ therefore costs at most $.79 a$ in the tail. For the comparison from $\nu$ to the reference, only frequencies not divisible by six cost anything. The sum of all tail coefficients is $2\sum_{j\ge6}a_j=1/11$ by telescoping. The sum on multiples of six is $H=1-(\pi/12)\cot(\pi/12)=\max X_*$. Hence

$$
\|X-X_*\|_\infty\le
\left(2\sum_{j=1}^5 b_j+.79a_0+(1/11-H)\eta_0\right)s .
$$

Finally $X,X_*$ have zero mean. For $h=.0247$ subtract the linear term from $(1-X)^{-2}$ and bound the derivative of the remainder by $6h/(1-h)^4$. This gives $|M-M_*|\le 6h\|X-X_*\|_\infty/(1-h)^4$. Both denominators are at least one. Comparing $\rho=M^{-1/2}/(1-X)$ on the same rays yields

$$
h_K\le \|\rho-\rho_*\|_\infty
\le \left(\frac1{(1-h)^2}+\frac{3h}{(1-h)^5}\right)\|X-X_*\|_\infty<.365s
$$

for $s>0$. Since $.22\cdot1.2\cdot10^{-8}\cdot.365^2<3.6\cdot10^{-10}$, (S1) now proves the theorem.

## Verification and scope

Use Python 3.10 or later with assertions enabled. Keep the six preceding geometry folders in their original relative locations. From this directory run

    python -B ../FourierZeros-GlobalComparison-20270101/verify_all.py
    python -B stability.py

The first command checks all the input estimates and the finite cover. The second checks the new strict inequalities, the phase cost before rounding, the tail derivative and the conversion to distance. The [output](results.txt) is rounded outwards for display. The assertions retain integer interval endpoints in units of $10^{-70}$. The result is external to Lean and open for independent review. The constants have been chosen to use the existing covers without changing their inequalities. The optimal quadratic coefficient and the sharp transition away from the equality case are unknown.
