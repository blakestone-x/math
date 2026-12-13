# The fixed-budget boundary in stochastic knapsack: two bounded gaps and the effective logarithm

**Abstract.** In a one-resource stochastic knapsack with fixed capacity and many offers, the consumption per period tends to zero. We prove a common expansion, with bounded remainders, for the optimal online policy and dynamic fluid reoptimization. The logarithm is of the effective scale (capacity divided by the current fluid cutoff), not of the horizon. We also derive the expected loss of the clairvoyant fractional solution and an additional half-unit rounding term for equal rewards. The online proof uses a correction smoothed at successive scales of relative load. The results address both conjectures in §9 of Arlotto and Xie (2020) for an explicit class. A separate bound for the offline conjecture covers their entire 2020 typical class. We do not presume a meaning of “most” among continuous laws.

## 1. Model and statements

There are $n$ iid opportunities of a fixed known law, each either empty or an offer with observed reward $0<R\le M<\infty$ and size $W>0$; both coordinates can be random and dependent. Empty offers give zero contributions throughout. At budget $x$ acceptance is irrevocable and requires $W\le x$; an online rule uses only the history up to and including the offer and independent randomization. Write $V(n,x)$ for the supremal expected online reward, $D(n,x)$ for the reoptimized rule below, $P(n,x)$ for the expected offline maximum and $P_f(n,x)$ for its fractional relaxation, with clairvoyance in the last two cases. Fix $0<b<\infty$ and consider $0<x\le b$.

For an offer let $T=W/R$. Define
$$
 F(t)=\mathbb E[R\,1_{T\le t}],\quad
 m(t)=\mathbb E[W\,1_{T\le t}]=\int_0^t r\,dF(r),
 \qquad Q(t)=\mathbb E[W^2\,1_{T\le t}].
$$
Assume that near zero $F$ has continuous positive density $f$ on a punctured interval. No regularity elsewhere is required. For $u=x/n$ small set
$$
 y=m^{-1}(u),\quad h(u)=F(y),\quad H(n,x)=nh(u),\quad
 z=x/y,\quad a(y)=\frac{Q(y)-m(y)^2}{2y^3f(y)}.                         \tag{1}
$$
With $k$ periods left **including the current period**, and remaining budget $x$, the reoptimized rule accepts exactly when $W\le x$ and $T\le y(x/k)$, where $y(u)=m^{-1}(u)$ in the indicated small-load range. Outside that range use any fixed feasible continuation; with $x\le b$ this concerns only boundedly many final periods. At zero budget no reward can be earned.

For unit rewards with arrival probability $p>0$ and conditional size cdf $F_0$, our $F=pF_0$. Then $H(n,x)=npF_0(\epsilon_{np}(x))$ and the rule is exactly the threshold $\min\{x,\epsilon_{kp}(x)\}$ of Arlotto–Xie (18) when their continuation convention is used. Other constant rewards follow by multiplying unit rewards and all values by the same constant.

**Boundary regularity.** Suppose that, near zero,
$$
 0<c\le \frac{t f(t)}{F(t)}\le C<\infty,                                           \tag{2}
$$
and that for small $t,r>0$ with $|\log(r/t)|\le1$,
$$
 |\log f(r)-\log f(t)|\le \omega(|\log(r/t)|)+\omega(t),\qquad
 \int_0^1\omega(v)\,\frac{dv}{v}<\infty,                                           \tag{3}
$$
where $\omega$ is nonnegative, nondecreasing and continuous, with $\omega(0)=0$. Logarithms are natural. The second term in (3) permits fine-scale oscillation with sufficiently small amplitude. These are hypotheses on the **reward-weighted ratio law**, not a joint smoothness hypothesis.

**Theorem A (online).** Under (2)–(3), for $n\to\infty$ uniformly over $0<x\le b$,
$$
 V(n,x)=H(n,x)-a(y)\log^+ z+O(1),\qquad
 D(n,x)=H(n,x)-a(y)\log^+ z+O(1).                                       \tag{4}
$$
In particular the optimality gap is bounded independently of the horizon.

