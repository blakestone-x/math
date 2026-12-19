---
title: "When does a growing reciprocal engine recover the unrestricted near-Carnot coefficient?"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

There are two known limiting laws. The [reciprocal fixed-budget model](../2026-12-19-mode-law/README.md) has power of order $\delta^2$ at relative Carnot deficit $\delta$. With unrestricted probe resources the [Jeffreys contact theorem](../2026-12-19-jeffreys/frontier.md) gives power of order $\delta$. The following joint result identifies the crossover and characterizes attainment of the full linear coefficient.

# 1. Statement

Let $H>C>0$ be fixed absolute temperatures, $\mu_H=0,\mu_C=V>0$, $D=H-C$, $\eta=D/H$, $L=\pi^2/3$, and take Boltzmann's and Planck's constants equal to one. Use one mode per lead. Allow at most $N$ distinct probe reservoirs and at most $M$ modes assigned to all probes in total, including their contacts with the leads. Each reservoir has a positive temperature and separately balances the two integrated currents of particles and energy. All exchanges are reciprocal. Optimize over bias, probe states and scattering. Use $2\le N\le M$, allowing both budgets to depend on the operating point. No prescribed temperature list is imposed.

Write $P_{N,M}(\delta)$ for the power supremum subject to positive heat $q$ and $p\ge(1-\delta)\eta q$. Write $p_{N,M}(q)$ for the power supremum at exact heat $q$. Define
$$
 A=\frac{H+C}{L H^3},\qquad K=\frac{\eta^2}{A}=\frac{L H D^2}{H+C}.
$$
The unrestricted small-heat power is $\eta q-Aq^2+O(q^3)$ and the unrestricted efficiency-constrained power is $K\delta+O(\delta^2)$.

**Proposed theorem.** Uniformly in both budgets,
$$
 \boxed{\displaystyle P_{N,M}(\delta)\asymp
          \min\{\delta,NM\delta^2\}.} \tag{1}
$$
The full coefficient is recovered precisely when the budget product exceeds the crossover scale by a diverging factor:
$$
 \boxed{\begin{aligned}
 P_{N,M}(\delta)&\sim K\delta
       &&\Longleftrightarrow\quad NM\delta\longrightarrow\infty,\\
 p_{N,M}(q)&=\eta q-Aq^2+o(q^2)
       &&\Longleftrightarrow\quad NMq\longrightarrow\infty .
 \end{aligned}} \tag{2}
$$
The second assertion also holds with a positive heat cap $q$. The same laws hold when restricting to distinct probe Fermi states and passive rational reciprocal scattering of unrestricted order. If every probe must have just one mode, take $N=M$ in all three statements. Thus a probe count of order $\delta^{-1/2}$ buys linear-order power, and the full coefficient requires the count times $\sqrt\delta$ to diverge. At the other extreme **two reservoirs** suffice if their total number of modes grows faster than $1/\delta$. The one-probe case falls outside the theorem and has [a different obstruction](../2026-12-19-one-probe/one-probe.md).

The comparison constants in (1) do not depend on $N,M,\delta$. We do not claim a sharp coefficient at finite values of $NM\delta$, or a rate at which the coefficient in (2) is approached.

# 2. An internal entropy obstruction

The [uniform cut inequality](../2026-12-19-many-probes/sharp_many.md) immediately bounds $P_{N,M}(\delta)$ by a constant times $NM\delta^2$, since the sum of all pair capacities is bounded by $(N+1)(M+2)/2$. The unrestricted result gives the other upper bound in (1).

For necessity in (2) suppose a sequence at exact heat $q\downarrow0$ satisfies
$$
 p=\eta q-Aq^2+o(q^2).
$$
Write $z_i=\beta_i(E-\mu_i)$ for the logits of all reservoirs and leads, $f_i=F(z_i)$ with $F(z)=1/(1+e^z)$, and $T_{ij}=T_{ji}$ for the transmission summed over the two terminals' modes. Total entropy production and its internal part are
$$
 \Sigma=\frac{\eta q-p}{C}=O(q^2),\qquad
 R=\sum_{i<j,\ i,j\ {\rm probes}}\int T_{ij}|z_i-z_j|\,|f_i-f_j|\,dE .
