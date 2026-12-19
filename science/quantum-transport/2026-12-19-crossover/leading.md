---
title: "A uniform two-probe crossover from quadratic to linear power"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Use the [two-probe model](../2026-12-19-two-probes/README.md). Fix $T_H>T_C>0$, write $\Delta=T_H-T_C$, $c=1/T_C-1/T_H$, $V=v\Delta$, $U=vT_H$, $F(x)=(1+e^x)^{-1}$ and $g=-F'$. The leads have one mode each. Each of two floating Fermi probes has at most $N$ modes including contacts and balances both particle and energy currents. All propagating energies are allowed on the full line. The upper bounds require only symmetric nonnegative transmissions with these incident capacities. The examples use reciprocal unitaries. Let $P_N(\delta)$ be the power supremum at positive hot heat and efficiency at least $(1-\delta)\Delta/T_H$. Set
$$
 d=\pi^2/3,\quad
 K(v)=\tfrac98 VU^2 c g(v),\quad
 C(v)=C_\infty\frac{v^2}{v^2+d},\qquad
 C_\infty=\frac{dT_H\Delta^2}{T_H+T_C}.
$$
For $\lambda>0$ define $p(v,\lambda)>0$ by
$$
 \frac{p}{C(v)}+\sqrt{\frac{p}{\lambda K(v)}}=1,\qquad
 \Phi(\lambda)=\max_{v>0}p(v,\lambda).
$$

**Proposed theorem.** Along every joint limit $N\to\infty,\ \delta\downarrow0$,
$$
 \boxed{\displaystyle P_N(\delta)
     =(1+o(1))\,\delta\,\Phi(N\delta).}
$$
No bound on the bias or probe states is imposed. For $N\delta\to0$ this gives $P_N\sim N K_*\delta^2$ with $K_*=\max K$. For $N\delta\to\infty$ it gives $P_N\sim C_\infty\delta$. Thus only two probes with growing channel counts can recover the [unrestricted reciprocal slope](../2026-12-19-jeffreys/frontier.md). For each finite positive limiting $N\delta$ there is a unique limiting optimal bias. It diverges as $N\delta\to\infty$.

Blake Stone's earlier *Channel-Crossover*, Section 2, Case B, is credited with using growth of $P/\delta^2$ to force coalescence with opposite leads. Its complete text was unavailable for comparison. The proof below is independent and makes no priority claim. The [uniform cut bound](../2026-12-19-many-probes/sharp_many.md) already gives $P\le(N+3)K_*\delta^2(1-(T_H/T_C)\delta)^{-3}$ at small deficit, sufficient for the first-order upper bound when $N\delta\to0$. The [free-probe frontier](../2026-12-19-jeffreys/frontier.md) gives the first-order upper bound at the other endpoint. Neither comparison by itself charges both costs at once at a finite positive limiting product.

## 1. Scalar optimizer

Write $H(v)=v\tanh(v/2)-3$, $a(v)=2d/(v^2+d)$. The function $K$ has unique maximum at $v_*$ with $H(v_*)=0$. The maximum defining $\Phi$ is attained since $p\le\lambda K$. It is interior, and the implicit derivative gives at stationarity
$$
 v>v_*,\qquad
 \frac{p}{C}=\frac{H}{H+2a},\qquad
 \lambda=\frac CK\frac{H(H+2a)}{4a^2}. \tag{1}
$$
Indeed $vC'/C=a$, $vK'/K=-H$. On $v>v_*$ the last right side increases strictly from zero to infinity, since $C/K$ and $H/a$ both increase. This proves uniqueness and defines $v_\lambda$.

