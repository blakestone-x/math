# Joint classification of offline deficits and their empirical limit laws

For fixed iid sizes regularly varying at zero, the average deficit of smallest-first packing from its expected-budget bound converges to a universal constant. This does not force the deficit sequence, or even its empirical distribution over horizons, to converge. We determine all possible **pairs** consisting of the cluster interval of the deficits and the full weak cluster family of their empirical distributions. The characterization holds even for CDF errors exceeding the relative square-root scale by an arbitrarily slowly diverging allowance.

## 1. Statement

Take capacity one, unit reward and $n$ iid positive sizes with a fixed CDF $F$. Absence at $+\infty$ is allowed and never selected. Suppose $F(t)>0$ for each $t>0$ and
$$
               F(tx)/F(t)\to x^d \quad(t\downarrow0,\ x>0),
                    \qquad d>0 .
$$
Write $P_n$ for the maximum number that fit with hindsight, and
$$
 H_n=\sup\{n\mathbb E b(W):0\le b\le1,\;n\mathbb E[W b(W)]\le1\},
 \quad \Delta_n=H_n-\mathbb E P_n,\quad
 \pi_N=\frac1N\sum_{n=1}^N\delta_{\Delta_n}.
$$
Selection probabilities $b$ are measurable, absent offers contribute zero, and the expected-budget bound splits boundary atoms as needed. The values $\Delta_n$ are deterministic: $\pi_N$ averages over **integer horizons**, not random realizations of an instance.

Set
$$
       a_0=\frac d{d+1},\qquad \gamma=\frac1{d+1},\qquad
       a=\frac\gamma2,\qquad c=\frac{d+1}{d+2},\qquad
       C_d=\frac12+\frac{c\gamma}{2}=\frac12+\frac1{2(d+2)} .
$$
Use the compactified half-line $[0,\infty]$ for the subsequential limits of $\Delta_n$, so that an unbounded subsequence may contribute $+\infty$. In contrast the $\pi_N$ are probability measures on **finite** $[0,\infty)$, with ordinary weak convergence against bounded continuous functions.

**Theorem.** A pair $(I,\mathcal K)$ occurs as the full set of subsequential limits of $\Delta_n$ and the full set of weak subsequential limits of $\pi_N$, respectively, if and only if:

1. $I=[l,u]$ in $[0,\infty]$, with $1/2\le l\le C_d\le u\le\infty$.
2. $\mathcal K$ is a nonempty compact connected subset of the space of probability measures on $[0,\infty)$ with its weak topology. Every $\rho\in\mathcal K$ is supported on $I\cap[0,\infty)$.
3. For every $\rho\in\mathcal K$,
   $$
             \int x\,d\rho(x)\le C_d,
       \qquad \text{with equality required if }u<\infty .              \tag{1}
   $$

For any prescribed positive function $\ell(x)\to\infty$ as $x\to\infty$, no monotonicity needed, each allowable pair has realizations satisfying
$$
                   F(t)=t^d\big(1+O(\sqrt t\,\ell(1/t))\big),
                   \qquad F(t)\sim t^d .                               \tag{2}
$$
These realizations can be made independently with a strictly positive $C^\infty$ density on $(0,\infty)$ (continuous by zero at zero for $d>1$), with a purely atomic law, and with an atomless singular law giving positive mass to every open subinterval of $(0,\infty)$. The examples may also satisfy the following simultaneously for every fixed $0\le p<q<\infty$: the empirical law over $pN<n\le qN$, normalized by the number of such integers, has weak distance tending to zero from $\pi_N$.

In particular, a single probability law $\rho$ on $[1/2,\infty)$ is a possible ordinary weak limit of $\pi_N$ exactly when its mean is at most $C_d$: take $I=[1/2,\infty]$ and $\mathcal K=\{\rho\}$. A strict inequality means that a positive part of the mean is lost in passage to the weak limit, not that the Cesàro limit changes. For the fractional packing deficit replace the baseline $1/2$ by zero and $C_d$ by $c\gamma/2$, equivalently translate the cluster data down by $1/2$.

