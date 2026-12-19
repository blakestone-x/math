# Two free reservoirs up to three quarters of heat

**Proposed computer-assisted theorem.** In the [two-reservoir model](affine.md), take $T_H=2$, $T_C=1$. For $0<q\le .75$ the exact-heat supremum and the heat-cap supremum both equal
$$
 p_F(q)=(1-D)q,\qquad
 D=\frac{\xi+\sqrt{1-\xi+\xi^2}}{2(1-\xi)},\qquad \xi=\frac{q}{2M},\qquad M=\frac{\pi^2}{3}.
$$
Here $p_F>.4005q$. At delivered power $p\ge .4005q$ and finite voltage $v=V>0$ we have the strict gaps
$$
 p_F-p>
 \begin{cases}
 .00055 q^2/[v(1+v)] & 0<v\le 10,\\
 .03 q^2/v^2 & v\ge 10 .
 \end{cases}                                                       \tag{1}
$$
The two bounds both apply at 10. In particular voltage must escape along any optimizing sequence at fixed positive heat or cap in this range.

We will use different arguments on the two voltage ranges. For bounded voltage the loss from insisting on one Fermi return profile per contact is smaller than a certified allowance for transporting charge. At high voltage that allowance goes to zero. We prove that near the bound, the two reservoirs must then be assigned to different leads, even though every edge is allowed.

## 1. Prices and notation

Use $F(x)=(1+e^x)^{-1}$, $g=-F'$ and
$$
 J_F(u)=u((1-2u/M)^{-1/2}-1),\quad U(k)=\tfrac M2(1-(1+k)^{-2}),\quad
 A_F(t)=tu-J_F(u),\quad t=J_F'(u).
$$
For $r=(1-2u/M)^{-1/2}$ we have $J_F'(u)=(r^3+r-2)/2$. Thus $J_F$ is strictly convex on $u<M/2$, with slopes in $(-1,\infty)$. In particular $A_F(t)$ is its ordinary convex conjugate. The power $p_F$ above solves
$$
 q/2-p_F=2J_F(q/4)+J_F(p_F-q).
$$
Put $a=J_F'(q/4)$ and $c=-J_F'(p_F-q)$. The [checker](finite.py) verifies
$$
 \begin{gathered}
 .15<a/q<.175,\qquad .27<c/q<C(q),\qquad a<.132,\quad c<.21,\\
 C(q)=\begin{cases}
 .304 & q<.60,\\
 .288 & .60\le q<.70,\\
 .285 & .70\le q\le .75 .
 \end{cases}                                                       \tag{2}
 \end{gathered}
