# The exact reciprocal frontier at small heat

**Proposed theorem.** For every fixed temperature pair, the maximum-power supremum at sufficiently small heat input has an exact one-variable description. With one mode on each external lead, reciprocal scattering and arbitrarily many finite floating probes, it is determined by the sum of two minimum **Jeffreys divergences**. In the corresponding directional problem each divergence has only one orientation. The near-Carnot leading coefficients differ by exactly a factor of two.

## 1. Formulation

Set $k_B=h=1$, temperatures $T_H>T_C>0$, $\mu_H=0$, $\mu_C=V>0$, $\Delta=T_H-T_C$, $\eta=\Delta/T_H$, $r=T_C/T_H$, and $c=\pi^2/6$. Write $F(x)=(1+e^x)^{-1}$, $x_i=(E-\mu_i)/T_i$ and $f_i=F(x_i)$. Use the full energy line, elastic unitary scattering and individually balanced Fermi probes, with zero integrated particle and energy currents at each. Count one mode per lead. Allow any finite probe and mode counts, varying freely with the target. Include reciprocal links between probes. No auxiliary heat input or leak is allowed. Hot outgoing heat and particle current are $q>0,I$, and power is $p=VI$. Outgoing cold heat relative to its chemical potential is $p-q$. Total entropy production is
$$
 \Sigma=(\eta q-p)/T_C.
$$

For reciprocal probabilities, define the scalar cost
$$
 J(u)=\inf_z\left\{\int_{\mathbb R}(z-x)(F(x)-F(z))\,dx:
 \int_{\mathbb R}x(F(x)-F(z))\,dx=u\right\}.
$$
Here $z=z(x)$ can be any measurable real profile with finite integrals. The integrand of the objective is the sum of the two Bernoulli relative entropies, also called the Jeffreys divergence. There is no charge constraint in this scalar problem.

For some $q_0>0$ depending only on the temperatures and $0<q<q_0$, the reciprocal power supremum $p_R(q)$ at exactly heat $q$ is the unique solution near $p=\eta q$ of
$$
 \boxed{\displaystyle
 \frac{\eta q-p}{T_C}=
 T_H J(q/T_H^2)+T_C J((p-q)/T_C^2).}
 \tag{1}
$$
It is also the supremum for the heat cap $q$. At a fixed such $q$, any sequence approaching the optimum must send $V\to\infty$. The same supremum holds with two arbitrarily prescribed distinct positive probe temperatures, one mode per probe, distinct states and passive rational symmetric scattering of unrestricted finite order.

The proof must handle two apparent obstacles. The direct link from hot to cold pays entropy only once, so charging both contacts separately can overestimate the cost. Also the scalar optima carry zero charge, and at any finite voltage this would give zero power. A quantitative comparison with the cost of nonzero charge resolves the first issue. A high-voltage limit with exact balance resolves the second.

## 2. One equilibrium contact

Put $g=-F'$ and define
$$
 H(x,b)=\max_z\left[(b-(z-x))(F(x)-F(z))\right],\quad
 A(t,d)=\int_{\mathbb R} H(x,t x+d)\,dx .
$$
The maximization is of the product. The optimizer satisfies
$$
 b=\ell+(1-F(x))(e^\ell-1)+F(x)(1-e^{-\ell}),
 \qquad z=x+\ell .
$$
Indeed differentiating in $z$ gives $b=\ell+(F(x)-F(z))/g(z)$. The right side increases from minus infinity to infinity with derivative at least one. Thus the optimum is unique and $\ell$ is between $0$ and $b$ in either order. Its derivatives of any fixed positive order in $b$ are bounded by constants independent of $x,b$. The first derivative is at most one, and each higher derivative of the direct map is bounded in absolute value by the first derivative. Implicit differentiation proves the assertion inductively. For $|t|,|d|\le1/4$ all $x$ and $z$ on these segments at large $|x|$ have absolute value at least $3|x|/4-1/4$ with fixed sign. Derivatives of $F$ of positive order have exponential tails. Since $H_b=F(x)-F(z)$, dominated differentiation gives smoothness of $A$ and uniform second derivative bounds. Reflection $x\mapsto-x$ gives $A(t,d)=A(t,-d)$.