## 2. Inputs and necessity

We use the [Gaussian price formula, Theorem A](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/theorem.md) and [the horizon average, Theorem B](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/averages.md). Theorem A gives $\Delta_n\ge1/2-o(1)$ and says that the mean difference between the fractional and integral counts tends to $1/2$. Theorem B gives $\int x\,d\pi_N\to C_d$.

The changes between consecutive deficits tend to zero. Indeed both $H_n$ and $\mathbb E P_n$ are nondecreasing. Using the $(n+1)$-offer expected-budget rule on $n$ offers preserves feasibility and retains the fraction $n/(n+1)$ of its expected reward. Deleting a uniformly random offer from an optimal hindsight packing also retains this fraction in expectation, and the remaining sample has the $n$-offer law. Consequently
$$
               |\Delta_{n+1}-\Delta_n|\le\frac{H_{n+1}}{n+1}\to0 .
$$
For the limit note $H_k/k\le F(t)+1/(kt)$ for every $t>0$ by bounding the count of selected sizes above $t$ by their cost divided by $t$; let $k\to\infty$ and then $t\downarrow0$. Thus the cluster set is the whole interval from the liminf to the limsup, since every strict intermediate level is crossed with vanishing overshoot. It contains $C_d$ by the mean limit.

On probabilities use the bounded-Lipschitz distance
$$
 d_{\rm BL}(\rho,\sigma)=
       \sup_{\|f\|_\infty\le1,\ \operatorname{Lip}(f)\le1}
                     \left|\int f\,d(\rho-\sigma)\right|,
$$
which metrizes weak convergence here. This follows, for example, by tight truncation and finite uniform nets on compact intervals for the test class in one direction, and Lipschitz approximation of indicators of continuity half-lines in the other. Bounded first moments give tightness of the $\pi_N$ by Markov's inequality; in particular no mass escapes to the point at infinity even when the means lose mass. Tightness gives relative weak compactness, also directly by diagonal extraction of distribution functions on rational arguments followed by right-continuous extension. Since $d_{\rm BL}(\pi_{N+1},\pi_N)\le2/(N+1)$, the cluster family is compact, nonempty and connected. In detail, a separation into two disjoint nonempty compact pieces would force visits to both of two fixed positively separated neighborhoods infinitely often. The sequence is eventually in their union by relative compactness and cannot jump between them.

Every finite point outside $I$ has a neighborhood eventually missed by $\Delta_n$, giving the support restriction. Testing with $x\wedge M$ and sending $M\to\infty$ gives (1). When $u<\infty$ the sequence is bounded, so no truncation is necessary on its range. This proves necessity.

## 3. A slowly changing itinerary and exact-mean cycles

For the converse suppose 1–3 hold. Transform from counts to nonnegative slopes by
$$
                 x\longmapsto \frac{2(x-1/2)}c .
$$
The interval becomes $[A,B]$ with $0\le A\le\gamma\le B\le\infty$, and the transformed compact connected family $\mathcal K'$ consists of probabilities of mean at most $\gamma$, with equality if $B<\infty$. This affine transformation on the support and its inverse preserve weak convergence.

Choose $\rho_j\in\mathcal K'$ whose cluster set equals $\mathcal K'$ and with
$$
                           d_{\rm BL}(\rho_j,\rho_{j+1})\to0.            \tag{3}
$$
For every $\epsilon>0$ any two points of the family are connected within it by a finite chain of jumps shorter than $\epsilon$: the equivalence classes of being so connected are relatively open, hence there is only one. In successive stages visit a finite $1/k$-net by such chains with $\epsilon=1/k$, starting from the previous endpoint and repeating at least one point if needed. This proves the assertion without assuming path connectedness.

We need positive smooth profiles on unit cycles with **exact mean $\gamma$** and empirical values close to $\rho_j$. We give the construction uniformly in the target. For each large integer $R$ and any $\rho\in\mathcal K'$, there is a smooth $1$-periodic function $L_{\rho,R}$ such that:

* It equals $\gamma$ near the ends of $[0,1]$, and its integral over one period is $\gamma$.
* It is between $\gamma/(2R)$ and $C R$, with derivative at most $C R^9$ in absolute value.
* Its law for a uniform argument on $[0,1]$ has $d_{\rm BL}$ distance $O(1/R)$ to $\rho$.
* Its values lie above $A-O(1/R)$ and, if $B<\infty$, below $B+O(1/R)$. Two constant plateaux of length at least $1/(3R^3)$ have values tending respectively to $A$ and $B$ as $R\to\infty$, with the upper plateau value tending to infinity if $B=\infty$.

Here and below constants may depend on the fixed $d,I$ but not on the chosen target or stage.

**Construction of one cycle.** For $B<\infty$ represent a random variable of law $\rho$ by its conditional means in bins of width $1/R$. This preserves mean and moves it by at most $1/R$. For $B=\infty$, first clip at $R/2$. This changes the bounded-Lipschitz law by at most $2\Pr(Y>R/2)\le4\gamma/R$ for $Y$ of law $\rho$. Bin as above, giving mean $m\le\gamma$. Mix this finite law with a point at $R$ with mixing weight
$$
                            \frac{\gamma-m}{R-m}=O(1/R).
$$
The restored mean is exactly $\gamma$, regardless of the amount lost in the weak limit. In either case there are $O(R^2)$ values.

Insert two extra values $A$ and $B_R$ ($B_R=B$ when finite and $B_R=R$ otherwise), each with weight $R^{-3}$, multiplying the preceding weights by $1-2R^{-3}$. The mean changes by some $e=O(R^{-2})$. Move every value $y$ to
$$
                        (1-1/R)y+\gamma/R-(1-1/R)e .
$$
This restores mean $\gamma$, guarantees the lower bound $\gamma/(2R)$ for large $R$, and costs $O(1/R)$ in bounded-Lipschitz distance by the bounded first moment before the move. The inserted values give the desired endpoints up to $O(1/R)$ for finite endpoints; the infinite endpoint is represented by $R-1+O(1/R)$.

Use intervals of lengths proportional to these weights as a piecewise constant profile, reserving length $R^{-3}$ at each end for the constant $\gamma$ and scaling all other lengths by $1-2R^{-3}$. Finally convolve periodically with a smooth nonnegative probability kernel of radius $R^{-8}$ obtained by rescaling a fixed kernel. This preserves the mean and pointwise range, leaves the two endpoint plateaux at least as long as claimed, and keeps constant neighborhoods at both ends of the period. It changes the values only in a set of length $O(R^2 R^{-8})$ around the cuts, even when some unreserved intervals are very short. Its derivative bound follows from an $O(R^8)$ derivative $L^1$ norm times the $O(R)$ value bound. This proves the cycle claims.

## 4. Choosing the resolution, then sampling at integer horizons

Write $X=\log n$ and use integer blocks $[j,j+1]$ for all sufficiently large $j$. Choose nondecreasing integers $R_j\to\infty$ with $R_j\le j$, $R_{j+1}\le R_j+1$ and
$$
                      R_j^{12}\le \inf_{x\ge e^{\gamma j/2}}\ell(x).
                                                                         \tag{4}
$$
This is possible because the right side is a nondecreasing minorant tending to infinity: start late enough and increase the integer by one whenever allowed. Choose
$$
                   M_j=\left\lfloor e^{a j}/R_j^{11}\right\rfloor .
$$
These positive integers tend to infinity and are asymptotic to the quantity inside the floor. On block $[j,j+1]$, concatenate $M_j$ identical copies of the cycle $L_{\rho_j,R_j}$, compressing the period to $1/M_j$. Denote the resulting function of $X$ by $L(X)$. It is smooth across all joins because it is constant $\gamma$ near each join. For $j=\lfloor X\rfloor$ it satisfies
$$
 \frac{\gamma}{2R_j}\le L(X)\le C R_j,\qquad
 |L'(X)|\le C e^{a j}/R_j^2,\qquad
 \left|\int_X^\infty(L(Y)-\gamma)\,dY\right|\le C R_j^{12}e^{-aX}.      \tag{5}