**Theorem B (offline).** Under (2)–(3), along every such sequence with $z\to\infty$,
$$
 P_f(n,x)=H(n,x)-a(y)+o(1).
 \quad\text{For unit rewards,}\quad
 P(n,x)=H(n,x)-a(y)-\tfrac12+o(1).                                       \tag{5}
$$
In general $0\le P_f-P\le M$. Even without (2)–(3), for unit rewards under Arlotto–Xie's 2020 Definition 1,
$$
                       0\le H(n,x)-P(n,x)=O(1).                         \tag{6}
$$
This last bound is uniform for $0<x\le b$, with no need for $z\to\infty$.

**Examples.** For fixed $x>0$ and unit rewards the assumptions (2)–(3) imply both actual prophet-to-online regrets are $\Theta(\log n)$: $a$ stays bounded above and away from zero and $\log z\asymp\log n$, as seen below. In particular if $f(t)=\lambda d t^{d-1}(1+O(t^\alpha))$ near zero, with $\lambda,d,\alpha>0$, both online values equal
$$
 H(n,x)-\frac{\log n}{2(d+1)(d+2)}+O(1),
 \qquad P(n,x)=H(n,x)-\frac{d+3}{2(d+2)}+o(1).                        \tag{7}
$$
Indeed $m(y)\sim\lambda d y^{d+1}/(d+1)$, $Q(y)\sim\lambda d y^{d+2}/(d+2)$, with relative errors $O(y^\alpha)$, so $a(y)=1/(2(d+2))+O(y^{\min(d,\alpha)})$. Formula (7) retains the **exact** fluid term, whose own subleading corrections need not be bounded. For the three densities $1,2w,2(1-w)$ on $(0,1)$ in Arlotto–Xie §7, the log coefficients are $1/12,1/24,1/12$ and the offline deficits tend to $2/3,5/8,2/3$. The uniform offline constant is already in Gnedin (2020).

Conditions (2)–(3) also allow $t^{d-1}$ times a power of $\log(1/t)$, or times any positive smooth periodic function of $\log t$ near zero. Their log densities have bounded slopes in $\log t$; integrating over $[t/2,t]$ gives one side of (2), and a geometric sum over dyadic intervals, with at most polynomial factors in their index, gives the other. No limiting power index is required. In the heterogeneous model the logarithmic term need not have a coefficient bounded away from zero. No triangular array of offer laws is asserted.

## 2. Fluid calculus and scale estimates

The deterministic dual bound for any policy, even fractional and clairvoyant, is
$$
 x/y+n\mathbb E[(R-W/y)_+]=H(n,x).
$$
One has $h(0)=0$, $h'(u)=1/y$ and $h''(u)=-1/(y^3 f(y))$. Write $\rho(u)=u/y$ and $B(y)=y^2 f(y)/m(y)$. By integrating (2), $t^C\le F(ty)/F(y)\le t^c$ for $0<t\le1$. Therefore
$$
 m(y)\asymp y F(y),\qquad \rho(u)\asymp h(u),\qquad
 B(y)\asymp 1,\qquad 0\le a(y)\lesssim1.                              \tag{8}
$$
Indeed the first lower bound follows from $[y/2,y]$, and $Q(y)\le M y m(y)$. For unit rewards $Q(y)\gtrsim y m(y)$ by that same interval and $m(y)^2=o(y m(y))$. The power bounds also give the claimed logarithmic scale at fixed $x$. Constants throughout are uniform in the indicated states, but may depend on the law and $b$.

Use coordinates
$$
 s=\log u,\quad \ell=\log z=\log n+L(s),\qquad L(s)=\log\rho(e^s).
$$
Both $\log y$ and $L$ are Lipschitz in $s$, since their derivatives are $1/B$ and $1-1/B$ respectively. Set $A(s)=a(y(e^s))$. For nearby $s,s+v$, the increments of $A,L'$ and $\log(-h''(e^s))$ are bounded by
$$
                      C_1[\omega_1(|v|)+\omega_1(y)].                   \tag{9}
