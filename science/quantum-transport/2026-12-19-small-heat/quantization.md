---
title: "How much does one additional equilibrium state buy?"
subtitle: "The exact approximation cost at small heat, with no order of limits"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

# 1. Statement

Use the one-mode external leads of the [reciprocal Jeffreys frontier](../2026-12-19-jeffreys/frontier.md), with temperatures $H>C>0$, hot potential zero and cold potential $V>0$ optimized. Each floating probe is a positive-temperature Fermi reservoir satisfying separate particle and energy balances. Permit at most $N\ge2$ probes and arbitrarily many **finite** modes on each. All exchanges are reciprocal. Write $p_{N,\infty}(q)$ for the power supremum at exact positive hot heat $q$, and $p_\infty(q)$ for that with no probe-count limit. Use $k_B=h=1$ and the full real energy line.

Put
$$
 \begin{aligned}
 g(x)&=(2+2\cosh x)^{-1},\qquad L=\pi^2/3,\qquad
 \psi(x)=x^2\tanh(x/2),\\
 w_H&=\frac{C}{16L^4 H^7},\qquad
 w_C=\frac{1}{16L^4 H^4 C^2},\\
 E_n&=\inf_{a_i,b_i\in\mathbb R}
       \int_{\mathbb R}g(x)\min_{1\le i\le n}|\psi(x)-a_i-b_i x|^2\,dx,\\
 D_N&=\min_{1\le j<N}\{w_H E_j+w_C E_{N-j}\}.
 \end{aligned} \tag{1}
$$
The definition of $E_n$ allows the same line to be used on several disconnected energy regions.

**Proposed theorem.** As $q\downarrow0$, uniformly over integers $N\ge2$,
$$
 \boxed{\displaystyle
 p_\infty(q)-p_{N,\infty}(q)=(1+o(1))D_N q^4.} \tag{2}
$$
The constants are strictly positive, with $E_1=7\pi^4/45-\pi^2/3$ and
$$
 \boxed{\begin{aligned}
 E_n&\sim \frac{\Lambda^5}{720 n^4},
 &\Lambda&=\int_{\mathbb R}\left(g(x)|\psi''(x)|^2\right)^{1/5}\,dx ,\\
 D_N&\sim\frac{\Lambda^5}{720 N^4}(w_H^{1/5}+w_C^{1/5})^5 .
 \end{aligned}} \tag{3}
$$
In particular the second line of (3) gives the exact leading power gap in (2) whenever **both** $q\to0$ and $N\to\infty$, however quickly $N$ grows. The formulas also hold under a positive heat cap $q$, and for distinct probe Fermi states and passive rational symmetric scattering of unrestricted order.

The fourth-order remainder at $N=2$ is $(w_H+w_C)E_1$. More generally the ratio of the optimal high-resolution hot and cold counts in the limiting approximation problem is $(C/H)^{3/5}$. The larger share goes to the cold contact. Although the physical profiles are almost affine when $q$ is small, it is the deviation of their curvature from zero that sets the cost of finite probe count.

# 2. Reduction to two affine approximation problems

We detail the uniformity needed in this reduction. Use $F(x)=(1+e^x)^{-1}$, $g=-F'$, $D=H-C$, $\eta=D/H$, $v=V/D$ and $\Sigma=(\eta q-p)/C$. For lead $l=H,C$ put $x=(E-\mu_l)/T_l$, $T_H=H,T_C=C$, $\mu_H=0,\mu_C=V$,
$$
 (u_H,u_C)=(q/H^2,(p-q)/C^2),\qquad
 (n_H,n_C)=(p/(VH),-p/(VC)).
$$
Let $J$ denote the scalar Jeffreys cost. The reward maximum is
$$
 H_0(x,b)=\max_\ell(b-\ell)(F(x)-F(x+\ell)).
$$
Write $\ell_*(x,b)$ for the maximizing shift. These definitions and their smoothness properties are given in [the frontier proof](../2026-12-19-jeffreys/frontier.md).

