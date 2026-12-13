# An inverse-linear relative top gap at the simultaneous 9/7 limit

For $n$ distinct planar sites normalize the second-largest distinct distance to one. Write $D>1$ for the diameter, $m$ for the minimum separation, $N,M$ for the unordered pair counts at $1,m$, respectively, and
$$
                       p=D^2-1,\qquad \tau=p/m.
$$

**Theorem.** Along any sequence with $n\to\infty$ and
$$
                         \min(N,M)\ge 9n/7-o(n)
$$
we have
$$
                         \frac{D^2-1}{m}=O(1/n).                      \tag{1}
$$
Equivalently, there exist absolute $\epsilon>0$, $K<\infty$, $n_0$ such that $n\ge n_0$ and $\min(N,M)\ge(9/7-\epsilon)n$ imply $n\tau\le K$. The order in (1) is sharp: a sequence with $\min(N,M)\ge9n/7-O(\sqrt n)$ has $n\tau\to14\pi/3$. We do not assert optimality of this last constant.

The [previous stability theorem](https://github.com/blakestone-x/math/blob/bc78eb21a05bb9eff8492a6ff9f4d4da98491a01/Erdos-132-convex-lattice/joint-multiplicity-extremal-stability-1877/theorem.md) gives $\tau\to0$. An absolute bound on $p$ alone would not imply (1), since $m$ need not have any a priori lower bound of order $1/n$. We localize the long directions at a variable angular resolution while paying for only linearly many exceptional tiles in the reciprocal resolution.

## 1. Sites and charges

Use $A$ for diameter endpoints, $B$ for unit endpoints outside $A$, $U$ for the remaining sites, and write $a=|A|$, $b=|B|$, $u=|U|$. A long site is in $A\cup B$. Every site outside $A$ is within one of every site. A diameter mate of $i$ is a site at distance $D$ from $i$. Call an active site $i\in A$ with just one mate a leaf and put
$$
             L=\sum_{P\in A}(k_P-1)_+,\qquad
             k_P=\#\{\text{leaves whose unique mate is }P\}.
$$
Write $l$ for the number of sites in $B$ with exactly one unit neighbor, that neighbor in $A$ (funded singles). We prove the uniform auxiliary estimate
$$
                 M\le b+3u+L+2l+O(\sqrt{n/\tau})
                             \qquad(0<\tau\le1).                      \tag{2}
$$

## 2. Variable-resolution tiles

This section applies for **all** $m\ge D-1$, equivalently $0<\tau\le D+1$. Then $D\le1+m\le2$, $\tau\le3$, and disjoint $m/2$-disks lie inside a disk of radius $D+m/2$ about a chosen site. Thus $m\sqrt n\le 2D+m\le5$, so $D\to1$ uniformly. We take $n$ sufficiently large and $n\tau\ge40000$ in the construction. The discarded case $n\tau<40000$ costs nothing for (2): shortest edges have degree at most six by angular separation $\pi/3$, hence $M\le3n\le600\sqrt{n/\tau}$. Bounded $n$ is absorbed by an absolute constant since $\tau\le3$.

Set
$$
       \beta=\tau/100,\qquad R=\sqrt{n\tau}/200\ge1,\qquad W=Rm .
$$
Tile the plane by half-open squares of side $W$. Averaging over translations permits discarding $O(n/R)$ shortest edges so all remaining ones lie in tiles: an edge is cut with probability at most $\sqrt2/R$. Use **all** long normals at every long site $X$, including partners outside the tile:
$$
      v=(X-P)/\ell,\qquad \ell=|X-P|\in\{1,D\}.
$$
For every site $Z$ we have
$$
               v\cdot(Z-X)\le\frac{D^2-\ell^2-|Z-X|^2}{2\ell}
                              \le p/2.                               \tag{3}
$$
As in the [joint multiplicity argument, §2](../joint-shortest-second-longest-multiplicities-1872/theorem.md), within a tile all normals lie in an arc of width less than $2\pi/5$. Indeed the norm of the difference of two such unit vectors is at most
$$
                  D+\sqrt2 W+2(D-1)<2\sin(\pi/5),
$$
using $W\le5\sqrt3/200$ and $D\to1$. Unwrap about any of them; the two extreme angles then differ by less than $\pi$, so their difference itself is less than $2\pi/5$.

A tile is bad if its normal width exceeds $\beta$. Empty normal sets have width zero. We claim there are $O(1/\tau)$ bad tiles with an **absolute** implied constant. Take a circular net of $O(1/\beta)$ directions of mesh less than $\beta/4$, with one maximizing site fixed for each direction. In a bad tile let $v,w$ be extreme normals at $X,Y$ with angle $\theta\in(\beta,2\pi/5)$. Choose a net direction $\nu$ in the middle third of their arc and let $Z$ be its chosen maximizer. For $d_0=Z-X$,
$$
 \begin{aligned}
   \nu\cdot d_0&\ge0,\qquad v\cdot d_0\le p/2,\\
   w\cdot d_0&\le p/2+w\cdot(Y-X)\\
              &\le p/2+v\cdot(Y-X)+|w-v|\sqrt2 W\\
              &\le p+\sqrt2\,\theta W .
 \end{aligned}                                                       \tag{4}
$$
The factor $\theta$ on the tile error is the key. The coefficients of $v,w$ in $\nu$ are positive and comparable by absolute constants (sines of the two complementary subangles divided by $\sin\theta$). Thus both projections on $v,w$ have absolute value $O(p+\theta W)$. Inverting the two projections costs $O(1/\theta)$ since $\sin\theta\gtrsim\theta$. Consequently
$$
             |Z-X|=O(W+p/\theta)=O(W),\qquad
             p/\theta\le100m\le100W .
$$
Only an absolute number of tiles can meet such a disk around each chosen $Z$. This proves the claim.

Both $A$ and $B$ separately are in strictly convex position: the mate's diameter disk exposes an active endpoint, and a unit partner's unit disk exposes a site of $B$ among all sites outside $A$. Each layer in a tile has $O(R)$ points: a convex polygon in the tile has perimeter at most $\pi\sqrt2 W$ by integrating projected widths and every side is at least $m$; one- and two-point subsets are immediate. Thus bad tiles have only $O(R/\tau)$ long sites. Drop all their incident shortest edges; this does not charge the possibly numerous sites of $U$ there. Remaining edges in bad tiles are within $U$. The overall loss, including cuts, is
$$
                         O(n/R+R/\tau)=O(\sqrt{n/\tau}).              \tag{5}
$$

## 3. Orientation and close sites

Orient retained shortest edges in each tile by increasing generic projection. In a bad tile or a tile without long sites choose any generic direction. In a good tile with normals choose it between $\beta$ and $2\beta$ counterclockwise beyond the upper end of the arc. Thus its angle $\xi$ past each normal is between $\beta$ and $3\beta\le0.09$. Outdegree is at most three by the open semicircle and $\pi/3$ separation.

* At $X\in B$, outgoing edges to $B\cup U$ number at most one. Relative to a unit normal at $X$ such directions have nonpositive cosine by the unit partner's disk. In the outgoing semicircle $(\xi-\pi/2,\xi+\pi/2)$ this leaves only the interval from $\pi/2$ to $\pi/2+\xi$.
* Every edge joining $i\in A$ to a site $X$ outside $A$ is oriented toward $i$. Indeed with a diameter mate $P$ and $v=(i-P)/D$, the unit direction $(X-i)/m$ has dot product at most $-(\tau+m)/(2D)$ with $v$, since $|X-P|\le1$. Tilting changes the dot product by at most $3\beta<\tau/(2D)$.

The following rules hold for any two sites **in the same good tile** within distance $0<r\le4m$, not necessarily adjacent in the shortest-edge graph.

1. Two sites $i,j$ of $A$ have identical diameter mates and are leaves of the same mate.
2. For $i\in A$, $X\in B$, every unit neighbor of $X$ is a diameter mate of $i$.

For the first rule, if $P$ is an exclusive mate of $i$, take any mate $Q$ of $j$, and set $e=(j-i)/r$, $v=(i-P)/D$, $w=(j-Q)/D$. Because $|j-P|\le1$ and $|i-Q|\le D$,
$$
               v\cdot e\le-\frac{p+r^2}{2Dr},
                   \qquad w\cdot e\ge\frac r{2D}.
$$
Thus $|w-v|\ge p/(2Dr)\ge\tau/(8D)>\beta$, impossible. Interchange $i,j$ if needed. Two distinct sites cannot have two common diameter mates: the two intersections of radius-$D$ circles whose centers are at most $D$ apart would be separated by at least $\sqrt3D$. For the second rule take $e=(X-i)/r$, the same $v$, and $w=X-Q$ for a unit partner $Q$ of $X$ not mated to $i$. The first inequality still holds, while $|i-Q|\le1$ gives $w\cdot e\ge r/2$, again impossible.

## 4. Small relative gap and the rate

Assume now $\tau\le1$. This implies $m\ge D-1$. In good tiles every retained shortest $A$–$A$ edge belongs to one leaf group. Each group of $k_P>0$ leaves lies on an arc of angular width at most $\pi/3$ on a circle of radius $D$ at $P$, since pair distances are at most $D$. A shortest edge must join consecutive leaves in arc order, for a total of at most $L$.

For a retained shortest $iX$ with $i\in A$, $X\in B$, all unit neighbors of $X$ are diameter mates of $i$. If two such mates $P,Q$ occur, then the unit vector $(i-X)/m$ has equal positive dot product
$$
                          (\tau+m)/(2D)
$$
with both normals at $i$ toward $i$ from $P,Q$. It must be their internal bisector, so the dot product is at least $\cos(\beta/2)$, impossible since $\tau\le1$ and $m\to0$. Thus $X$ is a funded single, with unique unit partner $P$. All possible active neighbors of $X$ here lie on both the radius-$D$ circle at $P$ and the radius-$m$ circle at $X$, giving at most two. Counting at most $b$ outgoing edges from $B$ to $B\cup U$, and at most $3u$ from $U$, proves (2) by (5).

Under the near-equality hypothesis the [stability result](https://github.com/blakestone-x/math/blob/bc78eb21a05bb9eff8492a6ff9f4d4da98491a01/Erdos-132-convex-lattice/joint-multiplicity-extremal-stability-1877/theorem.md) gives $\tau\to0$, $b=3n/7+o(n)$, $u=n/7+o(n)$ and $L,l=o(n)$ (see its population proof). Hence
$$
                  9n/7-o(n)\le M\le6n/7+o(n)+O(\sqrt{n/\tau}).
$$
This forces $n\tau=O(1)$. If the uniform formulation were false, for each $j$ one could take $n\ge j$ with $\min(N,M)\ge(9/7-1/j)n$ and $n\tau>j$, contradicting the sequence formulation.

## 5. Sharp order

Use the [two rings and triangular patch](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md). Its even ring count $k$ satisfies $k\sim3n/7$. With $\theta=\pi/k$ and $r=\sqrt{1-\tan^2\theta/4}-1/2$, the formulas there give
$$
                 p=\tan^2\theta,\qquad m^2=\frac p{2(r+3/2)}.
$$
As $r\to1/2$, this yields $n\tau\sim 2n\tan\theta\to14\pi/3$. The cited count meets the near-equality hypothesis with error $O(\sqrt n)$.

The underlying simultaneous-multiplicity question is [Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3). This note quantifies a necessary condition at its asymptotic optimum. It neither classifies all optimizers nor resolves the assertion about two rare distances of unspecified ranks. No historical priority claim is made.
