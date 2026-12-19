# The direct heat frontier at every temperature ratio

**Proposed analytic result.** The best direct elastic power at a heat cap is strictly concave up to the maximum-power point, even allowing a different voltage at every operating point. Every interior heat budget has a unique optimizer up to particle-hole reflection and null sets. Randomizing voltage or switching between static filters with different voltages cannot improve the frontier. The scaled optimal voltage increases strictly as heat becomes more expensive. At a fixed price as a fraction of Carnot it also increases with the cold-to-hot temperature ratio. We give a comparison near maximum power where the gain of an optimized finite window over an optimized step is smaller than every power of the heat reduction.

The boxcar transmission itself is established prior work. See R. S. Whitney, [Phys. Rev. B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425), Eqs. (28)–(37) and the optimization in Sections VIII–IX. Here the supporting price is fixed first, and the global control in this approach comes from log concavity in two variables. This paper grew out of the [matched-heat comparison](../2026-12-19-matched-heat/matched.md) and a [case where electrical cost reverses the winner](../2026-12-19-loss/break_even.md). We claim no historical priority.

## 1. Setup and linear objective

Use $k_B=h=1$. Put $T_H=T$, $T_C=rT$, $0<r<1$, $s=1-r$. The hot potential is zero and the cold potential is $V=sTv$. By particle-hole reflection take $v\ge0$. Use $E=T(v+x)$ and divide both power and hot heat by $T^2$. Then
$$
 P=sv\int_\mathbb R \tau(x)H(v,x)\,dx,\quad
 Q=\int_\mathbb R(v+x)\tau(x)H(v,x)\,dx,
$$
where
$$
 H(v,x)=f(v+x)-f(v+x/r),\qquad f(z)=\frac1{1+e^z}.
$$
We allow any measurable one-mode two-terminal elastic transmission $0\le\tau\le1$. For $0<c<s$ maximize $P-cQ$. For fixed $v>0$ the only optimum, almost everywhere, is unit transmission on $0<x<Yv$, $Y=s/c-1$, zero outside. This follows from the signs of $x$ and $(s-c)v-cx$. Write the optimized objective at that bias as
$$
 F(v,c)=\int_0^{Yv}((s-c)v-cx)H(v,x)\,dx.
$$
It is positive and real analytic for $v>0$, $0<c<s$, as follows by changing to a fixed integration interval. It vanishes at $v=0$ and is bounded above by $s^2vL(v)$, with $L(v)=\log(1+e^{-v})$. This last bound is attained for $c=0$ with the infinite step $x>0$. At $c=s$ every device satisfies $P-sQ\le0$ directly.

## 2. No hidden maxima

On $x>0$ one has
$$
 H(v,x)=\frac{\sinh((1/r-1)x/2)}
 {2\cosh((v+x)/2)\cosh((v+x/r)/2)}.
$$
On the positive wedge the integrand of $F$ is strongly log concave on each strip $0<v_1\le v\le v_2$. Indeed $x<Yv_2$ makes both arguments of the coshes bounded, so the negative Hessian of the two negative log coshes dominates a positive multiple of the identity. Their linear forms are independent since $r<1$. Log sinh on positive arguments and the log of the affine prefactor are concave. Thus for some $a>0$ the integrand multiplied by $\exp(av^2/2)$, extended by zero off the wedge within this strip, is log concave.

Integration in $x$ preserves this property by the Prékopa inequality. For completeness let $g_i$ be the two endpoint slices of the modified integrand, with masses $M_i$, and $x_i(u)$ the quantiles of $g_i/M_i$ for $0<u<1$. For $0<t<1$ evaluate the intermediate slice at $(1-t)x_1(u)+t x_2(u)$. Its value is at least $g_1(x_1)^{1-t}g_2(x_2)^t$. The derivative of this increasing argument is at least $(M_1/g_1(x_1))^{1-t}(M_2/g_2(x_2))^t$ by weighted arithmetic-geometric mean. Integration in $u$ proves the assertion.

It follows that $(\log F)_{vv}\le-a<0$ locally. The endpoint bounds give a unique maximizing $v(c)$ in the interior, with $F_{vv}<0$ there. In particular it varies analytically with $c$. There is just one zero of the bias derivative and its sign brackets the maximizer. This argument handles every finite $0<r<1$ without a numerical restriction on the voltage.

## 3. Sharp bias range and two monotonicities

Let $v_*$ solve $L(v_*)=v_* f(v_*)$ and $v_3$ solve $v_3\tanh(v_3/2)=3$. The first root is unique since $(L/f)'=e^v L-1<0$, and the second by strict increase. Then
$$
 1.14455\ldots=v_* < v(c)<v_3=3.24363\ldots .