$$
We have $R=o(q^2)$. Indeed in the [frontier bound](../2026-12-19-jeffreys/frontier.md) with zero extra charge price retain $R$ rather than discarding it. The positive direct correction is bounded uniformly by $O(q^3)$ since $(1+V/D)^3e^{-V/D}$ is bounded. This gives
$$
 \Sigma\ge H J(q/H^2)+C J((p-q)/C^2)+R-O(q^3).
$$
Using $J(u)=u^2/L+O(u^3)$ shows that the contact terms alone equal $(A/C)q^2+o(q^2)$.

Suppose for contradiction that $NMq$ stays bounded on a subsequence. In particular $N=O(q^{-1/2})$. Use the weights
$$
 \chi_i=\min\left(1,\max\left(0,\frac{\beta_i-1/H}{1/C-1/H}\right)\right),
 \qquad \pi_i=(1-\chi_i)z_i .
$$
By the individual balances, the price pairing on internal edges equals the pairing against incoming lead currents:
$$
 W=\sum_{i<j,\ i,j\ {\rm probes}}\int(\pi_i-\pi_j)T_{ij}(f_i-f_j)\,dE
  =\sum_{l=H,C}\sum_{i\ {\rm probe}}\int\pi_i T_{li}(f_l-f_i)\,dE.
$$

**Most of the weighted hot current must cross the internal graph.** Specifically
$$
 W=q/H+o(q). \tag{3}
$$
This statement uses only $\Sigma=O(q^2)$ and $N=O(q^{-1/2})$. Replacing $z_i$ in the second expression by $z_l$ costs at most $\Sigma$. Include the direct link temporarily among the possible partners of each lead. In the coordinate $x=z_l$ the total absolute $x$-weighted current on $|x|>B$ is bounded by
$$
 2\Sigma+
 \sqrt{\Sigma T_l\int_{|x|>B}x^2 e^{-|x|/2}\,dx}.
$$
For $|z_i-x|\ge |x|/2$ use the entropy directly, and otherwise use $|f_l-f_i|\le e^{-|x|/2}|z_i-x|$, Cauchy–Schwarz and the unit incident capacity. This also bounds the whole weighted current by $O(q)$ independently of bias.

On $|x|\le B$, the part with $|z_i-x|\ge q^{3/4}$ costs at most $B\Sigma/q^{3/4}=o(q)$. Among the remaining pairs, those with $|\beta_i-1/T_l|\ge d>0$ are confined to a union of intervals of total physical length at most $2(N+1)q^{3/4}/d=o(1)$ by affinity. The weighted current there is $o(q)$ by Cauchy–Schwarz with $|F'|\le1/4$ and the unit capacity. This includes the direct link for $d<1/C-1/H$. On the remaining partners $|\chi_i-\chi_l|=O(d)$. Sending $q\downarrow0$, then $d\downarrow0$ and $B\to\infty$ proves (3), since $1-\chi_H=1$, $1-\chi_C=0$ and the hot weighted current is $q/H$.

**The internal entropy now costs strictly positive second order.** Apply the edge estimate from the uniform cut proof to the internal edges alone. With $g_0=1/C-1/H$ and $h_0=(1/H)/g_0$ it reads
$$
 W\le tR+\frac{C_0 NM}{(t-h_0-1)^2},\qquad t>h_0+1. \tag{4}
$$
For completeness, sort a pair so $\beta_j\ge\beta_i$. Put $d=z_j-z_i$ and $a=\chi_j-\chi_i$. Its contribution to $W-tR$ has coefficient $az_i-(t+1-\chi_j)d$ multiplying $T_{ij}(f_i-f_j)$. If $a=0$ this is nonpositive. Otherwise write $z_i=X+\beta_i d/(\beta_j-\beta_i)$, with $X$ the common logit at crossing. Since $\beta_j-\beta_i\ge g_0 a$ and $\beta_i<1/C$, a positive contribution requires $d$ of the sign of $X$ and $|d|<a|X|/(t-h_0-1)$. Between the two logits $|F'|$ is then at most $|F'(X)|$. Integrating the resulting triangular weight times $|d|$ gives a bound
$$
 \frac{\min(M_i,M_j)\,a^2}{6g_0(t-h_0-1)^2}
           \sup_X |X|^3 |F'(X)| ,
$$
where $M_i$ is the mode count. Summing proves (4).

