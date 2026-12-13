# A five-vertex diameter path leaves a marked octagon under the weak gap

Let $S$ be a set of nineteen distinct planar points determining exactly nine distinct positive distances and having nine strict convex-hull vertices. Suppose its entire diameter graph has three nontrivial components: a path
$$
                             P-U-Q-V-R
$$
on five vertices and two separate single edges. Normalize the second-largest distance to one, let $D>1$ be the diameter and $m$ the minimum, and set
$$
 p=D^2-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$

**Theorem.** If $m\ge w$ (equivalently $p\le m^2+\sqrt3m$, including equality), there are two distinct realized distances each occurring on at most nineteen unordered pairs.

The argument uses the local matched-octagon theorems, not their applications to different diameter graphs. The branching tree of degrees $3,2,1,1,1$ is not addressed: it would leave an extra diameter after the analogous deletion. No other component counts, unrestricted nonagons or unrestricted nineteen-point cases are settled here.

## 1. The original palette and supports

Suppose this were a counterexample. The diameter occurs on just six pairs, so each other distance occurs on at least twenty. By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md) the seven distances below one and the unit distance form a list
$$
       0<m=\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
                         \lambda_{i+1}\le 2\lambda_i .
$$
We retain this common palette when using fewer sites; we never assert that multiplicities transfer.

Each diameter endpoint is strictly exposed by its mate's diameter disk. Thus the nine endpoints are precisely the nine strict hull vertices. The ten nonvertices are at distance at most one from every site, and mutually at distances strictly below one: a nonvertex cannot be farthest from any point by strict convexity of squared distance. By [1030](../second-distance-local-degree2-1030/README.md) a nonvertex has at most two unit neighbors. Call one with two a double and write $j$ for their number. Let $e$ count the unit pairs among the nine strict vertices, called marks. We have
$$
 5\le e\le7,\qquad 20\le\mu(1)\le e+10+j,\qquad j\ge10-e,
$$
where the lower mark bound is [1421](../n19-h9-six-full-centers-strict-stars-excluded-1421/threshold.md) and the upper is [1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md). In particular $j\ge3$.

## 2. The middle vertex carries no mark

Disjoint diameter edges cross strictly. Otherwise their four endpoints are strictly convex and the two diagonals sum to more than $2D$, by the strict triangle inequalities at their intersection. Orient the boundary so $P,R,U,V$ are in cyclic order; this is possible since $PU$ and $RV$ cross. As $QU$ crosses $RV$ and $QV$ crosses $PU$, the point $Q$ lies on the open chain $P$ to $R$ avoiding $U,V$.

Each external diameter crosses $PU$ and $RV$. If it joined the open chains $PR$ and $UV$ (chains read in the stated orientation), crossing $QU$ would require its first endpoint after $Q$, and crossing $QV$ would require that endpoint before $Q$. Hence it joins $RU$ to $VP$. Name the external diameters $A_1B_1,A_2B_2$; their mutual crossing gives the order
$$
                 P,\ Q,\ R,\ A_1,\ A_2,\ U,\ V,\ B_1,\ B_2 .
$$

Now $QA_i$ cannot be a mark: it is disjoint from and does not cross $PU$, and their quadrilateral's diagonals are $QU=D$ and $PA_i\le1$. Their sum would have to be strictly larger than $D+1$. Likewise $QB_i$ cannot be a mark by using $RV$. Nor are $PQ,QR$ marks: either segment is disjoint from and does not cross $A_1B_1$, with both diagonals then of length at most one. Thus $PQ,QR<1$. The remaining two distances $QU,QV$ are diameters, as required.

For use below, $D\le\sec(\pi/8)<1.1$. Indeed $PU,RV,A_1B_1,A_2B_2$ induce exactly four independent diameters, so all cross distances between these four edges are at most one. Some two unoriented directions are separated by at most $\pi/4$ on the projective circle of length $\pi$. Orienting their diameter vectors to that angle and exchanging heads gives $2D\cos(\pi/8)\le2$.

## 3. The middle vertex carries no double

Let $X$ be a nonvertex with $QX=1$. The ray $QX$ is strictly between $QU$ and $QV$. Indeed
$$
 \cos\angle PQX\ge PQ/2>PQ/(2D)=\cos\angle PQU
$$
by $PX\le1$, and similarly $\angle RQX<\angle RQV$. These angles are measured in the strict vertex sector at $Q$, with the rays to $R,U,V,P$ in order. This proves the wedge claim.

At either radius-one step from $Q$ toward $U,V$, each external endpoint $W$ is at distance strictly below one, since $W$ is within one of both ends of the corresponding diameter and the step is interior. On the unit circle at $Q$ the open disk at $W$ cuts out a short arc, which therefore contains the entire intervening angular interval. Hence $WX<1$. Also $UV\le1$, so
$$
           UX^2,\ VX^2\le (D-1)^2+1/D<1 ,
$$
by the cosine law in the mate wedge and $1<D<1.1$.

Thus only $P$ or $R$ could supply a second unit contact. If $PX=1$, then $P,Q$ have common diameter mate $U$ and common unit partner $X$. Write $z=PQ<1$. The two points $U,X$ on the perpendicular bisector must be on the same side of $PQ$, as the opposite heights sum to at least $\sqrt3>D$. Consequently
$$
       UX=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w\le m ,
$$
impossible. The strict inequality follows by rationalizing the difference: the denominator decreases strictly up to $z=1$. The argument for $R$ uses $V$. This proves that no double uses $Q$, also at $m=w$.

## 4. Two local octagon obstructions

Retain $P,U,V,R,A_1,A_2,B_1,B_2$ and the ten nonvertices. The eight named vertices induce exactly four disjoint diameter pairs, retain **all** $e$ marks, and all their other pairs are below one. The ten further sites are mutually below one and at most one from each of the eight. All $j$ doubles remain, each unit from exactly two of the eight and below one from the remaining six.

* If $e=5$ then $j\ge5$. The local theorem of [1852](../pure-four-diameter-double-contact-closure-1852/theorem.md) permits at most three doubles for this induced octagon with five marks, ten such further sites and the stated ratio palette under $m\ge\sqrt{3/4+p}-\sqrt{3/4}=w$. It does not require full support.
* If $e=6$ or $7$ then $j\ge3$. Take any three doubles. The local theorem of [1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md) excludes both six and seven marks among the eight endpoints in the presence of these three mutually low double sites with the common ratio palette. That local theorem does not even need the weak gap; we used it to retain the doubles.

Both alternatives contradict the public local bounds. This completes the proof. $\square$
