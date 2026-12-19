---
title: "Two floating reservoirs at growing mode count"
subtitle: "An exact crossover, bias selection, and the remaining fourth-order loss"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

# 1. Results

Use the [growing-budget model](crossover.md) with at most two Fermi probes, one mode on each external lead and at most $M$ probe modes in total. Each probe separately balances particles and energy. The two reservoirs can have different mode counts, states and temperatures. Use reciprocal scattering, full-line energies, $k_B=h=1$, $H>C>0$, $\mu_H=0,\mu_C=V>0$. Optimize bias and probe states. All achievability results also hold for passive rational symmetric scattering of unrestricted finite order with distinct probe states. Use
$$
 D=H-C,\quad \eta=D/H,\quad v=V/D,\quad
 g_0=1/C-1/H,\quad g(x)=\frac1{2+2\cosh x},\quad L=\pi^2/3.
$$
Let $p_{2,M}(q)$ and $p_\infty(q)$ be the power suprema at **exact** positive heat $q$ for this model and the unrestricted reciprocal model, respectively. Write $P_{2,M}(\delta)$ for the power supremum under the relative Carnot deficit constraint $p\ge(1-\delta)\eta q$ with $q>0$. Set
$$
 \begin{aligned}
 A&=\frac{H+C}{L H^3},&
 U&=\frac{H+C}{H^3},&
 K&=\frac{\eta^2}{A},\\
 b(v)&=\frac{4C}{3}\sqrt{\frac{g_0}{H^3 v^3g(v)}},&
 a(m)&=A+\min_{v>0}\left(\frac U{v^2}+\frac{b(v)}{\sqrt m}\right).
 \end{aligned} \tag{1}
$$
The reciprocal [Jeffreys frontier](../2026-12-19-jeffreys/frontier.md) gives $p_\infty(q)=\eta q-Aq^2+O(q^3)$. A pair of probes recovers this expansion through second order exactly when $Mq\to\infty$. Here are sharper statements.

**Proposed theorem, first part.** Jointly as $q\downarrow0$ and $M\to\infty$, at arbitrary relative rates,
$$
 \boxed{\eta q-p_{2,M}(q)\ \sim\ q^2 a(Mq).} \tag{2}
$$
This also holds for a positive heat cap $q$. For $Mq\to m\in(0,\infty)$ every sequence achieving (2) has $v\to v_m$, the **unique** minimizer in (1), and uses asymptotically half the mode budget on each probe. The temperature pair of the probes tends to the temperature pair of the leads, up to labeling. The optimum $v_m$ increases from the direct optimum $v_*$ solving $v\tanh(v/2)=3$ toward infinity as $m$ runs from zero to infinity.

Equivalently, let $z(s)>0$ be the unique solution
$$
 \eta=\min_{v>0}\left\{(A+U/v^2)z+b(v)\sqrt{z/s}\right\},
 \qquad s>0.
$$
Jointly as $\delta\downarrow0$ and $M\to\infty$,
$$
 \boxed{P_{2,M}(\delta)\sim \eta\delta\,z(M\delta).} \tag{3}
$$
The limiting forms at $M\delta\to0$ and $M\delta\to\infty$ are respectively $(M/2)K_*\delta^2$ and $K\delta$, with $K_*=(9/8)(H/C)D^2 \max_v v^3g(v)$ for $v>0$.

**Second part, the remaining gap.** Jointly as $q\downarrow0$, $Mq\to\infty$, put
$$
 B=\frac{7\pi^4}{45}-\frac{\pi^2}{3},\qquad
 \Xi=\frac{C B}{16L^4}\left(\frac1{H^7}+\frac1{H^4 C^3}\right).
$$
Then
$$
 \boxed{p_\infty(q)-p_{2,M}(q)\ \sim\
       \frac{Uq^2}{\log^2(Mq)}+\Xi q^4 .} \tag{4}
$$
The logarithm is natural. The same gap holds under the heat cap. The first term is the cost of nonzero charge at a bias limited by internal transmission in the Fermi tail. The second comes from fitting each optimal lead profile by a single physical Fermi line. In particular, even optimizing over all finite mode counts for two probes leaves a gap asymptotic to $\Xi q^4$. Reaching the fourth-order scale with two probes requires $\log(Mq)$ of order at least $1/q$.

