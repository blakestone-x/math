# The leading correction to the speed of a longest chain

**Candidate theorem.** Use the notation of the companion paper waiting.md. Let $K$ be any proper convex cone in real dimension $D$, $v$ any interior endpoint, and choose coordinates in which the order interval $(0,v)$ has ordinary volume one. Let $c=c(K,v)$ be the limiting longest-chain length divided by $n^{1/D}$ for $n$ independent uniform points in this interval. Define
$$
 a=\frac{D!}{D^D}\min_{\ell(v)=1,\ \ell\in\operatorname{int} K^*}
                       |\{x\in K:\ell(x)\le1\}|.
$$
Then, uniformly in the cone and endpoint,
$$
 \boxed{\displaystyle
   \lim_{D\to\infty}D^2(\log D)^2\log\frac{\mathrm e\,a^{1/D}}{c}
      =2\pi^2 .}                                                \tag{1}
$$
Logarithms are natural. The sample size tends to infinity at fixed dimension before taking the dimension limit. In particular the orthant has $a=1$, giving $\mathrm e-c\sim 2\mathrm e\pi^2/[D^2(\log D)^2]$. This is a proposed sharpening for independent scrutiny. Neither empirical convergence at feasible dimensions nor publication priority is claimed.

The proof locates a critical width of $\tfrac12\log D$ in the cumulative level deviations of a chain. A constrained second moment works below that width. Above it, too many distinct paths share attainable endpoints, so counting all paths overestimates the traversal speed. Brownian motion in a strip supplies the same eigenvalue on the two sides.

## 1. Normalization and length scale

We use the elementary preliminaries in waiting.md. Take a minimizing functional $\ell$ and let
$$
 p(x)=a^{-1}e^{-D\ell(x)}\mathbf1_K(x),\qquad \lambda_0=\mathrm e^{-D}/a.
$$
Independent increments $\xi_i$ with density $p$ have mean $v$ and mean $sv$ conditional on their level $s=\ell(\xi_i)$. The levels have gamma law of shape $D$ and rate $D$. Write $S_j=\sum_{i=1}^j\ell(\xi_i)$ and $U_j=S_j-j$, with $U_0=0$. At Poisson intensity $\lambda_0 e^\tau$ the mean counting measure on chains of $k$ points starting above zero, expressed in successive increments, is exactly the $p$ product law times
$$
                           e^{k\tau+DU_k}.                       \tag{2}
$$
Write $v_*=\lambda_0^{1/D}c$ for the asymptotic number of chain vertices per unit level along $v$ at intensity $\lambda_0$. Our target is $-\log v_*$.

For any width $W$ proportional to $\log D$ and fixed $T>0$, linearly interpolating the values $U_j/W$ at times $j/(DW^2)$ gives convergence on $[0,T]$ to standard Brownian motion. Indeed each level is the sum of $D$ independent mean-one exponential variables divided by $D$. Apply Donsker's theorem to the centered exponential sums at scale $D^2W^2$, then interpolate on the coarser grid, whose mesh tends to zero. Tightness in continuous path space justifies this last change. All these probability estimates are independent of $K,v$.

## 2. An upper bound by counting reachable endpoints

Take $W=(1/2+\varepsilon)\log D$ with fixed $\varepsilon>0$, $m=\lfloor TDW^2\rfloor$, and $\beta=D-u/W$ with $u>0$ fixed. Work at intensity $\lambda_0$. For an inserted endpoint $x$ let $q_m(x)$ denote the probability of reaching it from zero in exactly $m$ steps, using $m-1$ intermediate Poisson points. Define
$$
      M_m=\lambda_0\int_K e^{-\beta(\ell(x)-m)}q_m(x)\,dx .
$$
If a chain in $(0,Lv)$ has at least $rm$ vertices, take every $m$th vertex. For fixed positions of these $r$ vertices, the required intermediate chains lie in disjoint open level slabs. Their existence events are independent under the Poisson factorial integral, since none of the $r$ inserted points lies inside any such slab. Exponentially bounding the sum of the $r$ levels of displacement therefore gives
$$
       \Pr\{H(0,Lv)\ge rm\}\le e^{\beta(L-rm)} M_m^r.          \tag{3}
