# A universal second-order speed law for sparse random bonds

**Candidate theorem.** Let $K$ be a closed, convex, pointed cone of dimension $D$ with interior. Fix $v\in\operatorname{int}K$, using Lebesgue measure normalized by $|(0,v)|=1$. Here $x<y$ means $y-x\in\operatorname{int}K$, with $\preceq$ the closed order. Draw $n$ independent uniform points of $(0,v)$, retaining each strict forward pair independently with probability $p>0$. Count vertices on a longest path of actual retained edges. Its length divided by $n^{1/D}$ converges in probability and mean to a positive constant $c(p)=c(K,v,p)$. Put
$$
 a=\min_{\ell(v)=1,\ \ell\in\operatorname{int} K^*}
        \int_K e^{-D\ell(x)}\,dx,\qquad U=\mathrm e\,a^{1/D},
 \qquad L=\log(1/p).
$$
Take the sample-size limit at fixed parameters first. Then, uniformly over cones, endpoints, and integer dimensions $1\le D\le L^{1/6}$,
$$
 \boxed{\displaystyle \lim_{L\to\infty} L^2\log
         \frac{U p^{1/D}}{c(p)}=\frac{\pi^2}{2}.}
$$
This includes every fixed dimension. The constant $U$ is $U_K(v)$ in bonds.md. For $D=1$, $U=\mathrm e$ and sorting the sites gives the Barak–Erdős graph. The second-order expansion in this case is due to [Mallein and Ramassamy](https://arxiv.org/abs/1610.04043). The target here is the extension to arbitrary cone orders. This is a research draft for independent checking.

## Existence and normalization

At unit Poisson intensity let $H(0,sv)$ denote the height in $(0,sv)$. Its tail for $k$ vertices is bounded by $p^{-1}(Up^{1/D}s/k)^{Dk}$, by the ordered tuple integral of waiting.md §2 with the factor $p^{k-1}$ for retained edges. This yields uniform integrability after division by $s\ge1$. The same bound holds for a fixed count $n$ in $(0,v)$ with $s=n^{1/D}$ by the falling factorial bound.

Concatenate optimal paths in two successive intervals along $v$ by testing edges from successive vertices of the first path, in reverse order, to the first vertex of the second. Discard the suffix up to the first success or the entire first path if all tests fail. For an empty second path keep the first path intact. The loss is bounded in distribution by a geometric number of failures before a success of probability $p$. Thus the mean height minus $1/p$ is superadditive in integer lengths. Fekete's lemma gives a mean limit per unit length, positive because the unadjusted means are unbounded. Indeed any fixed finite path has positive probability of being realized in a unit interval by using successive subintervals, with independent attempts in disjoint intervals. Concatenating independent optimal paths of a fixed integer interval length gives the corresponding lower bound in probability by the law of large numbers, as losses can be coupled below independent geometric variables by extending the fresh edge tests with independent trials. Taking the fixed length large gives the mean limit as a lower bound in probability. The bounded negative part of the difference from that limit then converges to zero in mean, hence so does the positive part. Monotonicity covers real lengths. At intensity $\lambda$ the limit per unit length is $\lambda^{1/D}c(p)$ by scaling. Sandwiching $n$ between Poisson counts of means $(1\pm\delta)n$ in a common sequence with common marks gives the fixed-count assertion as $\delta\downarrow0$.

Take a minimizing $\ell$ and define
$$
 f(x)=a^{-1}e^{-D\ell(x)}\mathbf1_K(x),\qquad
 \lambda_0=e^{-D}/a,\qquad v_*=(\lambda_0/p)^{1/D}c(p).
$$
By waiting.md §2, $\ell$ exists, levels under $f$ have gamma law with shape and rate $D$, and conditional mean position at level $s$ equals $sv$. Moreover $x\preceq D\ell(x)v$ for $x\in K$. Thus the unit cap has volume at most $D^D$, implying $a\le D!$ and $U\le\mathrm eD$. All paths counted below have ordered vertices, so factorial moments require no permutation factors.

## Upper bound on speed by counting reachable endpoints

Let $L=\log(1/p)$, $W=(1+\varepsilon)L/D$, $m=\lfloor TDW^2\rfloor$ and $\beta=D-u/W$ with $\varepsilon,T,u>0$ fixed. Put $\lambda=\lambda_0/p$. For two inserted points zero and $x$ let $q_m(x)$ denote the probability of a path of exactly $m$ retained edges between them through $m-1$ Poisson points. Define
$$
 M_m=\lambda\int_K e^{-\beta(\ell(x)-m)}q_m(x)\,dx.
$$
If a path of $rm$ vertices exists inside $(0,sv)$, choose one measurably and require a fresh edge from zero to its first vertex. This succeeds with conditional probability $p$. Count every $m$th vertex of an anchored path. For fixed positions of those vertices in the Poisson factorial integral, the intermediate paths use disjoint open level slabs and disjoint sets of bonds. Adjacent segments share an inserted endpoint, which preserves independence. Discounting displacements and dropping the final upper endpoint constraint gives
$$
 \Pr(H(0,sv)\ge rm)\le p^{-1}e^{\beta(s-rm)} M_m^r .
$$
Taking $r\to\infty$ at fixed $p$ with $s/r<m-\beta^{-1}\log M_m$ fixed, the height limit implies
$$
 v_* \le (1-(\log M_m)/(\beta m))^{-1}\qquad (M_m<1).          \tag{U1}
$$

For independent increments of density $f$ write $U_j$ for cumulative level minus $j$, with $U_0=0$. Counting all retained paths from the inserted origin, the intensity per increment is $\lambda p=\lambda_0$, so the discounted factorial measure on $h$ increments is the independent product law times $e^{uU_h/W}$. Uniformly in $0\le h\le m$,
$$
 \mathbb E e^{uU_h/W}=e^{-uh/W}(1-u/(DW))^{-Dh}\le C_{u,T}
$$
for sufficiently large $L$, by the gamma law.

First charge every endpoint with a witness having $U_j-U_i>W$ for some $0\le i<j\le m$. Count all retained prefixes and suffixes, but for the intervening segment of $h=j-i$ steps count its endpoint alone, ignoring its $h-1$ internal vertices and all its bonds. Its discounted contribution is bounded by
$$
 \lambda \int_{\ell(x)> h+W,\ x\in K}
               e^{-\beta(\ell(x)-h)}dx
 \le 2D^D p^{-1}(1+m+W)^{D-1} e^{-\beta W}.
$$
Indeed the level slice measure is $[aD^D/(D-1)!]s^{D-1}ds$ and for $y=h+W$, $(y+t)^{D-1}\le y^{D-1}e^{(D-1)t/y}$ at $t\ge0$, with $\beta-(D-1)/y\ge D/2$ eventually. This bound includes $j=m$ because the terminal inserted point is integrated with intensity $\lambda$ in $M_m$. Prefix and suffix integrals each cost at most $C_{u,T}$, also for empty segments. Summing over at most $m^2$ pairs gives $o(1)$ since $p^{-1}e^{-\beta W}=\exp(-\varepsilon L+u)$ and $D\log L=o(L)$.

For other endpoints count all witnesses with $\max_{i\le j}(U_j-U_i)\le W$. The centered level increments have variance $1/D$. By Donsker's theorem the polygonal interpolation of $U_j/W$ converges on $[0,T]$ to standard Brownian motion $B$, with the grid scaled so step $m$ occurs at $T$. This works also with varying $D$ since $DU_j$ is a centered sum of $jD$ independent mean-one exponentials. Use the invariance principle at scale $(DW)^2$ and interpolate at the coarser grid of mesh $1/(DW^2)\to0$, using tightness. The constrained integrand is bounded by $e^u$ and upper semicontinuous, giving
$$
 \limsup_{p\downarrow0}M_m
 \le \mathbb E\!\left[e^{uB_T}
   \mathbf1_{\{\max_{t\le T}(B_t-\min_{s\le t}B_s)\le1\}}\right]
 \le C_{u,\eta} e^{-r_0^2 T/2}.                               \tag{U2}
$$
For the last estimate take $\eta>0$ and choose $r_0$ such that $\pi/2<r_0(1+\eta)<\pi$ and $-r_0\cot(r_0(1+\eta))=u$. Set $A_t=-\min_{s\le t}B_s$, $Y_t=B_t+A_t$, $g(y)=\sin(r_0(1+\eta-y))$. Stopped upon $Y$ reaching $1+\eta$, the process $e^{r_0^2t/2-uA_t}g(Y_t)$ is a nonnegative martingale on every finite horizon by Itô's formula, since $g'(0)=ug(0)$ and $A$ increases only at $Y=0$. On the event in (U2) use $g(Y_T)\ge\min_{[0,1]}g>0$ and $e^{uB_T}\le e^u e^{-uA_T}$.

Take $T$ large enough that (U2) is below one. As $\beta m\sim T(1+\varepsilon)^2L^2$, using (U1), first letting $p\downarrow0$ and then $T\to\infty$, gives
$$
 \liminf_{p\downarrow0} L^2(-\log v_*)\ge
                  \frac{r_0^2}{2(1+\varepsilon)^2}.
$$
Let $u\to\infty$, then $\eta,\varepsilon\downarrow0$ to obtain $\pi^2/2$.

## Constructing a matching path

Write $\kappa=\pi^2/2$, $W=(1-\varepsilon)L/D$ for fixed $0<\varepsilon<1$, and choose $\zeta>0$. Increase the intensity to
$$
       \lambda=\lambda_0 e^\tau/p,\qquad
       \tau=(\kappa+2\zeta)/(DW^2).
$$
The construction uses many independent repetitions of the same level restriction. This controls the loss from a common prefix even when an entire long path has very small confinement probability.

### A repeatable level restriction

For a suitable fixed $T>0$ we use a block length $b\sim TDW^2(\log L)^2$. Relative to the block start impose
$$
  0\le U_j\le \alpha W+1/(DL)\quad(1\le j\le b),\qquad
  0<U_b<1/(DL),
$$
where $\alpha<1$ is close to one. Its probability $P_0$ for independent increments of density $f$ satisfies
$$
 P_0\ge \exp(-(\kappa+\zeta)b/(DW^2)).                         \tag{L1}
$$

Here are details. Choose $\kappa/\alpha^2<\kappa+\zeta/4$ and a closed centered interval $J$ of positive length strictly inside $I=(-\alpha/2,\alpha/2)$. Starting in $J$, stay in $I$ in units of $W$ and return to the interior of $J$ over $m=\lfloor TDW^2\rfloor$ steps. As in speedlimit.md §3, the killed Brownian kernel on $I$ has sine series with eigenvalues $l^2\kappa/\alpha^2$ for integers $l\ge1$. The first term dominates uniformly on $J\times J$ for large fixed $T$. The invariance principle on the open path event therefore gives probability at least $e^{-(\kappa+\zeta/2)T}$ for all large $L$, uniformly over starts by compactness. Repeat $\lfloor(\log L)^2\rfloor$ times starting at zero.

Append $m'=\lfloor c DW^2\rfloor$ increments with fixed small $c>0$ and require the overall deviation at the end to lie in $[1/(4DL),1/(2DL)]$. This gives $b=m\lfloor(\log L)^2\rfloor+m'$. The appended total has gamma density of shape $Dm'$ and rate $D$, bounded below by a constant times $1/W$ at offsets $O(W)$ from $m'$ by Stirling's formula. The endpoint thus costs a factor at most polynomial in $L$. Conditional on each such total, the probability of staying inside $WI$ during the appended segment is at least $1/2$. Indeed, for $d=\operatorname{dist}(J,\partial I)$ the unconditional chance that the centered partial sums of this segment ever exceed $dW/8$ in absolute value is at most $64c/d^2$ by the maximal inequality. Otherwise the deviation from linear interpolation is at most $dW/4$. The bridge deviation divided by the total is independent of that total by the gamma proportions formula. Transferring from totals within $dW/8$ of $m'$ to any required total $m'+O(W)$ costs at most a factor two in deviation since $W=o(m')$. Choose $c$ small enough. Finally rotate the $b$ increments cyclically just after a minimum centered partial sum. This yields the desired restriction since the original range was at most $\alpha W$ and the total deviation positive. Exchangeability and a union bound cost a factor $b$. All polynomial factors have logarithm $O(\log L)$, proving (L1).