# 2. Concentration at the external leads

Write $F(x)=(1+e^x)^{-1}$, $g=-F'$. We first study any sequence with
$$
 p=\eta q-O(q^2),\qquad
 \Sigma=(\eta q-p)/C=O(q^2),\qquad q\downarrow0.
$$
All constants in estimates may depend on the temperatures. Let $R$ be the entropy on the internal edge. Write $z_i(E)=\beta_i(E-\mu_i)$ for any probe or lead logit and use mode-summed transmission $T_{ij}$. We need four consequences.

1. The bias is bounded below by a positive constant. Indeed the total unsigned lead particle current is $O(q)$. Where $|z_i-x|\ge1$ for a partner of a lead at $x=(E-\mu_l)/T_l$, use the entropy bound directly. Elsewhere $|F(x)-F(z_i)|\le e^{1-|x|}|x-z_i|$, and Cauchy–Schwarz with unit capacity gives $O(\sqrt\Sigma)$.
2. After relabeling there is one probe per lead with
   $$
    \beta_{i(l)}=1/T_l+o(1),\qquad z_{i(l)}(\mu_l)=o(1),
          \qquad l=H,C. \tag{5}
   $$
   Indeed Section 2 of [the growing-budget proof](crossover.md) shows that on compact lead intervals currents weighted by $x$ through partners separated in slope by any fixed gap are $o(q)$. The whole tail beyond any large fixed cutoff is arbitrarily small compared to $q$. The hot and cold signed weighted currents are $q/H$ and $(p-q)/C\sim-q/H$. Thus there must be a probe converging in slope to each lead. A subsequence with the corresponding intercept at $\mu_l$ separated from zero is impossible, since then on compact intervals the gap in logits stays bounded away from zero, giving current only $O(q^2)$. This proves (5), including the necessity of two probes.
3. On the internal edge orient the hot-like probe first. Write $Y$ for the crossing in physical energy and $X$ for its common logit. Then
   $$
    X=\frac{\beta_{i(H)}\beta_{i(C)}}{\beta_{i(C)}-\beta_{i(H)}}V+o(1)
     =v(1+o(1)).
   $$
   Here the $o(1)$ in the first expression follows from the centered intercepts in (5), even if $V$ diverges.
4. The internal weight $W$ of Section 2 of the growing-budget proof is $q/H+o(q)$, and, retaining the actual crossing in its edge estimate, for $t>1+h_0$, $h_0=1/(Hg_0)$,
   $$
    W\le tR+
       \frac{M_0 X^3 g(X)}{6g_0(t-1-h_0)^2},
       \qquad M_0=\min(M_1,M_2)\le M/2 . \tag{6}
   $$
   We used that $X>0$ eventually. Taking $t=c/q$ for sufficiently small fixed $c>0$ and using $R=O(q^2)$ gives
   $$
    M q\,X^3 g(X)\gtrsim 1 . \tag{7}
   $$
   For bounded $Mq$ the bias is therefore bounded above. If $Mq\to\infty$ and $v\to\infty$, then $v\le(1+o(1))\log(Mq)$ since $X-3\log X\le\log(Mq)+O(1)$.

# 3. Contact costs through fourth order

At lead $l$ use dimensionless moments $u_l=Q_l/T_l^2$ and $n_l=I_l/T_l$, where
$$
 (Q_H,Q_C)=(q,p-q),\qquad (I_H,I_C)=(p/V,-p/V).
$$
Write $J(u)$, $t=J'(u)$, $H_0(x,b)$ for the scalar cost, heat price and pointwise maximum of the [Jeffreys theorem](../2026-12-19-jeffreys/frontier.md), using subscript zero to distinguish the maximum from the hot temperature. Thus
$$
 H_0(x,b)=\max_\ell (b-\ell)(F(x)-F(x+\ell)),\qquad
 A_0(t,d)=\int H_0(x,t x+d)\,dx .
