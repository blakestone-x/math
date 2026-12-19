# A corner at the first change of optimal voltage

Use the reciprocal engine of [the frontier theorem](../2026-12-19-jeffreys/frontier.md) at $T_H=2,T_C=1$, with one mode on each lead, measurable unitary scattering and unrestricted finite balanced probes. Let $R(q)$ denote the power supremum at exact heat $q$, and $p_\infty(q)$ the smooth zero-charge curve of [the change theorem](../2026-12-19-jeffreys/change.md). Write $q_c$ for the first onset of strict superiority to $p_\infty$.

**Proposed computer-assisted theorem.** At the first change of optimal voltage the power frontier has a corner,
$$
 \boxed{R'_-(q_c)<0.167<0.187<R'_+(q_c).}
$$
Thus the frontier is locally nonconcave. The improvement over $p_\infty$ is strict throughout $(q_c,1.11]$. The same corner holds for a heat cap. We make no uniqueness claim for the winning voltage.

The proof uses the [voltage localization](continuation.md), two additional designs and fixed-voltage mixtures. The designs give common performance levels at higher heats across the entire surviving voltage interval. This forces a change in slope.

## 1. Two common performance levels

From [the exclusion and upper witness](continuation.md),
$$
 1.065979<q_c<1.065980 .
$$
In the interval $q_c<q\le1.065980$, strictly improving designs must have $3.106<V<3.114$. Throughout $q_c<q\le1.066$ they must have $3.095<V<3.125$. We show the following two power levels are feasible at **every** voltage in the indicated interval.

| Heat $Q$ | Power $P$ | Voltage interval |
|---:|---:|---|
| 1.11 | 0.38028 | $[3.095,3.125]$ |
| 1.075 | 0.374423 | $[3.106,3.114]$ |

Use the [finite-witness recipe](../2026-12-19-jeffreys/transition.md). At voltage $v=V$ and $y=x_C-x_H$ we have $x_H=v+y$, $x_C=v+2y$ and $dE=2\,dy$. On $l<y<h$ swap the leads. Elsewhere use separate contacts, each with the optimizer of $H(x,b)$ at the stated price. The hot and cold prices are $t x_H+d$ and $s x_C+e$.

| Parameter | $Q=1.11$ | $Q=1.075$ |
|---|---:|---:|
| $l$ | .35447371118488 | .33968004284977 |
| $h$ | 4.07483550295997 | 3.70315918466970 |
| $t$ | .167999970215960 | .160526770190223 |
| $d$ | .115273560490159 | .112374216573310 |
| $s$ | -.270718339400927 | -.261957079361669 |
| $e$ | -.181050610490000 | -.178515602121608 |

Write $n_i,u_i$ for the errors in the separate contacts' dimensionless particle and heat moments, actual minus target after deducting the direct interval, as in the finite-witness proof. Let $S(v)$ be the entropy reserve of these trials including the direct link, plus
$$
 2(d n_H+t u_H)+(e n_C+s u_C).
$$
These additional terms give the first-order effect on the reserve when correcting the four moments. Define the vector $W=(|n_H|,|u_H|,|n_C|,|u_C|)$. Run **python3 -B corner_check.py** with [transition.py](../2026-12-19-jeffreys/transition.py) on PYTHONPATH. The [script](corner_check.py) uses the earlier certified quadrature at both endpoints of each voltage interval. Including rounding slack it gives

| Heat | Upper bound on $10^6 W$ | Lower bound on $10^6 S$ |
|---:|---|---:|
| 1.11 | $(141,641,341,1741)$ | 459.9 |
| 1.075 | $(35,170,88,452)$ | 24.2 |

### Bounds between the tested voltages

For a contact at price $b=t x+d$ put $\tau=|t|$, $\delta=|d|$, $r=1-\tau$, $E(x)=e^{\delta-rx}$. Write $H_*(x)=H(x,b)$, $g=-F'$, $\ell=z-x$ and $j=F(x)-F(z)$. For $x\ge v>0$, $|\ell|\le|b|$, $|b-\ell|\le|b|$ and $g(x),g(z)\le E(x)$. The stationarity equation gives
$$
 \ell'=\frac{t-2g(x)(\cosh\ell-1)}{D},\qquad
 D=1+(1-F(x))e^\ell+F(x)e^{-\ell}\ge1 .