Repeat the restriction independently $r=\lfloor L^{3/5}/(\log L)^2\rfloor$ times, so $k=br$ and $P=P_0^r$. Throughout the entire path $0\le U_j\le W$ and $0<DU_k<1$. We have $P^{-2}\le e^{O(L^{3/5})}$.

### Starting from many reachable sites

Suppose $M=\lceil\exp((\log L)^3)\rceil$ distinct eligible sites are known weakly below a reference origin, with all bonds into the new region untested. Count in $Z$ every choice of one such site and a path of $k$ new vertices above the origin satisfying the repeated restriction, including a retained bond from that site to the first vertex. All increments are measured from the reference origin and subsequent vertices. In the Poisson factorial formula the intensity per new vertex including its incoming bond is $\lambda p=\lambda_0e^\tau$. Relative to the independent $f$ law the density factor is $e^{k\tau+DU_k}$. Thus
$$
 M e^{k\tau}P\le \mathbb E Z\le M e^{k\tau+1}P.
$$
We show $\operatorname{Var}Z/(\mathbb E Z)^2=o(L^{-A})$ for every fixed $A$.

Pairs with no common new vertices contribute exactly $(\mathbb E Z)^2$, even when their initial site is the same. For $h\ge1$ shared vertices list their ranks $j_i,j_i'$ on the two paths in increasing order. Set $j_0=j'_0=0$, $l_i=j_i-j_{i-1}$, $l_i'=j'_i-j'_{i-1}$ and let $Y_i$ be successive shared displacements starting at the reference origin. Write $g$ for the number of shared vertices whose incoming edge differs. An identical incoming edge requires $l_i=l_i'=1$, and for $i=1$ also the same initial site.