It suffices for lower bounds on loss to consider sequences with
$$
 p_\infty(q)-p=O(q^4/N^4),\qquad
 p=\eta q-\frac{H+C}{LH^3}q^2+O(q^3). \tag{4}
$$
This restriction will be justified by the matching constructions. The finite-voltage exclusion in the frontier proof implies $v\to\infty$ and $v\gtrsim N^2/q$. Its constants are uniform in probe count. Use the zero-offset prices $b_l=J'(u_l)x$ in the same frontier proof. The direct exchange can add at most $O(q^3(1+v)^3e^{-v})=o(q^4/N^4)$ by $v\gtrsim N^2/q$. By the mean value theorem on its scalar frontier equation,
$$
 p_\infty(q)-p=(C+O(q))\left(\Sigma-\sum_l T_lJ(u_l)\right).
$$

Consequently up to an additive $o(q^4/N^4)$ the power gap bounds below $(C+O(q))$ times the integrated loss in the contact rewards. At each lead and energy that loss is at least the minimum among the following $N+1$ nonnegative numbers, omitting absent probes,
$$
 H_0(x,b_l),\qquad
 H_0(x,b_l)-(b_l-\Delta_i)(F(x)-F(x+\Delta_i)),\qquad
 \Delta_i=z_i(E)-x. \tag{5}
$$
Indeed, each contact uses its fraction of the incident mode, and unused capacity, including direct exchange, is charged at zero contact reward. The integrated direct reward was already bounded separately. Every $\Delta_i$ is affine in the local $x$.

Set $h_H=1,h_C=-C/H$ and
$$
 f_{l,q}(x)=\frac{\ell_*(x,b_l)-b_l/2}{q^2},\qquad
 \gamma_l=-\frac{h_l^2}{4L^2T_l^4}.
$$
On every fixed compact interval,
$$
 f_{l,q}\longrightarrow\gamma_l\psi
       \quad\text{with two continuous derivatives}. \tag{6}
$$
This follows by Taylor expansion
$\ell_*=b/2-\tanh(x/2)b^2/16+O(b^3)$, smooth on compact sets, and $b_l/q\to 2h_l x/(LT_l^2)$ by (4) and $v\to\infty$. Notice $C T_l\gamma_l^2=w_l$.

The contact loss at small logit error $\Delta_i-\ell_*$ on any such compact is
$$
 (1+o(1))\,g(x)(\Delta_i-\ell_*)^2, \tag{7}
$$
uniformly when the error tends uniformly to zero. This follows from Taylor expansion at the stationary point, with second derivative tending to $-2g(x)$. Conversely for a difference bounded away from zero the loss is bounded below by a positive constant uniformly as $q\to0$. Indeed the limiting maximizer is unique and the reward tends uniformly to $-\infty$ as $|\Delta_i|\to\infty$ on a compact $x$ interval. The unused loss $H_0/q^2$ tends to $g(x)(h_l x/(L T_l^2))^2$, strictly positive for $x\ne0$.

# 3. A sharp cell inequality for arbitrary measurable sets

If $f$ is twice continuously differentiable on a compact interval with $|f''|\ge d>0$, then for every measurable subset $S$ of length $h$ and every affine function $\ell$,
$$
 \int_S |f-\ell|^2 dx\ \ge\ \frac{d^2 h^5}{720} . \tag{8}
$$
The set can have any number of connected components. To prove this assume $h>0$ and reverse signs if necessary to have $f''\ge d$. Let $p_2$ be the monic quadratic orthogonal to $1,x$ on $S$. It has two distinct real roots in the convex hull of $S$. Otherwise multiplication by a constant or by a linear factor removing a single sign change contradicts the orthogonality. Subtract from the convex function $f-d x^2/2$ the affine chord joining its values at these roots. The result is nonpositive between the roots and nonnegative outside. Integrating against $p_2$ therefore gives
$$
 \int_S (f-\ell)p_2\,dx\ge \frac d2\int_S p_2^2\,dx.
