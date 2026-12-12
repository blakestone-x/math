# Normalized frames and two-ring energy for rare planar distances

**Theorem.** Let $A$ consist of $n$ distinct points of the Euclidean plane, and let $K\ge1$ be an integer. If
$$
n\ge 2^{24072}K^{441/2},
$$
then more than $K$ distinct positive distances occur on at most $n$ unordered pairs each. Thus the minimum number of such *rare* distances is $\Omega(n^{2/441})$. For $K=1$ a separate transfer below gives the sufficient threshold $n\ge10^{933}$.

**Scope.** These are classical quantitative refinements, not a solution for every $n\ge5$, a formal proof, a priority claim or an external review. The two technical estimates below are independent of the three-column rigidity and core-counting arguments used in the final transfer.

Dwij Mehta's [Lean development](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) proves divergence and introduces the sparse-anchor and rich-isometry method used here. See also the initial Plasma AI work credited there. [Sheffer, Zahl and de Zeeuw, §4](https://arxiv.org/abs/1308.5620) rule out heavy circles under a *sublinear* distinct-distance hypothesis. We use their idea of counting equal distances on a product of circles, but need a bound when the number of distances can be as large as $n/2+K$. We use two target radii and a direct angular-grid proof. [Cinna Davis's separate power bound](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/) also develops Mehta's method and reports the exponent $1/32768$. The repository's [batch 1218](../effective-three-column-1218/theorem.md) gives $1/1274$ and a [two-distance cutoff](../effective-three-column-1218/two-distance.md) of $10^{5357}$. The quantitative inputs improve here by keeping the original frames instead of first extracting a family of rich pairwise quotients.

Throughout the circle and anchor estimates suppose that at most $K$ distances are rare. Write $D_0$ for all realized distances together with zero. Counting unordered pairs at the nonrare distances gives $|D_0|\le n/2+K+1$.

## 1. An angular grid for unmatched pairs of radii

Translate an arbitrary center to zero. Fix two positive target radii $a,b$ (possibly equal) and target sets of at most $m$ points on each circle. Use **ordered** nonzero pins $p,q$ from $A$. We count equations
$$
|aX-p|=|bY-q|,\qquad |X|=|Y|=1,
$$
where $aX,bY$ are in the target sets. Call the equation unmatched if the two radius multisets $\{a,|p|\}$ and $\{b,|q|\}$ differ. For every integer $1\le t\le m$ we claim the unmatched count is at most
$$
48t n^2+32 m^2 n^{3/2}t^{-3/4}. \tag{1}
$$

Each equation cuts the product of unit circles by an affine hyperplane in $\mathbb R^4$:
$$
2a p\cdot X-2b q\cdot Y=a^2-b^2+|p|^2-|q|^2.
$$
No unmatched hyperplane arises from more than two ordered pin pairs. Indeed all other pairs giving the same hyperplane have the form $(up,uq)$ with $u\ne0$. Writing $c=a^2-b^2$, $e=|p|^2-|q|^2$, we require $(u-1)(ue-c)=0$, and $e=c=0$ would be matched.

Any affine two-plane in an unmatched hyperplane contains at most four points of the product of circles. If neither coordinate projection has rank two, each has rank one (the pair of projections is injective) and each projected line meets its unit circle at most twice. Otherwise, exchanging coordinates if necessary, the plane is the graph $Y=MX+v$. On $X=(\cos\theta,\sin\theta)$ the expression $|MX+v|^2-1$ is a trigonometric polynomial of degree at most two, with at most four distinct zeros modulo $2\pi$ unless identically zero (multiply by $e^{2i\theta}$). In the latter case
$$
M^TM=\lambda I,\quad M^Tv=0,\quad |v|^2+\lambda=1.
$$
If $\lambda=0$, then $Y$ is constant while $X$ varies freely in the plane, impossible since $p\ne0$. Otherwise $v=0$ and $M$ is orthogonal. The hyperplane would give $ap=bM^Tq$ and $a^2+|p|^2=b^2+|q|^2$. Equal products and equal sums of squares of the two positive pairs give equal multisets, again impossible.

Partition both target sets in circular order into $t$ blocks of sizes at most $\lceil m/t\rceil$ (empty blocks allowed). For each pin pair, split each circular ordering at the two turning directions of its projected cosine, assigning endpoints once. On each of two arcs the projection is strictly monotone. The total number of nonempty block pieces across the two arcs of an ordering is at most $t+2$, including a possible piece across the cyclic seam, by counting cuts on the circle. On one pair of arcs, reverse an order if needed. Solutions now follow a monotone path through the two lists of pieces since the two projections coincide up to positive scaling and translation. They visit at most the sum of the two list sizes in cells. Summed over the four arc pairs, at most $4t+8\le12t$ block cells are visited. This bound counts cells, not solutions.

