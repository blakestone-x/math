# A two-row obstruction for a five-vertex diameter broom under the weak gap

Let $S$ be a set of nineteen distinct planar points determining exactly nine distinct positive distances and having nine strict convex-hull vertices. Suppose the entire diameter graph has three nontrivial components: two single edges and the tree of degrees $3,2,1,1,1$ (a path on four vertices with a leaf attached at an internal vertex). Normalize the second-largest distance to one. Write $D>1$ for the diameter, $m$ for the minimum, $p=D^2-1$, and $w=\sqrt{D^2-1/4}-\sqrt3/2$.

**Theorem.** If $m\ge w$, equivalently $p\le m^2+\sqrt3m$ **including equality**, there are two distinct realized distances each occurring on at most nineteen unordered pairs.

The key is to retain all actual double contacts on two rows and use a local three-diameter obstruction on three consecutive columns of vertices. The retained octagon does **not** induce a matching. No other tree shapes, component counts, unrestricted nonagons or unrestricted nineteen-point cases are settled here.

## 1. Counts before any restriction

Suppose this were a counterexample. The diameter has six pairs; every smaller distance therefore has at least twenty. By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md) all lengths below one (called low) belong to the common list
$$
     0<m=\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
                        \lambda_{i+1}\le2\lambda_i .
$$
Each diameter endpoint is strictly exposed by the tangent to its mate's diameter disk. Thus the nine diameter endpoints are precisely the strict hull vertices. The other ten sites, called nonvertices, are at most one from each site and mutually at low distances: no nonvertex can be farthest from any point, by strict convexity of squared distance. Each has at most two unit contacts by [1030](../second-distance-local-degree2-1030/README.md). A nonvertex with two is a **double**, and a vertex with at least one unit contact to a nonvertex is a **center**.

Let $e$ count the unit pairs of hull vertices (marks), and $j$ the doubles. We use these public bounds on the **original** set:

* [1421](../n19-h9-six-full-centers-strict-stars-excluded-1421/threshold.md) and [1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md) give $5\le e\le7$. Under the weak gap [1857](../n19-h9-seven-marks-weak-gap-excluded-1857/theorem.md) excludes seven, hence $e\in\{5,6\}$.
* The [1589 roll-up](../../notes/Fathom-proof-batch-2026-12-12-1589utc.md) bounds the number of centers by seven, including the exclusions of eight and nine centers.

Since $20\le\mu(1)\le e+10+j$, we have $j\ge10-e\ge4$.

## 2. The retained octagon and the one exceptional mark

Write the tree as $P-U-Q-V$ with the other leaf $X$ at $U$. Disjoint diameters cross strictly: otherwise their four endpoints are strictly convex and the two diagonals sum to more than $2D$, by the strict triangle inequalities at the crossing of those diagonals. As $UP,UX$ both cross $QV$, orient the boundary and name the two leaves at $U$ so the order is $P,X,Q,U,V$. In fact $P,X$ both lie on the chain between $V,Q$ avoiding $U$. Each external diameter must cross $QU$ and hence has one endpoint on the chain from $Q$ to $U$ avoiding $V$. To cross both $UP$ and $QV$ its other endpoint must lie between $V$ and $P$ on the opposite chain. The two external edges cross each other. Thus we can name them $A_1B_1,A_2B_2$ with cyclic order
$$
             P,\ X,\ Q,\ A_1,\ A_2,\ U,\ V,\ B_1,\ B_2 .
$$
Omit $X$ from this list and number the remaining vertices as follows:
$$
\begin{array}{c|cccccccc}
  &0&1&2&3&4&5&6&7\\ \hline
  &Q&A_1&A_2&U&V&B_1&B_2&P .
\end{array}
$$
The diameters on these eight are exactly $04,15,26,37$ and **also** $03$.

We have $D<1.10$. Indeed, for the four disjoint diameters arrange their unoriented directions on the projective circle of length $\pi$. For two vectors oriented at the smaller angle $\omega$, exchanging heads bounds the norm $2D\cos(\omega/2)$ of their sum by two, except for the pair $04,37$ where the bound is $D+1$. In particular the directions are distinct. At most one cyclic gap can use the weaker bound, so
$$
                  6\arccos(1/D)+2\arccos((1+1/D)/2)\le\pi .
$$
At $D=1.10$ the two angles exceed $.425$ and $.30$ by $\cos x\ge1-x^2/2$, giving a left side greater than $3.15>\pi$.

Every step-one and step-two pair on the octagon is low. Indeed for $i,i+k$ with $k=1,2$ modulo eight take the opposite-index diameter $i+k+1,i+k+5$. The two segments are disjoint and noncrossing. Neither diagonal of their quadrilateral has index step four; at most one can be the extra diameter $03$. Their sum is therefore at most $D+1$, so the given pair has length strictly below one.

At $U$, the point $X$ lies on the open short radius-$D$ arc from $P$ to $Q$, by the displayed order and the diameter bound on the three mates. If a point is within one of both $P,Q$, it is strictly within one of $X$: its closed unit disk cuts the radius-$D$ circle at $U$ in a short arc containing both endpoints (the center cannot equal $U$, and $D>1$). Thus $X$ has no unit contact to the nonvertices or to any external endpoint. Also $XP,XQ<PQ<1$ by the arc order, while $XU=D$. Hence the only original mark lost by omitting $X$ could be $XV$.