$$
In particular $D|\ell'|\le\tau+2E(x)$. The removed intervals in the hot coordinate have lower endpoint above $3.44$ and upper endpoint above $6.80$. In the cold coordinate these bounds are $3.78$ and $10.50$. On these intervals $|j|\le 2E(x)$ and $|j'|\le3E(x)$.

The second voltage derivative of a removed moment is a difference of endpoint derivatives. For particle moments bound each by $3E(x)$, and for heat moments by $(2+3x)E(x)$. Using $(\tau,\delta)=(.169,.116)$ or $(.271,.182)$ bounds the two endpoint sums by $.24$ for particles and $1.05$ for heat. The direct difference $F(v+y)-F(v+2y)$ and its first two $v$ derivatives have absolute value at most $e^{-v-y}$. Hence the particle target second derivatives are bounded by $2e^{-v}+2P/v^3<.12$. For the heat targets use $e^{-v}(v+3)$ and $2e^{-v}(v+4)$ respectively, both below $.65$. Consequently $|n_i''|<1$ and $|u_i''|<3$.

For $S(v)$ the price correction gives the identity
$$
 \begin{aligned}
 S(v)&=Q(1/2-t/2+s)-P(1+s+(d-e)/v)+2A(t,d)+A(s,e)\\
 &\quad+2\int_l^h [G-H_H-H_C]\,dy,
 \end{aligned}
$$
where $H_H,H_C$ are the separate optimized values at the two lead coordinates, and
$$
 G=\big[(t-s)v+d-e-(1-t+2s)y\big]\,(F(v+y)-F(v+2y)).
$$
The second voltage derivative of $S$ has magnitude less than two. To check the contact contributions, differentiate the optimized value. The curvature in the optimized coordinate at stationarity is $-g(z)D$, giving
$$
 H_*''=(b-\ell)(F''(x)-F''(z))+2t(F'(x)-F'(z))+g(z)D(\ell')^2.
$$
Since $|F''|\le g$ and $|F'(x)-F'(z)|\le E(x)$,
$$
 \int_v^\infty |H_*''(x)|\,dx\le
 K(\tau,\delta,v)=\frac{E(v)}{r}
 \left[2\delta+2\tau+(\tau+2E(v))^2+2\tau(v+1/r)\right].
$$
The two contact contributions are bounded by $.442$ and $.621$ using $2K(.169,.116,3.095)$ and $K(.271,.182,3.095)$. The direct price factor is between zero and $1.674$ throughout both intervals, so that contribution is at most $4e^{-3.095}(.440+1.674)<.384$. The reciprocal-voltage term contributes less than $.008$.

Linear interpolation between endpoint bounds costs at most the squared width divided by eight times each second derivative bound. Thus

| Heat | Uniform upper bound on $10^6 W$ | Uniform lower bound on $10^6 S$ |
|---:|---|---:|
| 1.11 | $(254,979,454,2079)$ | 234 |
| 1.075 | $(43,194,96,476)$ | 8.2 |

### Correcting exactly

On each contact add $(n_i-u_i)/4$ to the contacted occupation on $[-2,0]$ and $(n_i+u_i)/4$ on $[0,2]$. The intervals have length two and means $-1,1$, so this corrects the moments exactly. Each change is below $.001$. Before the change $|z-x|\le.8$ there, so throughout the change the occupation $p'$ lies in $[.055,.945]$ and $|F^{-1}(p')-x|<.83$. The entropy density as a function of $p'$ has second derivative
$$
 \frac{F(x)/p'+(1-F(x))/(1-p')}{p'(1-p')}<100
$$
since both numerator ratios are bounded by $e^{.83}$. Its first derivative is minus the price at the uncorrected optimum. Thus the cost left after first-order compensation is at most
$$
 12.5\,[2(n_H^2+u_H^2)+(n_C^2+u_C^2)],
