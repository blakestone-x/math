# An exact small-heat limit with two unrestricted reservoirs

Keep the [small-heat model](../2026-12-19-jeffreys/frontier.md) and one mode on each external lead. Limit the engine to **two** internal Fermi reservoirs, each with as many modes as desired, finite for each device. Every reservoir balances particle and energy currents separately. Bias, intercepts and positive temperatures are unrestricted. Permit reciprocal scattering on the full line with no heat leak. Let $p_2(q)$ be the power supremum for exact hot heat input $q>0$. As usual set $h=k_B=1$, $\mu_H=0,\ \mu_C=V>0$, $T_H>T_C>0$, $\Delta=T_H-T_C$, $\eta=\Delta/T_H$, $c=\pi^2/6$ and $M=2c$.

**Proposed theorem.** For all sufficiently small $q>0$, the answer is the unique root near $\eta q$ of
$$
 \frac{\eta q-p_2}{T_C}
   =T_H J_F(q/T_H^2)+T_C J_F((p_2-q)/T_C^2),\qquad
 J_F(u)=u\left((1-2u/M)^{-1/2}-1\right). \tag{1}
$$
The same supremum holds under a heat cap $q$. Approaching it at fixed such heat forces $V\to\infty$. The lower construction needs only constant lead swaps and a family of single-resonance internal channels with **one distinct pole**, with multiplicities growing without a fixed bound.

At fixed $q$ the unrestricted-probe result uses the full Jeffreys minimum $J$ in place of the Fermi cost $J_F$. Thus two reservoirs do strictly worse, even with unbounded mode counts. With $r=T_C/T_H$, $Y=q/(M T_H^2)$, $K=(7\pi^2-15)/240$ one has
$$
 \begin{aligned}
 Z_F&=\frac{Y^2/r+Y\sqrt{1-2Y+Y^2/r^2}}{1-2Y},
 &p_2&=M T_H^2(Y-rZ_F),\\
 p_R(q)-p_2(q)&=M T_H^2 K(r+r^{-2})Y^4+O(q^5).
 \end{aligned}
$$
Here $p_R$ allows arbitrary finite numbers of reciprocal probes. These formulas follow from [the scalar contact expansion](../2026-12-19-jeffreys/contact.md), Section 4. At fixed relative Carnot deficit $\delta\downarrow0$ the two-reservoir leading power still equals $M T_H\Delta^2\delta/(T_H+T_C)$, by the identical quadratic term and the directional bound forcing $q=O(\delta)$.

Two points require care. The engine can use the *wrong* probe at either lead, or go directly between leads. Even if one probe is fixed for each lead, transmission can be thinned at arbitrary energies. Merely minimizing over full Fermi returns misses both freedoms.

## 1. One affine contact with arbitrary filtering

Put $F(x)=(1+e^x)^{-1}$ and $g=-F'$. For the lead coordinate $x=(E-\mu)/T$, every single probe has logit $x+\ell$ where $\ell=kx+b$, $k>-1$. With heat and particle prices $t,d$, define
$$
 L(k,b;t,d)=\int_{\mathbb R}
   \left[((t-k)x+d-b)(F(x)-F(x+kx+b))\right]_+\,dx .
$$
Taking the positive part allows arbitrary transmission between zero and one at every energy. Write $U(k)=c(1-(1+k)^{-2})$ and
$$
 A_F(t)=t u-J_F(u),\qquad J_F'(u)=t
$$
using the local smooth inverse near zero. Indeed $J_F''(0)=2/M>0$. We claim that for some $\epsilon>0,C<\infty$ and all sufficiently small $|t|>0$,
$$
 \sup_{k>-1,b\in\mathbb R} L(k,b;t,d)\le A_F(t)+C d^2
 \qquad (|d|\le\epsilon |t|).                                   \tag{2}
$$
Equality holds for $d=0$ with the slope satisfying $U(k)=u$ and $b=0$.

To prove (2) by contradiction, take violations with $t\to0$, $d/t\to0$ and $C\to\infty$. Positivity requires $\ell$ between zero and $tx+d$. The integrand divided by $t^2$ is then bounded by a constant times $(1+|x|)^2e^{-|x|/2}$ by the mean value theorem. If $(k/t,b/t)$ escapes, pass to a subsequence with a limiting unit direction. Except possibly at one $x$, $|\ell/t|\to\infty$. Dominated convergence gives $L/t^2\to0$, inconsistent with $A_F(t)/t^2\to M/4$. Otherwise take a convergent subsequence with limit $(a,B)$. Then
$$
 \frac{L}{t^2}\longrightarrow
 \int [(x-a x-B)(a x+B)]_+g(x)\,dx\le M/4 .
