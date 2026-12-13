# A square-root deficit for the exposed sites of a nonstar diameter forest with a cut

Let $\mathcal P$ be a finite set of distinct planar sites with exactly $K$ positive distances. Normalize the two largest to $D>1$ and one. Let $A$ be the diameter endpoints, and $C$ the endpoints of unit pairs between diameter isolates. Such pairs are **cuts**. Write
$$
      \mathcal H=A\cup C,\qquad M=|\mathcal H|,\qquad S=2K-M .
$$
The cyclic order used here is on $\mathcal H$, not on all hull vertices.

**Theorem.** Suppose that some diameter component is not a star and that there is a cut. Then $S\ge2$ and
$$
 \boxed{\quad K\ge45S^2\ \Longrightarrow\
           \mathcal P\text{ is contained in a circle together with its center}.\quad}
$$
In that range the minimum distance is rare, meaning that its unordered multiplicity is at most $|\mathcal P|$. In particular a rich minimum forces
$$
                  K<45S^2,\qquad M<2K-\sqrt{K/45}.
$$
The same strict bounds apply if there are not two distinct rare distances. There is no minimum-gap hypothesis, upper bound on $K$, or restriction on the number of diameter components. The estimate is not asserted optimal; it gives a growing deficit rather than an unrestricted rarity theorem.