$$
Here $J(u)=tu-A_0(t,0)$, $t=2u/L+O(u^2)$. The lead prices $t_l x+2n_l$ yield the following bound:
$$
 \begin{aligned}
 \Sigma-\sum_l T_l J(u_l)
 &\ge R+\sum_l T_l n_l^2(1+O(q))
       +\mathcal L-O\big(q^3(1+v)^3e^{-v}\big).
 \end{aligned} \tag{8}
$$
The nonnegative $\mathcal L$ counts the deficits in the rewards of lead-to-probe contacts relative to their pointwise maxima. At each lead and energy, count its reflection and direct fraction as unused lead-to-probe capacity with reward zero.

For details, on each lead the charge term in the lower bound is
$2n_l^2-A_0(t_l,2n_l)+A_0(t_l,0)=n_l^2(1+O(q))$ by evenness in the second variable, the derivative $A_{0,dd}(0,0)=1/2$ and $n_l=O(q)$ by Section 2. The positive direct reward has the same bound as in the frontier proof. In the displacement $y=x_C-x_H$ the linear factor is
$(t_H-t_C)v+2n_H-2n_C-(1+O(q))y$, supported for positive reward on $0<y<O(q(1+v))$, and the occupation difference is bounded by $e^{-v}y$ there. This proves (8). The charge cost satisfies
$$
 C\sum_l T_l n_l^2=(1+O(q))\,\frac{Uq^2}{v^2}.
$$
Also by the mean value theorem applied to the scalar frontier equation,
$$
 p_\infty(q)-p=(C+O(q))\left(\Sigma-\sum_l T_l J(u_l)\right). \tag{9}
$$

**The affine obstruction.** Suppose $p_\infty(q)-p=o(q^2)$. Then $v\to\infty$ by (8), and $\mathcal L=o(q^2)$. We claim
$$
 \liminf\frac{C\mathcal L}{q^4}\ge\Xi . \tag{10}
$$
Fix a compact logit interval $[-B_0,B_0]$ at one lead. Put $b=t_l x+2n_l$. The maximizing logit shift satisfies
$$
 \ell_*(x,b)=\frac b2-\frac{\tanh(x/2)}{16}b^2+O(b^3) . \tag{11}
$$
Indeed the stationarity equation is
$b=\ell+(F(x)-F(x+\ell))/g(x+\ell)=2\ell+\tfrac12\tanh(x/2)\ell^2+O(\ell^3)$.
The Taylor remainders here are uniform on compact intervals.

Let $T(x)$ be the transmission to the corresponding probe of (5). On this interval the opposite probe's logit escapes to infinity in magnitude as $v\to\infty$, so its reward is nonpositive. The unused and wrong fractions thus incur at least $(1-T(x))H_0(x,b)$. Uniformly on the compact interval,
$$
 H_0(x,b)/q^2\longrightarrow g(x)\,(h_l x/(L T_l^2))^2,
 \qquad h_H=1,\quad h_C=-C/H .
$$
It follows that $T\to1$ in $L^1$ there, since the limiting function is positive except at zero. The corresponding probe's shift $\Delta(x)=z_{i(l)}(E)-x$ is affine and tends uniformly to zero. Its own loss per unit of transmission is at least
$$
 (1-o(1))g(x)(\Delta(x)-\ell_*(x,b))^2
$$
by Taylor expansion at the maximum, using second derivative $-2g(x)$ at $b=\ell=0$.

Subtract the affine part $b/2$ from both shifts and divide by $q^2$. By (11) the target converges uniformly to
$$
 -\frac{h_l^2}{4L^2 T_l^4}x^2\tanh(x/2).
$$
The least squared error of approximation by affine functions with weight $Tg$ tends to that for weight $g$ on the compact interval. Indeed the two-by-two Gram matrices and the target inner products converge, and the limit Gram matrix is positive definite. We need no bound on the coefficients of the approximating line after division. Let $B_0\to\infty$ and add the two lower estimates with Jacobians $T_l$. The full-line projection of $x^2\tanh(x/2)$ onto affine functions is $3x$ since $g'=-g\tanh(x/2)$ and $\int x^2 g=L$. Its squared residual is
$$
 \int g(x)\big(x^2\tanh(x/2)-3x\big)^2\,dx
 =\tfrac13\int x^4 g(x)\,dx-L=B.
