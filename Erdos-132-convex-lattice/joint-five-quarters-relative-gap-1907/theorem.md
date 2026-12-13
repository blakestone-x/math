# A weighted multiplicity bound away from a thin top gap

For $n$ distinct planar sites put the second-largest distinct distance at one, denote the diameter by $D>1$ and minimum distance by $m$, and count unordered pairs at $1,m$ by $N,M$, respectively. Put
$$
                         p=D^2-1,\qquad \tau=p/m .
$$

**Theorem.** Uniformly over these sets,
$$
                    \min(N,M)\le\frac{5n}{4}
                                 +O(1+\sqrt{n/\tau}).                 \tag{1}
$$
In particular if $n\tau\to\infty$ then $\limsup\min(N,M)/n\le5/4$, strictly below $9/7$. No sharpness of $5/4$ is asserted.

The weighted form is stronger. As in [the relative-gap argument](../joint-nine-sevenths-optimizer-rate-1890/theorem.md), $A$ consists of diameter endpoints, $B$ of unit endpoints outside $A$, $U$ of all others, and $a,b,u$ denote their respective counts. A leaf has exactly one diameter mate; $L$ counts leaves in excess of the first at each mate. A funded single is a site in $B$ with just one unit neighbor and that neighbor in $A$; their count is $l$. Let $q$ count the pairs of gaps in the cyclic list of $A$ occupied across by a unit pair in $B$, as in the [leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md) on $H=A\cup B$. If $D<\sqrt2$ and $a\ge3$, then
$$
                 3N+M\ \le\ 5n-2u-L-3q+O(1+\sqrt{n/\tau}).            \tag{2}
$$
All implicit constants are absolute. The angular argument below handles a relative gap of any size compatible with $m\ge D-1$, including the regime in which mixed shortest edges can meet sites having two unit partners.

## 1. Reduction to shortest contacts

If $N>n$, the [top-gap estimate, theorem and (3)](../second-distance-excess-top-gap-1878/theorem.md) gives $N-n\le a$ and $D^2-1\le(28/(N-n))^2$. Thus if $a\le2$ or $D\ge\sqrt2$, then $N\le n+28$, sufficient for (1).

Assume $D<\sqrt2$ and $a\ge3$. The two long levels have the same pairs on $H$ as in the original set. The final counts in the [leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md) on $H$ give
$$
          N\le a+b-L+q+v,\qquad v+2q\le\min(a,b-l),                    \tag{3}
$$
where $v$ counts sites of $B$ with two unit partners in $A$ and none in $B$. We will prove
$$
                   M\le b+3u+2L+l+O(1+\sqrt{n/\tau}).                 \tag{4}
$$
In fact (3) gives $N\le a+2b-L-l-q$ and $a\ge N-n+u+L+q$. Adding the first to (4) gives $N+M\le3n-2a+L-q+O(1+\sqrt{n/\tau})$, so substitution proves (2). This implies (1).

If $m<D-1$, there is no shortest edge from $A$ to its complement. Any shortest pair in $A$ has identical diameter mates by the triangle inequality, hence consists of leaves of one mate, since two distinct sites cannot share two diameter mates. On each mate's diameter circle all its leaves lie on an arc of width at most $\pi/3$, so only consecutive leaves can be shortest neighbors. There are at most $L$ such pairs. On the complement, the sites of $B$ are strict hull vertices by unit-disk exposure. The complement bound in [the joint theorem, §1](../joint-shortest-second-longest-multiplicities-1872/theorem.md) gives at most $b+3u+4$ shortest edges there, also if the shortest length is not attained in that complement. Thus (4) follows.

Suppose now $m\ge D-1$. Apply [the relative-gap argument, §§2–3](../joint-nine-sevenths-optimizer-rate-1890/theorem.md), which use exactly this hypothesis, not the later restriction $\tau\le1$. Its small-$n\tau$ and bounded-$n$ cases are immediate from $M\le3n$ as there. We recall the conclusions for the remaining range:

* At cost $O(\sqrt{n/\tau})$ every retained shortest edge lies in a tile. In bad tiles only edges within $U$ remain. In good tiles every long normal, including one to a partner in a different tile, is in an angular interval of width $\beta=\tau/100\le0.03$.
* Orient by increasing generic projection, chosen in a good tile at an angle $0<\xi\le3\beta$ counterclockwise from each long normal there. All outdegrees are at most three. Every retained shortest edge between $A$ and its complement is oriented toward $A$. At each $B$ site at most one edge goes out to $B\cup U$.
* In a good tile, two sites of $A$ within $4m$ are leaves of the same mate. If $i\in A$ and $X\in B$ there are within $4m$, **every** unit neighbor of $X$ is a diameter mate of $i$.

All further edges counted below are retained shortest edges. Call an edge between $A$ and $B$ mixed.

## 2. Repeated singles use consecutive leaves

As in the separated case there are at most $L$ edges inside $A$. Let $s$ be the number of distinct funded singles incident with mixed edges. Their total mixed incidence is at most
$$
                                  s+L.                                \tag{5}
