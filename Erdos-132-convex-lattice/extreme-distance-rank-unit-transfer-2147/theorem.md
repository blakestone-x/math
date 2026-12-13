# Extreme distance ranks transfer to smaller unit-distance problems

For $n$ distinct sites in the Euclidean plane, let $d$ be the $k$th **distinct** positive distance from either end of the sorted list. Let $\mu(d)$ count unordered pairs at that distance, and put $L=\min(n,k\log_2(2k))$.

**Single-rank theorem.** Write $U(v)$ for the maximum number of unordered unit pairs among at most $v$ planar sites. Then
$$
                 \mu(d)\ll \frac{n}{L}\,U(2\lceil L\rceil)
                         \ll n L^{1/3}.                           \tag{1}
$$
In particular the dependence on rank is sublinear, with no convexity hypothesis. The first inequality transfers any bound $U(v)=O(v^{1+\alpha})$ to $\mu(d)=O(n L^\alpha)$ for $\alpha\ge0$. It does not assert any new estimate for $U$; the unconditional second inequality uses only the classical crossing argument.

The proof reduces an entire tail graph to small **ambient** rectangles. These need not be complete subgraphs of the tail. A separate complete-bipartite estimate is used earlier, to control degrees.

## 1. The two-side theorem

Let $A,B\subset\mathbb R^2$ have sizes $1\le m\le n$ respectively; overlap is allowed. Count ordered pairs in $A\times B$, always excluding zero distance. Choose $a>0$ and **one** tail condition:
$$
                   |x-y|\ge a \qquad\text{or}\qquad 0<|x-y|\le a.
$$
Suppose at most $k\ge1$ distinct positive lengths occur in this tail of the **cross table**; no internal distance of either side is needed. Let $T$ count all its pairs and $I_d$ count those of one length $d$ in it. Define
$$
 \rho=n/m,\qquad
 K=\begin{cases}k,&\rho\ge k,\\ k\log_2(2k),&\rho<k,\end{cases}
 \qquad
 L=\min(\sqrt{mn},K),\quad M=\frac{\sqrt{mn}}{L},\quad
 h=\frac mM,\quad w=\frac nM.
$$
Thus $M\ge1$, $h\le w$, $hw=L^2$; these are real parameters. Write $V(p,q)$ for the maximum number of unit cross pairs between **disjoint** planar sets of sizes at most $p,q$, respectively. Then
$$
                T\ll n+\sqrt{mn}\,K,                             \tag{2}
$$

$$
         I_d\ll M V(\lceil h\rceil,\lceil w\rceil)
                  \ll n+\sqrt{mn}\,L^{1/3}.                       \tag{3}
$$
All implied constants are absolute. Estimate (3) concerns **one** label, not a sum over the tail. For (1) take $A=B$ equal to the given set and $a=d$. Now $m=n$, $K=k\log_2(2k)$ also at $k=1$, $h=w=L$, $I_d=2\mu(d)$ and $V(\lceil L\rceil,\lceil L\rceil)\le U(2\lceil L\rceil)$.

It suffices throughout to prove the claims for disjoint subsets $A'\subseteq A$, $B'\subseteq B$, using the original size bounds $m,n$ and the original parameters, not recalculating them. Indeed, independently color each distinct site of $A\cup B$ red or blue with equal probabilities, and retain red members of $A$ and blue members of $B$. Every ordered pair at positive distance survives with probability $1/4$, even when both endpoints belong to the intersection. Taking expectations costs only a factor four.

## 2. The tail estimate, including unequal sides

We first prove a hereditary form of (2). For disjoint subsets of sizes at most $\lambda m,\lambda n$ with $0<\lambda\le1$, the number of their tail pairs is
$$
                         O\big(\lambda(n+\sqrt{mn}\,K)\big).          \tag{4}
$$