$$
By Cauchy–Schwarz we need only $\int_S p_2^2\ge h^5/180$.

Translate the monic quadratic to $x^2-a$. Among all sets of length $h$ the least integral of $(x^2-a)^2$ is obtained by its lowest sublevel set of that length, by exchanging higher and lower values. It is symmetric with positive half $[r,r+h/2]$ for some $r\ge0$. Allowing $a$ to be reoptimized on that set gives $h$ times the variance of $(r+U)^2$ with $U$ uniform on $[0,h/2]$. This is smallest at $r=0$ since $\operatorname{Cov}(U,U^2)>0$. The value there is $h^5/180$. This proves (8), with equality for a quadratic of constant curvature on an interval and its least-squares line.

For $\psi$ one has $\psi''>0$ on $x>0$ and $\psi''<0$ on $x<0$. Indeed
$$
 \psi''=2\tanh(x/2)\big(1-\tfrac14 x^2\operatorname{sech}^2(x/2)\big)
                  +2x\operatorname{sech}^2(x/2)
$$
and $\cosh u>u$ for $u\ge0$. Moreover the tangent map
$$
 {\cal T}_f(x)=(f'(x),f(x)-xf'(x))
$$
is injective for $f=\psi$ since the slope is strictly increasing on the positive half, is even, and the tangent intercept is strictly negative on the positive half and odd. In particular finitely many disjoint compact intervals avoiding zero have disjoint compact tangent images, also for either nonzero multiple in (6). Applying (8) on just one fixed positive interval already gives $E_n\gtrsim n^{-4}$ by splitting into minimizer sets and Jensen's inequality. The projection of $\psi$ onto affine functions is $3x$, since $g'=-g\tanh(x/2)$. With $g''=g-6g^2$ and $\tanh^2(x/2)=1-4g(x)$, integration by parts gives
$$
 E_1=\int g(\psi-3x)^2=\tfrac13\int x^4g(x)\,dx-L
 =7\pi^4/45-L.
$$
Here $\int x^4g=7\pi^4/15$ follows by the alternating fourth-power series. Each $E_n$ is attained. On a minimizing subsequence each line converges in coefficients or escapes with a converging normalized direction, hence diverges pointwise except possibly at one point. Fatou's lemma gives a minimizer using the bounded lines, padding as needed. A new line passing through a point of strict discrepancy improves the minimum on a neighborhood of that point. Thus $E_{n+1}<E_n$, and $D_{N+1}<D_N$.

# 4. Lower bounds at fixed and growing count

**Fixed $N$.** Pass to a subsequence so that each scaled affine line
$$
 \ell_{li,q}(x)=(\Delta_i(x)-b_l(x)/2)/q^2
$$
either converges in both coefficients or has coefficient norm diverging with normalized pair converging. In the latter case its absolute value diverges pointwise except possibly at one $x$. A line with finite limiting coefficients at one lead must have physical slope tending to $1/T_l$, so cannot have finite coefficients at both. Let $n_l'$ count finite lines at each lead. The pointwise lower limit of (5) divided by $q^4$ is at least $g(x)$ times the squared distance of $\gamma_l\psi(x)$ to the finite limiting lines there, except on a finite set. This follows from (6)–(7), the uniform positive cost away from the maximum, and the diverging scaled cost of the unused option at $x\ne0$. With no finite lines the lower limit is infinite almost everywhere. By Fatou's lemma on the two leads, each $n_l'\ge1$ is necessary and the limiting lower bound after integration and multiplication by $C$ is at least $\sum_l w_l E_{n_l'}\ge D_N$.