$$
below $90\cdot10^{-6}$ and $4\cdot10^{-6}$ respectively. There is strict reserve. The same interior controls and finite completion as in the [finite-witness proof](../2026-12-19-jeffreys/transition.md) apply.

## 2. Consequence for slopes

At fixed voltage, the exact-heat power supremum is concave in heat on its feasible interval. To mix two networks take disjoint probe lists, padding inactive channels by reflections, and select one network on a measurable share carrying the desired fraction of the vector of all particle and energy integrals of both networks. Such a share exists by Lyapunov convexity, and all balances survive.

Dilute a sequence of improving designs to heat $q_c$ as in the change theorem. Their powers converge to $p_\infty(q_c)$ and their voltages eventually lie in $(3.106,3.114)$. Mix each with either common higher-heat design at its own voltage. This proves
$$
 R(q)\ge p_\infty(q_c)+
 \frac{P-p_\infty(q_c)}{Q-q_c}(q-q_c),
 \qquad q_c\le q\le Q .
$$
Since $p_\infty(q_c)<p_\infty(1.066)<.37273019$ by the finite-witness proof, the first slope is at least $(.38028-.37273019)/(1.11-1.065979)>.171$ and the second at least $(.374423-.37273019)/(1.075-1.065979)>.187$.

On the left, [the checker](corner_check.py) gives $A_0'(.197)<.2663$ and $A_0'(-.282)>-.692$. Thus at $q_c$ the slopes $t_H=J'(q_c/4)$ and $t_C=J'(p_\infty(q_c)-q_c)$ satisfy $t_H>.197$ and $t_C<-.282$. Consequently
$$
 R'_-(q_c)=p_\infty'(q_c)
 =\frac{1/2-t_H/2+t_C}{1+t_C}
 <\frac{.1195}{.718}<.167 .
$$
By strict concavity of $p_\infty$ this already proves strict improvement throughout $(q_c,1.11]$ and a lower right Dini slope strictly larger than the left derivative.

The same corner holds for a heat cap. Indeed $R$ increases through $q_c$ on the left. For $q_c<q\le1.066$, dilution gives $R(q)\le qR(q_c)/q_c<.373$. Any maximizing sequence there eventually uses voltages in $(3.095,3.125)$ because of strict improvement. Mixing with the common point $(1.11,.38028)$ at the same voltage gives strictly larger limiting power at every larger heat up through $1.066$. Hence $R$ remains strictly increasing through this neighborhood.

### A test of switching between operating points

If time sharing between different voltages is allowed, with no switching losses, use heat $1.06$ at power $.3717279263$ for 60% of the time and heat $1.075$ at power $.374423$ for 40%. The first point is strictly below the [certified competing curve](continuation.md), so the no-direct construction realizes it at sufficiently large finite voltage. The second is available at $v=3.11$. The average heat is $1.066$ and the average power is $.37280595578$. In contrast, dilution to $1.065979$ bounds every fixed-voltage design under that heat cap by
$$
 R(1.066)\le\frac{1.066}{1.065979}p_\infty(1.065979)
 <\frac{1.066}{1.065979}(.37273019).
$$
The time average therefore gains more than $0.000068$ in power. This comparison allows the whole network to change between operating points and imposes the heat cap on the average. It gives no bound on transient losses.

## 3. Existence of the right derivative

For clarity we justify the maximum-envelope argument in this model. Retain only the compact interval $3.095\le v\le3.125$ and a small neighborhood of heat $q_c$ and power $p_\infty(q_c)$. At fixed $v$, let $C_v(m)$ be the least cost in the **closed epigraph** of the finite contact designs with four moments
$$
 m=(q/2,p/v,p-q,-p/v).
