# A sharp test for the leading speed and a change of regime

We use the [bounded-displacement model, critical tilt and marked law](width.md), now **without any logarithmic moment assumption**. Keep $1<\mathbb E J<\infty$, $J\ge1$, $|X_i|\le B_0$, $\theta>0$ finite and $\sigma^2>0$. Put $F(t)=Q(\log J>t)$, $L=\log N$ and $K=\pi^2\sigma^2/2$. In the formulas below speeds are first defined at each fixed capacity. We propose the following three results.

1. The usual leading asymptotic $\theta(v-v_N)\sim K/L^2$ holds **if and only if** $t^2 F(t)\to0$.
2. If $t^2 F(t)\to c\in[0,\infty)$, then
$$
 L^2\theta(v-v_N)\to \mathcal E(c)
 =\inf_{0\ne h\in C_c^\infty(0,1)}
 \frac{\int_0^1 [\tfrac{\sigma^2}2(h')^2+c h^2/x^2]\,dx}{\int_0^1 h^2\,dx}.       \tag{1}
$$
In particular $\mathcal E(0)=K$ and $\mathcal E(c)\ge K+c$.
3. If $F$ varies regularly with index $-\alpha$, $0\le\alpha\le2$, and $L^2F(L)\to\infty$, then $\theta(v-v_N)\sim F(L)$.

Thus a population with only zero and one displacements can exhibit a continuum of leading speed exponents even with the same mean family measure. The relevant heavy tail is in reproduction. [Mallein's consistent displacement theorem](https://arxiv.org/abs/1510.00602) concerns a related marked-tail criterion for a different observable. The present argument uses selection at a fixed population size.

## 1. Lower bounds on the deficit

For the critical regime take $0<c'<c$ and fixed $\delta>0$, or set $c'=0$ if $c=0$. Put $V(y)=c'/(y+\delta)^2$. Let $h$ be the positive Dirichlet ground state on $(0,1)$ for $-(\sigma^2/2)h''+Vh=E h$. It is smooth up to both ends and comparable to the distance to the nearer endpoint by uniqueness of the ordinary differential equation. Fix a small $\epsilon>0$ and set
$$
  a=(E-\epsilon)/L^2,\quad w=L+4\log L,\quad
  g(x)=(w+2d)h((x+d)/(w+2d)),
$$
where $d$ is a sufficiently large fixed constant. Use the tilted step $Z$, $\gamma,\lambda$ from [the width proof](width.md). Extend $g$ on $[-B,w+B]$ by the same formula. On $[0,w]$, with $y=(x+d)/(w+2d)$, Taylor's theorem and bounded third moments give
$$
 e^\gamma Q_a[g(x+Z)]
  =g(x)\big[1+(V(y)-\epsilon+o(1))/L^2\big]+O(L^{-2}).              \tag{2}
$$
Here $\inf g\ge c_h d$ on the strip. Choose $d$ large enough to absorb the absolute error into a quarter of the $\epsilon$ margin.

Use $f(x)=e^{-\lambda x}g(x)/g(0)$, clipped to one on the left and zero on the right, as in Section 3 of the width proof. Its logarithmic derivative on $[-B,w]$ is negative for large $d$ since $g'$ is bounded. On families with $\log J>x+\delta L/2$, the nonlinear union probability is at most one. Their total linear mass in units of $e^{-\lambda x}/g(0)$ is at least
$$
 (1-O(L^{-2})) F(x+\delta L/2)(g(x)-C_h).
$$
The nonlinear contribution in those units is at most $C_d e^{-\delta L/2} F(x+\delta L/2)$ by bounded displacements. Uniformly, $L^2 F(x+\delta L/2)\ge V(y)$ for all large $L$ when $c>c'$, using the gap in the shifts. Thus the saving covers the potential term in (2) up to another quarter of the margin by increasing $d$, since $V$ is bounded for fixed $\delta$. For $c'=0$ no saving is required. The integrated upper argument gives $\theta(v-v_N)\ge a-O(Ne^{-w})$.

Send $\epsilon,\delta\downarrow0$ and $c'\uparrow c$. The energies increase to (1). Indeed normalized minimizing functions have bounded $H_0^1$ norms, so along a subsequence converge in $L^2$ and weakly in $H_0^1$. Lower semicontinuity on each interval away from zero gives the lower inequality on exhaustion. The limiting variational space can be taken to be $H_0^1$ by the Hardy inequality $\int h^2/x^2\le4\int (h')^2$ (integration by parts and Cauchy–Schwarz on smooth compactly supported functions, then density). The opposite inequality follows by testing any one such function.

For necessity in assertion 1, suppose $t_j^2 F(t_j)\ge b>0$ along a sequence tending to infinity. Take $N_j=\lfloor e^{t_j/2}\rfloor$. Repeat (2) with constant $V=b/5$ and threshold $x+L/4<t_j$. Then $L^2F(x+L/4)\ge b/5$ for large $j$. The resulting subsequential lower bound on $L^2\theta(v-v_N)$ is at least $K+b/5$.

For assertion 3, delete all but the best $N$ children of each family before global selection. This leaves the process unchanged. Families with $\log J>(1+\delta)L$ lose at least a fraction $1-Ce^{-\delta L}$ of their tilted mass by bounded displacements. Iterating the mean sum of $e^{\theta P}$ in the resulting unrestricted branching process, using Jensen on the log and starting with $N$ particles, gives
$$
  \theta(v-v_N)\ge -\log(1-(1-Ce^{-\delta L})F((1+\delta)L)).
$$
Divide by $F(L)$ and send $\delta\downarrow0$.

## 2. Constructing enough surviving lineages

Here is a common device for matching all three bounds. All coordinates use the frame of speed $v-a/\theta$. Fix constants $\eta>0,\ \beta>0$ with $\eta+\beta<1$. Use strip $[0,\beta L]$. Erase children outside the strip and all children when $\log J>\eta L+x$ at parent position $x$. A smaller cutoff is permitted. Suppose one can further prune, using only position and fresh randomness, so that for some $\lambda=1+o(1)$ the mean kernel
$$
   P(x,dy)=\mathbb E\sum_{\rm kept}e^{-\lambda(y-x)}\delta_y(dy)
$$
has the following properties.

- Its one-step mass is at most $1+C/L^2$.
- For an interval $I$ compactly inside $(0,\beta)$ and an integer $m\asymp L^2$, one has $P^m(x,LI)\ge1$ for every $x\in LI$.

On blocks of $m$ steps starting in $LI$, keep only endpoints back in $LI$ and thin them independently with probability $1/P^m(x,LI)$, where $x$ is the ancestor at block start. The weighted mean mass per complete block is exactly one. For a path composed of any number of complete blocks and up to two partial blocks the corresponding mean mass is bounded by a constant, even from an intermediate parent whose preceding block history is given. This follows by ignoring terminal thinning in partial blocks. Each path uses its own ancestor to define the thinning, so independent future subtrees can still be used conditional on their common past.

Use $n=m\lceil L^2\rceil$ steps, start at $x_0=L\inf I$ (take $I$ closed), and sum $e^{-\lambda(y-x_0)}$ over surviving final particles. Call this variable $Z_*$. Its mean is one and
$$
 \mathbb E Z_*^2\le \exp(\eta L+x_0+o(L)).                            \tag{3}
$$
Indeed, at a split position $x$ the expected number of ordered distinct child pairs is at most $e^{\eta L+x}\mathbb E J$. Subsequent expected weights from each child are at most $Ce^{-\lambda(x-x_0)}$ by bounded steps. The ancestor measure is bounded by a measure of bounded mass multiplied by $e^{\lambda(x-x_0)}$. Combining the factors gives $C e^{\eta L+(1-\lambda)x+\lambda x_0}$ per split time. Polynomially many times and the diagonal contribution at most $e^{\lambda x_0}$ give (3).

Grow $M=\lceil\exp(\eta L+x_0+\tau L)\rceil$ such seeds for $0<\tau<1-\eta-\beta$. In the full pruned forest their total weight exceeds $M/2$ except with exponentially small probability by (3). Additionally select the best $N$ at every step. At each first deletion charge the candidate's final weight to all competitors at an equal or smaller coordinate divided by $N$. A candidate at $y$ has expected continuation weight at most $C e^{-\lambda(y-x_0)}$. For two different seeds the expected candidate mass after weighting is bounded, and the number of competitors in expectation is at most $C e^{\lambda(\beta L-x_0)}$. For a common seed condition on the split at $x$ as in (3). The two descendant mass factors before continuation are bounded measures multiplied by $Ce^{\lambda(y+z-2x)}$, where $z$ is the competitor location. Multiplying by the ancestor, child pair and continuation factors leaves at most $C e^{\eta L+(1-\lambda)x+\lambda z}$, with $z\le\beta L$. Summing over all choices of times, the expected lost weight divided by $M$ is at most
$$
   \frac{e^{o(L)}}{N}\left[M e^{\lambda(\beta L-x_0)}
                               +e^{(\eta+\beta)L}\right],
$$
exponentially small by choice of $\tau$. Markov's inequality now guarantees a surviving path except with exponentially small probability.

Starting from the current leader, $M\le N$ seeds can be generated within $O(L)$ preliminary steps except with exponentially small probability, each at a displacement at least $-O(L)$. Cap the seed process at $M$. When it has $k$ parents, at least $\rho k/2$ have multiple children with probability bounded below uniformly in $k$ for $\rho=\Pr(J\ge2)>0$, by a binomial bound. A sufficiently large multiple of $L$ trials gives the required number of multiplicative increases by binomial domination. Match sorted surviving parents to actual ranks and give corresponding parents identical fresh lists. The actual system dominates both prunings. At success the displacement loss relative to the frame is $O(L)$ including preparation, and on failure it is $O(n)$ by bounded jumps. Repeating these fixed-duration trials and taking the long-time limit yields
$$
                       \theta(v-v_N)\le a+O(L^{-3}).                \tag{4}
$$

## 3. Producing the two kernels

**Critical tail.** Take $\beta=1-2\eta$ with $0<\eta<1/4$. On $(0,\beta)$ let $E_\eta$ be the Dirichlet ground energy of
$$
              -(\sigma^2/2)\partial_{yy}+c/(\eta+y)^2 .
$$
Choose $a=(E_\eta+\epsilon)/L^2$ and $\lambda=1$ in Section 2. Use the stated cutoff $\eta L+x$. The weighted one-step measure before spatial killing is $e^a$ times the $Q$ law of $Y-a$ restricted to $\log J\le\eta L+x$. Its mass, uniformly on the strip, is
$$
       1+L^{-2}\left(E_\eta+\epsilon-\frac{c}{(\eta+x/L)^2}+o(1)\right).
$$
After normalizing at each site, the bounded step has mean $O(L^{-2})$ and variance $\sigma^2+O(L^{-2})$. More explicitly one can couple to independent original $Q$ steps, resampling only on rejection at each site. On $\lfloor tL^2\rfloor$ steps the number of resampled steps is tight for fixed $t$, since the rejection probability is uniformly $O(L^{-2})$. For this argument extend rejection outside the strip by clamping the starting position to the nearest endpoint. The normalized walk scaled by $L$ thus has the Brownian limit of variance rate $\sigma^2$ by Donsker's theorem, since the deterministic centering correction is also $o(L)$.

The product of the one-step masses converges along the scaled paths to the exponential of the integral of the displayed continuous potential difference. Products are uniformly bounded for fixed $t$. The event of staying inside and ending in $I$ has a boundary of Brownian probability zero from interior starts. Therefore for $m=\lfloor tL^2\rfloor$ the weighted return mass converges to
$$
    e^{(E_\eta+\epsilon)t}
    \mathbb E_y\left[e^{-\int_0^t c/(\eta+B_s)^2\,ds}
       \mathbf1_{\{B_{[0,t]}\subset(0,\beta),\, B_t\in I\}}\right],
$$
where $B$ is Brownian motion of variance rate $\sigma^2$ from $y=x/L$. The convergence is uniform on any closed interval $I$ of positive length strictly inside by applying the same argument to convergent subsequences of starting locations. By the Dirichlet heat semigroup expansion and Feynman–Kac formula this quantity grows as $e^{\epsilon t}$ times a continuous strictly positive function on $I$. Indeed the ground-state term is the positive normalized eigenfunction times its integral on $I$. The spectral gap controls the remainder in $L^2$, and one unit of heat evolution maps $L^2$ to bounded functions by domination by the Gaussian kernel. Choose a large fixed $t$. This proves the return condition. Apply (4), let $\epsilon\downarrow0$, then $\eta\downarrow0$. Testing smooth functions compactly supported in $(0,1)$ gives $\limsup E_\eta\le\mathcal E(c)$, which completes (1), including sufficiency in assertion 1.

**Slower tail decay.** Fix small $\delta>0$, use $\eta=1-\delta$, $\beta=\delta/2$, and use the constant cutoff $\log J\le\eta L$. Put $f_L=F(\eta L)$, $a=(1+\epsilon) f_L$. Choose $\lambda=1-s$ so that the probability tilt proportional to $e^{sY}\mathbf1_{\{\log J\le\eta L\}}dQ$ centers $Y-a$. Such $s=O(f_L)$ exists by boundedness, the $O(f_L)$ deletion probability and the positive limiting variance. Before spatial killing the log mass of the weighted step equals
$$
 (1-s)a+\log Q(e^{sY}\mathbf1_{\{\log J\le\eta L\}})
                =\epsilon f_L+O(f_L^2).
$$
Since $L^2 f_L\to\infty$, independently thin further to make the one-step mass exactly $\exp(R/L^2)$ before spatial killing with $R>K/\beta^2$. The centered steps have bounded support and variance tending to $\sigma^2$. The same Brownian argument applies with zero potential and prefactor $e^{Rt}$ by the triangular-array invariance principle (bounded increments give Lindeberg and the fourth moment tightness bound). Thus (4) applies. Divide by $F(L)$ and let $\epsilon,\delta$ tend to zero to get assertion 3.

## 4. An explicit example at the transition

At $c=\sigma^2$ in (1), the positive solution of the ground-state equation up to scale is
$$
 h(x)=\sin(kx)/(kx)-\cos(kx),\qquad \tan k=k,
 \qquad \pi< k<3\pi/2 .
$$
Direct differentiation gives the equation with eigenvalue $\sigma^2 k^2/2$. The function vanishes quadratically at zero and has its first positive zero at one. Multiplying by a compactly supported test divided by this positive solution, or using the ground-state identity
$$
 \int [(f')^2+2f^2/x^2-k^2 f^2]=\int h^2((f/h)')^2\ge0 ,
$$
and approximating $h$ in $H_0^1$ proves minimality. Thus the leading slowdown constant is multiplied by $k^2/\pi^2$, about 2.046, with the very same mean offspring measure as the binary example. Use the telescoping family distribution in [Section 6 of the width proof](width.md) with $\alpha=2$, $c=\sigma^2$. That construction works unchanged for every $\alpha>0$ if the starting index is sufficiently large. Taking $\alpha=1$ instead and $c=1$ gives $\theta(v-v_N)\sim1/\log N$. Its ratio to the binary deficit tends to infinity.
