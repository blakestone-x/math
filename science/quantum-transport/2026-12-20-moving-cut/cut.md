# A finite efficiency bound for moving probes

The [folded price proof](folded.md) and [uniform gap](cubic_gap.md) extend this first argument to every efficiency and give a strict loss whenever a probe is present.

## 1. A comparison with the entire direct device

In the full-line Fermi model write $T_H>T_C>0$, $\Delta=T_H-T_C$, $\beta=1/T$, $g=\beta_C-\beta_H$ and $h=\beta_H/g=T_C/\Delta$. Units have $k_B=h_{\rm Planck}=1$. Each terminal has a fixed positive number $n_i$ of modes. Define
$$
 C=\max_{H\in U,\ C_{\rm lead}\notin U}
        \sum_{i\in U,j\notin U}\min(n_i,n_j).
$$
We use $C$ for the cut value and subscripts $H,C$ for the external leads.

Both leads stay fixed during a run. We allow any pair of potentials and optimize over them. At every energy and time, any nonnegative scattering probabilities with unit row and column sums per mode are permitted. In particular they may come from a static unitary, with or without reciprocity. Each floating probe follows the instantaneous inventory equations with positive constant density and positive temperature. See [the model](../2026-12-20-existence/index.md). Consider any common subsequential limits of time-averaged power $P$ and hot heat $Q$, finite, with all probe inventories changing sublinearly along that subsequence. This includes bounded trajectories. Compact invariant averages for fixed circuits work as well. A time-dependent scattering rule here is an ideal prescription without work charges or energy sidebands.

Let $D(\delta)$ denote the optimal power of a single direct lead mode, with arbitrary bias and transmission, at efficiency at least $(1-\delta)\Delta/T_H$ and $Q>0$. Define
$$
 A_q(X)=\frac1g\int_0^{X/q}(X-qt)
          [F(X+ht)-F(X+(h+1)t)]\,dt,\qquad
 F(z)=1/(1+e^z),\quad X>0 .
$$
At $q=0$ the upper endpoint is infinity. The direct leading coefficient below is
$$
          K_* = \frac98\frac{T_H}{T_C}\Delta^2
                           \max_{z>0} z^3 F(z)(1-F(z)).
$$
There is a unique maximizing $X=X(q)$ for every $q>0$. At that bias parameter take exactly the displayed window. Denote its relative Carnot deficit by $\delta(q)$. Set $q_0=h+2$.

**Proposed theorem.** At every $0<\delta\le\delta(q_0)$, sustained power at the indicated efficiency is bounded by
$$
                         P\le C D(\delta).
$$
The comparison uses the actual optimized direct power at that efficiency. It applies to each fixed mode list, uniformly in the number of terminals, individual storage densities, and speeds of the trajectories. For three or more probes the factor $C$ is the smallest one valid on this interval. This sharpness statement uses a sequence approaching Carnot, without claiming equality at a fixed nonzero deficit.

## 2. The entropy primitive

Write $x_i=\beta_i(E-\mu_i)$, $W=\beta_H Q$, $\Sigma=gQ-\beta_C P$, and let $j_i$ be the particle current density out of terminal $i$. The integrated external entropy flow into the leads equals $\Sigma$ in the time average, by particle and energy conservation and sublinear storage. Define
$$
 s_i=(\beta_i-\beta_H)/g,\quad \chi_i=[s_i]_0^1,\quad
 \lambda=q+h,\qquad p_i=1+\lambda-\chi_i ,
$$
where the brackets clip to $[0,1]$. Then
$$
 \left\langle\int\sum_i p_i x_i j_i\,dE\right\rangle
       =W-\lambda\Sigma=P/\Delta-q\Sigma.                 \tag{1}
$$
Indeed the entropy of probe $i$ is $S_i=a_i(\pi^2/3)T_i$ for density $a_i>0$, and $\dot S_i=-\int x_i j_i$. The price $p_i$ is a bounded continuous function of $S_i$ alone. Its primitive has at most linear growth in $S_i$, while the inventory energy bounds a positive multiple of $S_i^2$. Thus the average derivative of that primitive vanishes. Under compact invariance integrate the derivative against the invariant law. The same calculation with all prices one gives $\Sigma\ge0$ by the occupation ordering below.

## 3. A pair inequality

At each time and energy use the [directional current projection](../2026-12-19-directional-law/law.md), Section 1. It writes all currents using nonnegative symmetric pair transmissions bounded by $m_{ij}=\min(n_i,n_j)$. It may lose the joint incident constraints, which we will not use. Hence for an upper bound we can sum the positive parts of
$$
             (p_i x_i-p_j x_j)(F(x_i)-F(x_j))
$$
times $m_{ij}$. Orient by $s_i\le s_j$. For equal prices there is no positive part. Otherwise put $b=s_j-s_i>0$, $k=\chi_j-\chi_i>0$, $a=h+s_i>0$ and $d=b/k\ge1$. Let $X$ be the common logit at the crossing. The zero crossing value $X=0$ gives no reward by the positive coefficient $Q_1$ below. For $X<0$ negate both logits and reflect energy around the crossing, so take $X>0$.

With $t=g(E-E_{\rm cross})$, the logits are $X+at,X+(a+b)t$. The price difference is $k(X-Q_1t)$ where $Q_1=d p_j-a$. For $w=-F'$ the integrated positive part, divided by $k$, is
$$
 B(a,b,Q_1;X)=\frac{bX^3}{gQ_1^2}\int_0^1\!\int_0^1
 z(1-z) w\left(X[1+(a+rb)z/Q_1]\right)\,dr\,dz.        \tag{2}
