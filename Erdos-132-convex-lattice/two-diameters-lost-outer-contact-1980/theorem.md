# Two diameter edges and one missing outer contact

Let $n$ distinct planar sites have largest distinct lengths $D>1$ and one. Suppose the entire diameter graph consists of two disjoint edges and isolated sites. Write $A$ for the four diameter endpoints and $F$ for all other sites. A cut is a unit pair within $F$; let $C$ be the set of cut endpoints, $H=A\cup C$, and $\mu$ the unordered multiplicity.

**Theorem.** Assume the cuts form one nonempty connected component, both active cross legs in the unoccupied gap pair are unit, and exactly one of the four outer contacts in the occupied gap pair is missing. Suppose at least one site is incident with neither a diameter nor a unit pair. If $\mu(1)>n$, the third-largest distinct length $d$ exists and $\mu(d)\le n$.

In the notation of the [component ledger](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) this is $q=g=1,\ k_A=0,\ k_C=1,\ i\ge1$. No lower cutoff on $n$ is used. We handle the possible extra contact from the unsupported site by a strict convex-hull exclusion, not by assuming it has only two neighbors in the entire set.

## 1. Setup and witnesses

Assume unit richness. Adopt the notation of [the fully marked case](https://github.com/blakestone-x/math/blob/4d449234b984767ae70c86e97fb1ea2ed67d3cd7/Erdos-132-convex-lattice/two-disjoint-diameters-fully-marked-cuts-1965/theorem.md), renaming or reversing so that the missing outer contact is $QX_1$. In strict polygon order on $H$ we have
$$
       P,\ X_1,\ldots,X_s,\ R,\ Q,\ Y_1,\ldots,Y_t,\ T ,
       \qquad s,t\ge1,\qquad c=|C|=s+t .
$$
Writing pair names for lengths, the exact data are
$$
  PQ=RT=D,\qquad PR=QT=TX_s=PY_1=RY_t=1,\qquad QX_1<1.       \tag{1}
$$
All other active sides and active-to-cut pairs are subunit by the component ledger. In particular $d$ exists. The cuts $X_aY_b$ form a staircase from $(1,1)$ to $(s,t)$ with steps increasing one index by one. Indeed the cells are comparable by strict crossing, all indices occur and a simultaneous advance disconnects the graph.

Let $i$ count the sites of $F$ incident with **no** unit pair anywhere. Among the remaining sites outside $H$ a single has one active unit contact and a junction site has two; neither has a cut. Write $S,j$ for their respective counts. By the component ledger
$$
             \mu(1)-n=j-i,\qquad j\le2 .
$$
Consequently $i=1,\ j=2,\ n=c+S+7$. Denote the unsupported site by $W$.

Here the active trapezoid of §2 of the fully marked case is unchanged. Put $x=PT,\ y=RQ$; then $x,y\le d$ and $D^2=1+xy$. The two junctions $J$ and $K$ supported respectively by $P,T$ and $R,Q$ are **both sites**. To recall why, a cut strictly separates the two support blocks, and a site outside $C$ cannot have active unit neighbors on opposite sides of it. For each block only the intersection of its two unit circles nearer the other block can lie in all four disks. Thus the geometry of (3)–(5) there applies: in coordinates with
$$
 P=(-x/2,0),\quad T=(x/2,0),\quad R=(-y/2,h),\quad Q=(y/2,h),
 \qquad h=\sqrt{1-(x-y)^2/4},
$$
we have $J=(0,\sqrt{1-x^2/4})$, $K=(0,h-\sqrt{1-y^2/4})$. In particular
$$
 \begin{gathered}
 d\ge JK\ge\sqrt3-1>1/\sqrt2,\qquad JR,JQ,KP,KT<d,\\
 ZJ<\max(ZR,ZQ),\qquad ZK<\max(ZP,ZT)\qquad(Z\in F).          \tag{2}
 \end{gathered}
$$
The upper bound on $JK$ uses the absence of a cut through a junction. The last comparisons use only the active trapezoid: for example $PJ$ lies strictly between the rays $PR,PQ$, and extending the unit step on the mate ray to $Q$ does not decrease its distance from $Z$ because $PZ\le1$. None of these comparisons requires $QX_1=1$.

The disk at $W$ of radius $d$ contains **all** sites. It has at most two contacts in $H$, by the large-radius proof in §2 of [the sparse staircase theorem](../two-diameters-sparse-staircase-contacts-1967/theorem.md). Here is the transfer. Either diameter with either remaining active vertex has triangle circumradius $D/(2h)<1/\sqrt2$, since $2h^2-D^2=1-(x^2+y^2)/2>0$. Thus a containing $d$-disk cannot be tight at both ends of a diameter: on their perpendicular bisector a center that far from the midpoint is beyond the circumcenter for the active vertex across the diameter, putting that vertex outside the disk. All remaining contact directions are pairwise at angle at most $\pi/2$. Each vertex of $H$ still has a witness at distance one enclosing the entire set in a unit disk: take a cut partner in $C$ for a cut endpoint and use $J$ or $K$ for each active vertex, **including $Q$**. For three tight contacts, the witness for the middle ray thus lies at distance greater than $d$ from the two extreme contacts by the dot-product comparison there. Those two distances are at most one and must equal one. Three points cannot be common to the two circles of different radii. This proves the transfer.

## 2. The three intact arcs and the shortened list of junction charges

At a center $L=P,T,R$ the unit contacts in $F$ are on the closed unit arc between its selected junction $U$ and the indicated cut endpoint $V$. Here is the full ordering table; $M$ is the unit active partner, $L'$ the diameter mate, $N$ the adjacent cut vertex in $H$, and $N'$ the adjacent active vertex:
$$
\begin{array}{c|ccccccc}
 L&M&U&L'&V&N&N'&\text{opposite junction }U'\\ \hline
 P&R&J&Q&Y_1&X_1&T&K\\
 T&Q&J&R&X_s&Y_t&P&K\\
 R&P&K&T&Y_t&X_s&Q&J
\end{array}                                                     \tag{3}
$$
The rays from $L$ occur, in the appropriate orientation, in order
$$
                   N,\ M,\ U,\ L',\ V,\ N' .
$$
This follows from convexity and the trapezoid ray order just used in (2). All directions from $L$ to sites lie in the open semicircle about $LL'$. The two arc cuts use $NV=N'U=1$. Indeed $NV$ is the first or last cut, and $N'U$ a junction support. The disk at $N$ prohibits continuing the arc beyond $V$, and the disk at $N'$ prohibits continuing past $U$. Thus singles lie strictly between $U,V$. Distance from $N$ increases strictly along the arc from $U$ to $V$; distance from $N'$ decreases strictly.

For each row of (3),
$$
                         U'V<U'U\le d.                       \tag{4}
$$
In fact $U'$ is on the $V$ side of the diameter line $LL'$ by the opposite junction's ray order at $L'$. We have $LU'=w<d$, $MU'=ML=LV=1$ and $MV\le1$. Thus
$$
             \angle MLU'=\arccos(w/2)>\pi/3\ge\angle MLV.
$$
In the common semicircle $LU'$ is beyond $LV$, proving (4). The inequalities (2) already show a junction can meet $C$ at $d$ only opposite a unit contact to one of the two other actives. Since $QX_1$ is missing, the only such candidates are exactly $KY_1,KX_s,JY_t$, all excluded by (4). No junction has a $d$-neighbor in $H$ or at $W$, by this and (2).

For a single on any arc in (3), distance to a fixed site other than its center is strictly below the larger of the endpoint distances, by angular comparison within the open semicircle. This excludes every $d$-pair of that single with $W$, with another single or with a junction, since neither $U$ nor $V$ can have a cut to any such target.

## 3. At the center missing its cut contact

The rays from $Q$ are in order
$$
                      Y_1,\ T,\ K,\ P,\ X_1,\ R             \tag{5}
$$
in the open semicircle about $QP$. Every $Q$-single $B$ lies strictly between the rays $QK,QX_1$. For the first endpoint $BR<1=KR$ and $BQ=KQ=1$ give $\angle RQB<\angle RQK$. For the second put $z=QY_1$ and $e=QX_1$, both strictly below one. We have
$$
       \cos\angle Y_1QB>z/2,\qquad
       \cos\angle Y_1QX_1=\frac{z^2+e^2-1}{2ze}<z/2
$$
by $BY_1<1$ and $X_1Y_1=1$. The order (5) now gives the asserted interval. Distances to $Y_1$ and $R$ on this unit arc vary strictly monotonically in opposite senses.

As $QT=QK=1$ and $QK$ lies between $QT$ and $QB$, we have $BK<BT\le d$. No two $Q$-singles are at $d$: the farther from $K$ is strictly nearer to the other single than to $K$. Also $BJ<KJ\le d$. Indeed $QJ$ is on the $X_1$ side of $QP$, and
$$
          \angle TQJ=\arccos(QJ/2)>\pi/3>\angle TQB
$$
by $TJ=QT=1$ and $BT<1$. This proves the strict comparison by (5). We have now excluded every $d$-pair among singles and junctions except possibly $JK$.

At most one $Q$-single can be at $d$ from $W$: the unit circle at $Q$ meets the closed $d$-disk at $W$ in a short arc containing $K$ strictly by (2). From $K$ the selected singles are on one side in an angular interval of width below $\pi$. Only one can be on the boundary of that disk. We keep this possible extra pair.

## 4. Polygon flanks

At a pin in $H$, the longer entries (those above $d$) form one block of the other vertices in cyclic order. In particular the block at $Q$ is $(T,P)$, and the block at $X_1$ starts at $Y_1$, **not** at $Q$. All other entries follow the cut intervals and (1). Every $d$-target in $H$ must immediately flank the block, by the acute scan of [batch 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md). As in the fully marked case, start at the diameter ray for an active vertex, or a cut ray for a cut endpoint; all deviations are acute, and the intervening subunit vertex is visible by §1. Apply the test in both directions. In particular $RQ<d$ at pin $Q$, since $X_1$ intervenes from $P$ toward $R$. Thus
$$
                          D^2=1+xy<1+d^2.                     \tag{6}
$$

A single can meet $H$ at $d$ only at an immediate polygon neighbor of its support. We detail the exterior issue. All sides of $H$ have length at most $d$ by (1) and the cut lists. For each side $A_0 A_1$, orient it so some inner witness $Z$ satisfies $A_0Z\ge1$, $A_1Z=1$, and there is a possibly identical inner witness $Z'$ with $A_1 Z'\ge1$, $A_0 Z'\le1$. For adjacent cut vertices take their common cut partner for both witnesses. For active-to-cut sides the witnesses in order are
$$
      P X_1: Y_1,Y_1;\quad R X_s: T,Y_t;\quad
      Q Y_1: P,X_1;\quad T Y_t: R,X_s .
$$
For the active sides $PT,QR$ take respectively $Q,R$ and $P,T$. In particular on the side $QY_1$ the second witness has $QX_1<1$ as allowed.

To check the test, use coordinates $A_0=(0,0), A_1=(b,0)$ with the polygon above. For a single $B=(t_0,b_0)$ below or on that line, $BZ,BZ'\le1$ implies $0<t_0<b$: each witness projects strictly inward from its corresponding endpoint, and the squared distance there is at least one. In detail for $Z=(z_0,a_0)$, $\Delta=A_0 Z^2-1\ge0$ gives $2bz_0=b^2+\Delta$ and $0<A_0B^2\le2z_0t_0-\Delta$. For $Z'$ apply the reverse estimate with $2b(b-z'_0)\ge b^2+((A_1Z')^2-1)$. Consequently
$$
 A_0B^2<b^2,\qquad A_1B^2\le b^2-\Delta+(\Delta-b^2)t_0/b<b^2 .
