# A common scale for high dimension and rare communication

**Proposed synthesis.** An interval can be hard to cross efficiently for two different reasons. Each pair of vertices can have very little chance of sharing a channel, or the number of dimensions can make it difficult to return to a particular endpoint. In the longest-path problem, the two costs add *before* taking an inverse square. At the crossover, the result is smaller than either deficit considered alone.

## 1. The joint limit

Let $K$ be any proper convex cone of dimension $D\ge2$. Normalize the volume of the interval $(0,v)$ to one, and let $a$ be the normalized cap constant of speedlimit.md. For every strict pair of sites retain the forward link independently with probability $q\in(0,1]$. Let $c_q$ be the limiting expected length in vertices of the longest directed path divided by $n^{1/D}$ for $n$ uniform sites. In this limit $D,K,v,q$ are held fixed. Write
$$
   L=\log(1/q),\qquad J=L+\tfrac12 D\log D,
   \qquad U=\mathrm e\,a^{1/D}.
$$

**Theorem, conditional on the companion arguments.** Uniformly over the shapes, endpoints and retention probabilities,
$$
 \boxed{\displaystyle
   J^2 \log\frac{q^{1/D} U}{c_q}\ \longrightarrow\ \frac{\pi^2}{2}
       \qquad (D+L\to\infty).}                                \tag{1}
$$
In particular if $q=D^{-\alpha D}$ with fixed $\alpha\ge0$, the deficit after removing the explicit factor $q^{1/D}$ is asymptotically $1/(1+2\alpha)^2$ times its value at $q=1$. A smaller relative deficit here is entirely compatible with a much shorter path in absolute units.

The case $D\to\infty$, $L\le D^6$ is proved below by extending both parts of speedlimit.md. The complementary range $L\ge D^6$, including every fixed dimension in the small-$q$ limit, uses weaklimit.md, where $J/L\to1$ in that range. Both papers are part of the proof. Mallein and Ramassamy established the constant $\pi^2/2$ for the one-dimensional ordered random graph [1]. The new target here involves higher-dimensional cone geometry and a joint limit.

**Consequence for minimum waiting.** For all sufficiently large $D$ and **every** $0<q\le1$, among homogeneous cones with their own unit-volume intervals, the Lorentz cone uniquely minimizes $c_q$ and the orthant uniquely maximizes it, up to linear equivalence. Indeed the gaps in $\log U$ are at least a fixed positive constant divided by $D$ by Section 7 of waiting.md, whereas the deficit in (1) is uniformly $o(1/D)$. At each fixed $D\ge3$ the same comparison holds simultaneously for all sufficiently small $q$ by the same gap argument. The result compares limiting expectations. Finite deadlines still require separate analysis.

## 2. Rooting and normalization

Write $p(x)$ for the tilted density in speedlimit.md, $\lambda_0=\mathrm e^{-D}/a$ and $\ell$ for the minimizing level functional. At intensity $\lambda_0/q$ the limiting number of path vertices per unit level, in expectation, is
$$
                   v_q=(\lambda_0/q)^{1/D}c_q.
$$
Here and below a path may start at an extra root, whose first edge is also independently marked with probability $q$. The expectation limit follows from the rooted argument in Section 8 of bonds.md. More explicitly, select a longest path before exposing any root marks. Skipping its initial vertices until the first success loses at most $1/q$ vertices in expectation. Rooted expectations are superadditive along $v$ because the previous successful endpoint precedes the next slab and has unused marks to that slab. The unmarked first moment bounds their growth linearly at infinity. Poissonization and its inverse use monotonicity by restriction of marks, comparison to means $(1\pm\eta)n$, and exponential Poisson tails times the total count. This proves the asserted fixed-parameter limit. Rooted path length is uniformly integrable after division by the interval scale as that scale grows, by the exponential unmarked chain tail in waiting.md. No rate uniform in $q$ is necessary at this step.

For a rooted path of $k$ new points at intensity $\lambda_0 e^\tau/q$, the $k$ required marks cancel the $q^{-k}$ intensity factor. Thus the first moment is exactly (2) of speedlimit.md. Define $W_0=J/D$. Uniformly for $L\le D^6$,
$$
          \tfrac12\log D\le W_0\le 2D^5.
$$
The functional central limit theorem there holds for $W=(1\pm\epsilon)W_0$, with fixed $0<\epsilon<1$, on the same scale $DW^2$. Its proof needs only exponential sums at scale $D^2W^2$ and a vanishing mesh.