$$
For the equality use $g''=g-6g^2$, $\tanh^2(x/2)=1-4g(x)$, and integration by parts. The logistic fourth moment $7\pi^4/15$ follows by expanding $F$ on the positive half-axis and summing the alternating fourth powers after integration by parts. Multiplying by the two coefficients squared proves (10).

**Attaining the projection cost.** For a single lead use its whole line at transmission one with one affine probe logit
$$
 z=(x+n)/\theta,\qquad
 \theta=\sqrt{1-(2u+n^2)/L}.
$$
The two dimensionless moments are exactly $n,u$ by the Fermi particle and energy integrals relative to the filled sea. The contact entropy divided by $T_l$ is
$$
 J_{\rm aff}(u,n)=(1/\theta-1)u+n^2/\theta
 =J(u)+n^2(1+O(|u|+n^2))+\frac{B}{16L^4}u^4+O(|u|^5). \tag{12}
$$
For the fourth-order coefficient set $n=0$. The affine shift and the optimum at $b=t(u)x$ have identical first-order term $ux/L$. By (11) their difference at second order, divided by $u^2$, is $x^2\tanh(x/2)/(4L^2)$ plus a multiple of $x$. Their heat moments agree, so this difference is orthogonal to $x$ under weight $g$, fixing that multiple at $-3/(4L^2)$. Taylor expansion of the reward at the maximum gives the squared weighted difference as the fourth-order coefficient. The linear heat price cancels on integration. These expansions can be integrated with fifth-order remainders because the optimum derivatives in $b$ of any fixed order are uniformly bounded as in the Jeffreys proof, both logits stay at least $|x|/2$ in magnitude with the sign of $x$ for small $u$, and every required derivative of $F$ has exponential tails. The $n^2$ term follows by expanding the explicit formula in $n^2$. This proves (12).

# 4. Finite positive crossover product

Suppose $Mq\to m\in(0,\infty)$. For a sequence with $\eta q-p=O(q^2)$ we may pass to a subsequence with $v\to v_0\in(0,\infty)$ by Section 2. Take
$$
 t=1+h_0+\sqrt{M_0 X^3 g(X)/(2g_0 W)}
$$
in (6). Since $M_0X^3g(X)\gtrsim1/q$ by the same proof as (7), the square root diverges. Therefore
$$
 CR\ge (1-o(1))\frac{2\sqrt2 C}{3}
       \sqrt{\frac{g_0}{M_0 X^3g(X)}}(q/H)^{3/2}
 \ge (1-o(1))\frac{b(v_0)}{\sqrt m}q^2. \tag{13}
$$
Combining (8), (9) and (13) gives the lower bound on loss in (2). It is strict at leading order if $M_0/M$ stays bounded away from $1/2$. The function $b$ is strictly log-convex since
$$
 (\log b)'=\tfrac12\tanh(v/2)-\frac{3}{2v}.
$$
Both endpoint limits of $b$ are infinite. Strict convexity of the objective in (1) gives the unique minimizer. Its equation $v^3 b'(v)=2U\sqrt m$ gives the stated monotonicity and limits since $b'>0$ beyond $v_*$. It also gives $v_m=\log m-3\log\log m+O(1)$ for $m\to\infty$ in the scalar problem.

For the matching construction fix $v>0$ and set
$$
 p=\eta q-\left(A+\frac U{v^2}+\gamma\frac{b(v)}{\sqrt m}\right)q^2,
 \qquad \gamma>1.
$$
Use the exact affine contacts (12), one per lead with no direct exchange. The required internal current from the hot-like to the cold-like probe is $(I,q)$, with $I=p/V$. Let $R=\Sigma-\sum_l T_l J_{\rm aff}(u_l,n_l)$ be the entropy reserve. Then
$$
 C R\sim \gamma b(v)q^2/\sqrt m,\qquad
 R=(\beta_{i(C)}-\beta_{i(H)})(q-YI).
$$
The second equality follows from summing the products of the two incoming lead currents with the two affine probe signatures, as in (7) of the growing-budget proof. It is exact. Here $Y$ is the physical crossing of these two probe lines. They have slope gap tending to $g_0$, common crossing logit tending to $v$ and $I\sim q/(Hv)$.