**Growing $N$.** Fix finitely many disjoint closed intervals avoiding zero in each lead coordinate, with positive lengths and positive separation within each lead. They lie in fixed compact sets. At each point select the smallest loss in (5), resolving ties by the first index. Outside a set of length $O(1/N)$ on these intervals, the selected option uses a line and
$$
 |\ell_{li,q}-f_{l,q}|\le N^{-3/2}. \tag{9}
$$
Indeed failure costs at least a fixed multiple of $q^4/N^3$ there by (7), the compact lower bounds of Section 2, and the unused loss of order $q^2$. Its integral is $O(q^4/N^4)$ by (4).

Discard also points satisfying (9) where the selected line's slope differs from $f_{l,q}'$ by at least a fixed small $d_0>0$. For each line and interval this has length at most $4N^{-3/2}/d_0$ since the derivative of the difference is monotone by (6), with at most two portions where its magnitude is at least $d_0$. Summing over lines costs $O(N^{-1/2})$. On the remaining sets each selected line lies within $O(d_0+N^{-3/2})$ in coefficient space of the limiting tangent image of its interval, up to an additional $o(1)$ by (6). Choose $d_0$ sufficiently small that one line can occur in only one such interval within a lead. Nor can it occur for both leads since its physical slope must tend to $1/T_l$. Thus the sum of the numbers $n_I$ of selected lines across all these intervals is at most $N$.

On each interval $I$ let $h_I$ be its remaining length, $h_I=|I|-o(1)$. Apply (7) and (8) to the separate sets selected within $I$, then Jensen's inequality for their lengths. After multiplying by $C$ and dividing by $q^4$ we obtain, up to a common factor $1-o(1)$, the lower bound
$$
 \sum_I \frac{w_{l(I)}(\min_I g)(\min_I|\psi''|)^2\,h_I^5}{720 n_I^4}
 \ \ge\
 \frac{\left(\sum_I [w_{l(I)}(\min_I g)(\min_I|\psi''|)^2]^{1/5}
 h_I\right)^5}{720 N^4}.
$$
Here $l(I)$ denotes its lead, and the inequality is Hölder's. Refine the intervals with arbitrarily small gaps on arbitrarily large compact subsets of the two punctured lines. The expression in parentheses tends to $(w_H^{1/5}+w_C^{1/5})\Lambda$, proving the desired joint lower bound. The order is to hold the finite set of intervals fixed through the limit, then exhaust the integrals. In particular convergence of (6) needs no rate depending on $N$.

The same proof for the scalar problem $E_n$ uses $f=\psi$ directly and no unused option. Start with any sequence of lines having error $O(n^{-4})$, discard the same two exceptional sets by their squared-error and length bounds, and use one lead with weight one. This gives $\liminf n^4 E_n\ge\Lambda^5/720$.

# 5. Constructing the contact lines

For the upper bounds on loss choose $p$ just below the claimed optimum. We will specify the margin at the end. In both regimes $p$ satisfies (4). Start with the **zero-charge** scalar profiles at $b_l=t_l x$, $t_l=J'(u_l)$. Denote their shifts by $\ell_l(x)=\ell_*(x,t_l x)$ and their scaled deviations $(\ell_l-t_l x/2)/q^2$ again by $f_{l,q}$. Equation (6) still holds. These profiles attain exactly $u_l$ and zero charge. Use a common bias so large that the required $n_l=o(q^2/N^2)$, for instance $v=N^2/q^2$. Since both contact systems use independent probe labels, they can operate simultaneously. No direct swaps are used in this construction.

For a contact using the full lead mode at each energy, the integrated loss at its **fixed** heat price, compared to the optimal profile, equals its extra entropy cost over $T_l J(u_l)$ once the two desired moments are restored. There is no charge price in this construction.

**Uniform derivatives.** On the whole line
$$
 |\ell_l(x)|\le |t_l x|,\qquad
 |\ell_l'(x)|\lesssim q,\qquad |\ell_l''(x)|\lesssim q^2 . \tag{10}