In cell $i$, let $V_i$ be the number of target pairs, $N_i$ the number of unmatched pin pairs with a solution there. For one such pin pair with $s$ solutions in the cell there are at least $(s-4)_+^4$ ordered affinely independent quadruples: any three distinct points are noncollinear since the product lies on a sphere, and their plane contains at most four solutions. Each such quadruple determines its hyperplane, hence is counted at most twice. Hölder's inequality bounds the number of solutions in the cell by
$$
4N_i+2^{1/4} V_i N_i^{3/4}.
$$
Now $V_i\le4m^2/t^2$, $\sum_i N_i\le12t n^2$, and there are $t^2$ cells. Hölder again and $4\cdot2^{1/4}12^{3/4}<32$ give (1).

## 2. The circle estimate

**Lemma.** For $Q\ge1$, if
$$
n\ge\max(128K,\,2^{96}Q^6),
$$
then no circle contains at least $n/Q$ points of $A$.

Suppose otherwise. About its center list all positive-radius shells by descending occupancy $m=m_1\ge m_2\ge\cdots$, so $m\ge n/Q$ and $\sum_i m_i=n'\ge n-1$. A radius-zero circle itself cannot meet the hypothesis. With just one positive shell, each chord length occurs on at most one pair per shell point on average, since each point sees it at most twice. Only the radius can gain further pairs from the center. Pinning one shell point gives at least $(n-2)/2$ positive chord lengths, hence more than $K$ rare ones after subtracting one.

If $m\ge3n/4$ and there are two or more positive shells, choose one pin on each of the largest two and use the largest shell as target for both. Their positive distance sets each have size at least $(m-1)/2$ and have different radius multisets. The overlap comparison of [batch 1213, §1](../effective-anchor104-1213/theorem.md) with its parameter $q=2$ bounds their intersection by $n/512$: the target sizes are at least $n/32$ and $n\ge\max(128K,2^{72})$. This comparison uses the convex-angle incidence estimate, not the circle conclusion. The union has size at least $m-1-n/512>n/2+K$, impossible.

