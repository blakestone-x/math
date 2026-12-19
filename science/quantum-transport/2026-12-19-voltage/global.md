---
title: "Reciprocal maximum power at arbitrary temperature ratio"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

## 1. Model and result

Use the full energy line, one mode on each external lead, reciprocal scattering and any finite number of individually balanced floating Fermi probes with any finite mode counts, including internal links. Each probe balances particles and energy separately. There is no heat leak and no cap on the hot heat. Use $k_B=h=1$, scale energies by $T_H$ and power by $T_H^2$. Thus
$$
 T_H=1,\qquad T_C=r\in(0,1),\qquad
 \delta=1-r,\quad \mu_H=0,\quad \mu_C=V=\delta v>0 .
$$
Here $\delta$ denotes the temperature difference in these units. Negative voltage is equivalent by particle-hole reflection. Write $P_r(V)$ for the fixed-voltage power supremum and $P_*(r)$ for its supremum over voltage.

Put $F(x)=(1+e^x)^{-1}$, $g=-F'$, $f_H=F(E)$, $f_C=F((E-V)/r)$ and
$$
 \Psi(f,u)=\max_{z\in\mathbb R}(u-z)(f-F(z)),\qquad
 A(t,d)=\int_{\mathbb R}\Psi(F(x),(1+t)x+d)\,dx .
$$
For $a>0$, $d,e\in\mathbb R$ with $b=aV+d-e>0$ define
$$
 \begin{aligned}
 H_H(E)&=\Psi(f_H,aE+d),& H_C(E)&=\Psi(f_C,a(E-V)+e),\\
 B(E)&=b(f_H-f_C)-H_H-H_C,\\
 W_r(V;a,d,e)&=A(a-1,d)+r A(ra-1,e)+\int_{\mathbb R}[B(E)]_+\,dE .
 \end{aligned}                                                       \tag{1}
$$

**Proposed theorem.** For every such temperature pair,
$$
 \boxed{\displaystyle
 P_r(V)=\min_{a,d,e}\frac{V W_r(V;a,d,e)}{b},\qquad
 P_*(r)=\max_{0<V\le\infty}P_r(V) .}                               \tag{2}
$$
The fixed-voltage minimizer is unique, varies continuously, and satisfies $a>1$, $d>0$. Use the two separate maximizing contacts from (1) except on $\{B>0\}$, where the leads swap directly. This set is a **nonempty bounded finite union of open intervals** contained in $E>v$. The limiting currents are uniquely determined by this rule. In particular allowing the direct path strictly improves on prohibiting it at every fixed finite positive voltage. Every finite maximizing voltage is a stationary point of the differentiable function in (2).

The value assigned to the endpoint at infinity is the scalar law
$$
 \boxed{\displaystyle
 P_\infty(r)=\min_{a>0}
 \frac{A(a-1,0)+r A(ra-1,0)}a .}                                    \tag{3}
$$
Its minimizer $a_r$ is unique and lies in $(1,1/r)$. In fact at large finite bias,
$$
 P_r(V)=P_\infty(r)-
 \frac{P_\infty(r)^2}{2a_r V^2}
 \left(\frac{1}{A_{dd}(a_r-1,0)}+
       \frac{1}{r A_{dd}(ra_r-1,0)}\right)+O_r(V^{-4}).             \tag{4}
$$
Thus there are only two possibilities for the global value, a compact finite-bias maximum or the explicit scalar limit, with equality of both allowed. Optimizing sequences require an unbounded number of probes. For all $r$ the strict normalized comparison is
$$
 \max_{v>0} v\log(1+e^{-v})= .316346711\ldots
 <\frac{P_*(r)}{(1-r)^2}<\frac{\pi^2}{12}=.822467033\ldots .
$$
The right-hand side is the unrestricted directional value. All power ceilings apply to time shares of complete operating points by linearity.

The [low-temperature certificate](cold.md) shows that **only escaping voltage** optimizes for all $0<r\le10^{-5}$ and evaluates the limit as $r\downarrow0$. The [near-equilibrium law](linear.md) gives a strictly better finite-voltage branch for $r$ sufficiently close to 1. There is at least one intermediate temperature ratio at which both finite and escaping voltage optimize. No uniqueness of that transition ratio is assumed. The [fixed-voltage counterexample](split.md) shows that a single direct interval is insufficient at some nonmaximizing voltages.

## 2. Exact dual and uniqueness of the prices

The contact principle follows from [the finite completion and supporting-plane argument](../2026-12-19-contacts/contact.md), which credits Blake Stone's construction for internal moment balance. We give the specialization to arbitrary temperatures without a heat cap. Put
$$
 \Psi_m(f,u)=\sup_z (u-mz)(f-F(z)).