$$
Consequently when $M_m<1$,
$$
              v_*\le(1-\log M_m/(\beta m))^{-1}.              \tag{4}
$$
Indeed take $L/r$ strictly below $m-\log M_m/\beta$ and use the height limit.

### The cost of a large upward excursion

Call a path regular in space if, writing $\Sigma=\operatorname{Cov}_p(\xi)$, all its positions $X_j$ satisfy
$$
       |\Sigma^{-1/2}(X_j-jv)|\le\sqrt{mD}\log D.
$$
The covariance is nonsingular. Under the independent increment law the probability of irregularity is at most $1/\log^2 D$ by the maximal inequality for the nonnegative submartingale of squared norms. The discounted first moment counts a path with weight $e^{uU_m/W}$ under (2). For any fixed $z>0$ and $h\le m$,
$$
       \mathbb E e^{zU_h/W}
       =e^{-zh/W}(1-z/(DW))^{-Dh}\le C_{z,T}
$$
for all large $D$. Thus by Cauchy–Schwarz the contribution of endpoints with an irregular witness to $M_m$ is $o(1)$.

Suppose now that some regular witness has $U_j-U_i>W$ for some $0\le i<j\le m$. For each such pair of indices count all prefix and suffix paths, but only the endpoint of this $h=j-i$ step segment. In the Poisson factorial integral simply omit the $h-1$ intermediate points and their reachability requirement. Its displacement $x$ satisfies
$$
   \ell(x)-h>W,\qquad |\Sigma^{-1/2}(x-hv)|\le2\sqrt{mD}\log D .
$$
The prefix and suffix discounted integrals are bounded by $C_{u,T}$ each by (2), including when empty. The segment integral is at most
$$
 \lambda_0 e^{-\beta W}\sqrt{\det\Sigma}\,
     |\mathbb B_D|(2\sqrt{mD}\log D)^D
     \le e^{-\beta W}(C\sqrt m\log D)^D.                    \tag{5}
$$
For the inequality use $|\mathbb B_D|^{1/D}\le C/\sqrt D$ and the slicing bound for log-concave probabilities [1, equations (3) and (6)]. In fact the differential entropy of $p$ is $\log a+D$, so $\lambda_0\sqrt{\det\Sigma}$ is precisely the $D$th power of the isotropic constant in their entropy convention. This is where a bound uniform over all cone shapes enters. Even a polylogarithmic bound on that constant suffices. The logarithm of the last member of (5) is $-\varepsilon D\log D+O_{T,\varepsilon,u}(D\log\log D)$. Summing over the at most $m^2$ pairs still gives $o(1)$.

Every remaining endpoint can be charged to a witness with $\max_{i\le j}(U_j-U_i)\le W$. Counting all those witnesses and using the invariance principle on the closed path constraint gives
$$
 \limsup_{D\to\infty}M_m
 \le \mathbb E\!\left[e^{uB_T}
       \mathbf1_{\{\max_{t\le T}(B_t-\min_{s\le t}B_s)\le1\}}\right] .
                                                               \tag{6}
$$
Here $B$ is standard Brownian motion starting at zero. The integrand on the constraint is bounded by $e^u$ and is upper semicontinuous. One can use time rescaling to put the terminal grid point exactly at $T$.

### The Brownian estimate

Set $L_t=-\min_{s\le t} B_s$ and $Y_t=B_t+L_t$. The nondecreasing continuous term $L$ increases only when $Y=0$. For $\eta>0$ choose $r$ with $\pi/2<r(1+\eta)<\pi$ solving $-r\cot(r(1+\eta))=u$. The function
$$
             f(y)=\sin(r(1+\eta-y))
$$
is positive on $[0,1]$, vanishes at $1+\eta$, and satisfies $f'(0)=uf(0)$ and $f''=-r^2f$. By Itô's formula,
$$
                e^{r^2t/2-uL_t}f(Y_t)
$$
stopped when $Y$ first hits $1+\eta$ is a martingale on every bounded time interval. The finite-variation term at zero cancels exactly and the stopped stochastic integrand is bounded for fixed horizon. On the event in (6), $e^{uB_T}\le e^u e^{-uL_T}$. Hence (6) is at most
$$
             \frac{e^u f(0)}{\min_{[0,1]}f}\, e^{-r^2T/2}.