For context, [Fishburn (1995)](https://doi.org/10.1016/0925-7721(94)00020-V) treats convex polygons with few intervertex distances, including the even minimum case. Here the cut gives a special ordered subset. We use **all** distance ranks of the full planar set, and the structural conclusion also restricts sites not in the ordered subset. The proof is elementary given the cut-order bounds below.

## 1. Two ordered arcs

Use [2444 §1 and theorem][m2444]. The polygon on $\mathcal H$ is strictly convex. Fix a cut $UV$. Each of its open arcs contains at least two active sites (members of $A$), and at most $K-2$ sites in total. This gives $S\ge2$. Use the forward orders from $U$ to $V$ and from $V$ to $U$, respectively.

Take either open arc, writing its $a$ sites as $P_1,\ldots,P_a$. Set
$$
       s=K-1-a,\qquad N=a-1=K-2-s .
$$
The analogous slack on the other arc is $S-s$, so $1\le s\le S-1$. Internal chords of the arc are low (shorter than one), and their distance ranks strictly increase under proper inclusion of intervals. The rank of a chord of $j$ steps lies in
$$
                             [j,j+s].                              \tag{1}
$$
Indeed ranks start at one, the full chord has rank at most $K-2=N+s$, and any interval can be grown one step at a time to the full interval. From $U$ toward $V$, the distances to $U$ are a strictly increasing low prefix followed by units; reverse this statement at $V$. Two actives on the arc have different distances to $U$, and likewise to $V$.

A **mate** of an active means a diameter partner, and a mate of a cut endpoint means a cut partner. For a site in the open arc, every mate lies on the opposite open arc, except that a cut mate may be $U$ or $V$. Disjoint mate pairs cross, by [1960 §1][m1960] and the diameter crossing rule. Thus, if the mates of $P_i,P_j$ are different and $i<j$, those mates occur in the same order on the opposite list, including $V$ at the start and $U$ at the end. The distance to any site from a mate is bounded by the length of its mate pair.

Assume henceforth that $K\ge45 S^2$. Use the common run length
$$
                         B=15S+6 .
$$
We will use
$$
   N\ \ge\ 45S^2-S-1\ \ge\ B(3s+1)+3s,\qquad N-1\ge28s.             \tag{2}
$$
For the middle comparison, $B(3s+1)+3s\le B(3S-2)+3S-3=45S^2-9S-15$. These bounds hold on **both** arcs.

## 2. A rotation on almost all steps

Temporarily index the arc $X_0,\ldots,X_N$. Let $r_{ij}$ be the rank of $X_iX_j$ and $e_{ij}=r_{ij}-(j-i)$ for $0\le i<j\le N$. By (1), $0\le e_{ij}\le s$. The integer $e$ is nondecreasing under interval inclusion.

On the $N$ source indices $0,\ldots,N-1$ call a pair $i<j$ bad if its distance changes after shifting both indices by one. The number of bad pairs is at most
$$
 \begin{aligned}
 \sum_{i<j<N}|e_{ij}-e_{i+1,j+1}|
 &\le \sum_{i<j<N}\left[(e_{i,j+1}-e_{ij})+
                                  (e_{i,j+1}-e_{i+1,j+1})\right]\\
 &\le 2(N-1)s.                                                     \tag{3}
 \end{aligned}
$$
The first differences telescope in each row, the second in each column. In particular the sum of bad degrees is at most $4(N-1)s$.

Choose an index with bad degree at most $4s$. It has at least $N-1-4s$ good neighbors, so one of these has bad degree at most $4(N-1)s/(N-1-4s)\le5s$. Their pair determines a direct plane isometry $T$ carrying each of its two sites to the next. Every index good to both is carried to its next site too: distances to the two images agree, and the strict convex order fixes the same nonzero side sign for the triple and its shift. There are two possible circle intersections at most, only one on that side.

Let $G$ be the number of source indices carried correctly by $T$. We have $G\ge N-9s$. Each index not carried correctly can be good to at most one of the $G$, by the same signed two-circle argument. Thus
$$
        (N-G)(G-1)\le 2(N-1)s,\qquad
        G-1\ge\tfrac23(N-1),\qquad N-G\le3s .
$$
There are at most $3s+1$ runs of correctly carried indices. By (2), one run has at least $B$ successive steps. It is essential here to take a **consecutive** run; separate orbits of one rotation need not have the same radius.

A translation on this run would make three consecutive sites collinear. Thus $T$ is a rotation, giving $B+1$ consecutive sites on a circle of radius $R$ with common forward angular step $\beta>0$. Their strict convex order makes the total advance less than $2\pi$. In the forward orientation of this circle use as a dictionary the $B$ lengths
$$
                  L_j=2R\sin(j\beta/2),\qquad 1\le j\le B .
$$
They are strictly increasing by (1) and the inclusion rule, and their actual ranks lie in $[j,j+s]$. In particular at most $s$ ranks among the first $B$ are missing from this dictionary, since it uses $B$ distinct ranks in $[1,B+s]$. Also $(B-1)\beta<\pi$, since otherwise the last chord could not exceed the preceding one.

## 3. Three matches and propagation along an arc

In either orientation on the dictionary circle, measure angles in units of $\beta$. The word **grid** below means positions at integer steps from a fixed initial point; no rationality of $\beta/\pi$ is assumed.

**Three-match rule.** Suppose $Z_1,\ldots,Z_t$ are distinct sites on the dictionary circle with integer step coordinates from $Z_1$ in the chosen orientation satisfying
$$
               g_1=0,\qquad i-1\le g_i\le i-1+s .
$$
Suppose a site $Y$ has strictly increasing distances to them with actual ranks $r_i$ satisfying
$$
           h+i\le r_i\le h+i+\sigma,\qquad r_i\le B
$$
for nonnegative integers $h,\sigma$. If
$$
                        t-s>2(2s+\sigma+1),                         \tag{4}
$$
then $Y$ is on the circle at an integer coordinate $-d$, where
$$
                        h+1-2s\le d\le h+1+\sigma .
$$

Indeed at most $s$ of these distinct ranks do not occur in the dictionary. For each match $YZ_i=L_{j_i}$ we have $r_i-s\le j_i\le r_i$, so $d_i=j_i-g_i$ lies in the asserted interval, with only $2s+\sigma+1$ possible integers. Three matches have the same $d_i=d$. The circle point at coordinate $-d$ has exactly the required distances to those three $Z_i$, because its step difference to each is $g_i+d=j_i$. The three sites are noncollinear, so their three distances determine a point of the plane uniquely. This argument works for an arbitrary pin $Y$, including an interior one. Equivalently, the difference of squared distances from two candidate pins to a point of this circle is a constant plus a sinusoid, of amplitude $2R$ times the distance between the pins. If the pins were different this could vanish at only two angles modulo $2\pi$; the three matched sites have distinct angles.

**Propagation.** Starting with the regular run, extend the grid over the entire open arc, one neighboring site at a time. Maintain the following invariant: consecutive sites on the covered subchain advance in positive integer steps of $\beta$ in the actual circular order; every subinterval of $l\le B-s$ successive edges advances between $l$ and $l+s$ steps. This holds initially.

For the next site $Y$ beyond one end, use the previous $t=B-s$ sites in order **away** from that end as $Z_1,\ldots,Z_t$. The direction on the circle is also taken away from the end. The coordinates satisfy the invariant; the ranks to $Y$ come from spans $1,\ldots,t$ in the open arc, so (1) gives $h=0,\sigma=s$ and $r_i\le B$. Condition (4) holds since $B>8s+2$.

By the rule, $Y$ is on the circle at coordinate $-d$. We have $d>0$: zero would identify it with $Z_1$, and for $d<0$ a matched index would have $0<-d<g_i$ since $g_i+d=j_i>0$. That places $Y$ between previously covered sites in their circular order, impossible. Thus $1\le d\le1+s$. Since $d\beta<\pi$, the new step has exactly this positive advance in the outward direction. As all covered points including $Y$ are now on a circle and occur in strict convex order, the enlarged subchain still traverses less than a full turn. This also proves the assertion when extending at the other end, by reversal.

For the new interval of $l\le B-s$ edges, let its forward step count be $w=d+g_l\ge l$. Its angular advance is less than $\pi$: we can extend it by one old edge (there were already at least $B$ edges), and the chord must increase strictly, which is impossible at or past $\pi$ on a single traversal. If $w>B$, then $B\beta<w\beta<\pi$ and its length exceeds $L_B$, forcing rank above $B$, contrary to (1). So $w\le B$ and the rank is at least $w$ by the dictionary. This gives $w\le l+s$, completing induction. We now have the invariant throughout the open arc, with its original dictionary.

All these arguments apply separately to the opposite arc. At this stage the two circles, steps and dictionaries may differ.

## 4. Identifying the two circles

We continue to work with one arc $P_1,\dots,P_a$, listed from $U$ to $V$. Neither endpoint has three unit contacts on the open arc; otherwise its unit circle would coincide with the arc circle, contradicting the different distances to two actives. Thus at least $a-2$ distances from $U$ are a strictly increasing low prefix. Within this prefix the $i$th rank is between $i$ and $i+s+1$ since the largest low rank is $K-2$ and $a=K-1-s$. Apply §3 to the first $t=B-s-1$ sites with $h=0,\sigma=s+1$; (4) follows from $B>8s+5$. Thus $U$ is on this circle. By reversal so is $V$. Repeat on the opposite arc.

To obtain a third shared site, take a mate $Y$ of $P_3$. By the prefix bounds and $a\ge B+1$, this site lies on the opposite **open** arc. It is not the center of the first circle. Otherwise if $P_3Y=D$, also $UY=D$, impossible at a cut endpoint. If $P_3Y=1$ is a cut, then $YU=YV=1$ would give a triangle of cuts with $UV$, impossible by the cut-forest property of [1960 §1][m1960].

Every mate $Z$ of $P_i$ for $i\ge5$ lies strictly after $Y$ in the opposite forward order from $V$ to $U$. Being earlier contradicts crossing. Equality would force every mate of $P_4$ also to be $Y$, by crossing with both $P_3Y$ and $P_iY$. But $P_3,P_4,P_i$ would then be equidistant to $Y$ (a common mate is either active or a cut endpoint), making it the excluded center.

Consequently the distances
$$
                          YP_a,\dots,YP_5
$$
increase strictly. Indeed if $5\le i<j\le a$, use a mate $Z$ of $P_i$. In convex order $P_i,P_j,Y,Z$ we have
$$
               P_iY+P_jZ>P_iZ+P_jY,\qquad P_jZ\le P_iZ.
$$
None of these distances is $D$, since $Y$ would then be a mate. The $a-4$ distinct ranks are at most $K-1$, hence the $i$th in increasing order is in $[i,i+s+4]$. Use the first $t=B-s-4$ sites of this reverse list with $h=0,\sigma=s+4$ in (4); this requires only $B>8s+14$. We obtain $Y$ on the first circle. The two circles now share $U,V,Y$ and therefore coincide.

## 5. All sites, including arbitrary interior pins

Take a site $W$ outside $\mathcal H$ and different from the common center. Partition the common circle into two closed semicircles starting from the radial direction of $W$. Choose one with at least $\lceil M/2\rceil$ sites of $\mathcal H$; endpoints counted on both semicircles cause no problem. Order these sites from that radial direction, so their angular offsets $\psi$ increase strictly in $[0,\pi]$. With common center $O$ and radius $R$,
$$
                   WZ^2=OW^2+R^2-2R\,OW\cos\psi
$$
is strictly increasing, regardless of whether $W$ lies inside or outside the disk. Thus their actual ranks $r_j$ satisfy
$$
          j\le r_j\le j+K-\lceil M/2\rceil\le j+S .
$$

Use the first $B-S$ sites in this order; there are enough by (2). This is a consecutive segment in the cyclic list. It contains at most one of $U,V$, since each open arc has at least $B+1$ sites. It therefore contains a consecutive block of at least
$$
                      \left\lceil\frac{B-S-1}{2}\right\rceil=7S+3
$$
sites of a single open arc, in one of its two directions. Use that arc's dictionary and slack $s$, and let $h$ count the sites preceding the block in the semicircle order. The step coordinates from the block's first site satisfy §3 because its length is at most $B-S\le B-s$. Its distances from $W$ have ranks in $[h+i,h+i+S]$, all at most $B$. For $t\ge7S+3$ and $s\le S-1$ we have $t-s\ge6S+4>2(2s+S+1)$. The three-match rule puts $W$ on the common circle as claimed. We used neither convexity of the full site set nor a prior restriction on the position of $W$.

There are at least seven sites on the circle by (2). The smallest angular gap is at most $2\pi/M<\pi/3$, so a chord is shorter than the radius. A possible center cannot contribute to the minimum. Every site on the circle has at most two neighbors there at the minimum, so its unordered multiplicity is at most $|\mathcal P|$. The diameter is also rare by the diameter-forest property in [1960 §1][m1960], proving the consequences. $\square$

## Reproduction

The proof is analytic. Run **python3 -B verify.py** and compare with [replay.txt](replay.txt) for supplementary exact checks of the telescoping, transfer and constant bookkeeping. No finite search range is a hypothesis.

[m1960]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[m2444]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