$$
Both endpoints are sharp. Here and below the fractional heat price is $t=c/s$, so $Y=(1-t)/t$.

Put $\rho(u)=f(u)(1-f(u))$ and substitute $x=vy$. Interchanging positive integrals gives
$$
 F(v,c)=c v^3\int_0^{Y/r}\rho(v(1+w))\,A(w;Y,r)\,dw,\qquad
 A=\int_{rw}^{\min(w,Y)}(Y-y)\,dy .
$$
Here $w$ arises by writing $H(v,vy)=v\int_y^{y/r}\rho(v(1+w))dw$. For fixed $v$, the logarithmic derivative in $v$ is
$$
 \frac3v-\mathbb E\left[(1+w)\tanh(v(1+w)/2)\right],
$$
where the weight is proportional to $\rho(v(1+w))A$. In particular the derivative is negative at $v_3$.

Increasing $Y$ shifts the weight strictly to larger $w$. Increasing $r$ shifts it strictly to smaller $w$. To see both facts explicitly, the weight factor and its logarithmic derivatives for the two ranges are
$$
\begin{array}{c|c|c}
 &0<w<Y&Y<w<Y/r\\ \hline
 A &(1-r)w[Y-(1+r)w/2] &(Y-rw)^2/2\\
 \partial_Y\log A&1/(Y-(1+r)w/2)&2/(Y-rw)\\
 \partial_r\log A&-1/(1-r)-w/(2Y-(1+r)w)&-2w/(Y-rw).
\end{array}
$$
The derivatives join continuously at $w=Y$. They are respectively strictly increasing and strictly decreasing in $w$. Differentiating the expectation gives its covariance with the corresponding logarithmic derivative. The moving outer boundary contributes zero and the apparent singularities are integrable against $A$. The covariance is strictly positive for two strictly increasing functions and negative for opposite monotonicities, by expanding paired differences of two independent draws. Hence the maximizing bias has positive derivative both in $t$ at fixed $r$ and in $r$ at fixed $t$, since the second bias derivative of the log is negative.

As $c\downarrow0$, comparison with $F(v_*,c)\to s^2v_*L(v_*)$ and the bound $F\le s^2vL(v)$ force convergence to $v_*$. As $c\uparrow s$, the expectation is supported on $0\le w\le Y/r\to0$ at fixed $r$. Substitution in the stationarity equation gives $v(c)\to v_3$. This proves the claimed range. The monotonicity in $r$ concerns the scaled bias $V/(T_H-T_C)$ at fixed $c/s$.

## 4. Every interior cap is exposed

Write $U(c)=F(v(c),c)$ and let $q(c)$ denote the heat of this maximizing boxcar. Differentiating at the moving endpoint, where the integrand vanishes, gives $U'=-q$ and
$$
 U''=F_{cc}-F_{cv}^2/F_{vv}>0,\qquad
 F_{cc}=\frac{s^2v^2}{c^3}H(v,Yv)>0.
$$
All derivatives here are evaluated at the optimizer. As $c\uparrow s$, the window length vanishes so $q\to0$. As $c\downarrow0$, $q\to q_*$, the heat of the infinite step at $v_*$. This follows by dominated convergence using the bounded bias range and exponential hot tail.

Thus for any heat budget $0<q<q_*$ the equation $q(c)=q$ has exactly one solution. Writing $p(q)$ for the highest feasible power,
$$
 p(q)=U(c)+cq,\qquad p'(q)=c,\qquad p''(q)=-1/U''(c)<0.
$$
Indeed every device is bounded by the indicated support and the boxcar realizes equality. For equality one must exhaust the budget and maximize the same linear objective. For $q\ge q_*$ the answer is constant at $p_*=s^2v_*L(v_*)$. At zero heat the maximum is zero. The same bounds apply to averages of static settings whenever the averaged currents are defined, by averaging the supporting inequality. For an interior heat cap equality forces almost every setting to realize the same optimum up to reflection. This does not cover driven scattering with energy exchange.

## 5. The small effect of a finite upper cutoff near maximum power

A step here always starts at the crossing, $x=0$, and continues to $+\infty$. Let
$$
 D(v)=\int_v^\infty L(u)\,du,\quad
 P_0(v)=s^2vL(v),\qquad Q_0(v)=svL(v)+(1-r^2)D(v).