$$
Indeed all active contacts of such a single $X$ are diameter mates of its unique unit partner $P$. At most two lie on the intersection of the radius-$D$ circle at $P$ and the radius-$m$ circle at $X$. If there are two, $i,j$, they are within $2m$ of each other in one good tile, so both are leaves of $P$.

At $P$ the directions of $i,j$ make opposite angles of the same magnitude $\varphi$ with that of $X$; $\cos\varphi=(D^2+1-m^2)/(2D)>0$. Thus $PX$ is their short-arc midpoint direction. An intermediate leaf on this arc would be strictly closer than $m$ to $X$, impossible. Since all the leaves are on one arc of width at most $\pi/3$, the pair is consecutive there. Distinct repeated singles cannot use the same adjacency: their radius one and this midpoint direction determine them uniquely. There are at most $L$ adjacencies available. This proves (5); we do not need these adjacencies to be disjoint from the edges within $A$.

## 3. Mixed doubles and their neighbors

By the close-site rule, every other mixed edge $iX$ has $X$ with at least two unit neighbors, all diameter mates of $i$. We call such $X$ matched. The site $i$ is a nonleaf. We give the relevant uniqueness and exclusion statements explicitly.

Let $\mathcal D_i$ be the diameter mates of $i$. Their normals $v_P=(i-P)/D$ lie in the short normal interval of the tile. For any $Y\notin A$ put $r=|Y-i|>0$, $w=(i-Y)/r$. Then
$$
      w\cdot v_P\ge\frac{p+r^2}{2Dr}>0 \quad(P\in\mathcal D_i),
              \qquad\text{with equality iff } |Y-P|=1.                \tag{6}
$$
If two normals give equality, they are the two extreme ones: the dot product at all normals is at least the same positive value, so they are in a closed arc of width $<\pi$ centered at $w$, with those two on its ends. This arc between the two equality directions is their unique short arc and contains all the others. In particular $X$ has exactly these two unit partners. At $r=m$ its $w$ bisects these normals and the right side of (6) is the cosine of half their angular separation. The inequalities for just these two normals then force the same $w$ for every other putative $Y\notin A$ at distance $m$ from $i$. Hence $X$ is the **only** such site. Conversely $X$ cannot have another active contact in the retained mixed graph: it would give a second active site within $2m$ of the nonleaf $i$ in the same tile. Matched sites and their active contacts therefore form a matching.

Two distinct matched sites in the same tile have separation $>2m$: otherwise their distinct active contacts would be within $4m$, contrary to being nonleaves. We next pay for the possible outgoing edges from a matched $X$ to $B\cup U$.

**Target $Y\in B$.** Since $|Y-i|\le2m$, the unit partners of $Y$ all belong to $\mathcal D_i$. It cannot have two: (6) would force the same two extreme partners as for $X$, while two distinct intersections of their unit circles are separated by at least $\sqrt{4-D^2}>1\ge m$. Thus $Y$ is a funded single. It is not among the $s$ in (5), because any mixed edge there would have an active endpoint within $3m$ of $i$, hence equal to $i$, and $X$ is the unique outside site at distance $m$ from $i$. No two matched sites can use the same $Y$ by their separation. These outgoing edges therefore number at most $l-s$.

**Target $Y\in U$.** No two matched sites use this same target either. We show that $Y$ has outdegree at most two, so its unused third slot absorbs the incoming edge. Any active neighbor of $Y$ in the tile is within $3m$ of $i$, hence can only be $i$. For an outgoing neighbor $T$ of $Y$ in $B\cup U$, let $v=X-P$ be a unit normal of $X$ and $\xi$ the positive tilt of the projection beyond $v$. The direction $e=(Y-X)/m$ has $v\cdot e\le0$ by the unit disk at $P$ and is outgoing from $X$, so $v\cdot e\ge-\sin\xi$. Also $v\cdot(T-X)\le0$ as $T$ lies in that same disk. Consequently
$$
                      v\cdot\frac{T-Y}{m}\le\sin\xi .
$$
In the open outgoing semicircle $(\xi-\pi/2,\xi+\pi/2)$ the latter condition restricts angles to $[\pi/2-\xi,\pi/2+\xi)$; the other endpoint $\xi-\pi/2$ is excluded by the strict projection. This interval has width $2\xi<\pi/3$, so at most one such $T$ is possible. Together with at most one active target this proves the required spare slot.

## 4. Summation

Let $t$ be the number of matched sites. Count at most $L$ inside $A$, at most $s+L$ mixed at funded singles, and exactly $t$ mixed at matched sites. At most $b-t$ edges go from unmatched sites in $B$ to $B\cup U$; the matched-to-$B$ edges use at most $l-s$ more. All outgoing edges from $U$ **together with** matched-to-$U$ edges use at most $3u$, by §3. All edges between $A$ and its complement are oriented toward $A$, so the list exhausts the retained edges. Their total is at most
$$
                    L+(s+L)+t+(b-t)+(l-s)+3u=b+3u+2L+l .
$$
Restoring the loss proves (4) and the theorem.

The question of simultaneous multiplicities is [Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3). This is a conditional improvement in the large-relative-gap regime, not a claim about all pairs of distance ranks, the exact constant in that regime, or historical priority.