$$
Use coordinates $(Q_H/2,I_H,Q_C,I_C)$ also for arbitrary moments. The cost includes direct entropy and the two contact entropies. Finite designs here have bounded support, direct or separate contacts and finitely many affine logits, before completing any internal balances. The epigraph is convex by measurable mixing. Near these moments it is finite and uniformly bounded above. Indeed the two separate affine Fermi returns can realize arbitrary nearby moments since $Q_i+I_i^2/2<(\pi^2/6)T_i^2$ strictly, by the sea-subtracted moment formulas. Approximation by bounded finite cells places these continuous profiles in the closure, with costs uniformly bounded on a small closed neighborhood.

Every actual engine has $C_v(m)\le q/2-p$. Conversely a strict inequality suffices for feasibility. To see the latter, pick a cost strictly between the two, an interior point of the closed epigraph. It lies in the original convex epigraph by approximating the vertices of a small enclosing simplex. The exact four moments give compatible internal demands, and strict reserve permits [internal completion](../2026-12-19-contacts/contact.md). For necessity apply inequality (1) in the [exclusion proof](continuation.md) with arbitrary prices, using the full direct excess over the real line.

Explicitly $C_v$ is the supremum over price vectors $z=(t,d,s,e)$ of
$$
 z\cdot m-\Phi_v(z),\qquad
 \Phi_v(z)=2\int_{\mathbb R}\max\{G,H_H+H_C\}\,dy.
$$
Use the integrands of Section 1 with the indicated price vector at each energy. This formula follows by separation at interior moments. The support integral is exact by maximizing over progressively larger bounded intervals and finite lists of affine logits dense pointwise, as in the [contact proof](../2026-12-19-contacts/contact.md). A subgradient provides a maximizing price. All maximizing prices are uniformly bounded since the convex cost is nonnegative and uniformly bounded above on a neighborhood. Also $t,s>-1$, since for slope at most $-1$ a constant trial logit large enough gives a positive nondecaying support as $x\to+\infty$. The slopes stay uniformly away from $-1$ by Fatou's lemma. On the remaining compact price domain the support integral is continuous jointly in voltage and price by exponential tails. The same bounds, with a polynomial factor, hold for the price derivatives of each of the two alternatives inside the pointwise maximum.

The maximizing price is unique. If two distinct prices maximize, equality in their midpoint convexity inequality for $\Phi_v$ must hold almost everywhere in energy. At any energy where the independent contacts tie or beat the direct reward at the midpoint, their sum is strictly convex along the price segment unless both affine price changes vanish there. Indeed $H_{bb}>0$. The exceptional equalities occur on a null set for distinct price vectors. It follows that the direct reward strictly wins almost everywhere at the midpoint. Differentiating there under the integral gives the moments of the complete direct swap, which has hot particle current $-v$ and cannot match the positive prescribed current. This contradicts optimality.

Compactness and uniqueness give a continuous maximizing price, and the support formula gives continuous differentiability in $m$ with that price as gradient, by taking supporting inequalities at nearby moments in both directions. Write $B_v(q,p)=q/2-p-C_v(m)$. At $p=0$ this function is strictly positive near $q_c$ by the separate zero-charge profiles. Hence at every positive zero it has strictly negative $p$ derivative by concavity. Each zero near the transition defines a continuous fixed-voltage power function with continuous $q$ derivative, jointly in $q,v$, by local strict monotonicity and implicit differentiation. It equals the fixed-voltage supremum since strict slack suffices for feasibility and negative slack is impossible.

The compact set of active voltages at $q_c$ consists of those with $B_v(q_c,p_\infty(q_c))=0$. It is nonempty by the improving sequence and continuity. No voltage has positive slack there. Each active voltage supplies a lower right slope by its fixed-voltage function. Conversely along any sequence of heats decreasing to $q_c$, take feasible powers within $o(q-q_c)$ of the supremum and strictly above the competing curve. Their voltages lie in the compact interval and their powers converge to $p_\infty(q_c)$ by dilution and the chord bound. Every convergent voltage subsequence therefore limits to an active voltage. Near that limit the fixed-voltage functions bound the powers above and are at most $R(q_c)$ at $q_c$. The mean value theorem and the joint continuity of the derivatives bound the upper right slope by the largest active derivative. Thus the right derivative exists and equals this maximum.