In particular $\Phi(\lambda)\asymp\min\{1,\lambda\}$. As $\lambda\downarrow0$,
$$
 v_\lambda=v_*+\frac{2a(v_*)K_*}{H'(v_*)C(v_*)}\lambda+O(\lambda^2),
 \qquad
 \Phi(\lambda)=\lambda K_*[1-2\lambda K_*/C(v_*)+O(\lambda^2)] .
$$
As $\lambda\to\infty$, writing $A=\tfrac98\Delta T_H^2 c$,
$$
 v_\lambda=\log\lambda-3\log\log\lambda+\log(16d^2A/C_\infty)+o(1),
 \qquad
 \frac{\Phi(\lambda)}{C_\infty}
   =1-\frac{d}{v_\lambda^2}-\frac{4d}{v_\lambda^3}+O(v_\lambda^{-4}).
$$
These expansions concern the scalar envelope. The leading theorem by itself gives no uniform remainder small enough to transfer all corrections to actual finite devices.

## 2. Opposite probe states are forced

Write $x_i=(E-\mu_i)/T_i$, $j_{ij}=t_{ij}(F(x_i)-F(x_j))$, $d_{ij}=x_j-x_i$, and $\sigma_{ij}=\int d_{ij}j_{ij}\ge0$. Put $I=P/V$ and $\sigma=\sum_{i<j}\sigma_{ij}$. The two probe balances give the exact entropy identity
$$
 \sigma=c(Q-UI),\qquad 0\le\sigma\le c UI\,\delta/(1-\delta)=O(\delta P).
 \tag{2}
$$
The single hot mode bounds $Q$ above by $\int |E|F(|E|/T_H)\,dE$. Thus all powers are bounded.

It suffices to consider sequences with $P\gtrsim\delta\min(1,N\delta)$, since the lower construction below reaches that order. In particular $P/\delta^2\to\infty$. For either lead $i$, write a neighbor's logit as $x_j=x_i+\alpha+\nu x_i$, and extract limits for all such coefficients, including infinite ones. Call the pair coalescing if $\alpha,\nu\to0$. On every other pair incident to a lead,
$$
 \int(1+|x_i|)|j_{ij}|\,dE \le t\sigma_{ij}+O(t^{-2})
 \quad(t\ \text{sufficiently large}). \tag{3}
$$
The constants can depend on the subsequence. To see this, it remains only to bound the part with $|d_{ij}|<(1+|x_i|)/t$. In a shell $k\le|x_i|<k+1$ the absolute occupation difference is $O((k+2)e^{-k/2}/t)$ by the mean value theorem. The available length in $x_i$ is at most $C\min(1,(k+2)/(t|\nu|))$ when $\nu\ne0$. If $|\nu|$ is bounded below this suffices after summation. Otherwise $|\alpha|$ is bounded below and a contributing shell must have $k+2\gtrsim1/(|\nu|+1/t)$. For $|\nu|\ge1/t$ the exponential tail absorbs $1/|\nu|$ in the length estimate. For $|\nu|<1/t$ the tail alone suffices, including $\nu=0$.

Take $t=(\delta P)^{-1/3}$. The right side is $O((\delta P)^{2/3})=o(P)$. But $\int x_H j_H=Q/T_H$ and $\int x_C j_C=-(Q-P)/T_C$ are respectively $vI+O(\delta P)$ and $-vI+O(\delta P)$, where $vI=P/\Delta$. The direct pair cannot coalesce. Thus each lead has a coalescing probe. The two leads have distinct slopes, so after relabeling these are $A$ at $H$ and $B$ at $C$. In particular
$$
 \beta_A=\beta_H+o(1),\quad \mu_A=o(1),\qquad
 \beta_B=\beta_C+o(1),\quad \mu_B=V+o(1).
$$
The $AB$ slope difference tends to $c$ and its common logit $X$ at crossing is
$$
 X=\frac{\beta_A\beta_B(\mu_B-\mu_A)}{\beta_B-\beta_A}
   =(1+o(1))v+o(1). \tag{4}
$$

## 3. The contact and interior entropy costs

For either coalescing contact let $i$ denote its external endpoint. The signed moment vector against $(1,x_i)$, oriented from hot to cold, is
$$
 (I,vI)+o(P)
$$
by (2) and (3). Its entropy is the squared norm of the logit gap with weight $t_{ij}\bar g_{ij}$, where $\bar g_{ij}$ is the mean density along the logit segment. The Gram matrix of $(1,x_i)$ with this weight is at most
$$
 T_i\operatorname{diag}(1,d)+o(1)
$$
in quadratic form, by unit capacity, coalescence, dominated convergence in $x_i$, and the logistic second moment. The Cauchy–Schwarz inequality with this upper matrix yields
$$
 \sigma_{HA}+\sigma_{BC}\ \ge\
 (1-o(1)) I^2(1/T_H+1/T_C)(1+v^2/d). \tag{5}
$$
Indeed the vector error $o(P)$ is $o(I\sqrt{1+v^2})$ even for escaping bias. Combining with (2) gives $P/\delta\le(1+o(1))C(v)$. In particular the infinite-$N\delta$ branch is bounded, with $v\to\infty$ necessary for its optimal slope.

Suppose now that $N\delta$ stays bounded. The probe balance against the affine function $x_A$ implies
$$
 \int x_A j_{AB}=vI+o(P).
$$
Indeed replacing $x_H$ by $x_A$ on $HA$ costs $\sigma_{HA}$, and replacing $x_C$ by $x_A$ on $AC$ costs $\sigma_{AC}$. Both are $O(\delta P)$ and the off-contact terms obey (3).

Take $t=\epsilon/\delta$ with sufficiently small fixed $\epsilon>0$, so $t\sigma\le vI/3$. On $|d_{AB}|\le |x_A|/t$ use $x_A=X+O(d_{AB})$, with uniform constants by slope separation. Then $|d_{AB}|\lesssim |X|/t$ and both logits differ from $X$ by $O(|X|/t)$. The mean value theorem and integration in $d_{AB}$ give
$$
 \int |x_A j_{AB}|
 \le t\sigma_{AB}+O(N t^{-2}|X|^3e^{-|X|/2}).
$$
Consequently $P\lesssim N\delta^2 |X|^3 e^{-|X|/2}$. The assumed power order and bounded $N\delta$ exclude $X\to0$ and $|X|\to\infty$, hence by (4) the bias stays in a compact positive range.

There $I_{AB}=\int j_{AB}=I+o(I)$ by particle balance and (3). Put $L=\sqrt{2c I/(Ng(v))}$, which tends to zero. On $0<d_{AB}<L$ the Fermi density tends uniformly to $g(v)$ and the slope tends to $c$. Dropping negative contributions on the complement gives
$$
 L I_{AB}-\sigma_{AB}\le (1+o(1))\,\frac{Ng(v)L^3}{6c}.
$$
Thus $\sigma_{AB}\ge(1-o(1))\tfrac23 L I$. Add this to (5) and apply (2). For $p=P/\delta$ the result is
$$
 \frac{p}{C(v)}+\sqrt{\frac{p}{N\delta K(v)}}\le1+o(1).
$$
This gives the claimed upper bound also when $N\delta\to0$, by monotonicity of the two terms in $p$. Bias rigidity at bounded $N\delta$ follows by compactness, uniqueness in (1) and the unique maximum of $K$ for the zero limit.

## 4. Exact full-line contact construction

Fix $v>0$ and $0<\epsilon<1$. Take
$$
 P=(1-\epsilon)\delta p(v,N\delta),\quad I=P/V,\quad
 Q=UI/(1-\delta),\quad H_0=Q/I .
$$
Use one mode of each probe to swap with its corresponding lead at **all** energies. Set
$$
 \mu_A=-I,\quad \mu_B=V+I,\qquad
 T_A^2=T_H^2-\frac{2Q+I^2}{d},\quad
 T_B^2=T_C^2+\frac{2(Q-P)-I^2}{d}.
$$
These temperatures are positive for small deficit. The Fermi moments relative to a filled sea are $(\mu,\mu^2/2+dT^2/2)$, so each contact carries the exact moments $(I,Q)$ oriented from hot to cold.

The $AB$ crossing energy $E_0$ satisfies
$$
 E_0-U=R_v I+O(I^2+\delta I),\qquad
 R_v=(1/T_H+1/T_C)(1+v^2/d)/c.
$$
Indeed at $E=U$ the hot and cold logit changes are respectively $I(1+v^2/d)/T_H$ and $-I(1+v^2/d)/T_C$ to first order. Hence
$$
 H_0-E_0=U\delta\left[1-\frac{P}{\delta C(v)}+O(\delta)\right].
$$
This is positive with a fixed fractional margin. On $[E_0,E_0+w]$ the current density $F(x_A)-F(x_B)$ is positive away from the left endpoint. Its mean energy is $E_0+2w/3+o(w)$ uniformly here, strictly increasing with $w$. Choose $w$ for mean exactly $H_0$. With $N-1$ probe pairs the full band current is
$$
 (1+o(1))(N-1)\tfrac98 c g(v)(H_0-E_0)^2 .
$$
This strictly exceeds $I$ eventually. Indeed $1-P/(\delta C(v))$ exceeds $\sqrt{P/(N\delta^2K(v))}$ by at least $1-\sqrt{1-\epsilon}$. Use the same fractional transmission on every pair to deliver exactly $I$. The mean then gives exactly $Q$ as well. All swaps are disjoint and implementable by reciprocal two-mode unitaries.

For a convergent positive finite $N\delta$ use the scalar maximizing bias of its limit. For $N\delta\to0$ use $v_*$, and for $N\delta\to\infty$ take fixed arbitrarily large $v$, then send it to infinity after taking the lower limit. Finally send $\epsilon$ to zero. The three cases cover every joint limit by subsequences.