Write $A_0(t)=A(t,0)$. Then
$$
 A_0(0)=A_0'(0)=0,\qquad A_0''(0)=\tfrac12\int x^2g(x)\,dx=c .
$$
The last integral follows by integration by parts and the alternating reciprocal-square series. For $u$ near zero there is a unique small $t=t(u)$ with $A_0'(t)=u$. The pointwise maximizing profile realizes that heat by differentiation and has zero particle integral by reflection. Supporting any other profile with the same $t$ proves
$$
 J(u)=t u-A_0(t),\qquad J'(u)=t,\qquad
 J(u)=u^2/(2c)+O(u^3).
 \tag{2}
$$
No interchange of the fixed-moment infimum with an arbitrary dual supremum is required.

## 3. A uniform upper bound over all voltages

For the upper bound restrict to $\eta q/2\le p\le\eta q$, since (1) gives $p_R=\eta q+O(q^2)$. Put $u_H=q/T_H^2$, $u_C=(p-q)/T_C^2$, $t_i=t(u_i)$ and $v=V/\Delta$. For small positive $q$, $0<t_H=O(q)$ and $0<-t_C=O(q)$ uniformly. Give the hot lead price $t_H x_H+d$ and the cold lead price $t_C x_C$, where $0\le d\le q$.

By reciprocity the total entropy is a sum over unordered pairs of the nonnegative quantities $(x_j-x_i)(f_i-f_j)$ times transmission. This follows by expanding $-\int\sum_i x_i j_i$ and using the balances. To upper bound integrated lead reward minus entropy, discard internal exchanges, which carry no lead reward. The contribution of contacts between each lead and its probes is at most its pointwise maximum $H$ above, using the unit capacity and $H\ge0$. For the direct link keep the positive part of
$$
 (t_H x_H+d-t_C x_C-(x_C-x_H))(F(x_H)-F(x_C)).
$$
Write $y=x_C-x_H=(1/T_C-1/T_H)(E-T_H v)$, $x_H=v+(T_C/\Delta)y$, $x_C=v+(T_H/\Delta)y$. The first factor is $B-A y$ with
$$
 B=(t_H-t_C)v+d,\qquad A=1-t_H T_C/\Delta+t_C T_H/\Delta\ge1/2.
$$
The positive part is supported in $0<y<B/A$, where the second factor is at most $e^{-v}y$. Its full energy integral is bounded by
$$
 \frac{e^{-v} B^3}{6(1/T_C-1/T_H) A^2}
 \le C q^3(1+v)^3 e^{-v}.
$$
Integrate the two contact bounds, use (2), and use $A(t_H,d)-A(t_H,0)\le C' d^2$ for the function of Section 2. This yields
$$
 \Sigma\ge T_H J(u_H)+T_C J(u_C)
 +dI-C_1 d^2-C_2 q^3(1+v)^3e^{-v}.
$$
Take $d=\kappa q/(1+v)$ with a fixed sufficiently small $\kappa>0$. Since $I=p/(\Delta v)\ge q/(2T_H v)$, the net of the first two correction terms is at least $\kappa q^2/(4T_H(1+v)^2)$. The quantity $(1+v)^5e^{-v}$ is bounded on the positive axis. Reducing $q_0$ once gives
$$
 \Sigma\ge T_H J(u_H)+T_C J(u_C)+
 \frac{\kappa q^2}{8T_H(1+v)^2}.
 \tag{3}
$$
Thus the price of carrying charge more than offsets the direct shortcut uniformly, even as $v$ escapes. This estimate allows both contacts their full unit capacities in addition to the direct path.

The left minus the right side of (1) has derivative $-(1+t_C)/T_C<0$ in $p$ near zero. The implicit function theorem gives the smooth root through the origin with derivative $\eta$. Hence (3) excludes every $p\ge p_R(q)$ at finite voltage and forces $V\to\infty$ for an approaching sequence. Monotonicity at small $q$ also gives the heat-cap upper bound.

