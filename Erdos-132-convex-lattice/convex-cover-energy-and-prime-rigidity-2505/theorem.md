# A convex-cover inverse theorem for planar distances

Count $D$ distinct positive distances of an ambient planar set $P$ of $n$ distinct sites. Let $H$ be its maximum number of sites on a positive-radius circle. A distance is **rare** when it occurs on at most $n$ unordered pairs of $P$; write $\mathcal R$ for the number of rare distances. A strictly convex set means a set of vertices of its own convex hull. Covers by such sets may overlap.

**Finite energy theorem.** Suppose $M\ge128$ distinct sites of $P$ are covered by $k$ strictly convex subsets of $P$, where $1\le k\le M^{1/6}$. With
$$
 a=\frac3{256\cdot10^5},\qquad R=2+(162D^2)^{1/3},
$$
one has
$$
 \boxed{\quad a\,\frac{M^3}{kD^2}
       \le 13 H+48 M^{3/4}\sqrt k+2kR .\quad}                   \tag{1}
$$
In particular $M$ is not the sum of the cover sizes. Both $D$ and $H$ can be taken on the ambient set, with no restrictions on the uncovered sites.

**Geometric consequences.** Fix $0<\alpha\le1$ and $C\ge1$. Put
$$
 c(\alpha,C)=\frac{a\alpha^3}{128 C^{8/3}}.
$$
If $D\le Cn$, $\alpha n\ge128$, and at least $\alpha n$ sites are covered by $k\le c(\alpha,C)n^{1/6}$ strictly convex sets, then $H\ge n^{5/6}$. For all sufficiently large $n$ depending on $\alpha,C$, apart from a possible site at the center, **all** of $P$ lies on $b=O_C(1)$ concentric circles, with
$$
 D-\mathcal R=O_C(n^{2/3}),\qquad
 \mathcal R\ge (b+1)(n-1)/4-O_C(n^{2/3}).
$$
In particular:

* Without any distance cap, the covering hypothesis with $c(\alpha,1)$ gives $\mathcal R\ge n/2-2$ eventually.
* Under the same cover and $D\le(3/4-\delta)n$ for fixed $\delta>0$, the set is eventually a subset with more than two-thirds of the vertices of a regular polygon, plus possibly its center. Section 3 gives the exact distance count and all four families when $n\ge2D$.
* Write $r$ for $D$ minus the rational dimension of the span of the squared distances. For all sufficiently large $n$, the sets with $n\ge2D$ and $r\le \tfrac12 c(1/2,1)n^{1/6}$ are exactly regular odd-prime polygons, those polygons minus one vertex, and those full polygons plus their center.

