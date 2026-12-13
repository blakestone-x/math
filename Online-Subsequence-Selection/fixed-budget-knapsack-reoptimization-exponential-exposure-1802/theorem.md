# Where stochastic knapsack reoptimization fails: local exposure and exponential tails

**Abstract.** For an iid fixed-budget knapsack with bounded positive lower-tail elasticity, we bound the loss of dynamic fluid reoptimization to the optimal online rule *averaged over horizons or capacities*, not over another source of item randomness. The exponential of a small multiple of that deterministic gap is a strong $A_1$ weight: on each rectangle its average is bounded by a constant times its infimum. The gap can nevertheless have logarithmic peaks. One continuous density in the 2020 typical class gives a matching exponential lower bound on the fraction of large gaps on every large dyadic horizon block. The local estimate identifies the oscillation above the infimum with the error of fitting the distribution function by lines, restricted to scales below the width of the observation interval.

## 1. Statements

Let $n\ge1$ be the integer number of periods and $0<x\le B$ the initial budget, with $B>0$ fixed. The basic model has one iid positive size per period, unit reward per acceptance and density between $c t^{d-1}$ and $C t^{d-1}$ almost everywhere near zero, with $d>0$. Decisions are immediate and irrevocable, and the total accepted size must be at most $x$ almost surely. The optimal online expected reward $V(n,x)$ may use auxiliary randomness and all observations up to each decision. Write $D(n,x)$ for the expected reward of reoptimization, which when $k$ periods remain including the present one and capacity is $y$ accepts a size if feasible and at most $m^{-1}(y/k)$, where $m$ is the lower truncated first moment. Only small positive loads require this inverse: otherwise use any fixed Borel feasible continuation. At zero capacity take nothing.

More generally, each iid period may be empty or reveal a pair $(R,W)$ with reward $0<R\le M<\infty$ and size $W>0$. In the threshold compare $T=W/R$ to $m^{-1}(y/k)$ and require $W\le y$. Use
$$
 F(t)=\mathbb E[R1_{T\le t}],\qquad m(t)=\mathbb E[W1_{T\le t}],