$$
The improper integral exists: each complete cycle integrates to zero after centering, and partial cycles at either endpoint cost at most $C R_j/M_j$ for the corresponding block. Note that $R_j^{12}e^{-aX}\to0$ regardless of the growth of the prescribed $\ell$.

**Discrete sampling.** Ignore finitely many early terms, or set them to $\gamma$. Then
$$
 d_{\rm BL}\left(\frac1N\sum_{n\le N}\delta_{L(\log n)},\
                        \rho_{\lfloor\log N\rfloor}\right)\longrightarrow0 .
                                                                         \tag{6}
$$
To see this, first replace the sum against a test in the bounded-Lipschitz unit ball by the integral with respect to $du$ over $1\le u\le N$, at argument $L(\log u)$. On $[n,n+1]$ the pointwise error is $O(n^{a-1})$ by (5) and the mean value theorem, uniformly over tests; the endpoint term costs $O(1)$ before division by $N$. Thus the normalized error tends to zero.

In $X=\log u$ the integral uses weight $e^X dX$. Across a full cycle in block $j$ the ratio of largest to smallest weight is $e^{1/M_j}$. Its normalized law is therefore within $O(1/M_j+1/R_j)$ of $\rho_j$, uniformly. The terminal partial cycle has relative weight $O(1/M_{\lfloor\log N\rfloor})$. For fixed $H>0$, the part below $\log N-H$ has relative weight at most $e^{-H}$, while the remaining full cycles use only a bounded number of adjacent block indices. Their targets all have distance $o(1)$ from $\rho_{\lfloor\log N\rfloor}$ by (3); a partial cycle at the new lower cut also has vanishing relative weight. Letting $H\to\infty$ proves (6). The same argument, or differencing prefix sums and using (3), applies for every fixed interval $pN<n\le qN$ in the statement. All sufficiently large integer indices occur as $\lfloor\log N\rfloor$, so (6) gives exactly $\mathcal K'$ as the weak cluster family.

The values $L(\log n)$ have liminf $A$ and limsup $B$, even if those endpoints are absent from every target's support. Indeed both inserted plateaux in block $j$ have log length at least $1/(3R_j^3 M_j)$, much larger than the mesh $O(e^{-j})$. Each is hit by an integer horizon for every sufficiently large $j$. The range restrictions in §3 exclude any additional endpoints. Also the adjacent sample changes tend to zero by (5), so the full cluster interval is $[A,B]$.

## 5. Encoding the cycles in a fixed size law

Put
$$
 h(X)=a_0^\gamma\exp\left\{\gamma X-
                     \int_X^\infty(L(Y)-\gamma)\,dY\right\}.
$$
Then $h'=Lh>0$, $h$ is smooth and for $j=\lfloor X\rfloor$, writing $\epsilon_X=R_j^{12}e^{-aX}$,
$$
 h(X)=a_0^\gamma e^{\gamma X}(1+O(\epsilon_X)),\qquad
 \sup_{|Y-X|\le 1}|h''(Y)|/h(X)=o(e^{aX}).                            \tag{7}