$$
These are the step power and heat by elementary integration. $Q_0'=-sr L-sv f<0$. For $0<q<q_*=Q_0(v_*)$ the best step uses the unique $v_0>v_*$ with $Q_0(v_0)=q$. Its power is $p_0(q)=P_0(v_0)$ and put $c_0=P_0'(v_0)/Q_0'(v_0)$. In fact $0<c_0<s$. At a price $c$, the best step maximizes $G=P_0-cQ_0$ and uses bias $b(c)$ determined by
$$
 G_v=s((s+cr)L(v)-(s-c)vf(v))=0.
$$
This is the unique maximum by strict decrease of $L/f$. Thus $b(c_0)=v_0$. With $\alpha=s/c$ and $\beta=s(1-c)/(rc)$ the exact gain in the linear objective at the same bias is
$$
 F(v,c)=G(v,c)+J(v,c),\qquad
 J(v,c)=c[D(\alpha v)-r^2D(\beta v)].
$$
Indeed the removed negative tail has magnitude $c\int_{Yv}^\infty(x-Yv)H(v,x)\,dx$. Hence $J>0$ for every interior price. In particular $p(q)>p_0(q)$ at every interior cap by uniqueness of the boxcar.

The step comparison also covers any monotone transmission in either direction. First consider increasing transmission. A monotone probability is a mixture of thresholds and constant settings by its level sets. At fixed price and bias, moving a lower threshold up to zero from the left removes a negative contribution. Moving it down to zero from inside the boxcar adds a positive contribution. Thresholds beyond the upper edge give nonpositive objective. A decreasing step ending at $x<0$ has nonpositive objective. If it ends at $x\ge0$, bounding the multiplier by its value at zero from the appropriate side gives a score at most $(s-c)v\int_{\mathbb R} H(v,x)dx=-s(s-c)v^2$ since the omitted right tail of $H$ is nonnegative. The full-line integral follows by integrating each Fermi function relative to the zero-temperature step at its own chemical potential. At $c_0$, $G(v_0,c_0)>0$ since $G$ tends to zero from above at large $v$ and has a unique maximum. This supporting inequality proves $p_0(q)$ is sharp even for mixtures of such monotone filters and biases.

At fixed $0<r<1$ as $q\uparrow q_*$ the proposed sharp excess is
$$
 \boxed{p(q)-p_0(q)\sim c_0\exp(-s v_0/c_0).}
$$
To prove it, write $c$ for the optimal boxcar price at $q$. Supporting at the two prices gives a useful global sandwich
$$
 J(b(c),c)\le p(q)-p_0(q)\le J(v(c_0),c_0).
$$
On the left evaluate the optimized boxcar support at the best step bias for price $c$, then use the step support inequality for $q$. On the right evaluate the boxcar support at price $c_0$ and bound its step term by $G(v_0,c_0)$.

All partial derivatives of $J$ tend to zero faster than any power of $c$ near $(v_*,0)$, by exponential decay and the chain rule, uniformly for $v$ in a small closed neighborhood of $v_*>0$. Extend by zero for $c\le0$ there. The two maximizing bias functions extend smoothly by the implicit function theorem since $P_0''(v_*)<0$ and they have identical Taylor coefficients. The optimized support functions also have identical Taylor coefficients.
Their common second derivative at zero is
$$
 B_*=-Q_0'(v_*)^2/P_0''(v_*)>0 .
$$
Consequently the price functions $c,c_0$ also agree to all orders by inversion, both starting at $(q_*-q)/B_*+O((q_*-q)^2)$. In particular the exponents $-s b(c)/c$ and $-s v(c_0)/c_0$ differ from $-s v_0/c_0$ by $o(1)$. Finally $D(u)\sim e^{-u}$ and $\beta-\alpha=sY/r\to\infty$. Both sides of the sandwich give the displayed equivalent. Using only the first term of the price expansion inside the exponential need not preserve its multiplicative constant.

The loss of the direct optimum compared with maximum power is therefore quadratic,
$$
 p_*-p(q)\sim (q_*-q)^2/(2B_*).
$$
Meanwhile the improvement over the best monotone filter is strictly positive but invisible to every order of the same Taylor expansion. The frontier from below is smooth and nonanalytic at $q_*$ because the step curve is analytic there and their difference is flat and nonzero. The continuation by the constant maximum above $q_*$ is only once continuously differentiable.

The steps and finite windows used for equality are ideal measurable transmissions. The proof imposes no causal degree bound, linewidth, auxiliary costs or time constraint. It neither bounds a general many-terminal engine by the direct frontier nor accounts for work performed by modulating a scatterer.