$$
Fix $\eta,u$ and then take $T$ sufficiently large that the bound is below one. From (4), letting $D\to\infty$ first and then $T\to\infty$, the lower limit of $D^2(\log D)^2(-\log v_*)$ is at least $r^2/[2(1/2+\varepsilon)^2]$. Let $u\to\infty$, then $\eta,\varepsilon\downarrow0$. This gives $2\pi^2$ as the required lower bound for the log deficit.

## 3. A matching lower bound by a confined chain

Now $W=(1/2-\varepsilon)\log D$ for $0<\varepsilon<1/2$. Fix $\zeta>0$, and write $\kappa=\pi^2/2$. We construct a path event $\mathcal B$ for the independent increments such that for some $k\sim T D W^2(\log D)^2$ with $T$ fixed,
$$
             P=\Pr(\mathcal B)\ge
             \exp\{-(\kappa+\zeta)k/(DW^2)\}.                \tag{7}
$$
For arbitrary fixed $b>0$, set $a_0=b(\log D)^2/D$. The event requires
$$
 \begin{aligned}
     a_0\le U_j\le W &\quad(1\le j<k),\qquad 0<U_k<1/D,\\
    |U_j-U_i|\le\delta &\quad(0\le i<j\le k,\ j-i\le L_0),
 \end{aligned}                                                \tag{8}
$$
where $\delta=1/100$ and $L_0=\lfloor D/(\log D)^5\rfloor$. The choice of $T$ is independent of $b$.

### Probability of confinement

Take $\alpha<1$ close enough to one that $\kappa/\alpha^2<\kappa+\zeta/4$. Set $I=(-\alpha/2,\alpha/2)$, and choose a compact centered interval $J$ of positive length strictly inside $I$. For Brownian motion started anywhere in $J$, the probability to stay in $I$ up to $T$ and finish in the interior of $J$ is at least $c_J e^{-\kappa T/\alpha^2}$ for all sufficiently large $T$. Indeed the killed heat kernel on the interval, after translation to $(0,\alpha)$, is
$$
  \frac2\alpha\sum_{l\ge1}
       e^{-l^2\kappa T/\alpha^2}\sin(l\pi x/\alpha)\sin(l\pi y/\alpha).
$$
This formula follows by the sine series solution of the heat equation with generator $\tfrac12\partial_{xx}$ and vanishing boundary values. For smooth compactly supported terminal data, applying Itô's formula to the backward solution stopped on exit verifies the killed expectation, then approximate the interval indicator. The first term dominates uniformly for $x,y$ in the translated $J$.

Choose $T$ large and fixed. For a block of $m=\lfloor TDW^2\rfloor$ increments, conditional on a starting scaled centered level in $J$, the probability of remaining in $I$ and ending in $J$ is at least $\exp(-(\kappa+\zeta/2)T)$ for all large $D$. This follows from the open path event by the invariance principle, uniformly over starts by taking convergent subsequences in $J$. Apply this to $r=\lfloor(\log D)^2\rfloor$ consecutive blocks, starting at zero.

Use one additional block of $m'=\lfloor c_1 DW^2\rfloor$ increments with a fixed small $c_1>0$. Make the cumulative centered endpoint lie between $1/(4D)$ and $1/(2D)$ in unscaled units. The probability of the required total is at least $c_2/(DW)$ uniformly from the preceding endpoint. In fact the gamma $(m'D,D)$ density at offsets $O(W)$ from $m'$ is bounded below by $c/W$, by Stirling's formula and expansion of $(m'D-1)\log(1+z/m')-Dz$ at $|z|=O(W)$. The constant may depend on $c_1$ and $J$. Conditional on each of these totals, the interpolation error stays below $W$ times half the distance from $J$ to the boundary of $I$ with probability at least $1/2$. To check this, let $d_0$ denote that distance. Before conditioning, the maximal inequality for centered partial sums gives probability at most $64c_1/d_0^2$ of deviation greater than $d_0W/8$. Otherwise the bridge deviation from linear interpolation is at most $d_0W/4$ and the total at least $m'-d_0W/8$. The bridge divided by the total is independent of the total, by the gamma proportions formula. Transferring to a total $m'+O(W)$ costs at most a factor two in the deviation bound. Choose $c_1$ sufficiently small. This keeps the centered levels inside $WI$ through this additional block.