**Complete rectangles.** By [Mathialagan, Theorems 1.3 and 1.4](https://arxiv.org/pdf/1912.01883#page=2), two disjoint sets of sizes $2\le u\le v$ determine $\gg\sqrt{uv}/\log(2v)$ cross distances, and $\gg\sqrt{uv}$ if $u\le v^{1/3}$. If all pairs are in the tail, then $v\le2k^2$: fix two sites on the other side, assign one of $k$ radii at each, and intersect the two circles. Hence for absolute $C_0$,
$$
             uv\le C_0(k\log_2(2k))^2,
       \qquad uv\le C_0k^2\quad\text{if }u\le v^{1/3}.              \tag{5}
$$

**Incidences and distinct copies.** Choose $a'$ slightly below $a$ for the upper tail, slightly above $a$ for the lower tail, preserving the entire finite incidence table and removing equality. This is possible since the sides are disjoint. Lift each first-side point to $(x,|x|^2)$; the second-side site $y$ gives the halfspace above or below
$$
                     z=2y\cdot x+(a')^2-|y|^2
$$
respectively. All signs are strict. Fix absolute constants $B_0\ge2$ with $B_0^2>C_0$ and then $A_0\ge1$ sufficiently large as specified below. Set
$$
                 R=\lceil A_0\rho\rceil,\qquad
                 z_0=\left\lceil B_0(R+K\sqrt R)\right\rceil .
$$
Replace each lifted first-side point by $R$ distinct points in a small open ball with all halfspace signs unchanged. The balls may be chosen disjoint. This multiplies the number of incidences by exactly $R$. The copies are used **only** in three-dimensional incidence counting.

A $K_{z_0,z_0}$ in the expanded graph would yield an original all-tail rectangle of sizes
$$
                    u=\lceil z_0/R\rceil,\qquad v=z_0,
$$
by retaining that many distinct original first-side sites and all its second-side sites. Here $2\le u\le v$ and $uv\ge z_0^2/R\ge B_0^2 K^2$. This contradicts (5) immediately for $\rho<k$. When $\rho\ge k$ we have $K=k$ and $R\ge A_0 k$, so
$$
       \frac{z_0}{R^{3/2}}
       \le \frac{B_0}{\sqrt{A_0}}+\frac{B_0}{A_0}
                                       +\frac1{A_0^{3/2}}\le 2^{-3/2}
$$
by the choice of $A_0$. Consequently $u\le2z_0/R\le z_0^{1/3}$ and the second part of (5) applies. In particular no distinct-distance theorem was applied to duplicated sites.

By [Chan and Har-Peled, Lemma 3.12](https://sarielhp.org/research/papers/22/klan/klan.pdf#page=8), a $K_{z_0,z_0}$-free graph of points and halfspaces in three dimensions has incidence count $O(z_0(\#\text{points}+\#\text{halfspaces}))$. Dividing by $R$ gives
$$
     O\!\left(\lambda z_0(Rm+n)/R\right)
       =O\!\left(\lambda n(1+K/\sqrt R)\right)
       =O\!\left(\lambda(n+K\sqrt{mn})\right),
$$
proving (4). Taking $\lambda=1$ and applying the color restriction proves (2).

## 3. Cover by small ambient rectangles

If $h<1$ then $L=K$ (otherwise $h=m$) and $K\sqrt{mn}=nh<n$. Thus (2) gives $I_d=O(n)$. This implies the first bound of (3), since $V(\lceil h\rceil,\lceil w\rceil)\ge\lceil w\rceil$ by one pin and distinct sites on its unit circle. The case $M=1$ needs only one rectangle per disjoint restriction, of dimensions at most $h=m$, $w=n$. We may therefore assume $h\ge1$ and $M>1$, so $K=L$.

**Low-degree grouping.** For disjoint sides with $p$ pins, targets of tail degree at most a real number $D\ge1$ can be partitioned into $O(1+p/D)$ groups, each with at most $O(D)$ pins in the union of its tail neighborhoods. If $p\le\lceil D\rceil$ use one group. Otherwise lift the targets, this time taking planes for the pins as in §2. For the lower tail negate the vertical coordinate on both points and planes. Tail degree is exactly the number of planes strictly below the lifted target. If needed, perturb the planes to general position preserving the finite strict signs.

Use the [shallow cutting lemma as stated by Chan, SoCG 2019, Lemma 1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol129-socg2019/LIPIcs.SoCG.2019.24/LIPIcs.SoCG.2019.24.pdf#page=3) with level $\lceil D\rceil\le p$: $O(p/\lceil D\rceil)$ cells cover the admitted levels, each meeting $O(\lceil D\rceil)$ planes. The cells are convex (downward tetrahedra). For a target on a boundary, its open ball of unchanged plane signs also has the same level, and the finitely many cell boundaries cannot fill the ball. Assign one representative in a cell interior, once per target. Within a cell, only planes meeting it can change sign. Taking one representative's at most $D$ tail neighbors and adjoining all such planes proves the union bound. This is a grouping of the original points; no geometry is changed for the distance counts.

**Simultaneous peeling.** At stage $i\ge0$ put $\lambda=2^{-i}$ and suppose the residual disjoint sides have sizes at most $\lambda m,\lambda n$. If $\lambda M\le1$, cover their remaining edges by one ambient rectangle of sizes at most $h,w$ and stop. Otherwise (4) gives at most
$$
                  C\lambda K\sqrt{mn}=C\lambda n h=C\lambda m w
$$
edges for an absolute $C\ge1$, since $h\ge1$. Remove simultaneously all second-side sites of degree at most $2Ch$ and all first-side sites of degree at most $2Cw$, using degrees **before** either removal. The surviving sides have sizes at most $\lambda n/2,\lambda m/2$ respectively by the degree sum on each side. These real caps suffice without rounding the numbers removed.

Group the removed second-side sites using **all current** first-side pins and $D=2Ch$. There are $O(1+\lambda m/h)=O(\lambda M)$ groups. Each has $O(h)$ possible pins; split these into a bounded number of chunks of size at most $\lceil h\rceil$. Split each target group into chunks of size at most $\lceil w\rceil$: the total number of target chunks is at most the group count plus $\lambda n/w$, hence $O(\lambda M)$. Taking all within-group chunk products covers the corresponding edges by $O(\lambda M)$ rectangles. Repeat with roles reversed for the removed first-side sites and $D=2Cw$, again using the **pre-removal** opposite side. Every disappearing edge is covered; edges removed at both ends may count twice, harmless for an upper bound. Retained edges pass to the next stage.

Summing the geometric series including the final rectangle gives $O(M)$ ambient products, each of dimensions at most $\lceil h\rceil,\lceil w\rceil$. For each product, rescale both finite subsets together by $1/d$. They remain disjoint, and every counted pair at length $d$ is now a unit pair, so that product contributes at most $V(\lceil h\rceil,\lceil w\rceil)$. The color argument proves the first inequality of (3).

## 4. The unconditional exponent

For completeness,
$$
                        V(p,q)\ll (pq)^{2/3}+p+q.                 \tag{6}
$$
Draw the at most $p$ unit circles about first-side sites. A circle containing at most two targets contributes at most two incidences. On each remaining circle join consecutive targets cyclically, giving one arc per incidence. Each endpoint pair supports at most two arcs since the two unit circles centered at the endpoints have at most two common centers and no contributing circle repeats a pair. Keep one arc per edge. This leaves a simple graph on at most $q$ vertices with $e$ edges and at least half the arcs, so the original count is at most $2p+2e$.

Its crossing number is $O(p^2)$: each two distinct supporting circles meet at most twice, arc interiors contain no target, and multiple meetings away from targets can be resolved in small disks using chords in general position with at most one crossing per participating pair. At a target use a radial fan. If $e\ge4q$, the [simple crossing lemma](https://arxiv.org/pdf/1912.01883#page=5) gives $\Omega(e^3/q^2)$ crossings; otherwise $e<4q$. This proves (6).

For $h\ge1$, both ceilings are at most twice their arguments. In (3), (6) contributes
$$
                O\!\left(M(hw)^{2/3}+M(h+w)\right)
                   = O\!\left(\sqrt{mn}\,L^{1/3}+n\right).
$$
For $h<1$ we have $V(1,\lceil w\rceil)=\lceil w\rceil$ and $w=L\sqrt\rho\ge1$, giving $O(n)$ as well. This proves (3) and (1). $\square$

## 5. Scale checks and scope

* **Whole tail, unequal sides.** Use a variant of [Elekes' circle grid, as described by Mathialagan, §2](https://arxiv.org/pdf/1912.01883#page=4). For integers $s,p\ge1$, one block has first side $(i,0)$ for $1\le i\le s$ and second side $(j,\sqrt z)$ for $1\le j\le2s$, $1\le z\le4s^2$, with integer indices. Squared cross distances are $(i-j)^2+z\le8s^2$ and include $1,\ldots,4s^2$. Take $p$ copies translated horizontally by consecutive multiples of $10s$; interblock horizontal separation is at least $8s$. In the lower tail with $a=\sqrt8\,s$, precisely the within-block pairs occur. Here $m=ps$, $n=8ps^3$, $4s^2\le k\le8s^2=n/m$ for the actual tail rank, and $T=8ps^4\asymp k\sqrt{mn}$. Thus (2) attains its order in this regime even with $k/\sqrt{mn}$ tending to zero as $p$ grows.
* **Whole tail, balanced sides.** Take $A=B$ an $s\times s$ integer grid, $n=s^2$, and the upper tail from $s/2$. The leftmost and rightmost $\lfloor s/4\rfloor$ columns already give $\Omega(n^2)$ pairs. Horizontal differences give $k\to\infty$, while the [Erdős grid bound](https://www.renyi.hu/~p_erdos/1946-03.pdf) gives $k=O(n/\sqrt{\log n})$. Hence $T=\Omega(n k\sqrt{\log(2k)})$ on this sequence; one cannot simply replace $K$ by $k$ in the general balanced whole-tail bound.
* Neither example claims sharpness for a **single** label. No bound here implies that a particular rank is rare, or settles Erdős #132.

For historical comparison, [Morić and Pritchard, p. 1](https://arxiv.org/pdf/1103.0412#page=1) record Vesztergombi's $2kn$ upper-rank benchmark; see also the [explicit upper-rank estimate in 1918](../global-distance-rank-eccentricity-bound-1918/theorem.md) and [Vesztergombi's $3kn$ lower-rank estimate, pp. 95–96](https://real-j.mtak.hu/5464/1/StudScientMath_22.pdf#page=101). The balanced whole-upper-tail estimate $O(nk\log(2k))$ already appears in the long-edge graph argument of [1809](../rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.tex) and [1855](../rare-distance-13-over-25-review-manuscript-1855/rare-13-25.tex). That argument also combines Mathialagan's theorem with the halfspace incidence bound. Here the unequal-side estimate enables a transfer to small unit-distance instances for individual ranks. Literature and repository comparison: 2026-12-13; no claim of priority or best-known constants.