$$
For the last two differentiate the stationarity equation $P(x,\ell)=t_l x$,
$$
 P=\ell+(1-F(x))(e^\ell-1)+F(x)(1-e^{-\ell}) .
$$
The first bound follows from monotonicity and $P_\ell\ge1$. On this solution $|P_x|+|P_{xx}|\lesssim q^2$, $|P_{x\ell}|\lesssim q$ because $P_x=g(x)(e^\ell+e^{-\ell}-2)$ and $|t_l|\le1/4$ for small $q$. Also $|P_{\ell\ell}|\le P_\ell$. Implicit differentiation proves (10). In particular $|f_{l,q}|\lesssim 1+x^2$ by Taylor expansion at zero and (10), since $\ell_l(0)=0,\ell_l'(0)=t_l/2$.

**Fixed count.** Fix a split in (1) and finite lists of affine lines approximating its two infima to arbitrary accuracy. Use the corresponding least-error assignments for $\psi$. These are finite unions of intervals after merging identical lines and resolving ties. The only additional equality points beyond intersections of lines are intersections of $\psi$ with pairwise mean lines, of which there are finitely many by strict curvature on each half-axis. Ignore unused lines. Refit by least squares under $g$ on each assigned set, without changing the sets. This cannot increase the error and makes every residual orthogonal to $1,x$ on its set.

For each refitted line $\ell$ use the physical logit shift $t_l x/2+q^2\gamma_l\ell(x)$ on its set. Its slope added to the original lead slope leaves the physical inverse temperature positive. By (6), (10) and exponential tails, the error in the two moments is $o(q^2)$ because the order-$q^2$ term is the integral of the residual times $g(1,x)$, which vanishes. Add to all lines of this lead the same affine adjustment to the shift, of size $o(q^2)$ in coefficients, restoring the charge and heat exactly. Indeed the limiting Jacobian of those moments against a common intercept and slope is $\operatorname{diag}(1,L)$, and the first two derivatives converge or stay bounded on small control neighborhoods by exponential tails. The loss divided by $q^4$, integrated with the physical Jacobian $T_l$ and multiplied by $C$, now tends to $w_l$ times the refitted weighted error. This follows from (7) and dominated convergence. For clarity, along the logit segments the reward second derivative is bounded by $C_1(1+|x|)e^{-|x|/2}$ for small $q$, and the shifts differ from the ideal by at most $C_2 q^2(1+x^2)$ for these fixed lines. This proves the external approximation bound for any fixed $N$.

**Growing count on compact intervals away from zero.** Take large $T>3$, small $\rho\in(0,1/2)$ and fixed small $\epsilon>0$. Reserve a fraction at most $\epsilon$ of all $N$ lines for the center and the two tails of each lead, allocating a positive multiple of $\epsilon N$ to each of these six pieces. On $\rho\le |x|\le T$ split further at $-2,-1,1,2$ with separate lists on the resulting intervals. Use the other lines in proportion to the integral of
$$
 d_l(x)=(w_l g(x)|\psi''(x)|^2)^{1/5},
$$
rounding counts to integers with bounded error. Within each interval use consecutive cells of equal $d_l$ mass. Widths are $O(1/N)$ for these fixed choices.

On a cell $I$ of width $a$ take the $g$-weighted least-squares affine fit to the actual scaled profile $f_{l,q}$. For the fitted line $\ell_I$ use the shift $t_l x/2+q^2\ell_I(x)$. The fitted line has bounded slope for fixed compact sets by the bounded derivative of $f_{l,q}$ and the covariance formula for a regression slope. The logit error is $O(q^2 a^2)$ uniformly by Taylor expansion and boundedness of the projection after rescaling the cell to unit length. More precisely, at its center $x_I$ the integrated loss on this cell, multiplied by $C T_l$ and divided by $q^4$, is
$$
 (1+o(1))\,w_l g(x_I)|\psi''(x_I)|^2\,a^5/720. \tag{11}