## 4. Realization with exact moments

Fix $q$ sufficiently small and $\eta q/2<p<p_R(q)$. There is a strict entropy reserve
$$
 \mathcal R=(\eta q-p)/T_C-T_H J(u_H)-T_C J(u_C)>0 .
$$
At large finite $V$ require lead particle currents $I_H=p/V$, $I_C=-p/V$ and respective heat currents $q_H=q$, $q_C=p-q$. For each lead $i$ prescribe dimensionless moments $(u_i,n_i)=(q_i/T_i^2,I_i/T_i)$. They can be achieved by contact profiles with entropy arbitrarily close to $T_i J(u_i)$ as $V\to\infty$. Indeed the map $(t,d)\mapsto(A_t,A_d)$ has Jacobian $\operatorname{diag}(c,1/2)$ at zero by Section 2. Its local inverse gives the two exact moments by pointwise maximization, continuously in the data. Preserve a strictly positive reserve by taking $V$ large. There is no exchange directly between the leads in this construction.

Here are details for passing to finite actions at this fixed $V$.

* Truncate both profiles to compact logit intervals and use a common transmission slightly below one. Vary the two prices at each lead to recover its two exact moments. The moment maps and first derivatives converge uniformly near the desired prices as the truncation recedes and the transmission tends to one, by the same exponential bounds. Nonsingularity and the inverse function theorem, or contraction with the fixed inverse Jacobian, give the restoration with arbitrarily small changes. Keep positive reserve. Freeze this truncation and transmission.
* At each lead choose two separated subintervals where the particle exchange density has strict sign on each. These exist since the smooth profile carries nonzero heat. Scaling the transmission on each subinterval gives two independent moment columns since their mean energies differ. Approximate the profile logit on fine cells by affine logits of the first prescribed inverse temperature, agreeing at the center up to arbitrarily small perturbations to distinguish the signatures. Use a fresh probe on each cell and separate labels for the two leads. Allow simultaneous disjoint swaps. The two controls per lead, applied to the corresponding groups of cells, remain uniformly interior. Uniform approximation on the compact intervals preserves the four independent columns. The errors tend to zero, so exact linear correction is possible and retains positive reserve.
* Let $j$ denote the outgoing current at each lead contact, and $z$ the contacted probe's logit. The two sums $\sum\int(1,E)j$ vanish because the currents are opposite and $q_H+q_C+V I_C=0$. Moreover $-\sum\int z j$ equals $\Sigma$ minus the entropy spent on these contacts. It is strictly positive. Add one unused signature at the second prescribed temperature to give noncollinearity. The [internal completion](../2026-12-19-contacts/contact.md) then balances every probe using finitely many reciprocal modes. This uses the geometric construction due to Blake Stone. Its moment argument is independent of the choice of origin of energy or the temperatures of the leads.
* For the stronger realization use [connected splitting](../2026-12-19-contacts/distinct.md) and [analytic gates](../2026-12-19-contacts/rational.md). We explain the additional rank requirement. Internal controls on a spanning tree of the split graph, two independent energies per edge, span all probe-moment changes summing to zero. Use the four external controls above for the total probe moments and the two hot moments. This is invertible on the quotient since the hot and cold pairs can be varied independently and their negative sum is the change of total probe moments. The control coefficients remain interior. Perturb all intercepts by sufficiently small amounts to make states distinct at unchanged slopes, then restore these equations by the invertible affine control map. The gate approximation converges uniformly in integrated moments on a fixed small control ball by dominated convergence. Brouwer with the same inverse gives exact probe balances and both hot moments for sufficiently large finite degree.

Thus even $p$ and $q$ themselves, strictly inside the asserted frontier near its top, can be matched exactly at sufficiently large finite voltage. The supremum follows by increasing $p$ to the root. This construction does not prescribe an affordable number of modes, a delay cap or accuracy of finite devices.

## 5. Directional comparison and the change of power scale

For reference we derive the directional comparator from the earlier [entropy identity and path construction](../2026-12-19-directional/counts.md), credited there to Blake Stone's 17 December probe-count paper. The reciprocal mechanism above cannot use the resulting one-way entropy price. The comparison permits arbitrary finite internal resources in both cases.