**A one-sided internal window.** Reserve one mode on each probe for its external contact and $k=\lfloor M/2\rfloor-1$ for internal transfer. For $r>0$ let $j(r)$ be the occupation difference from hot-like to cold-like probe at $Y+r$. It is positive with
$$
 j(r)=r(\beta_{i(C)}-\beta_{i(H)})g(X)(1+O(r))
$$
uniformly for small $r$, even with unbounded $X$ when the slopes stay bounded, since $|(\log g)'|\le1$. At unit transmission per mode on $0<r<h$, choose $h_0'$ to achieve particle current $I$. It exists for sufficiently small $q$, and
$$
 h_0'\sim\sqrt{\frac{2I}{k g_0 g(v)}}.
$$
The resulting entropy is
$$
 (\beta_{i(C)}-\beta_{i(H)})k\int_0^{h_0'}rj(r)\,dr
 \sim \frac{2\sqrt2}{3}\sqrt{\frac{g_0}{k g(v)}}I^{3/2}
 \sim \frac{b(v)}{C\sqrt m}q^2 .
$$
This is strictly below the reserve for small $q$. The mean displacement
$\int_0^h rj(r)\,dr/\int_0^h j(r)\,dr$ is continuous strictly increasing and asymptotic to $2h/3$. Increase $h$ until the mean equals $(q-YI)/I$ and reduce transmission uniformly to recover the particle current. This happens at $h\sim\gamma h_0'$ with transmission strictly between zero and one. Thus both probe balances are exact. Sending $\gamma\downarrow1$ and choosing $v=v_m$ gives the required bound.

**Finite bands and rational implementation.** For each fixed sufficiently small $q$, the whole-line external contacts can first be truncated on large compact intervals and reduced slightly below one while varying their two affine coefficients to restore both moments. This follows by convergence of the first derivatives and invertibility of the whole-line moment map, whose inverse is explicit in (12). The realized reserve and crossings vary continuously, and the strict window margin persists. Subdivide the internal interval into two portions of positive length with separate control factors. Their current columns are independent since their signs are strict and mean energies separated. Similarly select two separated external control intervals on each lead where the current has strict sign. These six interior controls span the two moments on each lead and one probe's two balances. The last two equations follow by conservation. The [rational gate argument](../2026-12-19-contacts/rational.md) then restores these targets exactly at sufficiently high degree as in Section 5 of the growing-budget proof. No further modes are used.

# 5. The two end regimes of the leading law

For $Mq\to\infty$, the first part of (2) follows from the [growing-budget theorem](crossover.md), since $a(m)\to A$. For $Mq\to0$ with $M\to\infty$,
$$
 a(Mq)\sim b(v_*)/\sqrt{Mq},\qquad b(v_*)^2=2\eta^3/K_* .
$$
At any realized power with relative deficit $\delta'=1-p/(\eta q)\to0$, the [uniform cut bound](../2026-12-19-many-probes/sharp_many.md) gives
$$
 p\le (M/2+O(1))K_*(\delta')^2(1+O(\delta')).
$$
This uses the maximum internal pair capacity $M/2$ and at most five other unit pairs. Consequently $\eta q-p\ge(1-o(1)) b(v_*)q^{3/2}/\sqrt M$. A deficit bounded away from zero gives the assertion directly. For the lower construction take $v=v_*$ and $p=\eta q-\gamma b(v_*)q^{3/2}/\sqrt M$ with $\gamma>1$. The two affine contacts now cost $O(q^2)=o(q^{3/2}/\sqrt M)$ in entropy. The reserve is asymptotic to $\gamma b(v_*)q^{3/2}/(C\sqrt M)$ and $I\sim q/(Hv_*)$. The same one-sided internal window as in Section 4 costs $b(v_*)q^{3/2}/(C\sqrt M)$ to leading order at unit transmission and uses width of order $\sqrt{q/M}\to0$. The strict margin again implements the exact currents.

This proves (2) at all relative rates by passage to subsequences. Under a heat cap an approaching sequence must use actual heat $q'\sim q$ by the first-order power upper bound and the construction at equality. Then $(q')^2 a(Mq')\sim q^2 a(Mq)$ by (1), proving the same loss since $\eta(q-q')\ge0$.