Suppose now $m<3n/4$ and put $r=m_2$. Take just the largest target shell if $r\le m/2$, and the two largest otherwise. Write $M$ for the total target size. Among all $Mn'$ ordered pairs (target, nonzero pin), including coincidences, the number of ordered equal-distance comparisons is at least
$$
(Mn')^2/|D_0|\ge (15/8)nM^2,
$$
by Cauchy–Schwarz, $n'\ge n-1$, $n\ge128$ and $|D_0|\le(1/2+1/64)n$.

For a comparison using the same target radius twice, matching requires the two pins to be on the same shell. Given the pins and the first target point, there are at most two choices for the second, since the second pin is not the center. Thus same-target-radius matches cost at most $2M\sum_i m_i^2$. For one target shell this is at most
$$
2m(m^2+r(n-m))\le (7/4)nm^2.
$$
For two target shells, matches with distinct target radii require pin radii in the opposite order. There are $mr$ pin pairs per order, and after choosing the target point on the smaller shell at most two choices on the other. The full matched count is therefore at most
$$
2Mmn+4mr^2\le (2m+r)nM\le(5/3)nM^2,
$$
using $4mr\le M^2$, $M\le n$ and $r>m/2$. In both cases the unmatched count is at least $nM^2/8$.

For each of at most four ordered target-radius pairs apply (1) with $t=\lceil 2^{16}n^{2/3}\rceil\le2^{17}n^{2/3}\le m$. The bound divided by $nm^2$ is at most
$$
48\cdot2^{17}Q^2 n^{-1/3}+32\cdot2^{-12}
\le48\cdot2^{-15}+32\cdot2^{-12}<1/64.
$$
Even summing four such bounds is insufficient. This proves the lemma.

## 3. A frame concentration lemma

Let $P$ consist of $m$ points in strictly convex position. For each $i\in P$ choose a direct Euclidean isometry $h_i$ with $h_i(i)=0$ and a subset $D_i\subseteq h_i(P)$. Suppose
$$
\sum_i |D_i|\ge m^2/2,\qquad |\bigcup_i D_i|\le Tm,\quad T\ge1,\quad m\ge 2^{18}T^4.
$$
**Then a circle contains at least $m/(8T)$ points of $P$.**

A nonzero translation takes at most two points of $P$ into $P$, as in [Mehta's translation lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/AnchorsAux3.lean#L167-L171). Indeed three equal directed segments would lie on three distinct parallel lines by strict convexity, and the middle segment could not have both endpoints extreme: interpolating the two outer segments on the middle line gives a segment of the same length in the convex hull, forcing the middle segment to coincide with it if both endpoints are extreme.

For $z,k\in P$ let $N_{zk}$ count $i$ such that $h_i z\in D_i\cap D_k$. Then
$$
\sum_{z,k} N_{zk}=\sum_{i,k}|D_i\cap D_k|\ge m^3/(4T),\qquad
S:=\sum_{z,k}N_{zk}^2\ge m^4/(16T^2)
$$
by Cauchy–Schwarz twice. In this last sum, for an ordered pair $i,j$ of contributing indices at $(z,k)$ the map
$$
h_k^{-1}h_i h_j^{-1}h_k
$$
takes $h_k^{-1}h_j z\in P$ to $h_k^{-1}h_i z\in P$. For fixed $i,j,k$ the input is injective in $z$. Terms with $i=j$ cost at most $m^3$. When $i\ne j$ the frames are distinct; if $h_i h_j^{-1}$ is a translation it costs at most two per $k$, hence at most $2m^3$ over all such pairs.

Otherwise $h_i h_j^{-1}$ is a nonidentity rotation with center $w$ satisfying $h_i^{-1}w=h_j^{-1}w$. This center is not zero because $i\ne j$. For every $w$ arising this way, group the indices by the common value $v=h_k^{-1}w$. Write
$$
C_{w,v}=\{k:h_k^{-1}w=v\},\quad r_{w,v}=|C_{w,v}|,\quad f_w=\max_v r_{w,v},\quad E_w=\sum_v r_{w,v}(r_{w,v}-1).
$$
Use only nonempty classes. The class lies on a circle of center $v$ and radius $|w|$, since $h_k k=0$. Denote by $R$ the largest number of points of $P$ on any circle. Thus $f_w\le R$. Also $E_w$ counts exactly the ordered distinct pairs $i,j$ producing this $w$. In particular $\sum E_w\le m^2$.

Fix such a pair $i,j$. Write $F_k$ for the domain in $P$ taken back into $P$ by the above conjugate rotation. All these rotations have the same nonzero angle modulo $2\pi$, and centers $h_k^{-1}w$. For different centers $|F_k\cap F_l|\le2$: the two image points of any common input differ by the same nonzero translation, and the first image is injective. For equal centers the domains agree. Consequently $H=\sum_k |F_k|$ satisfies
$$
H^2/m\le \sum_{k,l}|F_k\cap F_l|\le f_w H+2m^2,\qquad H\le mf_w+\sqrt2\,m^{3/2}.
$$

It is essential to sum over the centers before taking the largest circle. Two distinct classes $C_{w,v}$ have at most one common index: two inverse frames agreeing at two different inputs would coincide, and classes for fixed $w$ are disjoint. Thus if $L$ is the total mass of all classes of size $>2\sqrt m$, and $b_0$ is their number,
$$
L^2/m\le L+b_0^2,\qquad b_0\le L/(2\sqrt m),\qquad L\le 2m.
$$
For $f_w\le2\sqrt m$ we have $\sum f_w E_w\le2 m^{5/2}$ over those centers. For the others, put $L_w=\sum_{v:r_{w,v}>2\sqrt m}r_{w,v}$. Then $E_w\le2m^{3/2}+RL_w$ and $\sum_{w:f_w>2\sqrt m} f_w\le L\le2m$, so
$$
\sum_w f_w E_w\le6m^{5/2}+2mR^2 .
$$
Combining the three types of terms,
$$
m^4/(16T^2)\le S\le 3m^3+\sqrt2\,m^{7/2}+m\sum_w f_wE_w
\le16m^{7/2}+2m^2R^2.
$$
Since $\sqrt m\ge512T^2$, the first term on the right is at most $m^4/(32T^2)$. This gives $R\ge m/(8T)$, as claimed.

## 4. Sparse anchors

Use a chain as in [Mehta](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Anchors.lean#L16-L25): strictly convex position, with consecutive forward steps in a sector of angle $\pi/3$. Suppose each chain point $i$ has a partner $y_i\in A$ at one common distance $s>0$. Suppose each contiguous subchain of total length at most $s$ has at most $B\le10b$ points, $b\ge1$. Then for $q\ge1$ the chain has **fewer than $n/q$ points** whenever
$$
n\ge\max(128K,2^{168}b^6q^{18}). \tag{2}
$$

Suppose instead it has $m\ge n/q$ points. For fixed $i$, in any half-open distance interval of length $s$ there are at most $4B+1$ points of the chain as viewed from $i$. On either side distances increase by at least half the traversed length: project each next step onto the preceding chord direction (at the first step use its full length). The relevant consecutive stretch has length $<2s$, and splitting just before the first step taking cumulative length above $s$ gives at most two subchains of length at most $s$, omitting the step between the pieces. Add one for $i$.

Partition the nonnegative axis into intervals $[js,(j+1)s)$. Mark an interval heavy if its union with the two adjacent intervals contains more than $6(4B+1)q$ elements of $D_0$, taking the missing left interval as empty at zero. There are at most $n/(2(4B+1)q)$ heavy intervals since $|D_0|\le n$. For each $i$ retain $z$ in the chain for which $|i-z|$ is not in a heavy interval, retaining at least $m/2$ choices. Take $h_i$ to carry $i,y_i$ to $(0,0),(s,0)$ by a direct isometry and $D_i$ to consist of the images of the retained points. Every such image has two distances to the fixed pair: the first in $D_0$, and the second in one of the three intervals just counted by the triangle inequality. The two distances specify at most two points. Hence
$$
|\bigcup_iD_i|\le12n(4B+1)q\le 2^9 b q^2 m.
$$
Set $T=2^9 b q^2$. The size assumption gives $m\ge n/q\ge2^{18}T^4$. By §3 there is a circle containing at least $n/(2^{12}bq^3)$ points, impossible by §2 at $Q=2^{12}bq^3$. This proves (2).

## 5. Substitution in the quantitative rare-distance argument

For clarity all local references here are to [the repository snapshot at 358f0eb](https://github.com/blakestone-x/math/tree/358f0ebb3a367140066c986d73221d21bda84e90/Erdos-132-convex-lattice). Assume at most $K$ distances are rare. Retain the arguments of [batch 1218, §§1–5](../effective-three-column-1218/theorem.md) through the final averaging of [batch 1211, §4](../effective-pooled-power-1211/theorem.md), replacing the circle and anchor size hypotheses, not the geometric witnesses. In particular $J=2^{105}K$, $L=\lceil2^{16}K^{1/4}\rceil\le2^{17}K^{1/4}$. Here are all the substitutions, using [batch 1214](../effective-linear-power-1214/theorem.md) for the unchanged intermediate densities:

| Application | Reciprocal density bound | Input | Sufficient size apart from $128K$ |
|---|---:|---:|---:|
| Compatible core witnesses | $2^{1328}K^{49/4}$ | (2), $b=1$ | $2^{24072}K^{441/2}$ |
| Pinned blocks in the three-layer count | $2^{1203}K^{11}$ | (2), $b=1$ | $2^{21822}K^{198}$ |
| Pooled short distances | $2^{127}K^{9/4}$ | (2), $b=K^2$ | $2^{2454}K^{105/2}$ |
| Two direct circle calls | $2^{227}K^2$ | §2 | $2^{1458}K^{12}$ |

For the first row $\rho^{-1}=2^{47}LJ^{11}$ and $q=12J/\rho\le2^{51}LJ^{12}$. The second row uses the $2^{14}J^9$ lists of batch 1218. The third uses $q=24KJL$ and $B=8K^2+2$. Other requirements in those arguments, $128K$, $4J/\rho$, $8KJL$, $8K^2+3$, $2J^2+3$ and $2^{245}K^2$, are all smaller. The unchanged average over the rich top lengths is strictly above $3n/(2L)$ and below $11n/(8L)$, a contradiction. Taking $K=\lfloor(n/2^{24072})^{2/441}\rfloor$ whenever positive gives the asymptotic assertion.

For $K=1$, [the separate transfer in batch 1218](../effective-three-column-1218/two-distance.md) uses [the opposite-bin argument](../effective-opposite-bins-1215/theorem.md) with $J=10000$, $b=1$ and all reciprocal densities at most $10^{49}$. Its strongest size input is now $2^{168}10^{882}<10^{933}$. This gives the stated finite cutoff, not a determination of the minimum cutoff.

**Reproduction.** Run **python3 verify.py** for the exact numerical margins and exponent substitutions. This is an arithmetic replay, not a verification of the geometric arguments or a build of Mehta's Lean project.