$$
Equality requires $a x+B=x/2$ almost everywhere. Hence $k/t\to 1/2$ and $b/t\to0$ on every remaining candidate subsequence.

Without the positive part the exact integral is
$$
 (t-k)U(k)+\frac{db}{1+k}
 -\frac{2+k+t}{2(1+k)^2}b^2.                                   \tag{3}
$$
Indeed the Fermi particle and heat moments in these coordinates are $b/(1+k)$ and $U(k)-b^2/(2(1+k)^2)$. The first term in (3) is at most $A_F(t)$ by local convexity since $J_F(U(k))=kU(k)$. The other terms are at most $C_0 d^2-b^2/2$ for a fixed constant $C_0$ along the subsequence. The gain from dropping the negative part is supported between the two zeros $-b/k$ and $(b-d)/(t-k)$ since $k(t-k)>0$. Its absolute integral is at most
$$
 C_1 (|b|+|d|)^3/|t|=o(1)(b^2+d^2),
$$
using the interval length, the two linear factors and $g\le1/4$. This contradicts the violations. At $d=0$ the maximizing full contact near zero has $k/t\to 1/2$, so the integrand is nonnegative and equality follows. This proves the claim.

## 2. Each lead must have a nearby probe

It suffices to analyze any sequence $q\downarrow0$ with
$$
 p_2^{\rm cand}(q)-q^2\le p\le\eta q ,
$$
where $p_2^{\rm cand}$ denotes the root of (1). The root exists by the implicit function theorem and equals $\eta q+O(q^2)$. Hence the total entropy production $\Sigma=(\eta q-p)/T_C$ is $O(q^2)$, and each signed lead heat has magnitude at least a constant times $q$. For either lead use its own coordinate $x$ and write $j(x)$ for the outgoing density on one edge, including transmission. Entropy bounds $\int|\ell j|\,dx=O(q^2)$ since each pair contributes a nonnegative term and the lead temperature is fixed.

If the other endpoint does not approach this lead, in the sense $|(k,b)|$ stays bounded below on a subsequence, then $\int |xj|\,dx=o(q)$. Indeed for each fixed $D>0$ the part with $|\ell|>Dq|x|$ costs $O(q/D)$ with constant independent of $D$. On the complement,
$$
 |xj|/q\le D x^2 e^{-|x|/2}
$$
for sufficiently small $q$. After taking a subsequence with converging unit direction for $(k,b)$, the complement indicator tends to zero almost everywhere. Apply dominated convergence and then send $D$ to infinity. This subsequence argument gives the stated estimate for the entire separated sequence.

The other lead always has a separated slope. If both probes were also separated at a lead, adding the three estimates would contradict its heat. The closest probe at each lead must therefore approach it in its local coordinates. These are distinct probes because the lead temperatures differ. After relabeling, write the two states as $A,B$ with
$$
 T_A\to T_H,\quad T_B\to T_C,\quad
 \mu_A=o(1),\quad\mu_B=V+o(1).
$$
This argument is uniform in the number of probe channels because the external leads have unit capacity.

## 3. Paying for charge and the remaining three links

Use $u_H=q/T_H^2$, $u_C=(p-q)/T_C^2$ and $t_i=J_F'(u_i)$ at the actual power. Then $|t_i|\asymp q$. Give the hot lead particle price $d=\kappa q/(1+V)$ with a sufficiently small fixed $\kappa>0$, the cold lead zero, and the respective heat prices $t_i$. The reward minus entropy on the nearby contacts integrates to at most
$$
 T_H A_F(t_H)+T_C A_F(t_C)+C d^2
$$
by (2), absorbing fixed temperatures into constants. The internal pair has no reward.

On either wrong contact the logit difference $\ell=kx+b$ in that lead's coordinate has $|k|$ bounded above and away from zero. Its intercept satisfies $|b|\le C(1+V)$ and $|b|\ge c_1 V-o(1)$ for some $c_1>0$. This holds also for the direct edge, where the total price difference is $t_H x_H+d-t_C x_C$. In the chosen lead coordinate $x$, the price difference has magnitude at most $Cq(1+V+|x|)$ on each of these three edges.

Positive reward after entropy requires $|\ell|\le Cq(1+V+|x|)$. Absorbing the term in $q|x|$ gives $|x|\le C'(1+V)$, hence an interval about the crossing of length at most $C''q(1+V)$. For $V\ge1$ we also have $|x|\ge c_2 V$ there for sufficiently small $q$ along the sequence. The entire segment between $x$ and $x+\ell$ stays at distance at least $c_3 V$ from zero. Hence
$$
 |F(x)-F(x+\ell)|\le C e^{-c_3 V}|\ell|