Take $t=B_0/q$ for any fixed large $B_0$. Then $tR=o(q)$, and the second term is at most a constant times $q/B_0^2$ on the bounded-product subsequence. This contradicts (3) for large enough $B_0$. We have proved necessity of $NMq\to\infty$.

Under a heat cap, a sequence attaining the unrestricted expansion must use actual heat $q'=q-o(q^2)$ by the unrestricted expansion and strict positive derivative near zero. Apply the argument at that heat. Under the efficiency constraint any sequence attaining $K\delta+o(\delta)$ has $q\sim(\eta/A)\delta$ by the two efficiency bounds. The unrestricted small-heat inequality and $p\ge(1-\delta)\eta q$ then squeeze $p$ to $\eta q-Aq^2+o(q^2)$. This proves both necessary conditions even for suprema by taking sufficiently close trials.

# 3. Contacts with a strict entropy reserve

Fix any $a>A$. We realize
$$
 (q_{\rm actual},p_{\rm actual})=\tau(q,\eta q-aq^2),\qquad 0<\tau\le1,
 \tag{5}
$$
for all sufficiently small $q$. We will give two options for the budgets.

* Two probes with $O(1+\tau/q)$ modes in total.
* For any integer $1\le m\le q^{-1/2}$, at most $5m$ probes with $O(m+\tau/(m q))$ modes in total.

The constants depend only on $a,H,C$. In either case one can also split to one-mode probes with at most a constant factor increase in the total mode count. First construct the currents for $\tau=1$, scaling all transmissions together when implementing them.

Choose a large finite $V$, fixed independently of the budgets. Use no direct exchange. For $l=H,C$ set $\sigma_H=1,\sigma_C=-1$, $h_H=1,h_C=-C/H$. The outgoing lead particle and heat targets are
$$
 I_l=q\sigma_l(\eta-aq)/V,\qquad Q_l=q(h_l-aq\,{\bf1}_{l=C}).
$$
Use local coordinates $x=(E-\mu_l)/T_l$, where $T_H=H,T_C=C$. For a contact on the whole line at transmission one and probe logit $x+q(u_l+v_l x)$, the linearized solution is
$$
 u_l=\frac{\sigma_l\eta}{VT_l},\qquad v_l=\frac{h_l}{LT_l^2}.
$$
Indeed $g=-F'$ has moments $1,0,L$ of orders $0,1,2$. The leading entropy cost divided by $q^2$ is
$$
 \sum_l T_l(u_l^2+L v_l^2)
 =\frac AC+\frac{\eta^2}{V^2}\left(\frac1H+\frac1C\right)<\frac aC
$$
when $V$ is sufficiently large. Truncate to a fixed symmetric interval $|x|\le B$ and use constant transmission $\zeta$ slightly below one. Recompute the linearized solutions. The two diagonal entries of each Jacobian are now $\zeta T_l\int_{-B}^B g$ and $\zeta T_l^2\int_{-B}^B x^2g$, strictly positive. The coefficients and entropy cost tend to their original values as $B\to\infty$, $\zeta\uparrow1$. Fix $B,\zeta$ with strict entropy margin.

In the two-probe option use just one probe for each lead. The exact moment equations divided by $q$ have a smooth extension to $q=0$, with the invertible Jacobian just given. Vary $u_l,v_l$ to solve them exactly, retaining the strict margin. The two probe slopes tend to $1/H,1/C$.

In the second option split each contact into $m$ equal cells with physical centers $t_j$ in increasing order. On cell $j$ use a fresh probe with logit
$$
 z_j=x+q\{u_l+v_l x+d j(E-t_j)\},\qquad 1\le j\le m . \tag{6}
$$
The constant $d>0$ is sufficiently small, fixed independently of $q,m$. The perturbation inside braces is $O(d)$ since the cells have physical length $2BT_l/m$. On bounded control balls the divided moment map and its derivatives with respect to $u_l,v_l$ differ from the unperturbed linearized map by $O(d+q)$, uniformly in $m$. This follows by Taylor expansion on the compact contact intervals. A contraction with the fixed inverse Jacobian restores the desired moments with $O(d+q)$ coefficient changes. The cost divided by $q^2$ shifts by $O(d+q)$ as well, so a strict margin remains. All slopes stay positive and near their lead slopes since $qm\le\sqrt q$. The lines within one lead have distinct slopes.