$$
Thus on any exposed side both endpoints are too near. From outside, rays to all remaining $1$- and $d$-targets follow the far chain of the polygon in angular order; if the pin is on a side use the inward semicircle, and if inside use cyclic order. This is the far-chain argument of §3 of the fully marked case. The $d$-rays make acute angles to the unit support ray by (6), so the same acute scan excludes intervening vertices. This proves the single localization.

## 5. Inventory and the exposed-single saving

In the polygon, the mutually eligible $d$-positions have the following budget.

* Between the two cut lists only missing corners at bends of the staircase can occur: a vacancy must immediately adjoin an occupied interval in both row and column. These two neighboring cells differ by $(1,1)$ and are joined via the other corner because the path is connected. There are at most $c-3$ such positions if $c\ge3$, none if $c=2$. No same-list pair flanks the opposite block.
* There is at most one starting candidate $PY_2$ (only if the first step increases the $Y$ index), and at most one ending candidate from $RY_{t-1},TX_{s-1}$ according to the last step. Indeed the reverse tests require respectively $X_1Y_2=1$ and one of $X_sY_{t-1},X_{s-1}Y_t$ unit. Ignore nonexistent indices. The old $QX_2$ cannot flank the block at $Q$. The candidate $PT$ requires $s=t=1$ by its two flank tests, when there are no starting, ending or bend candidates. Thus the total of these first two bullets is at most $c-1$ in all cases.
* Allow the missing $QX_1$ itself, for a total so far of at most $c$. The only remaining polygon candidates are $TY_1,PX_s,QY_t$. To check exhaustion, at $P,R,T$ the blocks are $(R,Q,Y_1),(Y_t,T,P),(X_s,R,Q)$ respectively. At $Q$ and $X_1$ use the blocks in §4, so the old $RX_1$ fails the reverse test. All remaining cut rows are their cut intervals extended by the present outer marks as applicable.

