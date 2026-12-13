# Simultaneous shortest and second-longest multiplicities with a relative top gap

Let $S$ be a set of $n$ distinct points in the plane with at least two distinct distances. Normalize the second-largest distinct distance to one. Write $D>1$ for the diameter, $m$ for the minimum distance, and $N,M$ for the numbers of unordered pairs at distances one and $m$, respectively. Set
$$
              p=D^2-1,\qquad \tau=p/m,\qquad E=1+\sqrt{n/\tau}.
$$

**Theorem.** With absolute constants,
$$
       \min(N,M)\le
       \begin{cases}
          27n/25+O(E),& \tau\le 9/5,\\
          9n/8+O(E),& \tau>9/5 .
       \end{cases}                                                     \tag{1}
$$
In particular $\limsup\min(N,M)/n\le 9/8$ when $n\tau\to\infty$. The [separate construction](lower.md) attains this limit, with $\tau\to2$. We do not claim sharpness of $27/25$, of the cutoff $9/5$, or of the remainder. The [stability argument](stability.md) is separate.

The question about simultaneous multiplicities is [Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3). This is a restricted regime of that question. The unrestricted [joint bound](../joint-shortest-second-longest-multiplicities-1872/theorem.md) has leading constant $9/7$, with no contradiction since $E$ need not be $o(n)$ when $n\tau$ is bounded. The present proof improves the [relative-gap companion](../joint-five-quarters-relative-gap-1907/theorem.md) using the angular variation within each of two exposed layers. It gives no general solution of the two-rare-distances problem or historical priority assertion.

## 1. Long-edge counts and reductions

Let $A$ be the diameter endpoints, $B$ the remaining unit endpoints, $U$ the other sites, and write $a,b,u$ for their respective sizes. Each site outside $A$ is within one of every site. A site in $A$ is active, its diameter neighbors are its mates, and it is a leaf if it has exactly one mate. Let $L$ sum the number of leaves beyond the first at each mate. Count in $B$ the funded singles $l$ (one unit neighbor, in $A$) and the doubles $v$ (two unit neighbors, both in $A$, and no others). Let $q$ count the paired gaps occupied by nonactive unit chords in the [leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md).

When $N>n$, the [absolute top-gap estimate](../second-distance-excess-top-gap-1878/theorem.md) gives $N-n\le a$ and $p\le(28/(N-n))^2$. Thus $a\le2$ or $D\ge\sqrt2$ is immediate for (1). In the rest assume $a\ge3$ and $D<\sqrt2$. The leaf charge on $A\cup B$, where all unit and diameter pairs remain, gives
$$
   N\le a+b-L+q+v,\quad v+2q\le\min(a,b-l),                            \tag{2}
$$
and therefore
$$
              N\le 2a+b-L-q,\qquad N\le a+2b-L-l-q.                   \tag{3}
$$

If $m<D-1$, then $\tau>D+1>2$ and the separated argument in [1907, §1](../joint-five-quarters-relative-gap-1907/theorem.md) gives
$$
                           M\le b+3u+L+4.                             \tag{4}
$$
Indeed no mixed shortest pair between $A$ and the complement exists, shortest edges in $A$ use consecutive leaves, and the complement bound applies. This implies the high-$\tau$ estimates of §6 below.

Assume henceforth $m\ge D-1$, so $\tau\le D+1<3$. We may take $n\tau\ge40000$ and $n$ larger than any required absolute constant: otherwise $M\le3n=O(E)$ by the minimum-angle bound. In particular $m\sqrt n\le5$ by disk packing, and we take $m<1/100$.

Use the [variable-resolution tiling, §§2–3](../joint-nine-sevenths-optimizer-rate-1890/theorem.md) with
$$
                 R=\sqrt{n\tau}/200\ge1,\qquad W=Rm,\qquad
                 \beta=\tau/100\le 0.03,\qquad \delta=\beta/R .
$$
If $m\ge\delta$, the strict convex position of $A$ and the perimeter bound $\pi D$ give $a\le\pi D/m=O(R/\tau)=O(E)$, so $N\le n+O(E)$. We may thus assume
$$
                          m<\delta,\qquad p>m^2.                      \tag{5}
$$

Here are the tiling conclusions used below. At a cost of $O(E)$ discarded shortest edges, every remaining edge lies in a square tile of side $W$. Bad tiles contain just $O(E)$ sites of $A\cup B$ in total and retain only edges within $U$. In a good tile all long normals
$$
           (X-P)/|X-P|,\qquad |X-P|\in\{1,D\},