$$
With $L(E)$ affine and $m\ge0$, minimize the integral of
$$
 \max\left\{V(f_H-f_C),\
  \Psi_m(f_H,L(E)+V)+\Psi_m(f_C,L(E))\right\}.                    \tag{5}
$$
This is a convex minimization in the three coefficients. Each lead contact earns its displayed reward. The common affine terms cancel by particle and energy balance. The weighted logit contributions on internal probe pairs can only reduce the reward, since $m\ge0$ and $F$ is decreasing. Unit lead capacities give the maximum in (5).

For equality, consider bounded-band contact designs before balancing. Besides power record the total particle and energy currents of their contacts and the reserve $-\sum\int z j$, where $j$ leaves the lead for a contacted probe with logit $z$. Direct swaps do not enter those three quantities. The attainable vectors are convex by splitting the energy line using nonatomic vector measures. At zero total contact moments there is a strict positive reserve witness with the two moments locally variable. Choose two disjoint short bands in $E>v$ and nearby inward shifts of the lead logits, giving probe logits $z_H<z_C$ strictly between them. Thin the currents to positive opposite magnitudes and use the two hot transmissions as independent controls. The resulting value function at zero contact moments and required reserve zero is finite from above by any integrable trial in (5). Its concavity and interior domain give a supporting plane, with nonnegative price $m$ on reserve. Pointwise optimization of that plane gives (5) by monotone convergence of finite lists of probe logits on increasing bands. This also gives existence of a minimizing triple. Mixing with the strict witness and then using the cited completion realizes the value in the limit by finite reciprocal systems. All upper bounds use only reciprocity and incident capacity. Lower constructions use reciprocal unitaries.

No minimizing triple has $m=0$. Otherwise each separate term at a nonzero price is maximized by incoming occupation zero or one. On a compact interval in $E<v$ one lead price stays bounded away from zero, as the two prices differ by $V$. The direct reward is negative there. For a sequence attaining the upper bound in the limit, the assigned lead must use asymptotically full contact capacity there and its incoming occupations must tend to the maximizing extreme in transmission-weighted mean. This follows by integrating the nonnegative score shortfalls, including the lost full-capacity reward on reflection or direct transmission. But the entropy on that interval then diverges. Indeed the lead occupation remains strictly interior, whereas the transmitted logits diverge in magnitude on asymptotically full capacity. This contradicts the bounded total entropy $(\delta q-p)/r$ at fixed $r$, since $q\le2\int_0^\infty EF(E)dE=\pi^2/6$ and the powers approach a positive number.

For $m>0$ finiteness requires a strictly positive slope of $L$, by testing fixed logits on the two tails if the slope is nonpositive. Set $L(E)/m=a(E-V)+e$ and $(L(E)+V)/m=aE+d$, so $m=V/b$. This proves the first formula in (2). For $f=F(x)$ the maximizing logit satisfies
$$
 u=z+\frac{F(x)-F(z)}{g(z)} .
$$
The derivative of the right side in $z$ is $1+(1-f)e^{z-x}+f e^{x-z}>0$. Thus the optimizer is unique, lies between $x$ and $u$ and is real analytic. Also $\Psi_u=f-F(z)$ and $\Psi_{uu}>0$. Tails of the integrated expressions and their fixed-order derivatives have exponential decay locally in parameters with $a,r>0$. This follows from the same implicit equation as in [the contact proof](../2026-12-19-jeffreys/frontier.md), using the segment between $x$ and $u$.

If two minimizing triples for (5) existed, equality on their midpoint would force the same optimizing logits on both separate contacts on $E<v$. The strict convexity of $\Psi$ in $u$, or the uniqueness in the stationarity equation, gives the same pair of price ratios there. Their difference is $V/m$, determining $m$ and hence both affine coefficients of $L$. This proves uniqueness. Continuity follows by taking a small closed ball in the interior $m>0,L'>0$ around a minimizer. The objective is jointly continuous there, with a strict boundary gap by uniqueness. This persists upon small parameter changes. Convexity prevents any minimizing triple outside the ball. The same reasoning applies when the direct path is forbidden.

## 3. Necessary signs

For $E>v$ the best direct power is the integral of $V(f_H-f_C)$, giving $V\delta\log(1+e^{-v})$. Formula (5) strictly exceeds it at its minimizer. On $E<v$ the separate supports cannot both vanish identically, as their two external logit slopes differ. In particular $P_r(V)$ is strictly larger than direct power at the same voltage.