Cyclically shift the resulting $rm+m'$ increments to start following the minimum centered partial sum. The new centered partial sums all lie between zero and $\alpha W+1/(2D)$. Cyclic exchangeability and a union bound cost at most a factor $rm+m'$ in probability. Enclose these increments by independent first and last increments with centered values in $[a_0,a_0+1/(8D)]$ and $[-a_0,-a_0+1/(8D)]$, respectively. Each costs a probability at least $c_3/\sqrt D$ since $a_0=o(1/\sqrt D)$, by the same gamma density argument. With $k=rm+m'+2$ this gives the first line of (8).

Finally impose the second line by subtracting its unconditional failure probability. Chernoff's inequality for the gamma sums gives at most $2k^2\exp(-c_\delta D/L_0)$, since a length-$l$ sum has gamma law of shape $lD$ and rate $D$, and the deviations are fixed at $\pm\delta$. This is negligible compared with $\exp(-C(\log D)^2)$ for every fixed $C$. The additional polynomial losses have logarithm $O(\log D)$, while $k/(DW^2)\sim T(\log D)^2$. This proves (7) for the event (8).

### Controlling chains with common vertices

Set $\tau=(\kappa+2\zeta)/(DW^2)$ and $\lambda=\lambda_0 e^\tau$. Let $Z$ count the $k$-chains above zero satisfying (8). They lie in a slab of level width $k+1/D$. By (2),
$$
                   e^{k\tau}P\le \mathbb E Z\le e^{k\tau+1}P.
$$
We claim that $\operatorname{Var}Z/(\mathbb E Z)^2$ tends to zero faster than any inverse power of $D$, for $b$ sufficiently large. Unlike a narrow strip, (8) permits the same vertex to have different ranks on two chains.

Write $p_l$ for convolution of $l$ copies of $p$. The sharp Young inequality [2] and contraction by convolution with a probability density give for $l\ge2$
$$
 \lambda_0^{-1/2}\|p_l\|_2
 \le \min\left(\rho^{D/2},(C l^{-1/4})^D\right),
 \qquad \rho=3\sqrt3\,\mathrm e/16<0.884.                       \tag{9}
$$
For detail, put $u_l=2l/(2l-1)$. Repeated sharp Young with $l$ identical exponents $u_l$ and final exponent two has telescoping constants, giving the bound
$$
 \lambda_0^{-1/2}\|p_l\|_2\le
 \left[\mathrm e^{1/2}u_l^{-l/(2u_l)}(2l)^{-1/4}\right]^D
$$
using $\int p^u=a^{1-u}u^{-D}$. Its value at $l=2$ is $\rho^{D/2}$.

Expand the second moment by the two lists of common ranks $j_1<\cdots<j_h$ and $j'_1<\cdots<j'_h$ with $h\ge1$. Shared positions must appear in matching order. All-distinct tuples contribute exactly $(\mathbb E Z)^2$. Put $j_0=j'_0=0$, $l_i=j_i-j_{i-1}$ and $l_i'=j'_i-j'_{i-1}$. Denote by $Y_i$ the common displacement between the corresponding positions, starting at zero. Fix the first path. By the Poisson factorial integral and (2), the integral for the private positions in the second path is bounded by
$$
             e^{k\tau+1}\prod_{i=1}^h p_{l'_i}(Y_i)/\lambda . \tag{10}
$$
Each prescribed position removes one intensity factor, each segment with fixed endpoints contributes its convolution density, and unprescribed trailing increments integrate to one. Keep the necessary constraints on the shared displacements from both paths when invoking this bound. There is no multiplicity factor since each path is ordered.

If $l_i=1$ then $l'_i=1$ and conversely, because every single level is in $[1-\delta,1+\delta]$. For a shared prefix alone ($l_i=l_i'=1$ throughout), the product in (10) is $e^{-h\tau-DU_h}$. For $h<k$ it is at most $e^{-D a_0}$. For $h=k$ the identical-chain contribution equals $\mathbb E Z$ exactly, so its relative cost is at most $e^{-\zeta k/(DW^2)}$ by (7).