$$
For the derivative bound use $h''=(L^2+L')h$ and (5), with $R_j\to\infty$ and $R_j\le j$. For any fixed $\kappa>0$,
$$
              \int_X^\infty e^{-\kappa Y}\epsilon_Y\,dY
                    =O_\kappa(e^{-\kappa X}\epsilon_X),                \tag{8}
$$
since $R_{\lfloor Y\rfloor}\le R_j+1+Y-X$ for $Y\ge X$.

We construct a size law whose inverse weighted price is $g(v)=h(\log(1/v))$ for small $v$, or a sufficiently close monotone interpolant. Specifically let $G(X)$ be positive, nondecreasing and right continuous, with
$$
                      G(X)=h(X)+O(X e^{-\gamma X})                     \tag{9}
$$
on a late tail. Put $y(v)=1/G(\log(1/v))$ for $0<v\le v_0$ sufficiently small. Use the pushforward of $dv/y(v)$ under $y$ as a partial probability law. It has mass less than one for small $v_0$ because $1/y(v)\sim(a_0/v)^\gamma$ and $\gamma<1$. Its weighted first moment function is
$$
 m(t)=\mathbb E[W1_{\{W\le t\}}]=\operatorname{Leb}\{v\in(0,v_0]:y(v)\le t\},
$$
so $y$ is its exact generalized inverse: $y$ is nondecreasing and left continuous, which implies $m(y(v))\ge v$ and $m(t)<v$ for $t<y(v)$. Completing the law away from zero preserves these facts on a smaller tail.

For any such $G$ the CDF satisfies (2). Indeed write $1/t=a_0^\gamma e^{\gamma X}$. By (7) and (9), $G(X\pm D\epsilon_X)$ bracket $1/t$ strictly for a sufficiently large fixed $D$, since the error scales on neighboring blocks are comparable. The CDF is the integral of $e^{-Y}G(Y)$ over $Y$ for which $G(Y)\ge1/t$. Thus it lies between the two integrals from $X\pm D\epsilon_X$ to infinity. By (7)–(9),
$$
 F(t)=\frac{a_0^\gamma}{1-\gamma}e^{-(1-\gamma)X}(1+O(\epsilon_X))
                         = t^d(1+O(\epsilon_X)).
$$
For large $X$, $1/t\ge e^{\gamma j/2}$, and $e^{-aX}$ is a constant multiple of $\sqrt t$. Hence (4) implies (2). This argument covers atoms and missing intervals of sizes.

**Three choices of law.**

1. Use $G=h$. For $t=1/h(X)$ we have $m(t)=e^{-X}$ and
   $$
         f(t)=m'(t)/t=\frac{e^{-X}}{t^2L(X)}
                        \lesssim t^{d-1}\log(1/t)
   $$
   by (5), (7). This smooth positive density extends by zero continuously at zero if $d>1$. Retain it on a sufficiently small interval, cut off smoothly farther up and add a smooth positive tail overlapping the cutoff, zero near zero, with the mass needed to give total probability one.
2. Subdivide each $[j,j+1]$ into $\lceil e^{2\gamma j}\rceil$ equal cells. On each cell use its left endpoint value of $h$, including the left endpoint but excluding the right. This satisfies (9) because $h'=Lh=O(j e^{\gamma j})$ there. The pushforward is purely atomic. Add the missing mass at a point above the constructed tail.
3. On these same cells interpolate between the two endpoint values of $h$ using a fixed continuous strictly increasing singular homeomorphism of $[0,1]$, rescaled in both coordinates. One such homeomorphism is the CDF of a mixture of affine copies of the Cantor measure on every closed nondegenerate rational subinterval of $(0,1)$, with positive weights summing to one. This measure is atomless, carried by a countable union of null Cantor sets, and charges each open subinterval. The interpolation still obeys (9). Each cell map sends a set of full Lebesgue measure to a null set: for the homeomorphism $J$, $\operatorname{Leb}(J(E))=dJ(E)$ on Borel sets by checking intervals, so take the complement of a null carrier of $dJ$. The changes from rank to log rank and from price to size are bi-Lipschitz on each compact cell. Thus $y$ sends a full-measure set of ranks to a null set of sizes. The pushforward of $dv/y(v)$ is singular; it is atomless with full support on the size tail by continuity and strict increase. Complete above this tail by a similar countable Cantor mixture on all nondegenerate rational subintervals of the remaining open half-line, giving the desired full support.

## 6. Recovering the target with an absolute error

It remains to prove, for each law constructed in §5,
$$
                     \Delta_n=\frac12+\frac c2 L(\log n)+o(1),         \tag{10}
$$
with absolute error even on the high plateaux. Let $X=\log n$, $j=\lfloor X\rfloor$, $Q(v)=\int_0^v y(w)\,dw$, and $\sigma=\sqrt{nQ(1/n)-1/n}$. By (7)–(9),
$$
 \begin{aligned}
 nQ(1/n)&=e^X\int_X^\infty \frac{e^{-Y}}{G(Y)}\,dY
           =\frac{a_0^{-\gamma}}{1+\gamma}
                             e^{-\gamma X}(1+O(\epsilon_X)),\\
 \sigma^2 h(X)&= c+O(\epsilon_X+e^{-(1-\gamma)X}),\qquad
                             \sigma\asymp e^{-aX}.
 \end{aligned}                                                       \tag{11}
$$
The error in the second line times $L(X)$ tends to zero by (5). The Gaussian price formula of Theorem A gives, with $\bar\Phi$ the standard normal upper tail,
$$
 \Delta_n=\frac12+\sigma\int_0^{1/(2\sigma)}\bar\Phi(r)
       [G(X-\log(1-\sigma r))-G(X-\log(1+\sigma r))]\,dr+o(1).
$$
The use of $\sigma$ for the **actual** law, even with atoms, avoids imposing any smoothness on the interpolant $G$. We may replace $G$ by $h$ inside the integral at cost $o(1)$ by (9), since both arguments are within one of $X$ and $\bar\Phi$ is integrable.

On this range $-\log(1\pm\sigma r)=\mp\sigma r+O(\sigma^2r^2)$. The difference of the two $h$ terms is
$$
      2\sigma r L(X)h(X)+
            O\left(\sigma^2r^2
              \left[|h'(X)|+\sup_{|Y-X|\le1}|h''(Y)|\right]\right).
$$
Its integrated error after the outer multiplier is
$O(\sigma^3 h(X))\,o(e^{aX})=o(1)$ by (5), (7), (11) and the finite Gaussian tail moments. Extending the leading term's integral to infinity costs $o(1)$ since $L(X)=O(X)$ and $\sigma$ decays exponentially in $X$. Now $\int_0^\infty r\bar\Phi(r)\,dr=1/4$, giving (10) by (11).

Finally an additive $o(1)$ error preserves the full cluster interval, and its effect on the empirical laws tends to zero in bounded-Lipschitz distance by averaging truncated absolute differences. Equations (6) and (10), followed by the inverse affine transformation, give **exactly** $(I,\mathcal K)$, together with the asserted simultaneous fixed-proportion block property. This proves sufficiency and completes the classification.

## 7. Scope and reproducibility

The only research inputs to this proof are Theorems A and B linked in §2. Neither a critical-remainder representation nor a sampling theorem is needed. Compact connected families of empirical limit measures are familiar in other settings; for instance compare [Gelfert–Kwietniak, Theorem 1.1(10)](https://arxiv.org/pdf/1404.0456#page=3) on generic points under dynamical hypotheses. Here each entire sequence must come from **one size law**, with the first-moment constraint, the prescribed interval of count limits and the near-critical tail remainder all imposed simultaneously. The unrestricted allowance $\ell(x)\to\infty$ in (2) should not be replaced by a fixed constant in the whole theorem: the [critical upper bound, Theorem C](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/examples.md) already excludes $u=\infty$ at a bounded square-root remainder.

For the offline benchmark see [Arlotto–Xie, §9 after (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21); for earlier smallest-fit studies see [Boshuizen–Kertz](https://doi.org/10.1239/aap/1029954272). This is not an online-policy claim. Searches through 2026-12-13 included smallest-fit asymptotics, order-statistic sums, empirical cluster families, regular variation and stochastic knapsack; access to some older sources was partial. No priority claim.

Run the accompanying Python checker with assertions enabled and compare its text replay. It tests finite identities and representative constructions; it does not verify distributional limits, smoothness or singularity.
