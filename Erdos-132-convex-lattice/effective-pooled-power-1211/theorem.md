# Pooling short rich distances: an explicit power law for Erdős–Pach #132

**Theorem.** For integers $K\ge1$, every set of $n\ge2^{5990000}K^{56000}$ distinct planar points determines more than $K$ distances occurring on at most $n$ unordered pairs. Thus the minimum number of such distances is $\Omega(n^{1/56000})$.

This is a classical extension of the [transverse-anchor proof (batch 1209)](../effective-transverse-power-1209/theorem.md) ([pinned text](https://github.com/blakestone-x/math/blob/55632c8882164f062cf007e9e7843bde27cb81a6/Erdos-132-convex-lattice/effective-transverse-power-1209/theorem.md)). It uses its §§1–4 geometric bounds and the [numerical witnesses of batch 1199](../effective-mehta-threshold-1199/theorem.md), not a Lean verification of the new bound. Two changes let us take the number $J$ of largest distances linear in $K$: pool the $K$ shortest rich distances, and keep the actual arc sizes in the layer count. We do not claim optimality, priority or a resolution for all finite sizes.

## 1. An explicit classical distinct-distance estimate

We use the crossing argument of [Székely, *Crossing Numbers and Hard Erdős Problems in Discrete Geometry*](https://www.cs.tau.ac.il/~michas/szekely.pdf), with constants supplied here. For $N\ge2$ planar points with $t$ distinct positive distances we show
$$
N\le900\,t^{5/4}. \tag{1}
$$
The only external estimate needed for this step is the simple graph crossing inequality (Theorem 1, p. 353, in that paper): $e\ge4N$ edges imply crossing number at least $e^3/(100N^2)$.

Put $B=\lceil55\sqrt t\rceil\le56\sqrt t$. We may assume $N\ge128t$ and $N\ge16B$, since otherwise (1) follows immediately. Let $I$ count incidences with all lines containing at least $B$ points. Joining consecutive points on each such line gives a simple graph with at least $I/2$ edges and at most $(I/B)^2/2$ crossings. Indeed there are at most $I/B$ lines, and each pair meets at most once. Thus
$$
I\le8N+400N^2/B^2:
$$
if the graph has fewer than $4N$ edges the first term suffices, and otherwise the crossing inequality gives the second.

About each given point draw circles through the others, retaining only circles containing at least three of the points. Join consecutive points on each retained circle by arcs, cyclically. There are at least $N(N-1-2t)$ arcs. Delete the arcs whose endpoints' perpendicular bisector contains at least $B$ points. For each incidence of a center with such a line, at most two arcs per circle have that bisector: each must contain one of the two intersections with the line in its interior, and the interiors are disjoint. Hence we lose at most $2tI$. More than $N^2/2$ arcs remain since
$$
\frac{N(1+2t)+2tI}{N^2}\le\frac{19}{128}+\frac{800}{55^2}<\frac12 .
$$
Each unordered endpoint pair now supports fewer than $B$ arcs: their centers are on the bisector, and a center supplies at most one such arc.

For each endpoint pair independently, choose each of its arcs with probability $1/B$ as mutually exclusive alternatives, choosing none with the remaining probability. The resulting graph is simple. Its random edge count $e$ has mean greater than $N^2/(2B)\ge8N$. Its expected crossing number is at most $(Nt)^2/B^2$: the at most $Nt$ circles have at most two intersections per pair, same-circle arcs have disjoint interiors, and distinct endpoint pairs survive a prescribed pair of arc choices with probability $1/B^2$. Tangencies and multiple intersections cause no problem: in small disjoint disks about nonvertex meetings, replace the strands by perturbed chords, at most one crossing per pair of strands there. Arc interiors avoid all vertices, and endpoint stars can be separated locally. The same convention applies to the line drawing.

By the crossing inequality, convexity of $x\mapsto(x-4N)_+^3$, and the bound on the mean,
$$
\frac{(Nt)^2}{B^2}\ge\mathbb E[\operatorname{cr}]
\ge\frac{(\mathbb E[e]-4N)_+^3}{100N^2}
\ge\frac{N^4}{6400B^3}.
$$
Hence $N^2\le6400Bt^2\le6400\cdot56\,t^{5/2}$, proving (1).

## 2. A large union of short-distance endpoints

Suppose there are at most $K$ rare distances, calling all other realized distances rich. There are more than $2K$ distinct distances because $n>8K^2+2$ (two anchors bound the number of sites for $t$ distances by $2t^2+2$). Let $F$ be the $K$ smallest rich lengths and $\delta=\max F$. At most $2K$ distinct distances are at most $\delta$, but more than $Kn$ unordered pairs have length in $F$. Let $T$ be the union of their endpoint sets.

Translate a grid of half-open squares of side $h=2\sqrt2\,\delta$ uniformly over $[0,h)^2$. For a pair with absolute coordinate differences $x,y$ and length at most $\delta$, its probability of sharing one square is
$(1-x/h)(1-y/h)\ge9/16$.
The minimum occurs on $x^2+y^2=\delta^2$ by monotonicity in each coordinate. There the expression is $1-z/h+(z^2-\delta^2)/(2h^2)$ with $z=x+y\le\sqrt2\,\delta<h$, minimized at the upper endpoint. Fix a translate capturing more than $9Kn/16$ pairs at lengths in $F$.

Divide each square into $4\times4$ half-open subcells of side $\delta/\sqrt2$. Every internal subcell length is strictly below $\delta$, hence belongs to a set of at most $2K$ lengths. By (1), including the trivial cases of zero or one point separately, the number $m_i$ of points of $T$ in an original square satisfies
$$
m_i\le16\cdot900(2K)^{5/4}\le34560K^{5/4}
$$
since $2^{5/4}<12/5$. Thus
$$
9Kn/16<\sum_i \binom{m_i}{2}
\le17280K^{5/4}|T|,\qquad
|T|>\frac{n}{30720K^{1/4}} .
$$

## 3. One band

Set
$$
L=\lceil2^{16}K^{1/4}\rceil,\quad \alpha=1/L,\quad
J=2^{105}K,\quad \eta=(2^{12}LJ^2)^{-1}.
$$
Thus $|T|>2\alpha n$, $L\le65537K^{1/4}\le J$, and $n\ge2^{110000}J^{56000}$. As in batch 1209, write $B_j$ for the first $j$ extreme-vertex peeling layers and $\Lambda$ for the largest $J$ distinct distances.

For **each** $d\in F$, select a chain among the sites in $B_J$ with a partner at distance $d$. A subchain of total length at most $d$ realizes only lengths at most $\delta$, so by two anchors contains at most $8K^2+2\le10J^2$ points. Use sparse anchors as in [batch 1204 §1](../effective-mixed-rigidity-1204/theorem.md) at density $c=\alpha/(24KJ)$. Since $c^{-1}\le24J^3$, its threshold $2^{5000}J^{600}c^{-610}\le2^{8050}J^{2430}$ is met. Thus the selected chain has fewer than $cn$ points. By chain selection and a union bound,
$$
|T\cap B_J|<K(6Jcn+2J)\le\alpha n/2
$$
using $n\ge8KJL$. Hence $n-|B_J|>3\alpha n/2$.

**Layer count with actual arc sizes.** At most $(3C J^{2/3}+1/2)n$ unordered pairs at lengths in $\Lambda$ lie in $B_3$, where $C=16\cdot2916=46656$. Here is the summation change to the [few-layer proof](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L208-L289) with the same inputs as batch 1199 §3: $N=3\cdot2916$, $s=J^{2/3}$, $c_1=1/(2(4NJ^2+1))$, $e'=1/(2(32N^2J^2+1))$. Assign each point of $B_3$ to one covering arc, discard the rest of each arc, and recompute boundary ranks. [Arc conditions](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBasic.lean#L166-L171) and the width bound pass to subsets, so the same interior-edge separation proof applies to this disjoint partition into at most $N$ arcs. The boundary contribution is at most $4NJ^2c_1 n$ ordered pairs. For each separated ordered arc pair $(X,Y)$ use [the pair estimate](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPair.lean#L185-L194) of $16s(|X|+|Y|)+64Js+16J^2e'n$. The size sums total at most $2Nn$, not $2N^2n$. Consequently the ordered count is at most
$$
32Nsn+4NJ^2c_1 n+64N^2Js+16N^2J^2e'n\le32Nsn+n,
$$
using $n\ge256N^2Js$ as in [the source thresholds](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L332-L349). Dividing by two proves the assertion.

## 4. Transfer of the transverse-anchor estimate

The geometric estimates of batch 1209 §§1–4 use $K\le J$, $\eta^{-1}\le2^{17}J^3$, and $n\ge2^{110000}J^{56000}$, all unchanged here. The particular original choice of $L$ in that proof was needed for its short-distance support and final averaging, replaced above and below. In particular, for each rich $d\in\Lambda$ its 2-core edge count satisfies
$$
\tfrac32\alpha n < e_d \le a_d+b_d+8J(1+8J)\eta n,\qquad
\sum_{d\in\Lambda}b_d\le64(36+36^2)n .
$$
Here $a_d$ counts all $d$-pairs in $B_3$; $b_d$ is the nonexceptional exterior core degree sum from batch 1209. The lower estimate is because the graph on $B_J$ has more than $n$ edges and removing leaves and isolated vertices cannot decrease edges minus vertices. The exceptional term is below $\alpha n/8$.

Average over the at least $J-K\ge J/2$ rich lengths. The mean $b_d$ is at most $\alpha n/4$ since $J/2\ge 4\cdot64(36+36^2)L$. The mean $a_d$ is at most $\alpha n$ since
$$
L(6C+1)\le65537(6C+1)K^{1/4}
<2^{35}K^{1/3}=J^{1/3},
$$
and therefore $2L(3C J^{2/3}+1/2)\le J$. The mean core edge count is below $(1+1/4+1/8)\alpha n$, contradicting its lower bound. This proves the theorem. Taking $K=\lfloor(n/2^{5990000})^{1/56000}\rfloor$ for sufficiently large $n$ proves the stated growth.

**Replay.** Run **python3 verify.py** to check the new numerical inequalities. It does not check the geometry or independently formalize the cited results.