$$
with empty periods contributing zero. We allow any fixed law with $F$ absolutely continuous near zero, positive at every sufficiently small positive argument, and
$$
 0<\zeta\le \frac{tF'(t)}{F(t)}\le D_0<\infty\quad\text{a.e.},\qquad
 \mathbb E[W^2 1_{T\le t}]\ge c\,t m(t)                                            \tag{1}
$$
near zero. The last inequality is automatic for unit rewards by restricting to $t/2\le T\le t$; the first condition includes the preceding power comparison but does not require a fixed power index. Set $G(n,x)=V(n,x)-D(n,x)\ge0$. These are Borel functions by finite Bellman recursion and integration. The optimality gap is a difference of expectations; this paper does not bound the tails of realized sample-path differences.

**Theorem A (local and global averages).** There are $c_1>0$ and $C_1<\infty$, depending only on $B$ and the fixed hypotheses, such that for every nonempty finite interval $I$ of consecutive positive integers and every interval $J\subset(0,B]$ of positive length,
$$
       \operatorname{Avg}_{I\times J}\exp\!\left(c_1[G-\inf_{I\times J}G]\right)
                         \le C_1 .                                                 \tag{2}
$$
Use normalized counting and Lebesgue measures. Either coordinate may also be a singleton, with point evaluation on it; the infimum is pointwise. Thus the mean oscillation **above the infimum** is bounded on every rectangle, and the fraction of points more than $u$ above that minimum is at most $C_1 e^{-c_1 u}$. For every $N\ge1$,
$$
 \sup_{0<x\le B}\frac1N\sum_{n=N}^{2N-1}e^{c_1G(n,x)}\le C_1,\qquad
 \sup_{\substack{n\ge1\\0<X\le B/2}}\frac1X\int_X^{2X} e^{c_1G(n,x)}\,dx\le C_1 .    \tag{3}
$$
The constant can be increased between formulas. In particular the expected gap is uniformly bounded when the horizon is sampled uniformly from a dyadic block, or from the first $N$ integers, independently of the offers and revealed to both policies before play.

**Theorem B (sharp order).** Take $B=2$. There is one continuous unit-reward size density comparable to $t$ near zero, nondecreasing there and in the [Arlotto–Xie 2020 typical class](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=3), with positive constants $a,b,c$ such that
$$
 \begin{split}
 \frac1N\#\{N\le n<2N:G(n,1)\ge u\}&\ge a e^{-b u},\\
 |\{x\in[1,2]:G(N,x)\ge u\}|&\ge a e^{-b u}
 \end{split}                                                                       \tag{4}
$$
for every sufficiently large $N$ and $0\le u\le c\log N$. In particular the upper tail order cannot be improved to superexponential uniformly over this model. No optimal exponential constant is asserted.

## 2. The finite-scale comparison

We use two analytic inputs, [the CDF criterion, batch 1786](https://github.com/blakestone-x/math/blob/ad09b65294d557aa9681069308d357af08d70e7e/Online-Subsequence-Selection/fixed-budget-knapsack-cdf-energy-criterion-1786/theorem.md), called **Energy**, and the [bounded correction, batch 1800](https://github.com/blakestone-x/math/blob/6b54720a11bee9769b08d1033cf8beb5a80a73ad/Online-Subsequence-Selection/fixed-budget-knapsack-bounded-control-correction-1800/theorem.md), called **Control** (theorem SHA-256 d8b066f2182796f0373bc7666d1949fde4b78b5525bcd6deb8a6196052f8a235). The notation below distinguishes the gap $G$ from the dilated convex profiles denoted by $G_t$ in those proofs.

For the initial state $(n,x)$ set
$$
 s=m^{-1}(x/n),\quad q=x/n,\quad a=q/s,\quad
 \sigma_s^2=\mathbb E[W^2 1_{T\le s}]/(qs),\qquad t_*=\log(x/s).
$$
When the initial load is small and $x/s$ large, the function $\phi_s(v)=1-s/m^{-1}(q(1+v))$ on $|v|\le1/4$ extends with slope one beyond those endpoints. It vanishes at zero and is uniformly increasing bi-Lipschitz by (1). Define $g_s(v)=\int_0^v\phi_s(u)\,du$, $U_t(z)=e^t g_s(e^{-t/2}z)$, and let $P_t$ average functions at $e^{-t/2}z+\sigma_s\sqrt{1-e^{-t}}\,Z$ with $Z$ standard normal. All these objects depend on $s$ alone. Put
$$
 A_t=P_tg_s+\int_0^t P_r U_{t-r}\,dr,\quad b_t=A_t'-U_t',\qquad
 C_t(z,p)=U_t(z)+U_t^*(p)-zp,
$$
where primes are spatial derivatives and the star denotes the convex conjugate. Control gives
$$
 \begin{split}
 S_t&=\int_0^t P_r H_{t-r}\,dr,\qquad H_t(z)=C_t(z,A_t'(z)-S_t'(z)),\\
 |b_t|+|S_t'|+|S_t''|&\le C,\qquad
     c|b_t-S_t'|^2\le H_t\le C|b_t-S_t'|^2,\qquad
 G(n,x)=S_{t_*}(0)+O(1). 
 \end{split}                                                                       \tag{5}
$$
Use $S^s$ to display the anchor when necessary. In particular (5) is an **additive** estimate. The two-sided order comparison for $G$ in Energy alone would not suffice to subtract local infima.

### Why (5) holds at bounded elasticity, uniformly down to zero capacity

The two earlier results assumed power comparability, so we justify this extension explicitly. Integrating (1) gives
$$
    r^{D_0}\le F(rs)/F(s)\le r^\zeta\quad (0<r\le1),\qquad
    m(s)\asymp sF(s),\qquad F(s)\lesssim s^\zeta
$$
for small $s$, with the moment lower bound from $[s/2,s]$. Thus $F'(rs)\asymp F(s)/s$ a.e. for $r$ on any fixed compact positive interval. In particular $m(rs)/m(s)$ is uniformly increasing bi-Lipschitz on such intervals, and its inverse at arguments in any fixed compact positive interval stays in one by the ratio bounds. This proves the asserted profile bounds. The normalized second moment is bounded above by $M$ and below by (1).

Here is the rough estimate needed at exits. Write $h(u)=F(m^{-1}(u))$ and $h(0)=0$. For $u=m(v)$ small positive, $h(u)\asymp u/v$, $h'(u)=1/v$, and $-h''(u)=1/(v^3 F'(v))\asymp h(u)/u^2$ a.e., by local bi-Lipschitz change of variables. Thus $h$ is concave and its derivative locally absolutely continuous away from zero. With $u=y/k$ initially small and $y\le B$,
$$
                 0\le k h(u)-D(k,y)\lesssim 1+\log^+(k h(u)).
$$
Indeed at a current load $w>0$ and large horizon $i$, let $Y$ be size spent and $w'=(iw-Y)/(i-1)$. The one-step fluid loss equals the price-adjusted reward lost by infeasibility at price $1/m^{-1}(w)$ plus $(i-1)\mathbb E[h(w)+h'(w)(w'-w)-h(w')]$. The first term vanishes unless $iw<M m^{-1}(w)$, and then $h(w)\le C_0/i$ bounds it. The bracket is at most $C h(w)(w'-w)^2/w^2$, by the curvature bound on $[w/2,2w]$ and the size bound below $w/2$. Since $\mathbb E Y^2\le M m^{-1}(w)w\lesssim w^2/h(w)$, the total costs $O(1/i)$. Zero load gives zero loss.

Stop at $i_*=\lceil 2C_0/h(u)\rceil$ or immediately if $k\le i_*$. Before stopping $w\le B/i$ is small. Conditional mean load increase is zero without clipping; on clipping $h(w)\le C_0/i<h(u)$ and concavity gives $w\le u h(w)/h(u)$. Thus the increase is at most $C_0 u/[i(i-1)h(u)]$. The expected load at stopping is $O(u)$, so Jensen and concavity bound the residual expected fluid value by $O(1)$. Immediate stopping has the same bound. Summing proves the estimate. This is the concavity truncation used also in the sharp regular-variation comparison (batch 1796, §2), given here without regular variation.

In Control use $L=ka$, $z=(y/s-L)/\sqrt L$ with the actual remaining capacity $y\le x$, and $L_*=x/s$ at the start. Then $a\lesssim s^\zeta\le B^\zeta L^{-\zeta}$ since $L\le L_*$. The estimates for the capped Gaussian problem use only the common slope bounds and the compact positive range of $\sigma_s$. In the discrete argument take $\gamma=\min(\zeta,1/4)$. The exact anchor identities and price minimum are unchanged. In a small doubled band the reward-weighted mass of the strip $|T/s-1|\le C(1+|z|)/\sqrt L$ is $O(a(1+|z|)/\sqrt L)$ by the compact-ratio bounds. Thus the normalized second moment at localized actions is $\sigma_s^2+O((1+|z|)/\sqrt L)$ by bounded rewards, and higher moments of the normalized spending are $O(a)$ there. These and $a\lesssim_B L^{-\gamma}$ are precisely the law-dependent estimates used in Control §§5–6 and the reoptimized residual in Energy §6. In the band $k h(q(1+z/\sqrt L))\asymp L$, so the rough estimate gives the required $O(1+\log L)$ excess at exits. Consequently the signed comparisons and inductions there hold unchanged. At the initial state the static price $1/s$ gives the fluid bound $nF(s)$, $z=0$, and the starting time is $t_*$. Subtraction yields (5) uniformly for large $L_*$. When $L_*$ is bounded the dual gives $0\le G\le nF(s)\lesssim L_*$ for small loads. If $x/n$ is not small, $n$ is bounded and $G\le nM$.

### A local increments lemma

For a locally square-integrable function $f$ define
$$
 \beta_f(y,h)^2=h^{-3}\inf_{\alpha,\lambda}
               \int_{-h}^h|f(y+v)-\alpha-\lambda v|^2\,dv.
$$
Let $F_s(v)=F(s(1+v))/F(s)$. Uniformly over $0\le l\le t$ and small $s$,
$$
 c\,E(l,t)-C\le S_t^s(0)-S_l^s(0)\le C\,E(l,t)+C,\quad
 E(l,t)=\int_{e^{-t/2}}^{\min(e^{-l/2},1/2)}\beta_{F_s}(0,h)^2\,\frac{dh}{h}.         \tag{6}
$$
Take zero when the interval is empty.

Here is a proof. For $\pi=N(0,\sigma_s^2)$ and real $\lambda\ne0$ set $J_\lambda(t)=\lambda^{-1}\log\int e^{\lambda S_t}\,d\pi$. By the spatial Lipschitz bound $|J_\lambda(t)-S_t(0)|\le C_\lambda$. Peeling a short initial interval from the mild equation (5) yields the right derivative
$$
 \partial_t^+ S_t=\tfrac12\sigma_s^2 S_t''-\tfrac z2 S_t'+H_t .
$$
In fact $S_{t+\epsilon}=P_\epsilon S_t+\int_0^\epsilon P_r H_{t+\epsilon-r}dr$; use continuity, two bounded spatial derivatives, and the Gaussian Taylor expansion. Difference quotients are bounded by $C(1+z^2)$ on finite time strips, on which $S_t$ is also bounded. Differentiating under the integral and integrating by parts against $\pi$ gives
$$
 J_\lambda'(t+) =
 \frac{\int e^{\lambda S_t}(H_t-\lambda\sigma_s^2 |S_t'|^2/2)\,d\pi}
      {\int e^{\lambda S_t}\,d\pi}.
$$
For a sufficiently large fixed positive $\lambda$ the expression in parentheses is at most $C b_t^2$; for the negative of that $\lambda$ it is at least $c b_t^2$ by (5). The normalized tilted measures are bounded above by $C N(0,2\sigma_s^2)$ and below by $c N(0,\sigma_s^2/2)$ as measures: the extra factor relative to $\pi$ lies between $c e^{-C|z|}$ and $C e^{C|z|}$. Integrate in time (the derivatives on the right are continuous, or use right-derivative comparison). Thus the increment is bounded above and below, up to factors and additive constants, by integrals of $\int b_r^2\,d\pi'$ on $l\le r\le t$, for the indicated wider and narrower normal laws $\pi'$ respectively.

We spell out why the affine-fit conversion of Energy, §8, also works here. For $h=e^{-r/2}$,
$$
 b_r(z)=h^{-1}[(K_h*\phi_s)(hz)-\phi_s(hz)]+O(h)
$$
with $K$ the mixture of centered Gaussian densities of variances $\sigma_s^2 u$ under $(1+u)^{-2}du$, and $K_h(v)=K(v/h)/h$. This identity involves no test measure $\pi'$. Its squared error integrates to a bounded amount in $dh/h$. For the squared $L^2(\pi')$ norm $M(h)$ of the first term, estimates (24)–(25) of Energy read
$$
 \begin{split}
 M(h)&\lesssim\sum_{j\ge0}2^{-j}\beta_{\phi_s}(0,2^j h)^2,\\
 \beta_{\phi_s}(0,\delta h)^2&\lesssim
       \delta^{-3} M(h)+\delta\sum_{j\ge0}2^{-j}\beta_{\phi_s}(0,2^j h)^2
                  \qquad(0<\delta<1).
 \end{split}
$$
Indeed their use of the test measure requires only uniform Gaussian tails in the upper estimate and a uniform positive lower density on $[-1,1]$ in the lower; the kernel is unchanged. When integrating on *any* interval of log scales, shifting the bounded squared fit error by a factor $2^j$ or $\delta$ changes the integral by $O(j)$ or $O(|\log\delta|)$, respectively. Sum the geometric weights and absorb the last term for fixed sufficiently small $\delta$. This proves the two-sided comparison with the integral for $\phi_s$. The inverse of $\phi_s$ near zero equals
$$
 \frac{m(s/(1-w))}{m(s)}-1
       =\frac{sF(s)}{m(s)}(F_s(w)-1)+O(w^2).
$$
As proved in Energy, §8, inversion of increasing bi-Lipschitz maps compares the two fit errors in either direction up to constants and fixed scale shifts: invert the best fit, whose slope is between the two slope bounds, then change variables on the smaller interval. The quadratic error contributes $O(h)$ in $\beta$ and hence bounded integrated squared error up to any fixed upper endpoint. The prefactor is comparable to one and all removed fixed upper bands cost $O(1)$. This proves (6).


## 3. Nearby anchors have the same coarse contribution up to bounded error

Fix $X\in(0,B]$ and $N\ge1$, and consider
$$
       N\le n\le2N,\qquad X\le x\le 2X,\qquad x\le B.
$$
Set $s_0=m^{-1}(X/N)$ and $\mathcal L=X/s_0$. We work when $X/N$ is sufficiently small and $\mathcal L$ sufficiently large. Otherwise every gap in the block is bounded: if $X/N$ is not small then $N$ is bounded; if it is small then $s\asymp s_0$ and $x/s\asymp\mathcal L$. Here and below choose the small-load cutoff to cover twice the reference load.

Write
$$
 u=\frac{Nx}{nX},\qquad \xi=\Xi(u)=\frac{m^{-1}((X/N)u)}{s_0},
 \qquad W(v)=\frac{F(s_0 v)}{F(s_0)}.
$$
On $1/2\le u\le2$, $\Xi$ is uniformly increasing bi-Lipschitz and takes values in a compact positive interval $[a_0,b_0]$, by (1) and $m(s_0)\asymp s_0 F(s_0)$. Extend the function $W$ constantly beyond $[a_0/2,2b_0]$; it is uniformly Lipschitz. In this section $W$ denotes this function, not an item's size.

Take a subinterval of the $u$-range of positive length $\Delta$, whose image is $P$ of length $w\asymp\Delta$. For points in that subinterval there is one common number $Q_P\ge0$ such that
$$
 \begin{split}
 c\,\mathcal E(\xi)-C&\le G(n,x)-Q_P\le C\,\mathcal E(\xi)+C,\\
 \mathcal E(\xi)&=\int_{\mathcal L^{-1/2}}^{w}
                            \beta_W(\xi,h)^2\,\frac{dh}{h}. 
 \end{split}                                                                       \tag{7}
$$
Again use zero for an empty range. When $\Delta$ is bounded below by a fixed positive constant, $Q_P=O(1)$.

To see this, let $T_0=\log\mathcal L$ and $l=\min\{T_0,2\log(2/\Delta)\}$. Since $t_*=T_0+O(1)$, (6) and the uniform bound on the fit numbers allow $t_*$ in (5) to be replaced by $T_0$ at cost $O(1)$. In (6) the conversion to $W$ reads
$$
          \beta_{F_s}(0,h)^2
             =\frac{\xi^2}{W(\xi)^2}\beta_W(\xi,\xi h)^2
                         \quad(0<h\le1/2).
$$
The factor is uniformly comparable to one. Replacing the resulting lower endpoint by $\mathcal L^{-1/2}$ and upper endpoint by $w$ costs $O(1)$ because their ratios are bounded above and below when $l<T_0$. If $l=T_0$ then $w\lesssim\mathcal L^{-1/2}$ and the integral is bounded already. Thus (7) holds with $S_l^s(0)$ in place of $Q_P$.

We must show that $S_l^s(0)$ is insensitive up to $O(1)$ to the choice of anchor in $P$. For $s=s_0\xi$ and $\tilde s=s_0\tilde\xi$ with $\xi,\tilde\xi\in P$,
$$
        |\sigma_s-\sigma_{\tilde s}|+\|\phi_s-\phi_{\tilde s}\|_\infty
                        \lesssim\Delta .                                           \tag{8}
$$
For the first term use that the difference in the two truncated second moments is at most $M\max(s,\tilde s)$ times the difference in the truncated first moments in absolute value. The denominators also vary relatively by $O(\Delta)$, and the lower bound in (1) permits square roots. For the second term use normalized bi-Lipschitz inversion on a fixed enlargement of the compact load interval, then the common extension slopes.

Write superscripts to specify anchors. At time $t\ge0$ we have
$$
 \|(U_t^s)'-(U_t^{\tilde s})'\|_\infty+
 \|(A_t^s)'-(A_t^{\tilde s})'\|_\infty\lesssim e^{t/2}\Delta.
$$
The first follows by dilation. In the second, differentiating $P_r$ on the profile introduces $e^{-r/2}$. Couple with the same standard normal: the input displacement costs $O(\Delta)$ in expected absolute value and the slopes are uniformly Lipschitz. The remaining profile difference costs $O(e^{(t-r)/2}\Delta)$ before the derivative factor, integrable with that factor up to $t$ with the claimed bound. The terminal term obeys the same bound.

Use the finite Gaussian controls of Control, §§3–4. Both limiting values can be obtained with a common fixed cap $|v|\le K$ on the controls, independent of the anchor. The stage reward before the step weight is
$$
              (A_t^s)'(z)v-U_t^s(z+v)+U_t^s(z).
$$
It is uniformly Lipschitz in $z$ and, at fixed $z,v$, changes by $O(e^{t/2}\Delta)$ between the anchors. On a mesh of width $\delta=l/m\le1$, simulate any admissible controls at one anchor using the same normals and same controls at the other. This copying is admissible even for adaptive decisions since the controls can use the previously revealed standard normals. The state after one step is $e^{-\delta/2}z-2(1-e^{-\delta/2})v+\sigma_s\sqrt{1-e^{-\delta}}\,Z$. Thus starting at zero the state difference at each step is a Gaussian with standard deviation at most $|\sigma_s-\sigma_{\tilde s}|$, since the control terms cancel. The difference of expected sums is at most
$$
               C\Delta\sum_{i=1}^m\delta e^{i\delta/2}
                    \lesssim\Delta e^{l/2}\lesssim1 .
$$
The zero-duration case is immediate. Taking suprema and passing to the two limits proves the required assertion. We can choose $Q_P=S_l^{s_0\xi_0}(0)$ for any one $\xi_0\in P$. For $\Delta$ bounded below, $l$ is bounded and Control (8) finishes (7).

## 4. A local square-function estimate

We give the harmonic-analysis step to specify the scale and sampling conventions. For any Lipschitz function $W$ on the line, form the binary subdivisions of $P$. For each such interval $I$ including $P$, write $3I$ for the concentric triple and put
$$
         d_I=|I|^{-3}\inf_{\alpha,\lambda}
                      \int_{3I}|W(z)-\alpha-\lambda z|^2\,dz .
$$
Assign dyadic endpoints to a single child, including the outer endpoints if needed. The estimates also hold for any point in the closure of a chosen interval. We claim
$$
                   \sum_{I\subseteq J}d_I |I|\le C |J|                             \tag{9}
$$
for every interval $J$ of this tree, with $C$ depending only on the Lipschitz bound. This is a one-dimensional Dorronsoro estimate; here is a proof.

For $y\in I$ and $2|I|\le h\le4|I|$, the centered interval of radius $h$ about $y$ contains $3I$, so $d_I\le64\,\beta_W(y,h)^2$. These ranges are disjoint across generations except for endpoints. The sum in (9) is therefore at most a constant times
$$
 \int_J\int_0^{4|J|}\beta_W(y,h)^2\,\frac{dh}{h}\,dy .
$$
Subtract the value at the center of $J$ and smoothly cut off outside $20J$, keeping the function unchanged after subtraction on $10J$. The resulting $f$ is compactly supported with $\int|f'|^2\lesssim |J|$ and has the same fit errors in that integral. Test with the affine function
$$
                 f(y)+v\frac{f(y+h)-f(y-h)}{2h}
$$
at displacement $v$. In the Fourier variable $\zeta$ dual to $y$, the residual multiplier is $e^{i\zeta v}-1-i(v/h)\sin(\zeta h)$, bounded in magnitude by $C\min((h\zeta)^2,1)$ for $|v|\le h$. Plancherel after extending both integrals to the whole line and all positive scales bounds the result by a constant times
$$
 \int|\widehat f(\zeta)|^2\int_0^\infty
                \min((h\zeta)^4,1)\,\frac{dh}{h^3}\,d\zeta
                     \lesssim\int |f'|^2 .
$$
This proves (9).

In the other direction for $y\in I$ and $|I|/2\le h\le |I|$, one has $\beta_W(y,h)^2\le8d_I$. Hence $\mathcal E(y)$ in (7) is at most a constant times the tree sum
$$
               Z(y)=\sum_{I:\,|I|\ge\mathcal L^{-1/2}} d_I 1_I(y).
$$
If the sum is empty, $\mathcal E=0$. Otherwise (9) implies
$$
                 |P|^{-1}\int_P Z^r\le r!\,C^r \quad(r\ge1\text{ an integer}).
$$
Indeed terms in the expansion with nonempty intersection have nested intervals. Sort them from largest to smallest, allowing equalities and overcounting by at most the permutation factor $r!$. Sum the smallest first by (9), then iterate. This proves a uniform exponential moment for $Z$ at a small positive exponent, and hence for $\mathcal E$.

The same estimate holds for normalized samples in $P$ if every bottom interval has probability at most a fixed multiple of its length divided by $|P|$, since $Z$ is constant on each assigned bottom interval. This observation avoids an assumption about how the pointwise fit errors behave between adjacent sampled horizons.


## 5. The two sampling laws and arbitrary rectangles

First fix $x=X$ and let $I$ be an interval of at least two integers in $[N,2N]$. The values $u=N/n$ have spacing comparable to $1/N$, hence so do their images $\xi$. Use their full span $P$ in (7); then $w\asymp\#I/N$. If a bottom interval of the tree has length $r$, it contains at most $C(Nr+1)$ sample points. Here
$$
                    r\ge\mathcal L^{-1/2},\qquad
                    \mathcal L=N m(s_0)/s_0\le NM ,
$$
so the sample fraction is $O(r/w)$ as required. If the tree is empty, (7) is already sufficient.

Second, fix $n=N$ and sample $x$ uniformly on a positive-length interval $J\subset[X,2X]\cap(0,B]$. Then $u=x/X$ is uniform on an interval and the bi-Lipschitz change to $\xi$ gives the required upper bound on the bottom probabilities. Again take $P$ to be the image span.

In both cases (7) implies that the pointwise infimum $G_{\min}$ on the sampled set lies between $Q_P-C$ and $Q_P+C$, by nonnegativity of $\mathcal E$ and its bounded mean. In fact we have the local comparison
$$
                    1+G(n,x)-G_{\min}\asymp 1+\mathcal E(\xi).                       \tag{10}
$$
For the lower estimate use the positive left side together with $G-G_{\min}\ge c\mathcal E-C$. Thus (2) holds in each coordinate separately for the indicated subintervals. Singletons require no estimate for the centered expression. Using full blocks as in (3) makes $\Delta$ bounded below (except $N=1$ for the horizon block, trivial), so $Q_P$ is bounded and (3) follows.

Any finite interval of positive integers whose largest member is more than twice its smallest occupies at least half of the initial segment up to its largest member. The exponential sum on that initial segment is bounded by a constant times its length by summing (3) over successive dyadic blocks, using the full last block even if truncated. For an interval of capacities with supremum greater than twice its infimum, sum the other bound of (3) over descending dyadic intervals starting at the supremum. This also works if the infimum is zero. Nonnegativity of $G$ now gives the separate interval versions of (2) without aspect-ratio restrictions.

Finally, average $e^{c_1G}$ in one coordinate first, bound by a constant times the infimum in that coordinate, and bound that infimum by evaluation at any fixed point of the coordinate. Average in the second coordinate and apply its interval estimate. Taking the infimum over the initially fixed point proves (2) including arbitrarily short intervals and either singleton convention. Jensen and Markov give the stated consequences.

## 6. A single law making the tail order sharp

Let $\rho=9/8$, $s_j=\rho^{-j}$ and fix $j_0$ large enough that $s_{j_0}<\rho-1$. Take any smooth nondecreasing step $\theta$ equal to zero on $(-\infty,0]$ and one on $[1,\infty)$. On $s_j\le v<\rho s_j$ for $j\ge j_0$ put
$$
             f(v)=A\,\frac{s_j}{\rho}
                    \left[1+(\rho-1)\theta((v-s_j)/s_j^2)\right].
$$
Set $f(0)=0$, extend continuously above $\rho s_{j_0}$ by $A s_{j_0}(1-\theta(v-\rho s_{j_0}))$, and choose $A$ to normalize mass. Each rising layer ends before its interval does and the heights match across the joins. Thus $f(v)\asymp v$ near zero, continuously and nondecreasingly. In particular $v^3f(v)$ is nondecreasing and $F(\lambda v)\le\lambda F(v)$ there for any $0<\lambda<1$ by integrating $f(\lambda t)\le f(t)$. This verifies the two 2020 typical conditions. This example changes the geometric spacing of [the fixed-height example of batch 1780](https://github.com/blakestone-x/math/blob/8b9ddefb2628ac2ecd43e1bd8cd50c159eb74a2d/Online-Subsequence-Selection/fixed-budget-knapsack-typical-law-counterexamples-1780/theorem.md) to avoid missing whole dyadic blocks.

On the interval with index $i$ the first moment is $A s_i^3(\rho^2-1)/2+O(s_i^4)$ by replacing the transition with the upper plateau. Summing $i>j$ gives
$$
 m(s_j)=\frac{A(\rho^2-1)}{2(\rho^3-1)}s_j^3+O(s_j^4).
$$
Consequently the increasing sequence $\lambda_j=1/m(s_j)$ has successive ratios tending to $\rho^3<3/2$. For each sufficiently large $N$ choose the first $\lambda_j\ge 1.1N$; then $\lambda_j\le1.65N$. For the capacity version choose the largest index $j$ with $x_j=N m(s_j)\ge1.1$; then $x_j\le1.65$. In either choice $s_j\asymp N^{-1/3}$.

In the horizon version take $x=1$ and $|n/\lambda_j-1|\le\delta$; in the capacity version take $n=N$ and $|x/x_j-1|\le\delta$. For small fixed $\delta_0>0$ and $K N^{-1/6}\le\delta\le\delta_0$, with $K$ a sufficiently large fixed constant, these windows remain inside the respective blocks. In both cases $s/s_j=1+O(\delta)$ by normalized inversion. For all $|v|\le h\le h_0$ with $h_0$ sufficiently small, only the jump at $s_j$ is nearby: on the left the plateau has height $A s_j/\rho$, on the right $A s_j$, except on the rising strip. Thus
$$
        F_s(v)=1+\frac{A s_j s}{\rho F(s)}(v+(\rho-1)v_+)
                            +O(\delta+s_j).
$$
Indeed shifting the nominal step and restoring the smooth transition changes normalized integrals by at most a bounded height times a width $O(\delta+s_j)$. The prefactor is bounded below. The hinge $v_+$ has $\beta(0,h)^2=1/24$ at every scale by projecting $|v|/2$ onto constants. Hence $\beta_{F_s}(0,h)$ is bounded below by a fixed positive constant on $C_2\delta\le h\le h_0$ for a sufficiently large fixed $C_2$, since the error in $\beta$ is $O((\delta+s_j)/h)$. These scales are above $e^{-t_*/2}=\sqrt{s/x}$. Equations (5) and (6) starting at time zero give
$$
                     G(n,x)\ge c_2\log(1/\delta)-C_3 .
$$
Each window occupies at least $c_3\delta$ of its block, also for integer sampling since $N\delta\to\infty$ uniformly. Choose $\delta=\delta_1 e^{-u/c_2}$ with $\delta_1$ fixed sufficiently small, then restrict to $0\le u\le c\log N$ for any fixed $0<c<c_2/6$ and all sufficiently large $N$. This proves (4). It also rules out a uniform superexponential bound after centering by block infima, which are bounded by (3).

## 7. Provenance and checks

The original online comparison is motivated by [Arlotto and Xie, §9 (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21); their question is not a claim about this choice of averaging measure. [Arlotto, Kuo and Xie, §4](https://arxiv.org/pdf/2611.37827#page=9) concern fluctuations of random counts. Here $G$ has already averaged over the offers. Different initial parameters are sampled in (2)–(4); no uniform bound for every individual gap follows.

The affine approximation estimate is classical, after J. R. Dorronsoro (1985); see [Orponen, Theorem 1.1](https://arxiv.org/pdf/1811.01702#page=2). For the one-sided John–Nirenberg theory of bounded lower oscillation on an interval see [C. Zhang](https://arxiv.org/abs/2608.10892). The elementary versions used in §4 were proved above. The new comparison sought here is the localization to the stochastic-knapsack gap, especially subtracting an actual pointwise infimum under either sampling convention. Primary literature checked 13 December 2026. No priority, external peer review or formal proof claim is intended.

Run **python3 -IB verify.py** and compare with **replay.txt** for finite arithmetic diagnostics. They do not certify any asymptotic conclusion.

