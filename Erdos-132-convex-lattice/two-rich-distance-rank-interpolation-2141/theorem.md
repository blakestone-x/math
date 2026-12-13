# Distance rank versus sparse support for two rich lengths

Let $S$ be a set of $n$ distinct planar sites, and $0<a<b$ two realized lengths. Set
$$
 k=\#\{\text{distinct distances in }S\text{ at least }a\},
 \qquad K=k\log(2k).
$$
Thus $k$ is the rank of the **smaller** length when distances are ordered largest first. For any $X\subseteq S$ of size $t$, write $d(y)$ for the number of pins $x\in X$ with $|x-y|\in\{a,b\}$. This is an ordered incidence count, so edges within $X$ count twice.

**Theorem.** With an absolute constant $C$,
$$
                  \sum_{y\in S}(d(y)-1)_+\le C t K^{2/3}.             \tag{1}
$$
In particular, if both lengths are rich (each on more than $n$ unordered pairs), any vertex cover of their union has size $\Omega(n/K^{2/3})$, and so does **every inclusion-maximal matching**, including a maximum one. More generally, if the union has $E>n$ edges, replace $n$ in the numerator of this conclusion by $E-n$.

Indeed, taking $X$ a cover gives $E\le\sum_y d(y)\le n+C t K^{2/3}$. The endpoints of a maximal matching form a cover, and simultaneous richness gives $E\ge2n+2$.

For example, if the two rich lengths have union matching number $O(\sqrt n)$, then
$$
                   k=\Omega(n^{3/4}/\log n).
$$
This follows by rearranging (1) and using $k\le\binom n2$; the implicit constant here depends on the assumed matching bound. Thus ranks $O(\sqrt n)$ cannot suffice at the square-root matching scale. No separation, diameter ratio, or general-position hypothesis on the sites is required. Compare [fixed-rank constants](../fixed-rank-rich-distance-matchings-2132/theorem.md) and [near-diameter constructions](../two-rich-near-diameter-matchings-2136/theorem.md). We do not claim sharpness in $k$, nor a solution to the two-rare-distances problem.

## 1. Two geometric inputs

We use these results in their indicated ranges:

* Matoušek's shallow cutting theorem for planes in three dimensions, in the general parameter form recorded by [Chan, SoCG 2019, p. 24:3, definition before Lemma 1 and footnote 2](https://drops.dagstuhl.de/storage/00lipics/lipics-vol129-socg2019/LIPIcs.SoCG.2019.24/LIPIcs.SoCG.2019.24.pdf#page=3); see also [Matoušek, Reporting points in halfspaces](https://doi.org/10.1016/0925-7721(92)90006-E). With $t$ nonvertical planes, points with at most $L$ planes strictly below them are covered by $O(r(1+Lr/t)^2)$ cells, with at most $t/r$ planes crossing a cell. We use the ordinary simplicial version, **not** a requirement that these cells be downward prisms.
* [Mathialagan, On Bipartite Distinct Distances in the Plane](https://doi.org/10.37236/9687), [preprint Theorems 1.3 and 1.4](https://arxiv.org/pdf/1912.01883#page=2). For two disjoint planar sets of sizes $2\le u\le v$, their full cross product determines $\Omega(\sqrt{uv}/\log(2v))$ distinct lengths. The theorem for $u\le v^{1/3}$ is even stronger, without the logarithm. No single-point case or positive-density extension of this result is assumed.

## 2. Grouping targets by their far pins

For $y\in S$ let
$$
              F(y)=\{x\in X:|x-y|\ge a\},\qquad H(y)=|F(y)|.
$$
In particular $d(y)\le H(y)$. Suppose $2\le h\le t$ is an integer. Any collection of targets with $h\le H(y)<2h$ can be partitioned into $O(t/h)$ nonempty groups $Y$ with
$$
             \left|\bigcap_{y\in Y}F(y)\right|\ge h/2,
             \qquad
             \left|\bigcup_{y\in Y}F(y)\right|\le3h.                 \tag{2}
$$

To prove this, choose $a'\in(0,a)$ strictly above all smaller ranges in the finite table $X\times S$. Then $|x-y|\ge a$ is equivalent to the lifted point $(y,|y|^2)$ lying strictly above the plane
$$
                         z=2x\cdot y+(a')^2-|x|^2 .
$$
There are no equalities. If necessary perturb the planes to general position preserving all the finitely many strict signs. This perturbation is for grouping only; the actual distances are unchanged.

Apply the shallow cutting result with $L=\min(t,2h)$ and $r=\lceil2t/h\rceil$. Here $r\le t$, $r=O(t/h)$ and $Lr/t\le6$. There are $O(t/h)$ cells with at most $h/2$ planes crossing each. If a lifted point is on a cell boundary, take a nearby representative in a cell interior with all plane signs unchanged: a whole open ball has those same signs and the same admissible level, and finitely many simplex boundaries cannot cover the ball. Assign each target just once. Within a cell, only crossing planes can have different signs on the representatives. Relative to any one representative there are thus at most $h/2$ pins whose far status can change anywhere in the group. This proves both parts of (2), including all ties at distance $a$.

For $h\ge4$ and $s=|Y|\ge2$, the common pins in (2) and $Y$ are disjoint because $a>0$. Every cross distance belongs to a list of size $k$. Each side has at most $2k^2$ sites: use any two distinct sites of the other side as centers, assign their two radii from the list, and intersect circles. Both sides have size at least two. Mathialagan's result therefore gives
$$
                              h s=O(K^2).                         \tag{3}
$$

## 3. Very large depths

The following bound avoids any loss depending on $\log t$ from groups consisting of a single target. For **any** $Y\subseteq S$,
$$
                       \sum_{y\in Y}H(y)\le t+6k^2|Y|.             \tag{4}
$$
Lift $Y$ to the paraboloid as above, using the unperturbed sites. All lifted sites are vertices of their convex hull, as is seen by the tangent planes. Its edge graph is planar and has at most $3|Y|$ edges, also in smaller affine dimension.

For a fixed pin, the lifted vertices at distance at least $a$ in the original plane are a linear superlevel set: use the functional $(y,z)\mapsto z-2x\cdot y$ with threshold $a^2-|x|^2$. If nonempty they induce a connected subgraph. Indeed each nonmaximizing vertex has an improving incident edge: a plane cutting off just that vertex meets the segment to a maximizer at a higher value, so some vertex of the section, on an incident edge, has higher value. This argument works inside the affine span, with the segment case immediate. The maximizing face itself has connected edge graph. Climbing to that face thus stays in the prescribed superlevel set, with equality permitted at the start.

Consequently the number of far targets for the pin is at most one plus the number of hull edges joining two of them. Each such edge can be counted by at most $2k^2$ pins, by the two-circle bound. Summing gives (4). In particular for $Y=\{y:H(y)\ge12k^2\}$ we obtain $\sum_{y\in Y}H(y)\le2t$.

## 4. Summing the excess

Depths zero and one have no excess. Split the remaining depths below $12k^2$ into ranges $[h,2h)$ for powers of two $h\ge2$, and apply (2) to each. In a group $Y$ of size $s$, all label neighbors lie among at most $3h$ pins. Two distinct pins have at most eight common label neighbors by the four circle assignments. Hence
$$
     \sum_{y\in Y}\binom{d(y)}2\le8\binom{3h}2,\qquad
     \sum_{y\in Y}(d(y)-1)_+=O\!\left(\min(h^2,h\sqrt s)\right).
$$
For the second inequality use $(d-1)_+\le\binom d2$, and separately $(d-1)_+^2\le2\binom d2$ followed by Cauchy–Schwarz. No assumption that all targets have degree exactly two is involved.

* For $h\le K^{2/3}$, or $h=2$, use $O(h^2)$ per group. The geometric sum of $O(th)$ over these scales is $O(tK^{2/3})$.
* For $h>K^{2/3}$, $h\ge4$ and $s\ge2$, (3) gives $O(K\sqrt h)$ per group. The geometric sum of $O(tK/\sqrt h)$ over these scales is $O(tK^{2/3})$.
* A singleton contributes at most $2h$, so all singleton groups on the latter scales cost $O(t\log(2k))=O(tK^{2/3})$.

Adding the very large depths proves (1). $\square$

An [independent weaker route](crossing.md) gives a rank obstruction at square-root support without the shallow cutting or complete bipartite distance theorem.
