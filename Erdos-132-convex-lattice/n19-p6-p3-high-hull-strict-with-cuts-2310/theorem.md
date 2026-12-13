# Two forced missing adjacencies for a six-vertex and a three-vertex diameter path

**Theorem.** Let nineteen distinct planar sites have at least eleven strict convex-hull vertices. Suppose the diameter graph off its isolates consists exactly of a six-vertex path and a three-vertex path. Normalize the second-largest distance to one and suppose a pair of diameter isolates is at distance one (a **cut**). Write $D$ for the diameter, $m$ for the minimum distance and $\mu$ for unordered multiplicity. If
$$
                    m<w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then $\mu(1)\le19$ or $\mu(m)\le19$. In particular two distinct distances each occur at most nineteen times.

Nine diameter endpoints and the ends of any cut are strict hull vertices by exposure in the corresponding diameter and unit disks. No further extreme sites are needed. The paths in this theorem are the original components, with no pruning. There is no assertion here about the weak gap, the no-cut case, or a different short component.

## 1. Scale

Name the long path $P_1,\ldots,P_6$ in path order; call the two outer vertices of the short path its siblings. The nine diameter endpoints form the active set $A$. Disjoint diameters cross by the strict diagonal-sum inequality. Consider the four disjoint diameters
$$
                P_1P_2,\quad P_3P_4,\quad P_5P_6,
                \quad\text{one edge of the short path}.
$$
The gaps between their consecutive directions modulo $\pi$ sum to $\pi$. At the two gaps between components, orienting the vectors at the given angle and exchanging heads bounds the norm of their unchanged sum by two. At the other gaps the bound is $D+1$: at most one exchanged length can be $D$ since there is no four-cycle. Hence for
$$
          \alpha=\arccos(1/D),\qquad
          \beta=\arccos((1+1/D)/2)
$$
we have $4\alpha+4\beta\le\pi$. At $D=28/25$,
$$
       \cos(\alpha+\beta)=
       \frac{1325-\sqrt{159\cdot327}}{1568}<7/10<1/\sqrt2 ,
$$
and the angles increase with $D$. Thus $D<1.12$. Put $\sigma=D-1$. Since $w^2+\sqrt3w=D^2-1$, substituting $2\sigma/\sqrt3$ gives
$$
              m<w<2\sigma/\sqrt3,\qquad 7m<1,\quad8m<D.       \tag{1}
$$
Indeed $14(.12)<\sqrt3$ and $16(.12)/1.12<\sqrt3$.

## 2. The two counts

Suppose $\mu(1),\mu(m)\ge20$. Among the ten inactive sites, let $C$ be the cut endpoints, $E$ those with unit partners but no cut, and $I$ those without a unit partner. Write
$$
          c=|C|,\quad i=|I|,\quad B=C\cup E,\quad b=10-i .
$$
A unit partner is a support. Every site in $E$ has only active supports, at most two by the abstract local theorem of [1030](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/second-distance-local-degree2-1030/README.md) since there is another inactive site.

Use [1960](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2, with nine active vertices, two components containing multiple edges, and no straight-step defects (the paths have no fan of degree three). Let $r=1,2$ count the jumps occupied by cuts, each a pair of opposed active gaps. Since the jumps use disjoint gaps, $c\ge2r$. The active unit pairs (marks) occupy at most $7-2r$ slots: the three switches of the long path, each joining the ends of a three-edge subpath, and two legs per vacant jump. The short path has no switch. There are at most $4r$ arms (active-to-$C$ units), and the number of cuts is at most $c-r$. Hence
$$
       20\le (7-2r)+4r+(c-r)+2(10-c-i)=27+r-c-2i.           \tag{2}
$$
In particular $2i\le7-r\le6$.

By the local active-pair estimates of [2106](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md) §1 in a diameter forest at $D<5/4$, all active distances exceed $w$ except possibly between leaves with a common diameter mate. This uses only the pairwise comparisons there, not the additional separation assumption on all sibling pairs. Here the only exception is the sibling pair of the short path; let $\varepsilon$ be one when it is a minimum pair and zero otherwise.

The mixed theorem of [2221](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md) applies in case (a), since there are two components, $D<1.16$ and $m<w$.

* The $q$ minimum pairs between $A$ and $B$ form a matching. Every support of the matched inactive vertex must be a diameter mate of its matching active vertex. Thus cut sites cannot be matched and $q\le b-c$.
* The minimum graph on $B$ has maximum degree two and no cycle of order at most eleven. It has $k\ge1$ path components, including singletons, and $b-k$ edges. For $b\ge3$ each edge joins consecutive vertices in the strict convex order on $B$.
* Minimum edges from $I$ to $A\cup B$ number at most $3i$ minus the minimum vertex-cover size for the minimum graph on $I$. For $i\le3$ the internal edge count minus this cover size is at most $[i=3]$, the indicator of $i=3$.

Consequently
$$
       20\le\varepsilon+q+b-k+3i+[i=3]
          \le20+\varepsilon+i+[i=3]-c-k .                   \tag{3}
$$
Since $c\ge2$ and $k\ge1$, we have $i\ge2$. Now $b\le8$; by (1) even seven minimum steps cannot link a cut pair. Thus $k\ge2$, excluding $i=2$ by (3). We have **$i=3$**. Then (2) forces $r=1,c=2$ with equality, and $b=7$. In particular:

* there is one cut, its two sites have both arms each, and every switch is marked;
* all five sites of $E$ have two active supports;
* (3) gives $5\ge q\ge3+k-\varepsilon\ge5-\varepsilon$.

## 3. All four long-path displacements are minimum

A matched site in $E$ has two supports, so its active partner must be an internal vertex, and the supports are its two diameter mates. The supports have span $z<1$, since each diameter crosses the cut, putting these two mates on the same side, and the cut crosses every disjoint unit pair by 1960. Their common unit site lies on the perpendicular bisector on the same side as the pivot (the other intersection would be more than one away from the pivot). Thus the matching distance is
$$
              m=F(z):=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}.