These are conditional results at the indicated cover or arithmetic scales. They do not prove the unrestricted [Erdős–Pach problem](https://www.erdosproblems.com/132). The finite part uses deliberately loose constants; the asymptotic onset is not explicit.

**Background and method (checked December 14, 2026).** Compare [Davis's polygon rigidity and inverse theorem](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/), the [Plasma AI record on convex covers and rarity](https://erdosproblems.ai/wiki/problems/distance_problems/E0132/claims/2026_10_19_plasma_ai), and the [2491 single-subset threshold](https://github.com/blakestone-x/math/blob/d64dc550accc56a786ecc1e6a2bc13325a275728/Erdos-132-convex-lattice/angular-alignment-convex-inverse-threshold-2491/theorem.md). We adapt the [1997 two-anchor estimate](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) and its [conic-bundle argument](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/bundles.md). Rather than select just one large member of a cover, we count across **all** the chains at once. A split by height gives enough order even across different chains. To control equal-edge matches we distinguish the one possible very large fiber per rotation center by [2483](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md). For unequal-edge matches, the same center pair can now recur on several layers; a split by actual populations controls this loss. The arithmetic step improves the exponent in [2496](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md) from $19/224-\epsilon$ to $1/6$ with a fixed small constant. These comparisons are not priority claims.

## 1. Lower energy on several chains

Keep $M$ covered sites, assigning each to one cover member. Subsets remain strictly convex. For each retained site choose a strictly exposing unit normal in its member. One of four half-open quadrants contains at least $M/4$ chosen normals. Keep those sites and rotate so that this quadrant is centered on the upward vertical. Within each member the retained sites form a cap: ordered by increasing horizontal coordinate they have strictly decreasing successive slopes. Indeed the exposing support lines have slopes in $[-1,1]$, and the chord slope for two sites lies strictly between their supporting slopes. Two such sites cannot have equal horizontal coordinate.

Put $m=\lfloor M/8\rfloor$. By **height**, take the lowest $m$ as anchors and the highest $m$ as pins $X$, breaking ties disjointly. For each member take the chain on its selected anchors in increasing horizontal order, using all consecutive directed edges in this **subsequence**. It is still a concave polygonal graph with strict decreases of slope. The edges have pairwise distinct starts and pairwise distinct ends globally. Distinct edges of a single chain are nonparallel; its edge lines support its convex hull. A line contains at most $2k$ pins since each pin class is strictly convex.

For every pin $p$, the squared distance to it along any one anchor graph $y=f(x)$ is
$$
                       (x-p_x)^2+(p_y-f(x))^2 .
$$
This is strictly convex in $x$: $p_y-f(x)$ is nonnegative and convex, including between the knots. Thus the sampled distances first decrease, then increase, with at most one tied edge. Indeed the successive divided differences of the squared values are strictly increasing. In ranks $1,\ldots,D$ the total absolute variation for that pin on the chain is at most $2D$. These facts do not require the pins to be on the same side of every edge line.

For an edge $i=(A_i,B_i)$ let $F_i(p)$ be the ordered pair of distance ranks from $p$ to $A_i,B_i$. Retain occurrences $(i,p)$ with unequal ranks. There are at least $m(m-2k)$: at least $m-k$ edges, with at most $k$ ties discarded per pin. Here $m\ge M/10\ge4k$ because $M\ge128$ and $k\le M^{1/6}$. Let $E$ count ordered pairs of retained occurrences with identical profiles, including self-pairs. Give a profile of absolute rank gap $s$ weight $(1-s/T)_+$ for $T=8kD/m$. The sum of weights is at least
$$
             m^2/2-2kDm/T=m^2/4 .
$$
Over **distinct** profiles, the sum of squared weights is at most
$$
       2D\int_0^T(1-t/T)^2\,dt=16kD^2/(3m),
$$
by the two signs and the decreasing-integrand bound on positive integer gaps. Cauchy–Schwarz gives
$$
                   E\ge\frac{3m^5}{256kD^2}
                     \ge a\frac{M^5}{kD^2}.                   \tag{2}
$$

## 2. Upper energy and the constant at the cutoff

Separate the pairs in $E$ according to whether the two anchor edges have equal or unequal lengths. The [rotation estimate](motions.md) and the [conic estimate](bundles.md) give respectively
$$
 \begin{aligned}
 E_{=}/M^2 &\le 3H+8M^{3/4}\sqrt k+2kR,\\
 E_{\ne}/M^2 &\le 10H+34M^{3/4}\sqrt k.
 \end{aligned}
$$
Together with (2) this proves (1) with room.

If $M\ge\alpha n\ge128$, $D\le Cn$, $k\le c(\alpha,C)n^{1/6}$, then $k\le M^{1/6}$. From (1),
$$
 a\frac{\alpha^3 n}{k C^2}\le 13H+64 C^{2/3} n^{5/6},
$$
since $48+4+12 C^{2/3}\le64C^{2/3}$ and $162^{1/3}<6$. The left side is at least $128 C^{2/3} n^{5/6}$. In particular $H\ge n^{5/6}$. Now apply [1799, Theorem (1)](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) with exponent addition $1/12$. This yields the claims about the whole set and its rare distances.

For the assertion without a distance cap, if $D>n$ then fewer than $n/2$ lengths can occur more than $n$ times by counting pairs. Otherwise take $C=1$. For at least two occupied shells the leading lower bound for $\mathcal R$ is at least $3(n-1)/4-O(n^{2/3})$. For one shell there are at least $(n-2)/2$ positive chord lengths by pinning at a point on it. Each chord length occurs at most twice at each vertex on the shell, so only a radius added by a center point can spoil rarity. This gives $\mathcal R\ge n/2-2$.

## 3. The near-half palette and the arithmetic corollary

With $D\le(3/4-\delta)n$ and the stated cover for $C=1$, two or more occupied positive radii are impossible eventually. Let $A\subset\mathbb R/\mathbb Z$ be the angles in turns of the $m_0=n-e$ occupied sites on the remaining circle, where $e$ is one if the center is present and zero otherwise. For $T=A-A$ one has
$$
              m_0\le h=|T|\le 2D+1<3m_0/2
$$
eventually: each positive chord has at most two oriented angular differences. For $z\in T$, two suitable translates of $A$ by negatives of its elements are subsets of $T$ and overlap in more than $m_0/2$ elements. Thus $|A\cap(A+z)|>m_0/2$. Applying this to any $z,w\in T$ gives a common $x\in A$ with $x-z,x-w\in A$, proving $z-w\in T$. So $T$ is the subgroup of order $h$ and $A$ lies in one coset, occupying more than two-thirds of it. All possible chords occur. The same is true conversely on any polygon with more than half its vertices retained, by translating the vertex index set. In this description
$$
                   D=\lfloor h/2\rfloor+e\,\mathbf1_{6\nmid h}, \tag{3}
$$
since a radius is a chord exactly at angular difference $\pm1/6$.

With $n\ge2D$ this gives exactly the following families for large $n$ under the cover:
1. a full regular polygon;
2. an odd regular polygon minus one vertex;
3. a full odd regular polygon plus its center;
4. a regular polygon of order divisible by six, with its center, deleting at most one polygon vertex.

Indeed when $e=0$ use $2\lfloor h/2\rfloor\le n\le h$. For $e=1$ and $6\nmid h$ one must have $h$ odd and $n=h+1$. For $e=1$ and $6\mid h$ one has $h\le n\le h+1$. Conversely the listed sets have (3), satisfy $n\ge2D$ and admit covers by at most two strictly convex subsets. Only in family 4 can a length be nonrare; there the radius occurs on both the radii and the polygon chords at angle $1/6$ (at least $h-1$ radii and $h-2$ chords).

Finally take $r\le \tfrac12 c(1/2,1)n^{1/6}$ and $n\ge2D$. Write $s=D-r$. By [2496, (6) and part 2](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md), we have $s\ge(n-r^2-r-2)/2>2(r^2-r+2)$ eventually, so the first $r+1$ convex layers cover at least $n-2r^2-4\ge n/2$ sites. Also $r+1\le c(1/2,1)n^{1/6}$ eventually. This supplies the cover. If $h$ in (3) were composite, the cyclotomic argument of [2496, §4](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md) would give
$$
             r\ge \lfloor h/2\rfloor-\varphi(h)/2
                \ge(\sqrt h-1)/2 ,
$$
impossible since $h\ge n-1$. Thus only families 1–3 with odd prime order remain. Conversely those families have $r=0,0,1$ respectively by that same argument, so all qualify for sufficiently large $n$.

## 4. Separate arithmetic observation: translations

This observation is not needed for (1) or its consequences. For an arbitrary planar set with rational squared-distance defect $r$ as above, there is a **common** set of at most $4r$ squared labels such that every nonzero vector $t$ with $U=\{x\in P:x+t\in P\}$ of size at least two has both $|t|^2$ and every nonzero squared distance in $U$ in that set.

For distinct $x,y\in U$ put $v=x-y$. The relation
$$
             |v+t|^2+|v-t|^2-2|v|^2-2|t|^2=0
$$
uses at most four labels, omitting zero. Its largest positive-side term exceeds both negative-side labels, since their sum $|v|^2+|t|^2$ is the average of the positive-side terms. Thus even after collecting coincidences the coefficients at $|v|^2$ and $|t|^2$ are strictly negative. This includes $v=\pm t$. Choose a basis from all these relation vectors. There are at most $r$ vectors in it, and the union of their supports contains the support of every such relation. In particular $|U|\le2(4r+1)^2$ for every $t\ne0$: if $|U|\ge2$, use two distinct pins in $U$, at most $4r+1$ choices of distance from each including zero, and at most two intersections per pair of circles.

## Checks

Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). The exact examples exercise the height split, next-match accounting, swapped and nonscalar conic charts, translated rotation frames, coefficient comparisons, translation domains and angular classifications. The energy tests use directly supplied height-separated chains and pins, keeping more than the guaranteed minimum in the extraction. They are diagnostics and not a computational premise.