$$
taken at sites $X$ of the tile **including** partners $P$ outside it, lie in an arc of width $\beta$. Orient each retained edge by increasing generic projection within its tile, with the projection in a good tile tilted counterclockwise by between $\beta$ and $3\beta$ from every long normal there. Every outdegree is at most three; a site in $B$ sends at most one edge to $B\cup U$. Every edge joining $A$ and its complement points toward $A$. Within a good tile, sites of $A$ within $4m$ of one another are leaves of one mate, and all unit neighbors of a site of $B$ within $4m$ of $i\in A$ are mates of $i$.

From now on all references to shortest edges mean retained ones. A mixed edge joins $A$ and $B$ at distance $m$.

## 2. Neighboring groups and the total angular budget

In each good tile $C$, group the active sites by identical mate sets. Groups with at least two members consist of leaves at a common mate: two distinct sites cannot share two mates, since the intersections of two radius-$D$ circles whose centers are at most $D$ apart are separated by at least $\sqrt3D$. Write $g_C$ for the number of groups and $v_C$ for the number of doubles. For each layer $A,B$, take the angular width $\omega_A(C),\omega_B(C)$ of the normals from **that layer only**, using diameter normals on $A$ and unit normals on $B$. Empty lists have width zero.

We claim
$$
       \sum_C(\omega_A(C)+\omega_B(C))=O(1),\qquad
       \sum_C(g_C-1)_+=O(E).                                           \tag{6}
$$
Both types of normals support their own layer, by their partner disks. Fix a direction strictly inside a layer's normal interval in $C$ and a maximizer $Z$ for that direction on the whole layer, chosen once regardless of tile. Take axes so this direction is horizontal. At the lower and upper extremes $X,Y$ of the normal interval the supporting normals have angles $-\alpha,\gamma$ with $0<\alpha,\gamma\le\beta$. Since $Z_x\ge\max(X_x,Y_x)$, support at $X,Y$ implies
$$
           X_y\le Z_y\le Y_y,\qquad
           0\le Z_x-X_x\le\tan\alpha\,(Z_y-X_y).
$$
Hence $Z$ is within $O(W)$ of $C$. Only a bounded number of tiles are possible per direction per layer. Integrating over directions proves the first bound.

For different groups choose representatives $i,j$ with $P$ a mate of $i$ but not of $j$ (exchange them if needed). With $r=|i-j|\le\sqrt2 W$, projecting along $(j-i)/r$ as in the close-site proof gives a difference of at least
$$
                      p/(2Dr)\ge \tau/(4R)=25\delta                  \tag{7}
$$
between the normal to $P$ at $i$ and any mate normal at $j$. Indeed their projections are at most $-(p+r^2)/(2Dr)$ and at least $r/(2D)$ respectively.

At different sites, interiors of the normal intervals from the same layer are disjoint: a strict exposing normal at each endpoint of an interval also exposes along every intermediate direction by positive linear combination. Thus representatives with normal width at least $\delta$ number at most $\omega_A(C)/\delta$. Among the rest, arbitrary chosen normals are pairwise separated by at least $\delta$ by (7), giving at most $1+\omega_A(C)/\delta$ more. Now $1/\delta=100R/\tau=O(E)$, proving (6).

## 3. Why two doubles cannot fit into a narrow normal interval

We prove
$$
                       \sum_C(v_C-1)_+=O(E).                          \tag{8}
$$
First suppose two distinct doubles $X,Y$ in a good tile have their four unit normals in an arc of width $\delta$. Put $X=(0,0)$ and $Y=(\rho,0)$, $\rho\le\sqrt2 W$. The first components of the normals at $X$ are at most $-\rho/2$ and those at $Y$ are at least $\rho/2$, since each site lies in the other site's partner disks. Thus $\rho\le\delta$ and these first components have absolute value at most $\delta$. All four partners lie on one side of the horizontal; reflect to put them above it.

Order the partners $P,Q$ of $X$ so that $P_x>Q_x\ge\rho/2$, and take $S_0$ the leftmost partner of $Y$, with $(S_0)_x<\rho/2$. These strict comparisons follow since equal abscissas on the same upper semicircle fix the point. Both $P-Q$ and $S_0-Q$ have slope of absolute value at most $2\delta$. For $P,Q$ this follows by subtracting squared heights. For $S_0,Q$ use
$$
   |(S_0)_x+Q_x-\rho|\le Q_x-(S_0)_x,\qquad
    Q_x-(S_0)_x+\rho\le2\delta
$$
in factoring $Q_x^2-((S_0)_x-\rho)^2$; both heights exceed $0.99$.