The function $B$ is analytic and is strictly negative for $E<v$. Its zero set has measure zero, so differentiation of (1) under the integral is valid by domination. Write $I=P_r(V)/V$. At the minimizing parameters, stationarity in $d,e,a$ respectively gives
$$
 I_H=I,\qquad I_C=-I,\qquad Q_H+Q_C=P_r(V) .
$$
Here the moments are those of the displayed direct/contact selection, with heat measured relative to each lead's own chemical potential. Indeed the derivative in $a$ of the direct score is $V(f_H-f_C)$, the sum of the two direct heats. The same score identity gives zero contact reserve,
$$
 \sum_i\int_{\rm separate} z_i j_i\,dE=0 ,
$$
because the terms involving $a,d,e$ integrate to $b I$. These statements apply also to the optimum without direct swaps, with the separate region equal to the whole line.

Subtract the integrated direct current. The two remaining particle currents are $n,-n$ with $n>0$, since the direct contribution is bounded by the best direct current at this voltage. Put $Q$ for the remaining hot heat. The entropy of the two sets of contacts is $(\delta Q-Vn)/r\ge0$, using the zero reserve and the two moment balances. Hence $Q>0$.

To see $a>1$, suppose $t=a-1\le0$. At the hot contact the shift $\ell=z-x$ has the sign of $w=tx+d$, and $j=F(x)-F(z)$ increases in $w$. If $t<0$ and $d\le0$, use the sign threshold $x_0=-d/t\le0$. Then $(x-x_0)j\le0$ everywhere, giving $Q\le x_0n\le0$ on the retained region. At $t=0,d\le0$ the charge is nonpositive.

If $d>0$ and $x>0$, then $j(-x)>0$, and $j(-x)\ge j(x)$. For $w(x)>0$ the latter follows first at equal positive price by
$$
 w=\ell+\sinh\ell+\tanh(x/2)(\cosh\ell-1).
$$
The shift at $-x$ is larger, and $g(-x+u)\ge g(x+u)$ for $u\ge0$. Then use $w(-x)\ge w(x)$. When $w(x)\le0$ the comparison is immediate. Thus even deleting arbitrary hot contacts at positive $x$ gives $Q\le0$, a contradiction. This proves $a>1$. Now if $d\le0$, each pair $x,-x$ has nonpositive summed current by reflection and monotonicity in $d$. Moreover $j(-x)\le0$ when $x>0$, so deleting a positive-coordinate contact cannot make the paired sum positive. This contradicts $n>0$ and proves $d>0$.

## 4. Why some direct interval must be used

First suppose that the positive direct set is empty. Both contacts then optimize over the whole line. The cold net charge is negative, so $e<0$ by reflection and monotonicity. The hot integral $\int z_H j_H$ is positive since it is $Q$ plus the hot contact entropy. We use the following scalar sign fact to show $ra<1$.

**Full-contact sign lemma.** At a contact with price argument $u=\rho x+e$, $\rho\ge1$, $e<0$, the optimizing logit gives $\int z(F(x)-F(z))\,dx\ge0$.

Here is a proof. Invert the strictly increasing logit map $x\mapsto z$. Its derivative is positive from the implicit equation, and its limits are infinite with the respective signs. For $\rho>1$ put $x_0=-e/(\rho-1)>0$, and otherwise $x_0=\infty$. On $x\ge x_0$ the integrand is nonnegative. On $x<x_0$ write
$$
 p=F(z),\quad h=1-2p,\quad G=p(1-p),\quad
 u_0=\frac{p-F(x)}{G}>0,\quad R=\frac{g(x)}G=1-u_0h-u_0^2 G .
$$
Then
$$
 \begin{aligned}
 D=x-z&=\log\frac{1+pu_0}{1-(1-p)u_0},\\
 u_0+\rho D&=-e-(\rho-1)z,\qquad
 \frac{dx}{dz}=\frac{2-u_0h}{\rho+R}.
 \end{aligned}
$$
The contribution in $dz$ is $-zg(z)\phi(u_0,h)$ where
$$
 \phi(u,h)=\frac{u(2-uh)}{\rho+1-uh-u^2(1-h^2)/4}.
$$
For fixed $p$, $\phi$ is increasing on $0<u<1/(1-p)$, since the derivative numerator is $2(\rho+1)(1-uh)+u^2(h^2+2G)>0$.

Pair $z>0$ with $-z$ for $z<x_0$. Use $u=u_0(z)$ and $u_-=u_0(-z)$, with $h=1-2F(z)>0$. We show $\phi(u_-,-h)\ge\phi(u,h)$. As $p$ runs from $F(z)$ to $1-F(z)$, first keep the right side of $u_0+\rho D=-e-(\rho-1)z$ constant at its smaller value. By implicit differentiation,
$$
 \frac{d(1/u_0)}{dp}=-\frac{\rho}{\rho+R}.
