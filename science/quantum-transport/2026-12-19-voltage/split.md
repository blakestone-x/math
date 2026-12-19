---
title: "Optimal direct transfer can require disconnected bands"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted counterexample.** Use the [maximum-power model](global.md) with unrestricted finite reciprocal networks, hot temperature 1 and cold temperature $r>0$. At fixed voltage $V=1.2$, for every $r\le10^{-12}$, optimal direct transfer requires at least two separated bands. In particular, restricting the direct path to a single full-transmission interval lowers the power supremum at that voltage. This is a fixed-voltage result. The voltage in the example does not maximize global power, by [the cold-end comparison](cold.md).

Write $y=E-V$, $W_r$ for (1) of [the general theorem](global.md), and $B_r$ for its direct excess over separate contacts. Use the cold step at $r=0$ as in [the cold-end proof](cold.md), including $L(u)e^{L(u)}=e^{-1-u}$, $J(u)=L(u)+L(u)^2/2$. The reference parameters are
$$
 \theta_b=(a,d,e)=(1.384761418066338,\ .435086357678693,\ -1.628695911510822).
$$
At $\theta_b$ put $p_b=VW_0/b$ where $b=aV+d-e$. The [integer checker](split.py) proves
$$
 p_b<.349,\qquad
 \|\nabla(W_0-p_b b/V)\|_\infty<5\cdot10^{-8} .                    \tag{1}
$$
The gradient here holds $p_b$ fixed. It also verifies, over the entire coordinate box of radius $.0005$ about $\theta_b$,
$$
 B_0(V+.1)>.0001,\qquad B_0(V+.4)<-.0001,\qquad B_0(V+2)>.0001 .   \tag{2}
$$

## 1. Trapping the optimizer

Consider the Euclidean ball of radius $.0005$ about $\theta_b$. The step numerator $W_0$ is strongly convex there with constant $.006$. To see this, test a perturbation $(\alpha,\beta,\gamma)$ in $a,d,e$. At each energy below $V$, both separate scores apply. The hot score on $-1\le E\le1$ has curvature in its affine argument at least $.035$. Indeed the displacement magnitude is below $.83$, the logit magnitude below $1.83$, and $g(1.83)/(1+\exp(.83))>.035$ by the implicit derivative. This part gives a second derivative of at least $.035(2\alpha^2/3+2\beta^2)$. On $-.5\le y<0$ the cold score $L(-ay-e)$ has curvature $L''=L/(1+L)^3>.025$ since $1.62<-ay-e<2.34$. Its second derivative contribution is at least
$$
 .025\int_{-.5}^0(y\alpha+\gamma)^2\,dy\ \ge\
 .025(\gamma^2/4-\alpha^2/24).
$$
The other terms are convex. Summing proves the claimed constant.

By (1), $W_0-p_b b/V$ is greater than $7\cdot10^{-10}$ on the sphere, using $.006(.0005)^2/2-\sqrt3(5\cdot10^{-8})(.0005)$. The bound $|W_r-W_0|\le40r$ from Section 3 of [the cold-end proof](cold.md) applies throughout this ball, since $b<4$, $|e|<1.63$, $a<1.39$ give $(b+2+|e|)2\log 2+ar\pi^2/6<11$. As $.3<V/b<.4$, the positive-temperature quotient on the sphere is strictly above its value at the center for $0<r\le10^{-12}$. A minimizer must be inside. Indeed each sublevel set of the quotient on $a,b>0$ is convex, so any outside minimizer would force a point on the sphere with value no greater than at the center.

The individual witnesses in (2) keep their signs at positive temperature, since the change in $B$ is bounded by $(b+2+|ay+e|)\exp(-y/r)$. Thus two open intervals of strictly favorable direct transfer are separated by an open interval of strictly unfavorable transfer. On approaching the optimum the integral score shortfall tends to zero, forcing the direct fraction to converge in local mean to 1 on the first and third intervals and 0 on the middle one. A single full-transmission interval cannot do this. The comparison also gives fixed-voltage power below $.350$, whereas the escaping limit exceeds $.378$.