## 3. Counting endpoints when links are thinned

Use $W=(1+\epsilon)W_0$, $m=\lfloor TDW^2\rfloor$ and $\beta=D-u/W$ with $T,u$ large fixed constants. In the integral $M_m$ of speedlimit.md use intensity $\lambda_0/q$ and the probability of an actual marked $m$-edge connection from the root. Equations (3) and (4) apply to rooted paths by independence in disjoint slabs, also for the marks on the required edges. For the expectation version of (4), use the vanishing tail and uniform integrability just established.

In the first moment every step again cancels its mark. The only extra cost arises on omitting a whole segment of $h$ edges but retaining its endpoint. The factor in (5) now becomes
$$
                 q^{-1} e^{-\beta W}(C\sqrt m\log D)^D .
$$
The retained terminal site costs $q^{-1}$. There is no factor $q^{-h}$ because the other $h-1$ sites are never inserted. The logarithm of this bound, including $m^2$ choices of the segment, is at most
$$
        -\epsilon J +D\log W + O_{T,u,\epsilon}(D\log\log D+\log m).
$$
The remainder is $o(J)$ uniformly, since $W$ is proportional to $J/D\to\infty$ and $m$ grows at most polynomially in $D$. The discounted irregular-path estimate and the reflected Brownian bound of Section 2 of speedlimit.md are unchanged. This yields
$$
              \liminf J^2(-\log v_q)\ge\frac{\pi^2}{2(1+\epsilon)^2}.
$$

## 4. A confined path with shared edges

Use $W=(1-\epsilon)W_0$. Keep the event (8), $k\sim TDW^2(\log D)^2$, $P$, $a_0$, $\delta$, $L_0$ and $\tau=(\pi^2/2+2\zeta)/(DW^2)$ from Section 3 of speedlimit.md. Its confinement argument still gives (7). The extra factor $1/W$ for the terminal gamma density and the factor $1/k$ for a cyclic shift cost only $O(\log D)$ in the logarithm because $W,k$ are polynomially bounded. The short-increment failure estimate remains smaller than every $\exp[-C(\log D)^2]$ for fixed $C$. Choose the constant $b$ as there, enlarged if needed.

In the second moment, compare two paths from the same root. Suppose they share $h$ new sites and $s$ edges. Each shared site costs a factor $q$ relative to (10) at the original intensity, and each shared edge refunds a factor $1/q$. The net factor is **exactly** $q^{h-s}$. Each singleton step between consecutive common positions, including the root, is a shared edge. By the single-step bounds a singleton on one side must be a singleton on both. Hence $h-s$ equals the number of nonsingleton matches. The identical-path and common-prefix bounds are unchanged. Every short nonsingleton has the same exponential upper bound as before, and each long one has the bound
$$
 q(C e^W L_0^{-1/2})^D
 \le \exp\{-\epsilon J+O(D\log\log D)\}.
$$
Thus the relative variance decreases faster than every inverse power of $D$ by the same count of rank lists, since $k$ is at most polynomial. The $e^{-\zeta k/(DW^2)}$ term does so as well.

For concatenation, distinguish the origin used to define the next slab from the actual last vertex. Advance the origin along $v$ to the next boundary, keeping the last success as the emitting vertex. Its links to new eligible sites are unexposed Bernoulli marks. Eligibility measured from the new origin implies eligibility from the last success. A failure leaves the emitter unchanged. These instructions give independent displacements and rewards with the same law at each slab. The size-biased mean displacement argument is unchanged because marks are independent of all positions. The relative loss from the spare $1/D$ in the slab width is $O(1/(Dk))=o(J^{-2})$. All variance and drift errors can be made $o(J^{-2})$ since $J$ is polynomially bounded. The lower construction therefore gives
$$
      \limsup J^2(-\log v_q)\le\frac{\pi^2/2+2\zeta}{(1-\epsilon)^2}.
$$
Let $\epsilon$ and $\zeta$ tend to zero. This proves the first range, completing (1) with the companion result. The order of limits matters. For example, at $q=1/n$ the raw path statistic has a different law discussed in bonds.md.

[1] B. Mallein and S. Ramassamy, [Barak–Erdős graphs and the infinite-bin model](https://arxiv.org/abs/1610.04043).