Fix the first path and the second initial site. Each prescribed shared vertex removes one factor $\lambda$ and each shared edge removes one factor $p$ from the second integral. Integrating its private vertices, retaining necessary constraints at shared positions, gives the upper bound
$$
 e^{k\tau+1}p^g\prod_{i=1}^h\frac{f^{*l'_i}(Y_i)}{\lambda_0e^\tau}.
$$
Indeed the unconstrained sums between successive prescribed positions have convolution densities, while the unconstrained tail integrates to one. The product equals
$$
 e^{-h\tau-DU'_{j'_h}}
 \prod_{i:l_i'>1} e^{D(\ell(Y_i)-l_i')}
                  f^{*l_i'}(Y_i)/\lambda_0 .
$$
Here $U'$ denotes deviations of the second path. The prefactor is at most one. Each displayed factor inside the product is at most $e^{DW+D}$ by the strip constraint and $\|f^{*l}\|_\infty\le1/a$. There are at most $g$ factors. Thus $g\ge1$ costs at most $e^{(-\varepsilon L+D)g}$ after including $p^g$. There are at most $(k+1)^{3g+1}$ rank patterns, specifying two lengths for each distinct incoming edge pair and the lengths of the intervening $g+1$ runs of common edges. Summing and dividing by the squared expectation costs at most an additional $e^2 P^{-2}$, harmless since $k$ is polynomial and $L^{3/5}=o(L)$.

For $g=0$ the two paths have the same initial site and a shared prefix of length $h$. Retain all complete block restrictions in the private tail of the second path. Its integral is at most
$$
 e^{k\tau+1-h\tau-DU_h}P_0^{r-\lceil h/b\rceil}.
$$
Integrating the first path exactly and normalizing, each such term costs at most
$$
 \frac{\mathrm e}{M}e^{-h\tau}P_0^{-\lceil h/b\rceil}
 \le \frac{\mathrm e}{M}\exp((\kappa+\zeta)b/(DW^2)).
$$
This also covers identical paths. Summing over $h\le k$ proves the variance claim.

### Producing sites and concatenating paths

Start from a single previously reached vertex weakly below the current reference point. In successive intervals of displacement $d_0v$ with $d_0=(32/\lambda_0)^{1/D}=O(D)$ try to double the number of eligible reachable sites up to $M$. With $m<M$ sites currently available, the next interval contains a Poisson number of vertices with at least one incoming edge from them, of conditional mean
$$
 \lambda d_0^D(1-(1-p)^m)\ge16m,
$$
since $Mp=o(1)$. Keep $\min(2m,M)$ new sites if possible, otherwise retain the old ones. At the cap simply wait. Each required doubling succeeds with conditional probability at least $3/4$ by a Poisson tail bound. After $N=\lceil 8\log_2 M\rceil$ trials the chance of missing the target is at most $e^{-c_0 N}$ by binomial domination. The new origin is at deterministic displacement $Nd_0v$. Every eligible site lies below this origin and fresh edges into its future remain independent.

Reserve an additional level width $R=k+1/D$ for the counted paths. On success choose one uniformly, shift its endpoint forward parallel to $v$ to the top level, and retain the actual endpoint as the next starting vertex. On either failure advance the reference by the full deterministic slab width $S=Nd_0+R$ along $v$ and retain the old starting vertex. Each success adds at least $k$ actual vertices to a connected path, ignoring the extra vertices from the doubling phase in the reward. One initial site is obtained in the first nonempty unit interval along $v$, an almost surely finite delay.

At each slab the conditional law of displacement and reward is the same. Only fresh points and edges are used, and all eligible old sites are comparable to every new candidate. In particular the old sites' locations do not affect the law. The failure probability is smaller than every inverse power of $L$ by the variance bound and the doubling estimate. Conditional on reaching $M$, biasing the slab law by $Z/\mathbb E Z$ gives mean displacement $Sv$ by the conditional increment means and the level-only restrictions. Each displacement $X$ satisfies $0\preceq X\preceq DSv$. Testing against nonnegative functionals and applying Cauchy–Schwarz thus bounds the true mean above by $(1+o(L^{-4}))Sv$. The same bound holds unconditionally. The strong law applied to cumulative reference displacements places the constructed path after $q$ slabs below $q(1+o(L^{-4})+\delta)Sv$ eventually for every fixed $\delta>0$, since $v$ is interior. Let $q\to\infty$ and then $\delta\downarrow0$. By the speed limit at intensity $\lambda$,
$$
 e^{\tau/D}v_*\ge (1-o(L^{-4}))k/S .
$$
Here $(S-k)/k=O(D^2(\log L)^3/L^{2+3/5})=o(L^{-2})$ uniformly. Consequently
$$
 \limsup L^2(-\log v_*)\le(\kappa+2\zeta)/(1-\varepsilon)^2 .
$$
Letting $\varepsilon,\zeta\downarrow0$ proves the matching bound. The argument gives no uniform sample-size rate as $p$ changes, and the scale for a fixed network with varying bond probability is a separate question.

For a simultaneous limit under explicit sample-size conditions see finite.md, which uses the quantitative bounds in this construction.