$$
also for $V<1$ after increasing $C$. By unit lead capacity the three positive contributions sum after integration to at most $Cq^3(1+V)^3e^{-c_3 V}$.

Using the exact particle current $p/V$ and subtracting those bounds from the integrated reward yields
$$
 \Sigma\ge T_H J_F(u_H)+T_C J_F(u_C)
 +d\,p/V-C d^2-Cq^3(1+V)^3e^{-c_3V}.
$$
Since $p\ge\eta q/2$, choose $\kappa$ sufficiently small and then $q$ sufficiently small. The last three terms together are at least $c_4q^2/(1+V)^2$ for $c_4>0$, since $(1+V)^5e^{-c_3 V}$ is bounded. The residual of (1), left minus right, has derivative $-(1+t_C)/T_C$ in power, bounded and strictly negative. Thus
$$
 p\le p_2^{\rm cand}(q)-c_5 q^2/(1+V)^2                         \tag{4}
$$
for all small enough $q$ with a fixed positive constant. Otherwise a sequence violating (4) with the putative constant tending to zero would have given the preceding contradiction. Powers below the initial comparison range satisfy (4) with $c_5\le1$ automatically. This proves the upper bound and the need for escaping voltage.

## 4. One resonance with growing multiplicity

Fix such $q$ and $p$ strictly below and sufficiently near the root. Take $I=p/V$ at large finite $V$. Use two constant unit swaps, one between $H,A$ and one between $C,B$. Set
$$
 \begin{aligned}
 \mu_A&=-I,&T_A^2&=T_H^2-(q+I^2/2)/c,\\
 \mu_B&=V+I,&T_B^2&=T_C^2+(q-p-I^2/2)/c.
 \end{aligned}
$$
These give exactly the four lead moments by the full-line Fermi identities. Their entropy cost tends to the right hand side of (1) at this $p$ by (3) or direct integration with the lead origins shifted. Thus a strict entropy reserve remains.

The outgoing internal particle and energy moments needed from $A$ to $B$ are $(I,q)$. Put $\alpha=1/T_B-1/T_A>0$ and let $E_*$ solve $x_A(E_*)=x_B(E_*)$. Then the reserve is
$$
 \alpha(q-E_* I)>0.
$$
Indeed this is the integral of $x_B-x_A$ against the required transfer, which is precisely the difference between total and external entropy by cancellation of the probe moments. Choose $E_*<L<q/I<U$. At both centers $f_A>f_B$. For each $s\in[L,U]$ the current column of a Lorentzian transmission satisfies
$$
 \lim_{\Gamma\downarrow0}\frac1{\pi\Gamma}\int
 \frac{\Gamma^2 (1,E)(f_A-f_B)}{(E-s)^2+\Gamma^2}\,dE
 =(1,s)(f_A(s)-f_B(s)).
$$
The convergence is uniform in $s$ because the vector being convolved is continuous and vanishes at infinity. Split the Cauchy kernel integral into a small fixed neighborhood controlled by uniform continuity and a complement of vanishing mass. Thus for sufficiently small fixed width the particle column is positive on the whole interval and the endpoint energy-to-particle ratios strictly bracket $q/I$. Continuity in $s$ gives one center with exactly that ratio. Multiply that column by the positive coefficient matching the particle current, splitting it over enough parallel channel pairs so all weights lie in $(0,1)$. A pair with weight $w$ is realized by
$$
 S_s(E)=\mathbf{1}+
 \left(\frac{E-s-i\Gamma}{E-s+i\Gamma}-1\right)uu^{\mathsf T},
 \qquad u\in\mathbb R^2,\quad |u|=1,\quad 4u_1^2u_2^2=w.
$$
This symmetric matrix is unitary on the real axis and contractive in the upper half-plane by the orthogonal projection formula. Its off-diagonal power is the required weighted Lorentzian. The direct sum with the constant swaps is therefore passive and reciprocal. All probe balances hold. Taking $p$ up to the root proves (1). The root is strictly increasing near zero, giving equality for the cap too. For a fixed small cap, approaching the supremum forces actual heat to approach the cap, so (4) again forces voltage to diverge.

One pole is also necessary in the rational class. A rational scattering matrix with no finite poles is polynomial, hence constant by unitarity on the real line. Each pair then carries integrated particle current $T_{ij}(\mu_i-\mu_j)$ regardless of temperatures, by direct integration. Multiplying by chemical potentials and summing gives
$$
 -p=\sum_{i<j}T_{ij}(\mu_i-\mu_j)^2\ge0
$$
by reciprocity and probe balance. Positive power is impossible.