For later use select two fixed separated subintervals of each contact where the unperturbed linearized logit perturbation $u_l+v_l x$ is bounded away from zero. With $d,q$ small the particle current has strict constant sign on each such subinterval in either option. Multiplying the transmissions there by independent factors near one gives two independent moment columns per lead, since their weighted mean energies lie in separated intervals. Subdivide cells at these boundaries without changing their probe labels.

Write $z_i=A_i+B_iE$, $y_i=(-A_i,-B_i)$ for the probe lines and signatures. Let $b_i$ be the vector of particle and energy currents entering each probe from its lead, zero at any added auxiliary probes. These are the required outgoing internal currents. Uniformly, $|b_i|=O(q/m)$, using $m=1$ for the two-probe case. The lead targets give $\sum b_i=0$. The reserve is
$$
 R=\sum_i y_i\cdot b_i=\frac{a q^2}{C}-\text{contact entropy}
 \asymp q^2. \tag{7}
$$
This is the pairwise entropy identity, since the contact cost is the integral of $(z_i-x)$ times the current from its lead at each contact.

# 4. Internal transfers with separated crossings

With two probes there is just one internal edge. Give it the vector $b_i$ directed out of one of its endpoints $i$. Its entropy is $R$ and its norm is $O(q)$. The crossing stays bounded, and the slope gap stays bounded away from zero. We describe the second option next.

Use three groups of $m$ auxiliary probes without lead contacts. Choose three noncollinear centers in signature space, with distinct fixed slopes $B$ above both lead slopes by fixed gaps. Take sufficiently large positive logit intercepts so that their logits exceed every contact line at its own center by at least a fixed constant. Make equally spaced intercept offsets in $[-e,e]$ within each group, with zero offset if $m=1$, using small fixed $e>0$. Join each contact to every auxiliary, and every two different auxiliary groups by all possible edges. All $9m^2$ crossings are bounded and the slope gaps on these edges are bounded below.

For a fixed auxiliary partner and one lead, let $X_j$ be the crossing with the line on cell $j$. The margin at the center gives $X_j<t_j-c$ for fixed $c>0$. The next contact line minus the current one, evaluated at $X_j$, is exactly
$$
 d q\{X_j-t_{j+1}-j(t_{j+1}-t_j)\}\le -cdq.
$$
Thus the crossings in this list are monotone with spacing at least a fixed multiple of $q$ by the bounded slope gaps. For a fixed contact and one group the spacing is at least a fixed multiple of $1/m$ by the intercept offsets. This last estimate applies also for a fixed auxiliary facing a different group. We need only a bounded number of lists at each vertex, keeping the two leads and the auxiliary groups separate.

Assign entropy $r=R/(9m^2)$ to every used edge. Use antisymmetric currents starting from
$$
 c^0_{ij}=r\frac{y_i-y_j}{|y_i-y_j|^2}.
$$
Perpendicular corrections yield exact divergence $b_i$ while keeping
$$
 |c_{ij}|=O(q/m^2),\qquad (y_i-y_j)\cdot c_{ij}=r. \tag{8}
$$
Here are details of the uniform estimate, a compact version of [the grouped construction](../2026-12-19-resource-rates/resources.md) in Section 6. At each contact split the residual $O(q/m)$ evenly among $m$ triples of its partners, one from each group. Resolve each portion along two unit directions perpendicular to signature differences to that triple. Some such two directions have uniformly bounded inverse since the triangle determinant is bounded below, the sum of three oriented determinants relative to the contact equals the triangle determinant, and all signatures stay bounded. The resulting auxiliary residuals are $O(q/m)$ per probe, with zero total and zero pairing with the actual signatures.

For auxiliary loads bounded by $B_0$ with those two vanishing sums, first consider coincident signatures at each group center. Resolve deviations from each group's mean load toward the other two groups using the two fixed independent perpendiculars. Spread each coefficient evenly among all $m$ partners in that group. The deviations sum to zero within each source group, so these operations have zero net effect at each receiver. The remaining three group totals have zero sum and pairing. Eliminate one vertex using its two directions. The last two loads are opposite and perpendicular to the remaining edge by the pairing condition. Spread the three resulting currents over the $m^2$ edges of each pair of groups. This solves the centered problem with edge bounds $O(B_0/m)$.