Otherwise let $g$ count the indices with $l'_i\ge2$. Telescope **all** second-chain level deviations in (10). Its product equals
$$
 e^{-h\tau-D(\ell(\sum_iY_i)-j'_h)}
 \prod_{i:l'_i\ge2}
       e^{D(\ell(Y_i)-l'_i)} p_{l'_i}(Y_i)/\lambda_0 .
$$
The prefactor is at most one by the nonnegative second-chain deviations at shared positions. For $l'_i\le L_0$, the exponent in the product is at most $D\delta$. For $l'_i>L_0$ it is at most $DW$. In this latter case $l_i\ge (1-\delta)l'_i/(1+\delta)$ by single-step bounds. After these estimates discard the strip restrictions and bound the first chain by $e^{k\tau+1}$ times its independent increment law. The displacements $Y_i$ in that law are independent with respective densities $p_{l_i}$. By Cauchy–Schwarz and (9), each short nonsingleton contributes at most $(e^\delta\rho)^D$. Each long one contributes at most
$$
                   (C e^W L_0^{-1/2})^D
                    \le (C' D^{-\varepsilon}(\log D)^{5/2})^D.
$$
Thus every nonsingleton incurs at most $e^{-cD}$ for a fixed $c>0$ and sufficiently large $D$.

With $g$ such segments the pair of rank lists has at most $(k+1)^{3g+1}$ choices. Specify the two lengths of each nonsingleton and the lengths of the $g+1$ intervening or end runs of singleton segments. The two tails after the last match are then automatic. The relative variance is bounded by
$$
 e^{-\zeta k/(DW^2)}
 +\mathrm e^2 P^{-2}
       \left[k e^{-D a_0}+
        \sum_{g\ge1}(k+1)^{3g+1}e^{-cDg}\right].
$$
Take $b>2(\kappa+\zeta)T+2$. The polynomial size of $k$ and (7) prove the claim.

### Concatenation and conclusion

Use consecutive slabs of width $R=k+1/D$, selecting a uniform counted chain on success. Shift its endpoint forward along $v$ to level $R$ and take this as the next origin. On failure advance by $Rv$. Slab displacements and rewards are independent copies by translation invariance and the deterministic levels. The size bias argument in waiting.md applies without change because (8) depends only on the levels. Explicitly, weighting by $Z/\mathbb E Z$ gives mean displacement $Rv$ by the conditional means of the increments. Every displacement $X$ satisfies $0\preceq X\preceq DRv$ by the centroid inequality in that note. Cauchy–Schwarz tested against positive linear functionals therefore bounds the actual mean above by $(1+o(D^{-4}))Rv$. The failure probability is $o(D^{-4})$. By the strong law over slabs and the intensity scaling of the height limit,
$$
                e^{\tau/D}v_*\ge (k/R)(1-o(D^{-4})).
$$
The term $1-k/R=O(1/(Dk))$ is negligible compared with $1/(D^2(\log D)^2)$. Consequently the upper limit of $D^2(\log D)^2(-\log v_*)$ is at most $(\kappa+2\zeta)/(1/2-\varepsilon)^2$. Let $\zeta,\varepsilon$ tend to zero. Section 2 supplies the reverse inequality. Every error estimate in dimension was independent of cone and endpoint, proving (1).

## References and scope

[1] B. Klartag and J. Lehec, [Affirmative Resolution of Bourgain's Slicing Problem using Guan's Bound](https://arxiv.org/abs/2412.15044), equations (3) and (6), for the entropy form of the log-concave slicing bound.

[2] F. Barthe, [Optimal Young's inequality and its converse](https://arxiv.org/abs/math/9704210), for the sharp convolution constant of Beckner and Brascamp–Lieb.

The remaining standard probability inputs are the functional central limit theorem for sums of independent exponentials, elementary martingale maximal inequalities, Itô's formula and Poisson factorial moments. The earlier note waiting.md supplies the normalization, centroid and Poisson speed facts. The proof does not give a rate in the sample size or a numerical threshold for the dimension. The corresponding finite-dimensional speed constants and the all-deadlines ordering question remain separate problems.