$$
Here and below we may enlarge the modulus by fixed dilations, constant multiples, and a linear term, all preserving the Dini integral. This follows from (3), (8) and $|Q(y')-Q(y)|\le M\max(y',y)|m(y')-m(y)|$. We use $\omega$ for a common enlarged modulus. For larger $|v|\le1$, boundedness of $A$ suffices for its estimate in (9). Extend $A$ constantly beyond its small-load range; only arguments at sufficiently small loads will matter.

## 3. The correction at successive resolutions

Let $\kappa$ be a smooth probability density supported on $[-1,1]$, and write $A_r$ for the convolution of $A$ with this kernel scaled to width $e^{-r/2}$. Define for $\ell>0$
$$
 J(s,\ell)=\int_0^\ell A_r(s)\,dr,\quad
 \eta(\ell)= e^{-\ell/4}+
          \int_0^\ell e^{-(\ell-r)/4}\omega(e^{-r/4})\,dr,\quad
 I(\ell)=\int_0^\ell\eta(r)\,dr.
$$
For $\ell\le0$ take $J=I=0$. The envelope $\eta$ is integrable by the Dini condition and Fubini; it controls both $e^{-\ell/4}$ and $\omega(e^{-\ell/4})$ up to constants for $\ell\ge1$ (use the last unit interval). Consequently $|\eta'|\lesssim\eta$, $\eta(\ell)\to0$ and $\eta$ is comparable at bounded shifts.

For large $\ell$, $y=x/z\le b e^{-\ell}$, and the following estimates hold even at bounded perturbations of the coordinates:
$$
\begin{split}
 J&=A(s)\ell+O(1),\qquad J_\ell=A(s)+O(\eta(\ell)),\\
 |J_s|+|J_{s\ell}|&\lesssim \sqrt z\,\eta(\ell),\quad
 |J_{ss}|\lesssim z\eta(\ell),\quad |J_{\ell\ell}|\lesssim\eta(\ell).
\end{split}                                                             \tag{10}
$$
In fact $A_r-A$ is bounded by a constant times $\omega(e^{-r/2})+\omega(y)$. For the $j$-th $s$ derivative of $A_r$ ($j=1,2$) the same bound applies times $e^{jr/2}$, by differentiating the kernel after subtracting the point value using zero kernel-derivative integral. For $\partial_r A_r$ the multiplier is bounded by a constant instead. Integrating the first bound uses $\ell\omega(y)=O(1)$, from monotonicity and the Dini integral. For the $s$ derivatives, split at $\ell/2$ and divide by $e^{j\ell/2}$: the first half costs $O(e^{-j\ell/4})$ and the second $O(\omega(e^{-\ell/4}))$. These observations prove (10).

## 4. One-step drift at the reoptimized offer

Work first with $k$ sufficiently large, $0<x\le b$ and $z=k\rho(x/k)$ sufficiently large, using (1) with $k$ replacing $n$. The offer selected by $T\le y$ is automatically feasible since $W\le My<x$. Write $Y=W1_{T\le y}$ and $G=R1_{T\le y}$. Then $\mathbb E Y=u$, $\mathbb E G=h(u)$ and $\operatorname{Var}Y=2a(y)y^3 f(y)$. The next load is $u'=u+(u-Y)/(k-1)$. For $d=(u'-u)/u$,
$$
 |d|\lesssim z^{-1},\qquad
 \mathbb E d=0,\quad \mathbb E|d|\lesssim 1/k,\qquad
 \mathbb E d^2\lesssim1/(kz),                                          \tag{11}