$$
Indeed after removing the constant and linear Taylor terms, the rescaled profile divided by $a^2$ is uniformly its quadratic term plus $o(1)$ by (6). The rescaled weight tends uniformly to its center value. The quadratic computation in (8) gives $1/720$, and (7) gives (11). This use of the actual profiles avoids an error of order $q$ in their scaled values, which could otherwise exceed $N^{-2}$. The moment discrepancy of the compact pieces is $o(q^2/N^2)$ by orthogonality to $1,x$ under $g$ on each cell and convergence of the Fermi derivative to $-g$ uniformly there.

Writing $\Lambda_c$ for the sum of the masses of the retained compact pieces, summing (11) gives an upper bound
$$
 (1+o(1))\,\Lambda_c^5/(720(1-\epsilon)^4 N^4)
$$
on the compact loss after scaling by $C/q^4$. This uses that the mass of each cell is $(1+o(1))\Lambda_c$ divided by the number of lines assigned to the compact pieces, by the allocation and rounding.

**Center and tails.** On each of the six pieces let $n$ denote its assigned count. On $[-\rho,\rho]$ use a uniform mesh and tangent lines to the ideal shift. By (10) their total loss is $O(q^4\rho^5/n^4)$ and both moment errors are $O(q^2\rho^3/n^2)$ by Taylor's theorem. For each tail use $s=|x|$ with consecutive left endpoints
$$
 s_k=T+20\log(n/k),\qquad k=n,n-1,\ldots,1,
$$
and endpoint $+\infty$ after $s_1$. Use the tangent line to the ideal shift at each left endpoint. On such a cell the logit error has magnitude at most $C_1 q^2(s-s_k)^2$. The tangent shifts and the ideal shifts are bounded by $C_2 q s$ by (10), so all intervening logits have magnitude at least $s/2$ for small $q$. Therefore loss and absolute particle and heat moment errors are bounded pointwise by a fixed constant times
$$
 q^4 e^{-s/4}(s-s_k)^4,\qquad
 q^2 e^{-s/4}(s-s_k)^2,
$$
respectively. For $k>1$ the width is at most $40/k$, and $e^{-s_k/4}=e^{-T/4}(k/n)^5$. The final cell is integrated directly. Summing gives loss $O(q^4 e^{-T/4}/n^4)$ and moment errors $O(q^2 e^{-T/4}/n^2)$ with absolute constants for the given temperatures.

**Restoring the moments.** In the growing case adjust two groups of intercepts per lead, on $[-2,-1]$ and $[1,2]$. The columns tend to $\int_I g(x)(1,x)\,dx$ for each group $I$, independent by separated means. The second derivatives are bounded. Thus both moments can be restored exactly by adjustments of size at most
$$
 \left[o(1)+O\big((\rho^3+e^{-T/4})/\epsilon^2\big)\right]q^2/N^2 .
$$
This includes the desired small nonzero charge $n_l$. The loss change on these groups is at most a constant times the product of this adjustment size with $q^2/N^2$, plus its square. Indeed use bounded reward second derivatives, vanishing first derivative at the ideal profile and Cauchy–Schwarz with (11) and (7) on these fixed groups. The constant is independent of $T,\rho$ for $\epsilon<1/2$ in the limiting estimates since $\Lambda_c$ is bounded by the full mass. Send first $q\to0$ and $N\to\infty$ together, then $\rho\to0$ and $T\to\infty$, finally $\epsilon\to0$. The scaled loss multiplied by $N^4$ thus has achievable upper limit at most $(w_H^{1/5}+w_C^{1/5})^5\Lambda^5/720$.

For the scalar upper bound in (3) use the same compact meshes and tail construction directly on $\psi$, with one unit weight, no moment restoration and $\psi''$ bounded globally. This proves (3) for $E_n$ together with Section 4. The formula for $D_N$ follows by minimizing $w_H/j^4+w_C/(N-j)^4$ and rounding. Neither count can remain bounded in an optimal split since $E_n>0$ for finite $n$.