For small offsets, the pairing with the centers $Y_a$ is $O(emB_0)$. Subtract at each node in group $a$ a common multiple of $Y_a-\bar Y$ where $\bar Y$ is the mean of the three centers. A single coefficient of order $e B_0$ restores zero center pairing because $\sum_a|Y_a-\bar Y|^2>0$, leaving zero total. Solve at the centers, then rotate each unit direction to its actual perpendicular. This shifts the edge vectors by $O(eB_0/m)$ and leaves residuals $O(eB_0)$ still with zero sum and zero actual pairing. Fix $e$ small enough for geometric contraction and iterate. The summed edge bound is $O(B_0/m)$, proving (8).

# 5. Realizing the currents and counting modes

On an edge let $X$ be its crossing and $Q_e=(c_{ij})_2-X(c_{ij})_1$. Since $y_i-y_j=(B_j-B_i)(-X,1)$, both options obey
$$
 (B_j-B_i)Q_e\asymp q^2/m^2,\qquad
 |(c_{ij})_1/Q_e|\lesssim1/q .
$$
Use the two windows $h\le\pm(E-X)\le2h$, $h=c_0 q$. At unit transmission their $Q_e$ columns have the required sign since the particle current has the sign of $(B_j-B_i)(E-X)$. The particle-to-$Q_e$ ratios have opposite signs and magnitudes at least $1/(2h)$ by the mean displacement in each window. Taking $c_0>0$ sufficiently small therefore strictly brackets the desired ratio. On either window the occupation gap has magnitude at least a constant times $h$ since the slopes are separated, the logits bounded and $g$ strictly positive on bounded sets. The absolute $Q_e$ column is at least a constant times $h^3$. The two positive coefficients implementing the current are consequently $O(1/(m^2 q))$.

Now multiply every external and internal coefficient by $\tau$. Split each internal coefficient over a common integer number of parallel channel pairs of order $O(1+\tau/(m^2 q))$, at least three and strictly greater than the scaled coefficients. Every active transmission is strictly interior. At each vertex the windows within any one list of partners are disjoint by the spacing estimates if $c_0$ is sufficiently small. Use the same channels for every partner in such a list and disjoint sets for different lists. Keep a separate channel for a lead contact. At any energy each mode now participates in at most one reciprocal two-mode block, which can use diagonal $\sqrt{1-t}$ and off-diagonal $i\sqrt{t}$ for transmission $t$. Counts are as claimed in Section 3 and both integrated balances at every probe hold exactly.

**One mode per probe.** To use this variant pad the probes to a common power-of-two channel count within the same order bound. Apply the [Hobby–Rice splitting](../2026-12-19-contacts/distinct.md) to each individual band of each channel pair including the external control subdivisions. Its common partition shares both moments of every such band exactly equally among the channel labels. On each share cyclically shift all probe labels by the share number, keeping the lead labels fixed. The separated one-mode copies balance individually. Every original internal channel pair gives a matching of copies with its two independent controls, by including both windows separately in the partition. On one chosen signature pair use two parallel pairs with offsets zero and one, for example channel labels $(0,0)$ and $(1,2)$ before shifting. These two matchings connect all copies of those signatures. The original graph is connected, so the copy graph is connected. Channel labels can be permuted independently between disjoint windows of different partners. Only this matching and partition argument from the cited paper is used, which requires no noncollinearity in the two-probe case.

**Exact rational version.** In either version the control matrix for the following equations has full rank. Take the two moments at both leads and the two balances at every probe except one. The four external controls of Section 3 span the four lead rows. Internal controls on a spanning tree span the other rows, since their two moment columns per edge are independent and one can solve successively from the leaves to the omitted root. The last balance then follows by conservation. Perturb intercepts by arbitrarily small amounts to distinguish any repeated Fermi states, then solve the same affine system for the same targets by continuity, retaining interior coefficients. Apply the [analytic gate construction](../2026-12-19-contacts/rational.md) in Sections 3–4 of that paper to the full piecewise-constant symmetric scattering. At each fixed design the moment maps converge uniformly on a small closed control ball by the common integrable Fermi-difference tails. Composing the error with the inverse of the finite-band control matrix and using Brouwer restores every equation exactly at sufficiently large finite order. There is no uniform degree estimate.

# 6. Fitting the budgets

To prove sufficiency in (2), fix $a>A$ and use $\tau=1$ when $NMq\to\infty$. For $N$ below a fixed large constant the two-probe option fits since then $Mq\to\infty$. Otherwise take
$$
 m=\left\lfloor c\min(N,q^{-1/2})\right\rfloor