## 2. Reproducing the finite check

Run **python3 -B split.py** with assertions enabled. It uses the standard library and the [integer arithmetic and root brackets](cold.py) from [the step proof](cold.md). The [transcript](split.txt) prints rounded diagnostics. All acceptance tests use enclosures. It tightens the Lambert bracket by one interval Newton step for $z-e^{-1-u-z}=0$, valid by the mean value theorem. For interval arguments monotonicity gives the two extreme roots. For the hot displacement the implicit residual increases in displacement and in energy at fixed price displacement, and decreases in that price displacement. Endpoint tests therefore enclose the full ranges, including those used in (2).

At the reference parameters, for $y<0$ the direct reward is negative. For $y>0$ use
$$
 B_0(V+y)=bF(V+y)-H(V+y)-L(ay+e),\qquad
 H(x)=\Psi(F(x),ax+d).
$$
The checker recursively bisects $[0,32]$ in $y$ after removing the open intervals of radius $10^{-10}$ around
$$
 y_1=.256434512624,\qquad y_2=.632106019171,\qquad y_3=13.837810331945 .
$$
The four pieces have signs $+,-,+,-$ in that order by direct interval evaluation. At zero use the right limit. Integrate as if the signs change exactly at $y_i$. The discrepancy per component of $W_0$ and its gradient in those three small intervals is bounded by $32(6\cdot10^{-10})$. Indeed there $E<16$, $y<14$, contact currents have magnitude at most one, the separate scores are bounded by $|(a-1)E+d|+L(e)$, and the direct score by $b<4$. The direct slope derivative is $VF(E)$, and the two separate slope terms are bounded by $E$ and $y$. The isolated ties have measure zero, so gradients are integrated at fixed selected actions.

For this selection integrate the cold retained part exactly as
$$
 [J(-e)+J(ay_1+e)-J(ay_2+e)+J(ay_3+e)]/a ,
$$
with derivatives using $J'=-L$. Integrate the selected hot and direct scores and their derivatives over $-32\le E\le32$. The missing hot tails and any possible correction for direct use at $y>32$ cost less than $10^{-10}$ per component. For example the hot current on those tails is bounded by $e^{-|E|}$, the hot support by $|(a-1)E+d|e^{-|E|}$, and the cold positive-tail score and absolute current by $e^{-1-ay-e}$. The direct score and its derivatives there are bounded by $4e^{-E}$. The combined tail majorant on $|E|>32$ can be taken as $10(1+|E|)e^{-|E|}$.

For each smooth piece of the hot and direct integrals use panels of half-width at most $.01$. On the complex disk of radius $.10$ about each center the hot displacement continues analytically within $.30$ of its central value. Indeed the [strip contraction argument](../2026-12-19-jeffreys/transition.md), Section 3, has normalized initial bound $.107+.1(.385)$ and derivative bound $.494$ here. Their sum with the derivative term multiplied by $.30$ is below $.30$. The constant offset cancels in the initial residual. The logistic factors in the two currents have absolute value below $1/\cos(.4)$ since the imaginary parts are bounded by $.4$. Thus each integrand including its price derivatives has modulus below 100 on that disk.

The eight positive-weight quadrature nodes and weights are decimal rationals. The checker verifies that the mean quadrature on $[-1,1]$ has moment errors below $10^{-18}$ through degree 15. After scaling, the Taylor coefficients in the panel variable have magnitudes at most $100(.1)^j$ by Cauchy's estimate. The total error over length 64 is at most
$$
 64\cdot100\,[10^{-18}+3(.1)^{16}]/.9<3\cdot10^{-12},
$$
including the series tail in the exact average and the quadrature. The combined allowance $3\cdot10^{-8}$ on each component before forming (1) covers all three error sources. The calculation needs no unverified root counts at nearby prices or at positive temperature.