$$
Increasing the right side afterwards can only increase $u_0$. Set $c=1/3$ if $h\le1/2$ and $c=1/4$ otherwise. Then $u_-\ge u/(1-chu)$. Indeed if this bound failed, the entire intervening increasing range of $u_0$ would be below $u/(1-chu)\le2/(1+(1-2c)h)\le2$. Thus $R\le1+2h$ and the derivative magnitude is at least $c$ on that interval, a contradiction.

For completeness set $H=hu<1$. After clearing positive denominators the comparison $\phi(u/(1-cH),-h)>\phi(u,h)$ requires positivity of the corresponding row in
$$
 \begin{array}{ll}
 c=1/3:& \rho(H^2-8H+24)+H^2+4H-3u^2-12,\\
 c=1/4:& \rho(H^2-10H+40)+3H^2+6H-6u^2-24 .
 \end{array}
$$
Both are least at $\rho=1$. In the first case $u\le2-H$, giving the lower bound $8H-H^2$. In the second $u\le4/3$, giving at least $15-6(4/3)^2$. Thus each paired integral is nonnegative, as is any remaining unpaired part at negative $z$. This proves the lemma.

Apply the lemma to the cold lead. Its contribution must be negative by zero reserve, hence $ra<1$. At $E=v$ the two external logits coincide and $z_H>z_C$ because the arguments of $\Psi$ differ by $b>0$. At positive infinity $z_H=E+O(\log E)$ and $z_C\ge a(E-V)+e$ for large $E$. The first estimate follows from the positive hot shift equation and $1-F(E)\ge1/2$. Thus $z_H=z_C=z$ somewhere above $v$. There $F(x_C)<F(z)<F(x_H)$ because the hot displacement is positive and the cold one negative. By stationarity the excess there is
$$
 B=-2(f_H-F(z))(f_C-F(z))/g(z)>0.
$$
This contradicts the empty positive set. It also proves strict improvement relative to the prohibiting model. At the minimizer of (1), dropping the positive integral strictly reduces the bound, and that reduced bound applies to every no-direct design.

Finally $B$ is negative at $E=v$ since the two contacts cannot both have zero displacement there. At large $E$ take any fixed positive hot trial shift. Its reward divided by $F(E)$ grows linearly with positive slope since $a>1$, whereas the direct reward divided by $F(E)$ is bounded by $b$. Thus the positive direct set is bounded away from both ends. Analyticity gives the asserted finite union. In fact there is a uniform finite bound on the number of intervals over all parameters by uniform finiteness in the o-minimal real exponential field. All predicates here use arithmetic, inequalities, exponentials and uniquely defined real roots. This last observation uses the standard o-minimality theorem for the real exponential field and is not needed for (2).

## 5. Global optimization and comparison with directional transfer

Differentiation of the minimized pressure is valid by continuity and uniqueness of the minimizer, using the upper and lower difference quotients with the old and new parameters. For instance, at any finite maximizing voltage,
$$
 0= a I_D+\sum_{(l,h)}[b f_C+H_C]_l^h+\frac{(d-e)P_r(V)}{V^2},   \tag{6}
$$
where the endpoints are in physical energy and $I_D$ is the direct current. Indeed the separate integrals in (1) are independent of voltage. At fixed $E$ the remaining derivative of $B$ equals $a(f_H-f_C)+\partial_E(b f_C+H_C)$, treating $b$ as independent of energy. No endpoint derivative is needed since $B=0$ there.