$$
This follows by taking $0<t<X/Q_1$, integrating the occupation difference along its logit interval, and using $t=Xz/Q_1$.

### Clipping the temperatures

Replace $a,b$ by $a'=h+\chi_i,b'=k$ in (2), with $Q_0=p_j-a'=q+1-\chi_i-\chi_j\ge q-1$. For $q\ge h+2$ we have
$$
 Q_1=Q_0+(d-1)p_j+a'-a,\qquad
             d\le R=Q_1/Q_0\le d^2 .
$$
Indeed $0\le a'-a\le b-k=k(d-1)$ and $p_j+k=q+h+1-\chi_i\le 2Q_0$. The latter inequality follows from $q\ge h+\chi_i+2\chi_j-1$. Hence $R\le1+2(d-1)\le d^2$.

Use the clipped pair at $X'=dX/R$. For every $r$ the arguments of $w$ there are no larger than in (2). At $z=0$ this uses $X'\le X$, and at $z=1$ they agree exactly because
$$
 Q_1+a+rb=d(p_j+rk)=d(Q_0+a'+rk).
$$
The ratio of the old prefactor to the clipped one is $R/d^2\le1$. Since $w$ decreases on the positive half-line,
$$
                B(a,b,Q_1;X)\le B(a',k,Q_0;X').
$$

### Comparing two interior temperatures with the leads

Write $u=\chi_i$, $v=\chi_j$ and rename $X'$ as $X$. Before changing to $z$ the clipped expression is
$$
 \frac1g\int_0^\infty (X-Q_0t)_+\,t
                     \int_u^v w(X+(h+y)t)\,dy\,dt .
$$
Here $Q_0\ge q-u$. Enlarge $[u,v]$ to $[u,1]$. The integral on that interval is bounded by $1-u$ times the integral on $[0,1]$, since the integrand decreases in $y$. Substitute $t=q t'/(q-u)$ after replacing $Q_0$ by $q-u$. Monotonicity in $t$ of the occupation weight now gives at most
$$
                 (1-u)\left(\frac q{q-u}\right)^2 A_q(X)\le A_q(X)
$$
since $q\ge2$. Thus each pair costs at most $k\,m_{ij}\max_X A_q(X)$. Thresholding the clipped prices at a uniform level in $(0,1)$ separates the leads and splits this pair with probability $k$. Summing the costs and taking (1) proves
$$
                   P/\Delta-q\Sigma\le C\max_X A_q(X).   \tag{3}
$$

## 4. Recovering the exact direct power

Take $\mu_H=0,\mu_C=X\Delta$. The lead logits cross at $E=T_H X$ and exactly the direct interval $0<t=g(E-T_H X)<X/q$ maximizes $P/\Delta-q\Sigma$ at these fixed leads. The result is $A_q(X)$ by direct integration. Negative bias is equivalent by particle-hole reflection and zero bias cannot earn positive reward.

The nonzero integrand on this open wedge is strictly log concave in $(X,t)$. In fact the occupation difference equals
$$
 \frac{\sinh(t/2)}{2\cosh((X+ht)/2)\cosh((X+(h+1)t)/2)} .
$$
The two affine arguments of the strictly log concave reciprocal hyperbolic cosines are independent, and $\sinh(t/2)$ and $X-qt$ are log concave on this domain. To spell out strictness under integration, at distinct $X_1,X_2$ match the positive integrands $f_1,f_2$ by increasing quantiles $t\mapsto T(t)$. For $I_i=\int f_i$, this gives $f_2(T)T'=I_2 f_1/I_1$. At the midpoint $X$, integrate along $(t+T(t))/2$. The integrand strictly exceeds $\sqrt{f_1(t)f_2(T(t))}$, and the Jacobian is at least $\sqrt{T'}$. Thus the integral exceeds $\sqrt{I_1 I_2}$. This is the one-dimensional marginal argument behind the Prékopa inequality.

Equation (2) gives a bound $X^3w(X)/(6gq^2)$, which vanishes at either end of the $X$ axis, uniformly on compact $q$ intervals. Hence a unique maximizer $X(q)$ exists and varies continuously. The optimal direct window has strictly positive heat and power. Let $J$ be its particle current and $\bar t$ the particle-weighted mean of $t$. Then $\Sigma=J\bar t$, $P=\Delta XJ$ and
$$
 \delta(q)=\frac{h\bar t}{X+h\bar t},\qquad 0<\bar t<X/q .
$$
In particular $\delta(q)$ is continuous and tends to zero at infinity. Choose $q\ge q_0$ producing the requested deficit by intermediate values. Every eligible run has $\Sigma\le\beta_C P\delta/(1-\delta)$, so
$$
 P/\Delta-q\Sigma\ge
 \frac{P}{\Delta}\left(1-\frac{q\delta}{h(1-\delta)}\right).
$$
The parenthesis is positive by the strict bound on $\bar t$. For the chosen direct window both inequalities (this one and (3) with $C=1$) are equalities. This proves its optimality and $P\le C D(\delta)$.

By the [direct asymptotics](../2026-12-19-six-bands/comparator.md), $D(\delta)\sim K_*\delta^2$. With at least three probes the [weighted construction](../2026-12-19-many-probes/weighted.md) approaches $C K_*\delta^2$ using only reciprocal steady operation. This proves sharpness on every such interval, with $C=\sum_k\lfloor N_k^2/4\rfloor$, where $N_k$ counts terminals having at least $k$ modes. With one probe and a fixed scatterer, [convergence and boundary approximation](../2026-12-20-narrow-engine/minimal.md) give the steady leading law by allowing an arbitrarily small extra deficit before taking the limit. With two one-mode probes and unit leads, (3) uses four where the stationary answer uses three. That question remains separate.