In the directional problem match the two moments of each external return to a Fermi representative. With $I=p/V$, the hot and cold return chemical potentials are $-I,V+I$. Relative to the filled sea the moments of a Fermi gas are $(\mu,\mu^2/2+cT^2)$. Thus the return temperatures satisfy
$$
 (T'_H)^2=T_H^2-(q+I^2/2)/c,\qquad
 (T'_C)^2=T_C^2+(q-p-I^2/2)/c .
$$
They are positive by strict positivity of the return occupations and of their complements. Summing the Bernoulli relative entropies from every emitted channel to the representative of its destination, weighted by the scattering probabilities, yields $2c(T'_H+T'_C-T_H-T_C)\ge0$. At probe channels use their own Fermi occupations as representatives. This is the cited identity, by double stochasticity and the vanishing first two moments of each discrepancy against the affine log odds.

At fixed positive heat, relax $I$ to zero. Write $q=c s(2T_H-s)$ with $0<s<T_H$. The inequality becomes
$$
 p\le p_D(q)=2c s(\Delta-s).
 \tag{4}
$$
For $0<s<\Delta$ and any $0<p<p_D(q)$, take large finite $V$ with strict entropy surplus and both representatives positive in temperature. Connect each lead to its representative with an increasingly fine directed chain along the straight segment in $(\mu,T)$, closing the last channel back to the lead. The sum of losses along the two paths tends to zero, since each integrated divergence is $((\Delta\mu)^2/2+c(\Delta T)^2)/T_{\rm next}$ for the respective step. The remaining internal demands sum to zero in both moments and have strictly positive entropy reserve. The same internal completion applies, with auxiliary noncollinear signatures if necessary. This proves (4) as an exact supremum. Equivalently the one-contact cost with zero charge is now the one-sided divergence from a Fermi return to the lead,
$$
 J_D(u)=c(1-\sqrt{1-u/c})^2.
$$
This follows by matching the heat moment and maximizing entropy at that moment, giving the temperature ratio $\sqrt{1-u/c}$. Its quadratic coefficient is half that in (2).

For relative Carnot deficit at most $\delta$ define $P_R(\delta),P_D(\delta)$ as power suprema over the two free-count models. At small $\delta$, (4) forces $s=O(\delta)$ and hence $q=O(\delta)$ in both models. In particular it is legitimate to use the local equation (1) for that optimization. The directional supremum for $0<\delta<1$ is
$$
 P_D(\delta)=2c s_\delta(\Delta-s_\delta),\qquad
 s_\delta=\min\left(\Delta/2,\frac{2T_H\Delta\delta}{T_H+T_C+\Delta\delta}\right).
$$
Indeed $p_D(q)/q$ is strictly decreasing in $s$, and power peaks at $\Delta/2$. Approach a constrained endpoint from slightly smaller $s$ to retain the efficiency inequality at finite bias. The unrestricted directional power ceiling is $c\Delta^2/2$, giving the familiar ratio about 2.60 against the direct maximum at temperatures 2 and 1. It is a different comparison from matched heat.

By (1) and (2),
$$
 \begin{aligned}
 p_R(q)&=\eta q-\frac{T_H+T_C}{2c T_H^3}q^2+O(q^3),\\
 P_R(\delta)&=\frac{2c T_H\Delta^2}{T_H+T_C}\delta+O(\delta^2),\\
 P_D(\delta)&=\frac{4c T_H\Delta^2}{T_H+T_C}\delta+O(\delta^2).
 \end{aligned}
$$
For the second line, the smooth reciprocal frontier is increasing with strictly decreasing efficiency near zero, so the optimum is at the limiting intersection with $p=(1-\delta)\eta q$, again approaching from below in heat. This proves the factor of two. For all fixed finite collections of modes the [reciprocal law](../2026-12-19-mode-law/README.md) is instead quadratic in $\delta$. Here the network may grow before the efficiency limit. Both leading outputs still vanish.