For (3), the function $z\mapsto z a(sz)$ is the minimum in the definition of $z(s)$, continuous, increasing at least at slope $A$, vanishing at zero and diverging at infinity. If $M\delta\to s\in(0,\infty)$, apply (2) at $q=\delta z$ for fixed $z$ strictly below $z(s)$ to approach the lower bound. For the upper bound, the unrestricted frontier forces $q=O(\delta)$. Any sequence achieving a positive fraction of linear power has $q$ comparable to $\delta$. Applying (2) along a subsequence with limiting positive $q/\delta$ gives the asserted upper bound. For $M\delta\to\infty$ use $z(s)\to\eta/A$ and the growing-budget theorem. For $M\delta\to0$ use $z(s)\sim\eta^2s/b(v_*)^2$. The same uniform cut bound gives the upper bound directly, and (2) with $q$ a fixed fraction just below $\eta^2 M\delta^2/b(v_*)^2$ gives the matching lower bound. This proves (3).

# 6. Very large budgets

Let $m=Mq\to\infty$. A sequence with $p_\infty(q)-p$ of the order claimed in (4) or smaller has $p_\infty(q)-p=o(q^2)$. By Sections 2–3, $v\to\infty$ and $v\le(1+o(1))\log m$. The direct correction in (8) is $o(q^2/v^2)$, since $q(1+v)^5e^{-v}\to0$. Using (8)–(10) together gives
$$
 p_\infty(q)-p\ \ge\ (1-o(1))
                    \left(\frac{Uq^2}{\log^2 m}+\Xi q^4\right).
$$
Larger-order losses need no estimate. This proves the lower bound in (4).

For achievability fix $0<\epsilon<1$, $K_0>1$, $\gamma>1$ and use
$$
 v=(1-\epsilon)\min\{\log m,K_0/q\},\qquad
 p=p_\infty(q)-\gamma\left(Uq^2/v^2+\Xi q^4\right).
$$
The affine contacts (12) give
$$
 C R=(\gamma-1+o(1))\left(Uq^2/v^2+\Xi q^4\right).
$$
Indeed $u_l=q h_l/T_l^2+O(q^2)$ and (9) applies. Since $qv\le K_0$, we have $R\asymp q^2/v^2$, $I\asymp q/v$, with constants allowed to depend on the fixed choices. Slopes differ from their lead values by $O(q)$ and centered intercepts are $O(q/v)$. Thus $X=v+O(1)$ and $g(X)\asymp e^{-v}$. The required mean displacement is $(q-YI)/I\asymp q/v$ by the exact reserve identity. It is implemented by a positive interval $0<r<h$ with $h\asymp q/v$ as in Section 4. At unit transmission the total particle capacity divided by the target has order
$$
 \frac{M e^{-v}h^2}{I}\asymp\frac{m e^{-v}}{v}
 \ \longrightarrow\ \infty,
$$
because $v\le(1-\epsilon)\log m$. Hence the strict transmission reduction is available. The same finite-band and rational argument gives exact balances.

The resulting gap divided by the right side of (4) has upper limit at most
$$
 \frac{\gamma}{(1-\epsilon)^2}\left(1+\frac U{\Xi K_0^2}\right)
$$
by $\max(a,b)\le a+b$ for positive $a,b$. Send $\gamma\downarrow1$, $\epsilon\downarrow0$, $K_0\to\infty$ to conclude (4). The heat cap follows by $q'\sim q$ and monotonicity of $p_\infty$ near zero, using (4) at $q'$ as in Section 5. Optimizing over all finite $M$ leaves the $\Xi q^4$ gap. For the lower bound on that gap, any competing sequence may first be padded with reflected modes to ensure $\log(Mq)\gg1/q$. The construction with that growth gives the upper bound.

# 7. Scope

For fixed small heat, the optimal bias of the unrestricted engine diverges in a sequence approaching the supremum. With two probes the finite-to-infinite mode transition couples this bias to a physically rare internal current carried at the crossing of the two probe lines. The two results distinguish powers of $q$ from logarithms of the mode budget. They do not bound rational degree, scattering delay, fabrication accuracy, or stability of a steady operating point. The two-probe restriction is essential for the single crossing in (6) and for the single-line approximation in (10).