In fact $PV<XV\le1$. The angle $\angle QUV=\arccos(UV/(2D))$ exceeds $\pi/3$ since $UV<1$. The rays $UX,UP$ occur strictly between $UQ$ and $UV$, in that order: they lie on the same side of $UQ$ as $V$ by cyclic order and their angles from $UQ$ are at most $\pi/3$. The cosine law gives the strict comparison. Thus $47$ is low. The original marks consist of $XV$ if unit, and some of these six step-three pairs:
$$
\begin{array}{c|ccc}
 \text{column}&0&1&2\\ \hline
 \text{possible marks}&05,\ 14&16,\ 25&27,\ 36.
\end{array}                                                     \tag{1}
$$
In particular at least $e-1$ of the six must be marks. We have made no inference about the multiplicities of ranks after deleting a vertex.

## 3. Double contacts on two rows

Let $K$ be the common intersection of the eight closed unit disks at the retained vertices. The disk at $X$ is redundant and strictly contains $K$ by the short-arc argument with $P,Q$. The midpoint of two distinct nonvertices is strictly inside all eight disks. We verify that each circle gives a positive boundary arc.

For each endpoint of an external diameter, the step of length one toward its mate is strict in all other disks, by strict convexity for the six other centers and $D-1<1$ at the mate. For the remaining four centers use the two same-mate pairs $P,Q$ and $U,V$. For example put $P,Q=(\mp z/2,0)$, $z=PQ<1$, $U=(0,H)$ with $H=\sqrt{D^2-z^2/4}$, and let
$$
                    J=(0,h),\qquad h=\sqrt{1-z^2/4}.
$$
The common unit point $J$ is strictly inside triangle $PQU$, so is strictly inside every external disk. It is also strict at $U$ since $H-h<w<1$. For $V=(x,y)$, $VQ=D$ and $VP\le1$ give $|x|\ge p/(2z)>(H-h)/2$, using $H+h>z$, and
$$
               y^2=H^2-z|x|-x^2<(H+h)^2/4 .
$$
Hence $VJ<VU<1$. For $U,V$ exchange $P,V$ and $U,Q$ throughout this calculation. Each such intersection is transverse with all other disks strict, giving positive arcs at both centers.

On any one circle all other disks cut short closed arcs, so the common arc is connected. The positive arcs occur in the cyclic order of their centers: at a contact $Z$ of center $T$, the outward direction $Z-T$ has its negative strictly exposing $T$ among the centers, by expanding $|Z-T'|\le1$ for each other center $T'$. The outward directions run in order around the convex boundary of $K$, and the exposing cones run in order around the strictly convex octagon. An actual double has just two tight circles, meeting transversely, so is a transition between consecutive arcs. Different doubles use different transitions, since each positive arc occurs just once.

Neither transition $70$ nor $34$ can be occupied. For the same-mate pair at spacing $z<1$ its displayed junction has distance
$$
             \sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w\le m
$$
to the common mate, by rationalizing the difference. The opposite intersection has distance at least $\sqrt3>D$ to that mate. Thus the $j$ doubles occupy distinct cells of
$$
\begin{array}{c|ccc}
  \text{column}&0&1&2\\ \hline
  \text{first row}&01&12&23\\
  \text{second row}&45&56&67 .
\end{array}                                                     \tag{2}
$$
The two transition rows are disjoint three-edge paths. In particular at least one middle-column cell is occupied: otherwise $j\ge4$ would occupy all four outer cells, using eight distinct centers, contrary to 1589.

## 4. Paying for a full column

Suppose both cells of one column in (2) are occupied, as well as a cell of an immediately adjacent column. Then **both** candidate marks in the full column of (1) are low.

To see this, read along the row containing the chosen adjacent cell, from the full column toward the adjacent one, reversing the polygon orientation if needed. The full cell and the adjacent cell are two successive gaps on three consecutive vertices. Call these three $B',P',K'$ in that order, and their opposite-index mates $F',Q',O'$ in the same order. The six appear in the cyclic order $B',P',K',F',Q',O'$. Their diameter indices modulo four are $0,1,2$ or $1,2,3$, in either order, so the extra diameter $03$ is absent. They induce exactly $B'F',P'Q',K'O'$ at $D$.

Now apply the **local theorem** of [1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md). The pairs $B'P',F'Q',P'K'$ are low by the step-one bound. Their three distinct occupied cells give three nonvertices with exactly these respective pairs as unit supports among the six. All ten nonvertices are mutually low and at most one from each of the six. The ratio palette of §1 contains every low distance used. Thus 1832 gives $B'Q',P'F'$ both low, precisely the two entries in the indicated column of (1). This test uses the actual contacts, not virtual junctions of a smaller set.

If $j\ge5$, at least two columns are full. Each has an adjacent occupied cell: the middle column has occupied neighbors, and each outer column has a middle neighbor. Hence at most two of the six candidate marks remain, even before allowing the one exceptional pair $XV$. This contradicts $e\ge5$. If $j=4$, then $e=6$ and at least one column is full. If an outer column is full there is a middle neighbor by §3; if the middle column is full there is an outer neighbor since $j=4$. Thus at most four ordinary marks plus possibly $XV$ are available, again a contradiction. This proves the theorem. $\square$
