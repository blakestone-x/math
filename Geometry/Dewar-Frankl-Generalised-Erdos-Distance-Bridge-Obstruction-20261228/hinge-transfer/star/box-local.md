# Localizing the pinned problem to small residue classes

**Conditional research note.** All section numbers above 10 refer to [Liam Price, version 1](https://hexagonmath.org/pdf/2612.03581v1). We assume his box estimates in §§23.1, 26 and 27.1. We do not need his distinct distance conclusion or his box iteration for the localization itself. A separate input to the polynomial bound below is [Youran Zou, *Pinned distances in the plane with a polylogarithmic loss*, v1, Corollary 1.2](https://www.proofforum.org/abs/PF:2026.000053). Both inputs are unverified here. We identify the point at which the second is used.

Let $P$ consist of $n$ points in a box of parameter $T$ as in Price's Definition 1.2. Write $d=[K:\mathbb Q]\le(\log T)^3$, $L=\log(2n)$, and assume $T$ sufficiently large and $T^{120}\le\sqrt L$. The box has fractional ideal $\mathfrak a$, radii $R_\sigma$, and integers $1\le m_x\le e^T$ clearing the individual points into $\mathfrak a$. Write $\tau$ for complex conjugation. For a nonzero displacement $v$ of two points set
$$
 I(v)=(v)\mathfrak a^{-1}.
$$
This is a fractional ideal with nonnegative orders over rational primes $p>e^T$. For $Y=T^{110}$ let $J(v)$ be the integral ideal retaining the orders of $I(v)$ at precisely the primes over $\log p>Y$, with zero orders elsewhere. Write $D_x(A)$ for the number of positive distances from $x$ to $A$.

## 1. Many complete classes with a fixed large ideal

Put $X=T^{100}$ and use the high test of §27 at $X$, with product $\omega$, one avoided side per exchanged pair of degree-one ideals for $X<\log p\le\theta L$. Here $\theta$ is Price's fixed small absolute constant. In the subrange $X<\log p\le Y$ additionally avoid **all** remaining degree-one ideals, including self-conjugate ones. This is allowed by §§26.3–26.4 using the degree-one ideals as singletons. The new product $\omega'$ satisfies
$$
 \omega'\gg \omega X/Y =\omega T^{-10}
$$
by (23.1) over the whole band, with a negligible sum of squared reciprocals.

For any fixed $b>0$ and any subset $A\subseteq P$ of size $m\ge n T^{-b}$, there are $\gg \omega T^{-10}m^2$ ordered nonzero pairs in $A$ passing the strengthened test and avoiding the §27.1 exclusions of the original test. Indeed use (26.5) with minimum log prime $X$ on $A^2$. The exclusions cost $O(\omega e^{-T}n^2)$ globally and the diagonal costs at most $n$. Constants in the threshold can depend on $b$. In particular all higher-degree hits above $X$ of log ideal norm at most $\theta L$ are excluded. Since $dY<\theta L$ for large $n$, no prime above $X<\log p\le Y$ occurs at positive order.

For each such displacement $v$,
$$
                       \log N J(v) \ge L-T^{106}.                \tag{1}
$$
In fact $\prod_\sigma R_\sigma/N\mathfrak a\ge n\exp(-O(dT+d\log(2d)))$ by §26.1. The surviving archimedean lower bounds $|\sigma v|\ge e^{-T^3} R_\sigma$ give $\log N I(v)\ge L-O(dT^3+d\log(2d))$. Clearing by $m_xm_y$ only increases the norm, changes no factors above $X$ and costs at most $T^{105}$ in total log norm on the small-prime side by (27.3). This proves (1).

For each ideal $J$ occurring here, partition $A$ by congruence modulo $\mathfrak a J$ **at the places dividing $J$**. All point denominators are units at these places. Every two distinct members of one class have nonzero difference $w$ with $J\mid J(w)$. In fact
$$
                              J(w)=J.                           \tag{2}
$$
For any such difference the integral ideal $I(m_xm_y w)$ has log norm at most $L+O(dT+d)$ by the box upper bounds. Every additional prime factor of $J(w)$ would cost more than $Y$, impossible by (1). This is why the gap in the sieve was imposed. No exclusions on the new pair are required.

Every class $B$ in this partition has
$$
                         |B|\le \exp(T^{111}).                   \tag{3}
$$
Separate the at most $e^T$ individual denominators. Within a fixed denominator $m_0$, multiplying by $m_0$ puts the class in one coset of $\mathfrak a J$, in the box of radii $m_0R_\sigma$. Use the packing estimate (26.1) and (1), then sum over denominators.

For a fixed squared length $v\tau v$ the product $I(v)\tau I(v)$ is fixed. Each occurring $J$ has the same corresponding product $J\tau J$, restricted to the high places. From $Y$ up to log ideal norm $\theta L$ the allocations are forced by the original avoidance test and the higher-degree exclusion on **one witness** for $J$. Orders at self-conjugate primes are fixed. At greater log ideal norm, the product $J\tau J$ has at most $4/\theta$ prime factors with multiplicity by the box upper bounds. Thus the number of different such ideals per squared length is at most $2^{4/\theta}$, just as in §27.2. This applies even when the pair counted inside $B$ was not one of the original witnesses, by (2).

## 2. A small-scale reduction and a pin bound

Let
$$
 \Phi(M)=\inf_{2\le |B|\le M,\ B\subset\mathbb R^2}
      \frac{\sum_{x\in B}D_x(B)}{|B|(|B|-1)}.
$$
From §1,
$$
 \boxed{\displaystyle
 \sum_{x\in A}D_x(A)\gg m^2\omega T^{-10}\Phi(\exp(T^{111})).
 }                                                               \tag{4}
$$
Indeed sum over all the nontrivial classes $B$ for the occurring ideals. The sum of $|B|(|B|-1)$ is at least the number of retained ordered pairs. The sum of the pin counts incurs multiplicity at most $2^{4/\theta}$ because, for a given pin and length, the ideal has boundedly many choices and each ideal gives one class at the pin. This argument compares the whole small planar set $B$ to the whole set $A$. It requires no pinned bound on a prescribed family of segments.

Suppose now the polylogarithmic pin estimate cited above holds, in the form $\Phi(M)\gg(\log(2M))^{-C_{\rm p}}$ with some fixed $C_{\rm p}>0$. No numerical knowledge of that exponent is needed. Put $B_0=11+111C_{\rm p}$. Equations (4) and (26.6) give
$$
                \sum_{x\in A}D_x(A)\gg m^2\omega T^{-B_0}
                         \gg \frac{m^2}{\sqrt L T^{B_0}} .       \tag{5}
$$
In particular for every $W\subset P$ of size at least $n/2$, all but at most $n/T+1$ points $x$ of $W$ satisfy
$$
                        D_x(W)\ge n\omega T^{-B_0-2}.            \tag{6}
$$
Otherwise apply (5) to a set of $\lceil n/T\rceil$ bad pins with $b=1$, using $D_x(W)\ge D_x(A)$ there. The same proof replaces $1$ in the fraction exponent by any fixed $b$ at the cost of replacing $B_0+2$ by $B_0+b+1$. The loss depending on $T$ is substantial. Equation (5) alone is not the sharp pinned conjecture in growing boxes.

## 3. Application to a fixed graph before the box improvement

Fix a connected simple graph $G$ with $v$ vertices and $k\ge1$ bridges. Contract each component of the graph after deleting its bridges and restore the bridges, obtaining a tree. Assume a set $P$ of size $N$ is in the box and has at most $C N^{v-1}/\log(2N)^{k/2}$ injective edge-length records. We use the [dense drawing estimate](../../beyond-bridgeless/dense.pdf) for each bridgeless component, including for every possible incoming attachment. A singleton contributes one empty record.

At the outset choose $P_0\subset P$ of size at least $0.9N$ so the following holds. For each component of order $w$ and each possible specified attachment at a point $x\in P_0$, there are $\gg N^{w-1}$ different records with every other attachment in any prescribed pool of at least $N/4$ points of $P$ and all other vertices in $P$, even avoiding boundedly many points. Indeed choose the loss in the dense estimate sufficiently small, so by averaging all but an arbitrarily small fixed fraction of roots lose fewer than $4^{-v}N^{w-1}/2$ assignments. A prescribed pool retains at least $4^{-v}N^{w-1}$ assignments before checking the retained family, apart from the bounded forbidden positions and coincidences costing $O_G(N^{w-2})$ when $w>1$. Use the bounded multiplicity at the specified root and intersect the finitely many good sets. No losses from this step are incurred again during the iteration.

Take a working set $Q\subseteq P_0$ of size $n\ge N/2$ with the current box parameter $T$, and apply similarities to the ambient set as well. Write $L=\log(2n)$ and take $\omega$ for $Q$. Construct
$$
                    Q=V_0\supset V_1\supset\cdots\supset V_k
$$
by successively retaining points satisfying (6) into the preceding set. This loses $O_k(n/T)$ points and keeps all pools above $N/4$. For every distinct length in $V_k$ fix one witness and put it on one specified bridge. Draw its two adjacent components with remaining attachments in $V_k$. Each further bridge can be drawn with $\gg n\omega T^{-B_0-2}$ distinct lengths from its current pin to the preceding pool, avoiding occupied positions. Draw the new component from that endpoint with the other attachments in that preceding pool. Decrease the pool index by one at each step, keeping all still needed pins in the current pool. For each local record choose one placement. Distinct choices differ on labeled coordinates. If $D(V_k)$ denotes the ordinary number of distances, then
$$
 D(V_k)n^{v-1-k}(n\omega T^{-B_0-2})^{k-1}
              \ll_G C n^{v-1} L^{-k/2}.
$$
Thus, for $B_1=k(B_0+3)+10$ and all sufficiently large $T$,
$$
                   D(V_k)\le n T^{B_1-1}/\sqrt L.              \tag{7}
$$
Relabel the size and double the parameter for the volume. Equation (7) persists with exponent $B_1$. This bound applies to one fixed intersection of good pins and does not refer to any later sieve choice.

## 4. Parameters in §§27–31

Use a fixed integer $G_0\ge10^8(B_1+k+1)$, $\delta=10^{-6}/G_0$, $S=T^{G_0}$ and $H=T^{10}$. Start on a positive fraction in a box of parameter at most $(\log(2N))^{\delta/2}$, enlarging by a fixed factor if necessary. Throughout the decreasing iteration, including the internal doubling for volume in §3, we can maintain $T\le L^\delta$. The fixed constants and starting threshold may depend on $C_{\rm p}$. The [scale check](../../branching-and-pins/scale.md) applies with $G_0$ in place of its numerical exponent and the following changes to the ordinary distance input.

* Apply (27.1) afresh on the set in (7) with the relabeled parameters. Now $\omega\ll T^{B_1+116}/\sqrt L$, so $\mu\ge\log L-(2B_1+240)\log T$ for sufficiently large $T$. At $Y=T^{1000}$, (23.1) thus gives $\log L-(2B_1+1300)\log T\le\mu_*\le\log L+O(1)$ in place of (28.2).
* A line has at most $1+D(V_k)\ll n L^{-0.49}$ points in the new units. The Szemerédi–Trotter sum above $L^{0.17}$ is therefore $O(n^2L^{-0.17})$. The relative cost of the line cutoff in §28.1 is still $o(1)$ by $\rho\ge S^{-0.02}$ and $-0.17+1/2-0.495\log 2<-0.013$. One can use the upper bound on $\mu_*$ in this relative cost. For the small motions of §28.7 one also uses the upper bound since $1.5-2\cdot0.495\log 2>0$. In §§28.2–28.6 the weights and sparse-domain estimates use the actual $\mu_*$ and the reciprocal sum estimate, without changing the exponents.
* In the last Cauchy–Schwarz step of §28.7 the extra $T^{B_1}$ from (7) gives
  $$
     \rho^2\ll T^{2B_1+650}
           (\eta^{1/5}+e^{-T^3}+L^{-0.015}).
  $$
  This excludes $\eta\le S^{-0.60}$ since $\rho^2\ge S^{-0.04}$ and $T^{2B_1+650}\le S^{0.001}$. The original $1/5$ power here suffices.
* Follow the scale check through §29 and §§30.1–30.2. In §30.3 the displacement count is at most $n\omega T^{B_1}\exp(T^{\xi/20})\ll n\omega\exp(T^{\xi/10})$ by using the previous lists with $\xi/2$, since $\omega\gg1/\sqrt L$. Both common-neighbor steps work as stated. Follow the relabeling and progression argument of §31, which uses the small difference set from §30.3. In §32 the upper bound on the number of distances will no longer be needed.

This supplies the rectangle and small-doubling stages for **any** fixed bridge tree under the graph hypothesis and cited inputs. The box-improvement step at §32 remains separate. In particular (7) alone does not give Price's sharp inverse statement, since the constant in his distance hypothesis there cannot be allowed to grow as an arbitrary power of $T$.