$$
By rationalization $F$ is strictly increasing at positive spans.

If $\varepsilon=0$, then $q=5$ and $k=2$. The four internal vertices of the long path and the pivot of the short path are all matched.

If $\varepsilon=1$, at least four distinct internal vertices are matched, so some internal vertex of the long path is matched. For that actual pair, $m=F(z)$ with $z>w$: its two mates are not both leaves, so the comparison of 2106 applies to their span. The two siblings of the short path have span $m$. A site supported by both would have distance $F(m)<F(z)=m$ from the short pivot, which is impossible even for an unmatched site. Thus that pivot cannot be matched to any site in $E$, giving $q\le4$. We obtain $q=4$, $k=2$, and again all four internal vertices of the long path are matched.

For $2\le j\le5$, let $X_j$ be the image of $P_j$ in this matching, supported at $P_{j-1},P_{j+1}$. All four spans $P_{j-1}P_{j+1}$ equal one common $z$. On $P_1,P_2,P_3,P_4$ the switch mark gives $P_1P_4=1$. Project onto the line from $P_2$ at zero to $P_3$ at $D$. The respective coordinates of $P_1,P_4$ are $D-z^2/(2D)$ and $z^2/(2D)$ by their exchanged distances to $P_2,P_3$. They have equal absolute heights on the same side since $P_1P_2$ and $P_3P_4$ cross. Hence
$$
                 1=D-z^2/D,\qquad z^2=D\sigma .
$$
The derivative of $\sqrt{x^2-z^2/4}$ is decreasing on $[1,D]$, giving $m\le\sigma/\sqrt{1-z^2/4}$. In particular
$$
          z^2/m^2\ge(D/\sigma)(1-z^2/4)>
                (1.12/.12)(1-1.12(.12)/4)>9.                 \tag{4}
$$

## 4. The forced segment

A cut separates the active polygon into two forward chains. The diameter cells in these chains are coordinatewise ordered by crossing and cover every index. Each component occupies consecutive indices in each chain; its path alternates single steps between the chains (1960). Thus up to orienting the long path and naming the chains, their long-path blocks are
$$
                    P_1,P_3,P_5\qquad P_2,P_4,P_6
$$
in that order on the two chains. Indeed choose $P_1$ to be the path end at the first cell of the component and read toward the last. The location of the short path in the other blocks is immaterial.

Let $K$ be the intersection of the closed unit disks at active centers. Its interior contains the midpoint of two distinct inactive sites. By [2255](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2, with no strict intermediate mates in a fan, all nine circles give connected positive arcs and no three are tight together. The arc order is the cyclic center order: the reversed outer normal on an arc strictly exposes its center among the actives. Every site of $B$ is a junction on that boundary since each has two active supports, **including the cut endpoints** by both arms. The intersection is strictly convex, so the junction order also gives the strict convex order of $B$.

The two displayed blocks produce consecutive pairs of junctions
$$
            (X_2,X_4)\qquad (X_3,X_5)
$$
in that cyclic order, since each pair bounds the positive arc of its common support and no other junction lies on that arc. No unlisted single can intervene. Both adjacencies are nonminimum by (4): the respective pivots are $z>3m$ apart, while each image moves only $m$.

The seven-vertex minimum graph on $B$ has $k=2$ paths, so its five edges exhaust **all other cyclic adjacencies**. In particular the forward segment from $X_4$ to $X_3$ avoiding those two missing gaps consists entirely of minimum edges. But $P_4P_3=D$ and both are matched. Even six steps on $B$ plus the two matching steps would cost at most $8m<D$ by (1). This contradiction completes the proof. $\square$

[verify.py](verify.py) checks the strict scalar margins, both count alternatives, and the forced segment for all placements of the three other junctions. Run **python3 -IB verify.py** with assertions and compare [replay.txt](replay.txt). No coordinate search or formal proof-assistant check is being claimed.