Write $W_0(a)=A(a-1,0)+r A(ra-1,0)$ in this section. Then $(aW_0'-W_0)'=aW_0''>0$. At $a=1$ the hot shift vanishes and the cold logit lies strictly between $rx$ and $x$ except at zero. Thus $aW_0'-W_0=\sum\int z_i j_i<0$. At $a=1/r$ the sign is positive by the hot contact. This proves (3)'s uniqueness claim.

For the large-voltage expansion, first forbid the direct path. With $\epsilon=1/V$, solve the local minimization of
$$
 \frac{A(a-1,d)+rA(ra-1,e)}{a+\epsilon(d-e)} .
$$
The solution at $\epsilon=0$ is $(a_r,0,0)$ by reflection and strict convexity. The Hessian there is positive definite, since the integrated contact Hessians are weighted Gram matrices of affine functions and the quotient is stationary. The implicit function theorem gives a smooth stationary branch, globally minimizing since the numerator minus the stationary value times the denominator is convex. The value is even under $\epsilon\mapsto-\epsilon$, with both offsets changing sign. Its offsets at first order satisfy $A_{dd}(a_r-1,0)d=\epsilon P_\infty$ and $rA_{dd}(ra_r-1,0)e=-\epsilon P_\infty$. Taylor expansion gives (4). At these prices the direct reward adds at most $V\int_v^\infty f_H\,dE\le Ve^{-v}$ in power. This proves (4) without excluding any direct operation. These estimates are locally uniform for $0<r<1$ by the implicit function theorem.

Near zero voltage use $I^2\le\pi^2/3-2q$ for the single incoming hot mode. Indeed among all incoming occupations with its particle moment, the filled step minimizes energy. Hence $P_r(V)\le(\pi/\sqrt3)V$. This and (4) prove the compactified maximum in (2). On compact ratio intervals the joint continuity and local uniformity above imply continuity of $P_*$ and $P_\infty$. Near any such ratio sufficiently large finite biases are strictly worse than $P_\infty$, uniformly on a neighborhood by the strictly positive coefficient in (4).

The [directional comparison](../2026-12-19-jeffreys/frontier.md), Section 5, gives $P_D=(\pi^2/12)(1-r)^2$. Its representative lead temperatures lose strictly at any positive current by the squared-current terms. Thus $P_r(V)<P_D$ at finite $V$, since an approaching sequence there would have current bounded away from zero. At the escaping endpoint the optimizing zero-charge profiles in (3) have total heat sum $P_\infty$ and zero reserve by $a_r W_0'=W_0$. They spend a strictly positive reverse divergence on top of the two directional incoming divergences. Indeed each contact entropy is the sum of both Bernoulli relative entropies and its two occupations differ on a set of positive measure. Each incoming divergence is at least the directional cost for that heat by the representative argument. Thus the directional temperature inequality is strict here too. This proves the upper comparison. The strict lower comparison follows by using the fixed-voltage result at the direct optimum.

## 6. Attainment in the limit and coexistence

The minimizing profiles describe limiting actions. At finite voltage, use the moment identities from Section 3 and reduce power by a small positive $\epsilon$, keeping heat fixed. Contacted occupations can be changed on two short separated intervals of each lead away from the direct bands to restore these four target moments by an invertible two-by-two linear system per lead. Changes are $O(\epsilon)$ and stay interior. The score loss is quadratic by pointwise stationarity. This leaves strictly positive internal reserve $(b/V)\epsilon-O(\epsilon^2)$. The [finite realization argument](../2026-12-19-jeffreys/transition.md), Section 2, now applies. At infinity use large finite voltages and (4).

Conversely an approaching sequence at a finite positive limiting voltage has vanishing score shortfall at the limiting prices. At each energy this shortfall consists of the loss from choosing the wrong direct fraction plus the two nonnegative contact losses on the remaining capacities. On compact intervals away from the isolated ties and zero prices, the strict choice and unique contact occupations force convergence of spectral currents in local mean. This uses the contact score's divergence to minus infinity as the proposed occupation goes to either extreme. Hot heat tails also converge. Favorable contact heat is bounded by $|E|F(|E|)$, and at large $|E|$ unfavorable heat is charged by at least $(a-1)/2$ times its magnitude in the vanishing shortfall, since the hot price difference before entropy is $(a-1)E+d$. Direct tails at bounded voltage are exponentially small. Thus the limiting hot heat is uniquely determined.

In particular the number of probes cannot stay bounded. On a fixed negative-energy interval the limiting hot return is analytic and nonaffine, since its positive-energy shift grows unboundedly but sublinearly. A bounded number of affine probe logits cannot give this limit. Pass to a subsequence on which each converges in coefficients or diverges almost everywhere, using a limiting unit direction in the latter case. The optimal occupation would have to agree almost everywhere with one of the finitely many limiting returns at each point, impossible by analyticity. The same argument applies at escaping voltage, using $(a_r,0,0)$ from (3). On each fixed hot interval direct use is unfavorable eventually, and the integrated shortfall vanishes by (4). Thus a diverging reservoir count is necessary in every global optimizing sequence.

Finally let $\mathcal U=\{r:P_*(r)>P_\infty(r)\}$. This set is open, empty near zero by [the cold-end certificate](cold.md), and contains an interval ending at 1 by [the linear limit](linear.md). At any interior boundary point take a sequence in $\mathcal U$ converging there. Its maximizing voltages stay bounded above by (4), and away from zero by the particle bound. Passing to a convergent subsequence gives a finite maximizing voltage at the boundary. The escaping value also optimizes there by continuity. This proves coexistence, without identifying the number of such boundary points.