$$
In particular $p_F'=(1/2-a/2-c)/(1-c)>0$. For the checks on $D,a/q,c/q$, subdivide heat in steps $.0001$. Enclose $\xi$ at the endpoints with $3.289867<M<3.289869$ by Machin's formula. The root $D$ increases with $\xi$ by its equation $4D^2(1-\xi)=1+4\xi D$. Use the identity
$$
 \frac{|J_F'(u)|}{q}=
 \frac{2|u|}{Mq}\frac{z^{-2}+z^{-1}+2}{2z(1+z)},\qquad z=\sqrt{1-2u/M}.
$$
The ratio $|u|/q$ equals $1/4$ or $D$. The last factor decreases in $z$. These formulas extend regularly to zero and the script encloses square roots by integer square roots at scale $10^{11}$.

Use external prices $a x_H+d$ and $-c x_C-e$, with $d,e\ge0$ and $x_H=E/2$, $x_C=E-v$. Let $W$ be the total price reward minus entropy. If $W\le 2A_F(a)+A_F(-c)+B$ then
$$
 (1-c)(p_F-p)\ge (d+e)p/v-B .                                    \tag{3}
$$
Indeed the reward is $a q/2-c(p-q)+(d+e)p/v$ and the entropy is $q/2-p$. Each probe-to-probe edge contributes nonpositively to $W$.

## 2. Cost of allowing arbitrary return profiles

For the unrestricted contact support write
$$
 H(x,w)=\max_z(w+x-z)(F(x)-F(z)),\qquad A(t,d)=\int_{\mathbb R} H(x,tx+d)\,dx .
$$
Our comparison at the prices in (2) uses
$$
 2[A(a,0)-A_F(a)]+[A(-c,0)-A_F(-c)]<.00045 q^2 .                \tag{4}
$$
Here are details verifying this on a continuum with only 69 nonzero slopes. On $-.21\le t\le .135$ let
$$
 h_\theta(x,t)=x^2(1-\theta)\int_0^\theta g((1+ut)x)\,du,
 \qquad 0\le\theta\le 1 .
$$
Since a positive reward requires $z$ between $x$ and $(1+t)x$, the integral of the pointwise maximum of $h_\theta$ is $A(t,0)/t^2$, with limiting value $M/4$ at zero. Also
$$
 \frac{A_F(t)}{t^2}\ge\int h_\theta(x,t)\,dx
 = M\theta(1-\theta)\frac{1+\theta t/2}{(1+\theta t)^2}
$$
by the trial displacement $\theta tx$. The right side comes from $(t-\theta t)U(\theta t)/t^2$.

For every $\theta$,
$$
 |\partial_t^2 h_\theta|\le |x|^4 e^{-.79|x|}\frac{(1-\theta)\theta^3}{3}
 \le |x|^4 e^{-.79|x|}\frac{9}{256}.
$$
Indeed $|g''|\le g$, and the last bound has integral below $5.5$. On each slope panel of length $.005$ choose a single trial $\theta_*$ near the optimal constant fraction at the midpoint. At each $x$, the maximum of $h_\theta-h_{\theta_*}$ is bounded above by the chord of its endpoint maxima plus twice the last derivative bound times the squared panel width divided by eight. To see this, apply the interpolation inequality separately to each fixed $\theta$ before maximizing. After integration, the normalized difference $[A(t,0)-A_F(t)]/t^2$ is bounded by the larger endpoint difference **against this trial**, plus $11\cdot .005^2/8$. This avoids dividing a uniform interpolation error by a vanishing slope.

The endpoints use [whole-line quadrature](../2026-12-19-corner/continuation.md) with absolute allowance $10^{-10}$ in $A$ at nonzero slope and the analytic limit at zero. The [replay](finite.txt) gives normalized upper bounds $.000644$ at hot slopes and $.003709$ at cold slopes. Multiplying by $2(.175)^2$ and $(.304)^2$ respectively and adding proves (4).

## 3. Bounded voltages

Use the [charge and bypass bounds](../2026-12-19-jeffreys/bypass.md), Sections 2–4, with $\beta=1.10$, $b=\beta q/(1+v)$, $d=.39 b$, $e=.61 b$. Those bounds apply directly to (2). They only use the price inequalities there. In the notation of those sections let
$$
 \begin{aligned}
 L&=2[A(a,d)-A(a,0)]+A(-c,-e)-A(-c,0),\\
 B_0&=2\int\big[(a h+c x+d+e-y)(F(h)-F(x))-H(h,a h+d)-H(x,-c x-e)\big]_+\,dy,
 \end{aligned}
$$
where $y=x_C-x_H$, $h=v+y$ and $x=v+2y$. The unrestricted contact bound consumes both lead capacities on every direct transfer. Thus in (3) we may use $B=L+B_0+.00045 q^2$ by (4). The [script](finite.py) calls the same rational cell bounds on $L$ and $B_0$ with this additional term. On each rectangle with upper voltage $u$, add $.00045u(1+u)/\beta$ to the previous upper bound on $(L+B_0)v(1+v)/(\beta q^2)$. Refine cells until the result is below $.4$. The [1198 final rectangles](finite.txt) prove
$$
 (1-c)(p_F-p)>\frac{1.10 q^2}{v(1+v)}\left(\frac pq-.4\right)
 \qquad (0<v\le10).
$$
This gives the first line of (1).

## 4. A quantitative bound for one filtered affine contact

Recall the [single-probe reward](affine.md) in lead coordinates,
$$
 L(k,b;t,d)=\int [((t-k)x+d-b)(F(x)-F(x+kx+b))]_+\,dx,\qquad k>-1.
$$
Here $b$ denotes the intercept in the probe logit. We prove, for $-.21\le t\le .132$, $t\ne0$, and $|d|\le |t|/5$,
$$
 L(k,b;t,d)\le A_F(t)+\frac{3d^2}{8\min(1,1+t)}.                \tag{5}
$$
At $d=0$ equality is attained by the full optimal affine contact. Indeed $J_F'(U(k))=((1+k)^3+1+k-2)/2$ lies farther from zero than $k$ for $k>-1$, $k\ne0$, so the optimum $k$ lies strictly between zero and $t$.

First suppose $0\le k/t\le1$. Write $F(x)-F(x+\ell)=\ell\int_0^1 g(x+u\ell)\,du$ with $\ell=kx+b$. Changing variable to $y=x+u\ell$ gives
$$
 L=\int_0^1 D_u^{-3}\int
 [(ky+b)((t-k)y+dD_u-r_u b)]_+ g(y)\,dy\,du,
 \quad D_u=1+uk,\quad r_u=1+ut.
$$
Pair $y$ and $-y$. When both products are positive their sum is at most $2k(t-k)y^2+d^2D_u^2/(2r_u)$ by completing the square in $b$. If only one is positive, completing the square in its first factor bounds it by
$$
 \frac{D_u^2}{4r_u}(|ty|+|d|)^2\le
 \frac{D_u^2}{4r_u}\left(\frac32 t^2 y^2+3d^2\right).
$$
Consequently
$$
 L\le M\int_0^1 D_u^{-3}
 \max\{k(t-k),3t^2D_u^2/(16r_u)\}\,du
 +\frac{3d^2}{8}\int_0^1\frac{du}{D_u r_u}.
$$
The last integral is at most $1/R$ with $R=\min(1,1+t)$. If the first branch always dominates, its integral with factor $M$ equals $(t-k)U(k)\le A_F(t)$.

Otherwise $k(t-k)r_u/(t^2D_u^2)\le3/16$ somewhere. For $\theta=k/t\in(0,1)$ this ratio is $g(\log(\theta/(1-\theta))+\log r_u)$, with value zero at endpoint fractions. As $|g'|\le1/(6\sqrt3)<.097$, the first integral with factor $M$ is at most
$$
 Mt^2\frac{3/16+.097|t|/R}{R}
 < Mt^2\frac{1+t/4}{4(1+t/2)^2}\le A_F(t).
$$
For the strict comparison the left coefficient is at most $.201,.241,.270$ respectively on $[0,.132],[-.15,0],[-.21,-.15]$ while the right coefficient exceeds $.227,.249,.281$. The final inequality is the trial $k=t/2$.

If $k/t$ lies outside $[0,1]$, the condition that $(kx+b)/t$ lie strictly between $0$ and $x+d/t$ can hold on only one side of $x=-d/t$, by comparing the slopes of these three lines. By reflection suppose $x+d/t>0$. On $x\ge0$ where the product is positive,
$$
 g(x+u\ell)\le e^{|d|}g((1+u\min(0,t))x)
$$
by $|(\log g)'|\le1$ and monotonicity on the positive half-line. Bound $\ell(tx+d-\ell)\le (tx+d)^2/4$. Integrating with $\int_0^\infty x g(x)\,dx=\log2$, the contribution divided by $t^2$ is at most
$$
 e^{|d|}\left[\frac{M(1+R)}{16 R^2}
 +\frac{|d/t|\log2}{2R}+\frac{(d/t)^2}{8R}\right].
$$
The remaining interval $-d/t<x<0$, if present, contributes at most $|d/t|^3/48$ in these units since $g\le1/4$. The sum is below $.716$ using $R\ge.79$, $|d|\le.042$, $e^{.042}\le1/(1-.042)$, $\log2<.7$. The trial $k=t/2$ gives $A_F(t)/t^2>.747$. This proves (5).

## 5. High voltage assigns the probes

Suppose $v\ge10$ and $p_F-p\le .03q^2/v^2$. Start at $d=e=0$. Even ignoring displaced contacts, the positive direct reward is at most
$$
 B_D(d,e)=e^{-v}\frac{((a+c)v+d+e)^2}{4(1-a-2c)}.               \tag{6}
$$
Indeed the direct reward before clipping is $((a+c)v+d+e-(1-a-2c)y)(F(v+y)-F(v+2y))$. Positivity requires $y>0$, and the Fermi difference is at most $e^{-v}/4$ there. Integrate the linear factor with $dE=2\,dy$. At zero offsets $B_D<.000582q^2$ by (2), $1-a-2c>.448$ and $e^{-10}<.0000454$.

Consider the following four windows in the local coordinates of the two leads.

| Window | Range | Lower bound for the integral of the unrestricted support, divided by $q^2$ |
|---|---|---:|
| $H_+$ | $[2,3]$ | $.0026$ |
| $H_-$ | $[-1.8,0]$ | $.0024$ |
| $C_-$ | $[-4,-3]$ | $.0039$ |
| $C_+$ | $[0,1.9]$ | $.0045$ |

Use the trial displacement $tx/2$ with $t=a,-c$ and integrate $T t^2 x^2/4$ times the minimum $g$ on the displacement segments. In row order it suffices to use $g(3.2)>.037$, $g(1.92)>.111$, $g(4)>.0176$, $g(1.9)>.112$. The hot factor is $T=2$. If neither probe had positive reward anywhere on one window, the unrestricted contact bound could be reduced by at least $.0024q^2$. Then (3), (4) and (6) would give $(1-c)(p_F-p)>(.0024-.00045-.000582)q^2$, contradicting the supposition. Thus some probe pays on each window.

A probe paying on $H_+$ has logit greater than 2 there at energy $E\le6$. A probe paying on $C_-$ has logit below $-3(1-.21)=-2.37$ there at energy $E\ge6$. Probe logits are strictly increasing in physical energy. Therefore these probes are distinct, say $A$ and $B$ respectively. Probe $B$ cannot pay on $H_-$ since that requires logit greater than $-1.8(1+.132)$ at an earlier energy. Probe $A$ cannot pay on $C_+$ since that requires logit below $1.9$ at a later energy.

Write the logit of $A$ in $x_H$ as $(1+k_A)x_H+b_A$ and that of $B$ in $x_C$ as $(1+k_B)x_C+b_B$. Paying on both signs forces
$$
 0<k_A<a,\qquad -c<k_B<0,\qquad b_A>-3k_A,\qquad b_B<-4k_B .
$$
Indeed the two logit gaps have opposite signs at the relevant pair of points, as do the differences of the gaps from their prices. The intercept bounds follow from the positive windows.

## 6. Costs on the remaining edges

Now use $d=.24 q/v$, $e=.36q/v$. The assignments just obtained are properties of the states and persist when the prices change. Applying (5) to $H,A$ and $C,B$, including their temperature factors, costs at most $.75d^2+.475e^2$ above the reference.

At the cold lead the gap of $A$ is
$$
 z_A-x_C=(1+k_A)v/2+b_A-(1-k_A)x_C/2.
$$
It is positive at $x_C=v$. For $0\le x_C<v$ the price $-c x_C-e$ is negative. For $x_C<0$ the gap exceeds $(1-k_A)|x_C|/2>c|x_C|$. Thus positive reward is possible only for $x_C\ge v$, where both logits are at least $(x_C+v)/2$. At the hot lead the gap of $B$ is
$$
 z_B-x_H=(1+2k_B)x_H-(1+k_B)v+b_B .
$$
This is negative at $x_H=v$ and its slope exceeds $a$. For $x_H<0$ it is below $a x_H+d$ and for $0\le x_H<v$ it has the wrong sign. On the paying set $x_H\ge v$ both logits are at least $x_H$.

A contact with price $w$ and logits $x,z$ contributes at most $w^2 e^{-\min(x,z)}/4$ by the mean value theorem and the scalar product bound. With $h=.175v+.24/v$, $j=.304v+.36/v$, the two remaining probe links plus the direct path therefore cost at most
$$
 q^2e^{-v}\left[
 \frac{h^2+2(.175)h+2(.175)^2}{2}
 +\frac{j^2+4(.304)j+8(.304)^2}{2}
 +\frac{(h+j)^2}{4(.448)}\right].
$$
The first two terms integrate the exponential tails above, and the last is (6). After division by $q^2/v^2$ each term decreases on $v\ge10$. Evaluating at 10 and adding $.75(.24)^2+.475(.36)^2$ bounds the total excess by $.205 q^2/v^2$. Since $p\ge .4005q$, (3) gives
$$
 (1-c)(p_F-p)>(.60\cdot .4005-.205)q^2/v^2>.03q^2/v^2 .
$$
This contradicts the supposition and proves the second line of (1).

Finally, the [high-voltage construction](affine.md) works at every heat in the stated range. At fixed power just below $p_F$ the entropy reserve is positive since the derivative of the defining residual in power is $-(1-c)<0$ at $p_F$. The limiting contact temperatures $2\sqrt{1-\xi}$ and $\sqrt{1+4\xi D}$ are positive and strictly ordered by $\xi<.115$, $D<.6$. This suffices for the exact internal completion at large voltage. Strict increase of $p_F$ gives the same result at the heat cap and forces the actual heat to approach it along any maximizing sequence.

## Replay

Use **python3 -B finite.py** with assertions enabled. The [checker](finite.py) imports the sibling scripts [bypass.py](../2026-12-19-jeffreys/bypass.py) and [continuation.py](../2026-12-19-corner/continuation.py). The optional environment variable `TRANSPORT_ROOT` can name their common parent. Floating point only proposes trial displacements in the existing quadrature and formats diagnostics. All certificate comparisons are rational.