Take **any** diameter mate $i$ of $Q$, not assumed in the tile. Since $Q$ is at least as far from $i$ as either $P$ or $S_0$, while $P,Q$ tie at $X$ and $S_0$ is at least as far as $Q$ from $Y$,
$$
          (P-Q)\cdot i\ge0,\qquad (S_0-Q)\cdot(i-Y)\ge0 .
$$
If $r=|i|\le1$, the slope bounds give $|i_x|\le\rho+2\delta r$. Moreover $2Q\cdot i=r^2-p$, so
$$
       |i_y|\le\frac{(r+p)/2+\delta r}{0.99}\le0.54r+0.51p .
$$
Thus $r\le2.5\rho+1.275p<8Rm$ using $p=\tau m\le3m$.

Now $P$ must be a mate of $i$: otherwise $|i-P|\le1$ would give $(P-Q)\cdot i\ge p/2$, whereas $|P-Q|\,r\le 8\delta Rm< p/2$. Likewise either partner $S'$ of $Y$ not mated to $i$ would give
$$
      (S'-Q)\cdot(i-Y)\ge p/2,\qquad
      |S'-Q|\,|i-Y|\le(\delta+\rho)\,10Rm< p/2 .
$$
Thus all four partners are mates of the same $i$.

This is impossible. For any outside site $Z$ at distance $s>0$ from $i$, the inequalities
$$
     \frac{i-Z}{s}\cdot\frac{i-P'}D\ \ge\ \frac{p+s^2}{2Ds}>0          \tag{9}
$$
hold for all mates $P'$ of $i$, with equality exactly at unit contacts. Two equalities must occur at the two extreme normals, since all lie in the corresponding closed arc of width less than $\pi$. These extremes are unique: all mate directions are in an arc of width at most $\pi/3$ by the diameter bound. Therefore $X,Y$ would share the same two contacts, but the two intersections of their unit circles are separated by at least $\sqrt{4-D^2}>1$.

This proves the narrow-interval exclusion. Apply the normal packing argument of §2 to the doubles, with individual width cutoff $\delta/4$. The wide intervals are disjoint in their interiors and representatives of narrow intervals must be separated by more than $\delta/2$. Hence $v_C\le1+6\omega_B(C)/\delta$ and (8) follows.

## 4. A saved edge within a tile

Without further savings we can count $b+3u$ retained shortest edges outside the active-active and mixed categories: at most one outgoing edge from each $B$ to $B\cup U$, at most three outgoing edges per site of $U$, and no edges from $A$ to the complement.

We may **subtract one** in any good tile containing a $B$ site if every $U$ site there has at most one active shortest neighbor. Indeed, among the $B$ sites the one with largest projection has no outgoing edge to $B$, so there are at most $|B\cap C|-1$ such edges within $B$. To absorb all edges $B\to U$ instead into the outgoing allowances at $U$, observe that there is at most one incoming edge from $B$ at any $Y\in U$: every such incoming direction lies within $3\beta$ on the same side of the line perpendicular to the chosen projection by the unit-disk inequality at its source.

For an incoming edge $X\to Y$ with unit normal $w=X-P$ at $X\in B$, let $\xi$ be the counterclockwise tilt from $w$ to the chosen projection. Then $e=(Y-X)/m$ has $-\sin\xi\le w\cdot e\le0$. For any outgoing neighbor $T\in B\cup U$ of $Y$, the disk at $P$ gives $w\cdot(T-X)\le0$, so
$$
                       w\cdot (T-Y)/m\le\sin\xi .
$$
In the open outgoing semicircle $(\xi-\pi/2,\xi+\pi/2)$ relative to $w$, this leaves only $[\pi/2-\xi,\pi/2+\xi)$, since the other endpoint $\xi-\pi/2$ is excluded. Thus at most one such outgoing edge is possible. Together with at most one active neighbor this leaves a spare slot for the incoming edge, as claimed.

For a group of size $k$, write $e$ for its internal shortest-edge count, $d$ for its mixed-edge count, and $s$ for the number of distinct funded singles on these mixed edges. No retained active-active edge goes between groups, and no funded single can occur in two groups, by the $4m$ rules. For a group of size at least two the sites lie on a radius-$D$ arc of width at most $\pi/3$ at their common mate $P$, and its mixed contacts are all funded singles at radius one about $P$. Each internal shortest edge joins consecutive leaves on this arc. In all cases
$$
                    e\le k-1,\qquad
                    \sum(k-1)\le L,\qquad \sum s\le l.               \tag{10}
$$
The group sums are over good tiles; splitting a leaf group between tiles cannot increase its total excess beyond the first.

## 5. The range $\tau\le9/5$

In this range, for each active $i$ the possible directions $(i-X)/m$ of its mixed edges are the endpoints of the arc cut out by (9) at $s=m$; every such direction is tight at a mate by the close-site rule. This intersection of short arcs, if nonempty, is connected. Since all mate normals in the tile have spread at most $\beta$, two ties would give
$$
         (\tau+m)/(2D)\ge\cos(\beta/2),
$$
impossible for $\tau\le9/5$ and $m<1/100$. Thus all mixed targets are funded singles, and each active has mixed degree at most two.

We also have
$$
           \#\{C:v_C\ge1,\ \text{some mixed edge in } C\}=O(E).       \tag{11}
$$
Otherwise stated, every such tile has $\omega_B(C)\ge\delta$. To see this suppose the width is smaller, and take a mixed edge $iZ$. For a unit partner $P$ of $Z$, a mate of $i$, the normals $(i-P)/D$ and $Z-P$ differ in norm by at most $m+(D-1)\le2m$. Thus every unit normal at a double $X$ in this tile is within $3\delta$ of $(i-P)/D$ by (5). A unit partner $Q$ of $X$ not mated to $i$ would contradict (7): the same projection proof works with $X$ replacing $j$ and $X-Q$ its normal, since $|i-Q|\le1$ and $|X-P|\le1$. Thus both contacts are mates. But at $r=|i-X|$ two ties in (9) would give
$$
         \cos(\beta/2)\le\frac{p/r+r}{2D}
                        \le\frac{9/5+\sqrt2 W}{2}<0.95
$$
using $m\le r\le\sqrt2 W$ and $W\le5\sqrt3/200$. This proves (11) by (6).

We need the group charge
$$
                e+d\le 2(k-1)+\min(1,s/2)+\epsilon,\qquad
                \epsilon\in\{0,1\},                                  \tag{12}
$$
where $\epsilon=1$ is needed only if there is a mixed edge and **no** $U$ site in the tile can have two active neighbors in this group.

For $k=1$ this follows from $d=s\le2$. Suppose $k\ge2$. Around the common mate $P$ let $\alpha=2\arcsin(m/(2D))$ be the separation angle of neighboring leaves joined by a shortest edge, and $\alpha'=2\arcsin(m/2)>\alpha$ the minimum angular separation between the mixed targets. At any leaf, possible mixed targets are at angular offsets $\pm\varphi$ from its direction at $P$, where
$$
                     \cos\varphi=(D^2+1-m^2)/(2D)>0 .
$$
If $2\varphi\le\alpha$, each leaf has at most one such contact, so $e+d\le2k-1$. Otherwise every internal shortest neighbor rules out the offset on its side: the angular distance $|\alpha-\varphi|<\varphi$ would violate the minimum separation. Therefore $d\le2k-2e$. Altogether $e+d\le2k$, with equality only for $e=0$ and every leaf having two mixed contacts.

If $e+d=2k$, then $s\ge2$. A $U$ site cannot touch two of these leaves at distance $m$. Indeed at each leaf $i$, (9) confines the direction $(i-Y)/m$ for such a $U$ site $Y$ to the sector of half-angle
$$
                    \gamma=\arccos((\tau+m)/(2D))
$$
about the mate normal. The two mixed directions occupy the ends. Angular separation of at least $\pi/3$ from both leaves only the sector of half-width $\gamma-\pi/3$ (or none). For two leaves the normals differ by at most $\beta$, so the angle between the two directions from $Y$ would be at most $2(\gamma-\pi/3)+\beta<\pi/3$, since $\pi-2\gamma\ge\tau/D>\beta$. This is impossible. Thus (12) holds with $\epsilon=1$.

If $e+d\le2k-2$, or $e+d=2k-1$ and $s\ge2$, no correction is needed. Otherwise $e+d=2k-1$ and $s\le1$. A single can meet at most two leaves by circle intersection. Since $e\le k-1$, the only possibility is $k=2$, $d=2$, $s=1$, $e=1$. The two leaves already share this single. Their two radius-$m$ circles have at most one common point within the unit disk at $P$: the midpoint of the leaf chord has distance $\sqrt{D^2-m^2/4}>1$ from $P$ by (5), and the two intersections are reflected across that chord on the radial bisector. Thus no $U$ site touches both at $m$, as needed for $\epsilon=1$. This proves (12).

We can pay for **all** the $\epsilon$ corrections and all $v_C$ by the savings of §4 and local slack up to $O(E)$. In a tile with several groups discard the corrections at cost at most $g_C\le2(g_C-1)$; if that tile also contains a double and a mixed edge, discard its first double charge by (11). If it has several groups and no mixed edge, its first double can instead be discarded at cost one per such tile by (6). Extra doubles beyond the first cost $O(E)$ by (8). In tiles with at most one group, discard a simultaneous double and mixed-edge charge at bounded cost per such tile by (11). A lone remaining correction is paid by §4 by its definition. A sole double charge is also paid there if there are no active sites, or just one; if the unique group has several active sites, we justify that remaining case next.

In that remaining case there is no mixed edge (otherwise use (11)); instead of the saving of §4 use local slack in (12). Indeed $d=s=0$, and $e\le k-1\le 2(k-1)-1$ since $k\ge2$. Thus this charge is covered too.

Summing, restoring the original edge loss and noting that just $O(E)$ doubles are in bad tiles, we obtain **both**
$$
 \begin{aligned}
   M&\le b+3u+2L+l/2-v+O(E),\\
   M&\le b+3u+a+L-v+O(E).                                             \tag{13}
 \end{aligned}
$$
For the latter use $2(k-1)+1=k+(k-1)$. Multiply the first by four, the second by five and add sixteen times (2) for $N$. This gives
$$
   16N+9M\le 21a+25b+27u-3L+2l+16q+7v+O(E)
            \le 27n-3L-v+O(E),
$$
since $2l+16q+8v\le6a+2b$ by (2). This proves the first line of (1).

## 6. The range $\tau>9/5$

We prove the two inequalities
$$
       M\le b+3u+\tfrac{13}9L+\tfrac13 l+O(E),\qquad
       M\le b+3u+2L+O(E).                                             \tag{14}
$$
These hold immediately in the separated case (4). Otherwise keep the tiling assumptions, including (5).

At any active $i$, all directions $(i-X)/m$ for shortest neighbors $X$ outside $A$ lie within angle $\gamma=\arccos((\tau+m)/(2D))$ of a mate normal by (9). We have $\gamma<0.49$: here $D\le1+m<1.01$, so $\cos\gamma>0.9/1.01>\cos(0.49)$, using for example $\cos t\le1-t^2/2+t^4/24$ at $t=0.49$. Consequently each active site has at most one outside shortest neighbor, and each outside site has at most one active shortest neighbor in its good tile, since $2\gamma+\beta<\pi/3$. In particular the saving of §4 is always available when a good tile contains a $B$ site.

For each group with at least one mixed edge, subtract one from its contribution $e+d$ by this saving. If multiple groups require the saving in a single tile, the excess is $O(E)$ in total by (6). A singleton contributes at most zero after the subtraction, whether or not its contact is funded. A group without mixed edges contributes at most $k-1$.

Suppose then that $k\ge2$ and $d>0$. Its mixed targets are distinct funded singles, so $s=d\le k$. We have at once $e+d-1\le2(k-1)$. To improve the coefficient, order the leaves on their common radius-$D$ arc. The $e$ internal edges give a union of paths, including isolated sites, in this order. On a path no three consecutive sites can all have mixed contacts. Indeed use $\alpha,\alpha',\varphi$ as in §5. The triangle consisting of a leaf, its mixed target and the mate has area relation
$$
                       \sin\varphi=m\sin\gamma<m/2 .
$$
Since $0\le\varphi<\pi/2$, this yields $2\varphi<\alpha'$. Two consecutive contacted leaves cannot use the same offset, since $\alpha<\alpha'$; nor can they use the offsets toward one another, since $|\alpha-2\varphi|<\alpha'$ and the targets cannot coincide. Only offsets away from one another are possible. These cannot be used for both adjacent pairs in a triple.

Write $c=k-1-e\ge0$. On each of the $c+1$ paths of order $j$, disjoint triples and the remainder give at most $(2j+2)/3$ contacts. Thus $d\le(2k+2c+2)/3$, whence
$$
       e+\tfrac23d-1\le(13k-14-5c)/9\le\tfrac{13}9(k-1).
$$
Adding $s/3$ and using (10) proves the first estimate in (14) as well.

Finally take four copies of the first inequality of (3), one of the second, and three copies of the first inequality of (14):
$$
                  5N+3M\le9n-\tfrac23L-5q+O(E).                     \tag{15}
$$
This proves (1). The preliminary cases in §1 need only the minimum bound; the intermediate weighted inequalities are asserted under the indicated reductions.