$$
with a sufficiently small fixed $c>0$ and the fixed threshold on $N$ sufficiently large. Then $5m\le N$, the $O(m)$ part of the mode cost is at most $N/2$, and
$$
 M m q\gtrsim \min(MNq,M\sqrt q)\to\infty
$$
because $M\sqrt q\ge\sqrt{NMq}$. Thus the other part of the mode cost is $o(M)$. For one-mode probes use the same estimates after splitting, with $N=M$. This proves achievability at exact heat, and hence also under the cap, by sending $a\downarrow A$ after the limit. Taking $q=\eta\delta/a$ in (5) proves the efficiency result.

For (1) fix one $a>A$ and the same $q=\eta\delta/a$. With $N$ above the fixed threshold use the preceding $m$ and
$$
 \tau=\min(1,c' m M q)
$$
with fixed sufficiently small $c'>0$. The modes now fit even without the divergent-product hypothesis. When $N\le q^{-1/2}$ this gives power at least a fixed multiple of $\min(q,NMq^2)$. When $N>q^{-1/2}$ we have $M\sqrt q>1$, so $\tau$ is bounded below by a positive constant. For $N$ below the threshold and $M$ sufficiently large use two reservoirs and $\tau=\min(1,c'M q)$ instead. For both budgets bounded, the [one-mode direct comparator](../2026-12-19-six-bands/comparator.md) gives order $\delta^2$, also with rational approximation by using a slightly stricter efficiency target first. This completes the proof.

The mechanism combines the reciprocal cut bound and the entropy price of both lead contacts. At small heat the leading optimal contact perturbation is affine. Two probes can supply it at first order, but their internal transfer consumes entropy unless enough modes are available. Additional probe states spread the demand among many pairs while reusing each mode at separated energies. No bound is placed on rational order, delay, control accuracy or the stiffness of the floating balances.

# 7. A quantitative upper bound in the transition

Let $G=\max_{x>0}x^3g(x)$, $K_*=(9/8)(H/C)D^2 G$ be the one-mode direct coefficient. Define
$$
 B_{N,M}=\lfloor M/N\rfloor\lfloor N^2/4\rfloor
               +\lfloor (M\bmod N)^2/4\rfloor .
$$
This budget is comparable to $NM$. For $B_{N,M}\delta\to s\in(0,\infty)$ the preceding estimates give
$$
 \limsup_{\delta\downarrow0}\frac{P_{N,M}(\delta)}{K\delta}
 \ \le\ x_s,\qquad
 x_s+\sqrt{\frac{K}{K_*s}}\,\sqrt{x_s}=1,\qquad 0<x_s<1. \tag{9}
$$
At $H=2,C=1$, for example, $K\approx2.19325$, $K_*\approx2.78$. The right side accounts simultaneously for dissipation at both leads and dissipation in the internal graph.

To see the constant, let $n_k$ count the probes with at least $k$ modes. The sum of $\min(M_i,M_j)(\chi_i-\chi_j)^2$ over internal pairs is at most $\sum_k\lfloor n_k^2/4\rfloor$. Indeed at each layer the sum of squared differences attains its maximum on the vertices of the unit cube by separate convexity, then counts a cut. The increments of $n\mapsto\lfloor n^2/4\rfloor$ are nondecreasing, so this last sum is maximized by filling layers of $N$ before a final partial layer, giving $B=B_{N,M}$. It follows in (4) that $C_0 NM$ can be replaced by $BG/(6g_0)$.

On a sequence with a positive limiting fraction of $K\delta$, the heat has order $\delta$, $N=O(q^{-1/2})$, and $\Sigma=O(q^2)$. Thus (3) holds. Set $t=h_0+1+\sqrt{BG/(2g_0 W)}$ in (4). We obtain
$$
 C R\ge (1-o(1))\frac{2\sqrt2 C}{3}\sqrt{\frac{g_0}{G}}
                  \frac{(q/H)^{3/2}}{\sqrt B}
      =(1-o(1))\sqrt{\frac{\eta^3}{K_*}}\frac{q^{3/2}}{\sqrt B}.
$$
The contact bound in Section 2 now gives
$\eta\delta q\ge Aq^2+CR-O(q^3)$. Substituting $q\sim\eta\delta x/A$ for a limiting power fraction $x>0$ proves (9).