$$
using $z\lesssim k$ and $Q(y)\le M y u$. Let primes on state functions denote evaluation at $(k-1,x-Y)$. Taylor expansion of $h$, using (9) for the relative variation of $h''$ along this step, gives
$$
 H-\mathbb E(H'+G)=
       \frac{\operatorname{Var}Y}{2(k-1)y^3 f(y)}+O(\eta(\ell)/k)
     =\frac{a(y)}{k}+O(\eta(\ell)/k).                                    \tag{12}
$$
The $O$ estimate is absolute, including small variance.

For $\Delta s=s'-s$ and $\Delta\ell=\ell'-\ell$, we have
$$
\begin{split}
 |\Delta s|+|\Delta\ell|&=O(z^{-1}),\quad
 \mathbb E[(\Delta s)^2+(\Delta\ell)^2]=O(1/(kz)),\\
 \mathbb E\Delta s&=O(1/(kz)),\qquad
 \mathbb E\Delta\ell=-1/k+O(\eta(\ell)/k).
\end{split}
$$
Indeed $\Delta s=\log(1+d)$ and $\Delta\ell=\log(1-1/k)+L(s')-L(s)$; the first-order remainder for $L$ is at most $O(\eta(\ell)|\Delta s|)$ by (9). Applying (10) and then $I'=\eta$, $|\eta'|\lesssim\eta$, yields
$$
 J-\mathbb E J'=\frac{a(y)}k+O(\eta(\ell)/k),\qquad
 I-\mathbb E I'=\frac{\eta(\ell)}k(1+o(1))\qquad(z\to\infty).              \tag{13}
$$
For example, the $J_{ss}$ error is $O(z\eta(\ell)/(kz))$; this explains the choice of smoothing widths.

## 5. Arbitrary online deviations and comparison

Consider $U_\pm=H-J\pm K I$ for a fixed positive $K$. Under the reoptimized action their expected one-step residuals (current potential minus expected reward and successor potential) are
$$
                    O(\eta(\ell)/k)\ \pm K\frac{\eta(\ell)}k(1+o(1)),    \tag{14}
$$
with the first error independent of $K$. We show that optimizing the one-step action against $U_+$ can lower its residual by only $o_K(\eta(\ell)/k)$.

An offer with feasible weight $w\ge x/2$ is rejected in this one-step optimization for large $z$. Indeed the fluid opportunity cost at period $k-1$ is at least $w/y(x/(k-1))\gtrsim z$ by concavity; the corrections at either end are $O_K(1+\log z)$, since any smaller-budget state at $k-1$ has scale at most $C_2 z$ by (8) and monotonicity of $h$. At zero budget set all potentials to zero. For $0<w<x/2$ (10) bounds the derivative of $J$ in the budget on $[x-w,x]$ at period $k-1$ by $O(\sqrt z\,\eta(\ell)/x)$: $\partial_x s=1/x$ and $\partial_x\ell=L'(s)/x$ at each state, and scales on this interval are comparable. The derivative of $I$ is $O(\eta(\ell)/x)$. Thus the opportunity cost for $U_+$ is at least
$$
                \frac w y[1-O_K(\eta(\ell)/\sqrt z)].
$$
Here we also used $y(x/(k-1))/y=1+O(1/k)$. In particular offers with $T>2y$ cannot become profitable. On $T\le2y$ we also have $w\le2My$, so the fluid derivative along the short interval is $(1+O(1/z))/y$. The opportunity cost has the matching upper estimate. Consequently a change from the reoptimized action can improve the one-step value only when $|T/y-1|\le C_K\eta(\ell)/\sqrt z$, and by at most $C_K R\eta(\ell)/\sqrt z$ there. By (2) the expected improvement is
$$
 O_K\big(F(y)\eta(\ell)^2/z\big)=O_K(\eta(\ell)^2/k)=o_K(\eta(\ell)/k).
$$
This bound applies to adaptive randomized decisions by conditioning on all past observations.

Choose $K$ large compared to the absolute error constant in (14), then choose a sufficiently large fixed scale cutoff. Above it $U_+$ is a supersolution for every policy, and $U_-$ a subsolution for the reoptimized policy. Below it, (8) and the fluid bound give bounded values and bounded potentials. For any bounded set of small horizons the rewards are also bounded; one may set the potentials to zero there, using direct bounded comparison as the base and starting the drift estimates only where the entire successor row uses the formulas. More explicitly, choose $k_0$ so $b/k_0$ is in the small-load range; use the formulas for $k\ge k_0$, direct comparison at $k_0$, and enlarge the scale cutoff to cover any further exceptional finite rows. Add and subtract one sufficiently large constant respectively, leaving all one-step drifts unchanged. Induction gives $U_- - C_3\le D\le V\le U_+ + C_3$. The boundedness of $I$ and (10) prove (4).

## 6. Fractional clairvoyance: a bound without the continuity modulus

The following two bounds near zero suffice here:
$$
             m(t)\gtrsim t F(t),\qquad t^2 f(t)/m(t)\gtrsim 1.           \tag{15}
$$
They hold under (2). They also follow from Arlotto–Xie (2020) Definition 1 for unit rewards, including $p<1$: for some $0<\lambda,\gamma<1$, $F(\lambda t)\le\gamma F(t)$, and $t^3 f(t)$ is nondecreasing near zero. Thus
$$
 \lambda(1-\gamma)tF(t)\le\int_{\lambda t}^t w f(w)\,dw
                      \le (1/\lambda-1)t^2 f(t).
$$
This also forces positivity of the density there.

Samplewise put
$$
 B_n(v)=vx/y+\sum_{i=1}^n (R_i-vW_i/y)_+,\qquad
 S(v)=\sum_{i=1}^n W_i1_{T_i\le y/v}\qquad(v>0).
$$
The fractional optimum $L_n$ equals $\min_{v\ge0}B_n(v)$, by taking offers in increasing $T$, splitting at most one, and pricing by its reciprocal ratio (or price zero if all fit). Dropping that one fractional offer loses at most $M$. For unit rewards the integer optimum is exactly $\lfloor L_n\rfloor$. By convexity, integration of the one-sided slopes gives
$$
 B_n(1)-L_n=\frac1y\left[
  \int_0^1 (x-S(v))_+\,dv+\int_1^\infty(S(v)-x)_+\,dv\right].             \tag{16}
$$
Ties affect only finitely many integration points. Also $\mathbb E B_n(1)=H$.

Assume $z\ge1$ (otherwise (15) bounds $H$). On $1/2\le v\le2$ write $\mu_v=n m(y/v)$. By the second bound of (15), $|\mu_v-x|\gtrsim x|v-1|$, on the appropriate side of $x$. The summands of $S(v)$ are bounded by $2My$ and its variance by $2My\mu_v$. By Bernstein's inequality and Cauchy–Schwarz, the expected relevant positive part in (16) is bounded by
$$
                    C_4\,x z^{-1/2}\exp[-c_4 z(v-1)^2].                 \tag{17}
$$
Indeed, for $\mu_v\le2x$ the deviation event costs at most $2\exp(-c_5 z(v-1)^2)$ and the positive part there is bounded by $|S(v)-\mu_v|$. For $\mu_v>2x$ use the bound $x$ on the shortfall and lower-tail probability at most $\exp(-c_6\mu_v/y)$. Over $0<v<1/2$, monotonicity and the bound at $1/2$ suffice. Over $v>2$ the integral divided by $y$ is at most
$$
 1_{\{S(2)\ge x\}}\sum_i R_i1_{\{T_i\le y/2\}}.
$$
This follows by integrating each $W_i/y$ over $2<v\le y/T_i$. The event has probability at most $\exp(-c_7 z)$ by (15) and Bernstein, and the sum has second moment $O(z+z^2)$ by (15), independence and bounded rewards. Integrating (17) proves the uniform bound for the fractional deficit, and hence (6).

## 7. The fractional constant and rounding

Now assume (2)–(3), with $z\to\infty$. Define
$$
 \beta=\frac{y^2 f(y)}{m(y)},\qquad
 \sigma^2=\frac{Q(y)-u^2}{yu},\qquad
 Z_n=\frac{S(1)-x}{y\sqrt z}.
$$
The parameters are bounded and $\beta$ is bounded away from zero. Work on any subsequence where they converge to $\beta_*,\sigma_*^2$ respectively. The independent centered summands of $Z_n$ are bounded by $O(z^{-1/2})$ and the total variance is $\sigma^2$, so $Z_n\Rightarrow Z\sim N(0,\sigma_*^2)$, allowing zero variance.

For fixed $s$ and $v=1+s/\sqrt z$,
$$
 \frac{S(v)-x}{y\sqrt z}=Z_n-\beta s+o_{L^2}(1).                         \tag{18}
$$
The mean difference follows by integrating $r f(r)$ between $y$ and $y/v$, using (3). The variance of the difference, before scaling, is at most $2My|\mu_v-x|=O(y^2\sqrt z)$, by applying the summand bound to this single interval. The approximation is uniform in probability on every bounded $s$ interval: use a finite grid, monotonicity of $S$, and the bounded slopes of the affine comparison.

Substitute $v=1+s/\sqrt z$ in (16). The tails $|s|>L$ contribute vanishing expectation as first $n$, then $L$, tends to infinity by (17) and the two remote estimates. On compact intervals the scaled positive parts converge in law to the appropriate parts of $Z-\beta_* s$, with uniformly bounded second moments pointwise, so (17) also gives convergence of the integrated expectations. The integrated limiting area is $Z^2/(2\beta_*)$, by adding the two triangular areas (at most one is positive). Thus jointly
$$
 (Z_n,B_n(1)-L_n)\Rightarrow(Z,Z^2/(2\beta_*)),\qquad
 \mathbb E[B_n(1)-L_n]\to\sigma_*^2/(2\beta_*).
$$
Since $\sigma^2/(2\beta)=a(y)$, this proves the fractional assertion by subsequences.

For unit rewards, $\{B_n(1)\}$ modulo one converges jointly with $Z_n$ to a uniform circle variable independent of $Z$. Indeed for a nonzero integer Fourier index $j$ and fixed real frequency $t$ for $Z_n$, the one-offer factor, up to deterministic phases, is
$$
  1-F(y)+ F(y)\,\mathbb E\!\left[
   \exp\{2\pi i j(1-W/y)+ i t W/(y\sqrt z)\}\mid W\le y,\text{ offer}\right].
$$
Here $F(y)$ includes the arrival probability. On $[1/2,1]$ the conditional density of $W/y$ is bounded below uniformly by (2). Hence the conditional characteristic factor stays strictly inside the unit disk: split off a fixed positive multiple of the uniform law on that interval. The full product vanishes since $nF(y)\gtrsim z$. Together with the zero Fourier mode this proves the joint convergence. The compact approximation in (18) and the same tail control give joint convergence also with the loss in (16). Subtracting it preserves the uniform limit modulo one for $L_n$. The discontinuity of the fractional-part representative has zero mass in this limit, so $\mathbb E\{L_n\}\to1/2$. This proves (5).

## 8. Sources, scope and checks

Primary literature checked 13 December 2026:

* [Arlotto and Xie (2020), §§1, 4, 7–9](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21). Definition 1 and Theorem 1 give their class and logarithmic upper bound. Our unit-reward $D$ uses their (18), not a newly optimized cutoff. Their (41) and following conjecture motivate (4)–(6). The $O(1)$ statements concern differences of expectations, not pathwise bounds.
* [Gnedin (2020), §9, (25)–(26)](https://arxiv.org/pdf/2007.07850#page=11) already obtains the $2/3$ deficit for uniform samples at fixed capacity. [Seksenbayev (2021)](https://link.springer.com/article/10.1007/s10440-021-00424-3) treats uniform optimal sequential selection and logarithmic asymptotics. These special cases are not claimed as new.
* [Jiang and Zhang (2020)](https://arxiv.org/abs/2012.07933) study broader resource systems with stochastic consumption and heterogeneous rewards, including logarithmic upper bounds; our heterogeneous assertion is for a single resource with the stated ratio regularity. [Arlotto, Kuo and Xie (2026), §§3–4](https://arxiv.org/pdf/2611.37827#page=9) give a fixed-capacity variance and distributional comparison. Their Definition 1 is not the 2020 definition. Its inverse elasticity estimate implies $F_0(t)=\lambda t^d(1+O(t^{3/4}))$ by integrating the logarithmic derivative, and hence the density hypothesis of (7). A change in boundedly many terminal periods does not affect the bounded-error conclusions.
* [Chen, Chen, Wang and Zhang (30 November 2026), §§4.1–4.3, Theorem 4.1](https://cc8029.github.io/papers/chen_chen_wang_zhang_resource_allocation_26.pdf#page=15) give the analogous common curvature–variance logarithmic correction for a much broader allocation model **on compact interior load sets**. Their local covariance coefficient specializes to (1). Our bounded-budget regime has $x/n\to0$ and singular curvature; their uniformity over compact interior sets does not justify substitution of this sequence. Indeed substituting $\log n$ for $\log z$ would give the wrong leading correction in (7).

The comparisons are not a priority claim. No formal verification or external peer review is asserted. Run **python3 -IB verify.py** and compare **replay.txt** for finite algebra and distribution diagnostics; these do not certify the limiting arguments.