For each row of (3), count its singles together with the polygon pair $N'V$. There is at most one contact from those singles to $N$, and at most one from those singles or $V$ to $N'$, by strict monotonicity. This costs at most one plus the number of singles of that center, covering exactly the three remaining polygon positions and the singles' possible flanks.

Let $S_Q$ be the number of $Q$-singles. Their possible contacts to $H$ are to $R,Y_1$, at most one per target. We claim that **including** the possible contact to $W$, their cost is at most $1+S_Q$. This is immediate for $S_Q=0$ or $S_Q\ge2$ and also when there is no $W$-contact. Suppose therefore that $S_Q=1$ and its single $B$ is at $d$ from $W$.

Then $B$ is strictly exposed by the enclosing $d$-disk at $W$. The edge $BQ$ must cross the cut $X_1Y_1$ in relative interiors, by the half-lens comparison of the component ledger. In the strict hull order the vertices $X_1,R,Q,Y_1$ occur in that order, so $B$ lies on the open chain from $Y_1$ back to $X_1$ not containing $Q$. In particular $B$ and $P$ are on the **same open side** of $RY_1$. If $BR=BY_1=d$ then both $P$ and $B$ are on the perpendicular bisector of $RY_1$, since $PR=PY_1=1$. Writing $M_0$ for the midpoint gives
$$
       0<BM_0=\sqrt{d^2-RY_1^2/4}
           <\sqrt{1-RY_1^2/4}=PM_0.
$$
Thus $B$ is strictly between $P$ and $M_0$, in the interior of the nondegenerate triangle $PRY_1$. This contradicts exposure. The claimed saving follows.

Finally the total, counting the polygon budget before the three slots, all four centers' slot costs including the possible $W$-single pair, the possible $JK$, and the contacts from $W$ to $H$, is
$$
                         \mu(d)\le c+(4+S)+1+2=n.
$$
This proves the theorem. The accompanying **verify.py** checks the literal cyclic inventory and the last finite ledgers; run **python3 -B verify.py** and compare with **replay.txt**. The argument is analytic. No assertion of external review, formal verification or priority is made.