# 6. Exact physical realization

For fixed $N$ choose $p=p_\infty(q)-(D_N+\kappa)q^4$ with any fixed $\kappa>0$. In the growing case choose
$$
 p=p_\infty(q)-\left(\frac{(w_H^{1/5}+w_C^{1/5})^5\Lambda^5}{720}
                   +\kappa\right)\frac{q^4}{N^4}.
$$
The external approximation parameters above can be chosen to leave strictly positive entropy reserve. Indeed the available excess $\Sigma-\sum_l T_l J(u_l)$ equals $(p_\infty(q)-p)/(C+O(q))$ by the mean value theorem on the Jeffreys equation. The contact entropy in excess of those scalar costs is precisely the integrated loss once the moments are restored. The choices of truncation accuracies and mesh parameters respect the fixed positive slack for all sufficiently small $q$ and large $N$ in the growing regime.

Only the chosen $N$ probe labels are needed. Here are details ensuring this point under exact balances. For each fixed design with strict reserve, truncate the remaining infinite tails far out and decrease contact transmissions slightly below one. Restore both lead moments by the same two logit controls per lead used above, with arbitrarily small changes by nonsingularity. Select two separated subintervals on each lead with fixed nonzero current sign on each. Such intervals exist since the heat is nonzero, there are finitely many pieces and the Fermi differences are continuous on each piece. The four transmission controls obtained by multiplying on those intervals are interior and have independent columns in the four lead moments.

Each used contact label has signature $y_i=(-A_i,-B_i)$ if its physical logit is $A_i+B_iE$. If three or more labels are used, perturb the signatures by arbitrarily small amounts to make all distinct and spanning the affine plane, restoring the four lead moments via the interior transmission controls. With two labels they are already distinct by slope. Strict reserve persists. The required internal outgoing vectors $b_i$ equal the incoming lead currents in particle and energy moments, sum to zero, and obey $\sum_i y_i\cdot b_i>0$ by the reserve identity. With at least three labels the [internal completion](../2026-12-19-contacts/distinct.md) uses only these signatures. It distributes the positive reserve over all pairs, solves the residuals with perpendicular currents and implements two independent moment bands on each pair with enough parallel modes. With just two labels, use their single edge directly. The same positive pairing puts its required vector strictly inside the cone of two available directions, which can be implemented with interior transmissions and finite parallel modes.

The four external controls and two internal controls per edge of a spanning tree have full rank for both moments at each lead and all but one probe. The last probe balances automatically by conservation. The [rational gate construction](../2026-12-19-contacts/rational.md) restores these equations exactly at sufficiently large finite order by uniform integrated convergence on a small control ball and Brouwer's theorem. This requires no new physical terminals. The number of modes and rational order needed may be extremely large.

Sending $\kappa\downarrow0$ completes the proof for exact heat. Every joint sequence has a subsequence of fixed $N$ or with $N\to\infty$, so the relative statement (2) is uniform. Under a heat cap, any competing sequence must use actual heat $q'\sim q$ by the expansion $p_\infty(q)\sim\eta q$ and the exact-heat construction. The unrestricted frontier is increasing near zero. Apply (2) at $q'$ with the same $N$ and use $(q')^4\sim q^4$ to obtain the same gap.

# 7. Interpretation

The leading reciprocal power coefficient only needs two reservoirs when their mode counts are free. A fourth-order comparison distinguishes additional equilibrium states. Each new affine line can approximate another energy region, with a cost determined jointly by Fermi occupation and curvature. Local line reuse on disconnected sets and reuse across leads were allowed in the upper bound on performance. The limiting constant survives these freedoms because tangent slopes and intercepts identify the active region at high resolution. This result sets no limit on voltage, delay or modes. It does not predict the device size needed to approach the coefficient at any particular operating point.
