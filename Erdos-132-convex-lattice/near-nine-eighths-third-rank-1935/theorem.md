# A rare third distance near the relative-gap optimum

Let $S$ consist of $n$ distinct planar points. Write $d_1>d_2>d_3>\cdots$ for the distinct positive distances and $m_j$ for the number of unordered pairs at $d_j$. Call a distance rare if it occurs at most $n$ times. Normalize $d_2=1$, write $D=d_1$, $m$ for the minimum separation, $N=m_2$ and $M$ for the multiplicity of $m$. Put
$$
       p=D^2-1,\qquad \tau=p/m,\qquad
       \Delta=\sqrt n+(9n/8-\min(N,M))_+ .
$$

**Theorem.** Along any sequence with $n\to\infty$, $n\tau\to\infty$ and $\Delta=o(n)$, the third rank exists eventually and
$$
              \operatorname{dist}(m_3,\{0,3n/4\})=O(\Delta).            \tag{1}
$$
The constant is absolute. Both limits for $m_3/n$ occur. In particular, in this regime the diameter and the third-largest distance are both rare for large $n$.

Equivalently as a sufficient condition for rarity, there exist absolute $\epsilon>0$, $K,n_0<\infty$ such that $n\ge n_0$, $n\tau\ge K$, and $\min(N,M)\ge(9/8-\epsilon)n$ imply $m_3\le7n/8$. Otherwise one could take $n\ge j$, $n\tau\ge j$ and $\epsilon=1/j$ in a sequence contradicting (1).

The [sharp relative-gap theorem 1920](../sharp-relative-gap-nine-eighths-1920/theorem.md) gives the $9/8$ benchmark. This note applies to its near-extremizers, not to all configurations or to the unrestricted $9/7$ regime. The new constraints below are **local**: we do not assume that all diameter endpoints lie on one circle.

## 1. Quantitative input and active sites

Use $A$ for the diameter endpoints, $B$ for the other unit endpoints, and $U$ for the rest, with respective sizes $a,b,u$. A double has exactly two unit neighbors, both in $A$. A mate of an active site $i\in A$ is a diameter neighbor. The [stability proof in 1920](../sharp-relative-gap-nine-eighths-1920/stability.md) gives eventually
$$
       D-1<m=O(n^{-2}),\qquad \tau=2+O(n^{-2}).
$$
We use its population estimates with errors $O(\Delta)$:
$$
 \begin{aligned}
       &N,M=9n/8+O(\Delta),\quad a,b,v=3n/8+O(\Delta),\\
       &u=n/4+O(\Delta),\qquad L,l,q=O(\Delta).                         \tag{2}
 \end{aligned}
$$
Here $v$ counts doubles, and $L,l,q$ are the leaf excess, funded singles and occupied gap pairs of 1920. There is a shortest-edge matching from $a-O(\Delta)$ active sites $i$ to distinct doubles $X_i$, both unit neighbors of $X_i$ being mates of $i$.

For precision, in 1920 the error $E=1+\sqrt{n/\tau}$ is now $O(\sqrt n)$. The weighted inequality (15) there gives $L,q=O(\Delta)$ and $N,M=9n/8+O(\Delta)$. All inequalities entering it are tight up to $O(\Delta)$, since they have positive weights and each has at most $O(\sqrt n)$ negative slack. Comparing the two estimates (14) gives $l=O(\Delta)$. The two estimates (3) then give $a,b,u$ and (2) there gives $v$ as stated. In the nonseparated matching calculation (S) of its stability proof the losses are $O(\sqrt n+L+b-v)=O(\Delta)$: cut edges, exceptional long sites, active-active edges and incidences at nondoubles. Thus at least $M-3u-O(\Delta)=3n/8-O(\Delta)$ matched edges survive. The assertion about both mates follows from the close-site rule at each retained mixed edge.

Every active site is strictly exposed by its mate's diameter disk. There are at most $a$ diameter pairs by the planar diameter bound. Recall an elementary proof when $a\ge3$: label the active vertices by polygon order and list all oriented diameters as integer pairs $(i,j)$ with $i<j<i+a$, including all translates by $(a,a)$. In lexicographic order the second coordinates cannot decrease, since nested disjoint diameters contradict the strict diagonal-sum inequality. Both coordinates take every integer. Each step therefore uses at least one of the $2a$ coordinate increments per period, giving at most $2a$ oriented pairs. Each row and column is an interval of consecutive labels. The same bound applies on any subset with its own diameter (two endpoints are immediate).

Each matched $i$ has degree at least two in the diameter graph on $A$. The total degree is at most $2a$, so the number of unmatched sites and sites of degree other than two, **and the sum of their degrees**, are $O(\Delta)$. Also the unit graph on $A$ has at least $a-O(\Delta)$ edges. Indeed its complement in the unit pairs consists of $2v$ edges from doubles, at most $2(b-v)$ from nondoubles to $A$ by the [active contact bound](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md), and at most $b-v$ within $B$ by the planar diameter bound. Here $D<\sqrt2$ and $a\ge3$. Each active site has at most two active unit neighbors by the [visible-site theorem 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md), applied at a diameter pin to other diameter endpoints. Therefore at most $O(\Delta)$ active sites fail to have two such unit neighbors.

Call an active site regular if it is matched as above, has exactly two mates and has exactly two active unit neighbors. The set of exceptions has size and total diameter degree $O(\Delta)$. For any integer $h\ge1$, all but $O(h\Delta)$ active sites have only regular vertices in their closed radius-$h$ **graph** neighborhood in the diameter graph. Indeed at most $O(\Delta)$ edges leave the exceptions, and outside them each walk without immediate reversal continues in at most one way. This estimate has an absolute constant.

## 2. The exact local arcs

For a regular site $i$ with mates $P,Q$, the matching segment from $i$ to $X_i$ bisects the angle between $iP$ and $iQ$. Explicitly,
$$
      \frac{i-X_i}m\cdot\frac{i-P}D
       =\frac{p+m^2}{2Dm}
       =\frac{i-X_i}m\cdot\frac{i-Q}D .
$$
The common dot product is positive and the two mate directions are distinct. Their angle is thus the same positive $\omega$ at every regular site, with $\cos(\omega/2)=(\tau+m)/(2D)$ and $\omega=O(1/n)$ by (2) and the parameter estimates.

Fix a site $i$ with only regular vertices in its radius-eight neighborhood. In the lifted diameter list of §1 let its row be $P,Q=P+1$, using labels also for the sites. The column $Q$ starts at $i$, by monotonicity and the preceding entry $(i,P)$, and has exactly two entries. Hence it ends at $i+1$, whose row begins at $Q$ and ends at $Q+1$. Continuing gives one diameter walk
$$
                 i,\ Q,\ i+1,\ Q+1,\ i+2,\ Q+2,\ldots .                \tag{3}
$$
In reverse order on the other side we get
$$
                 i,\ P,\ i-1,\ P-1,\ i-2,\ P-2,\ldots .
$$
At each step the same argument applies to the newly reached row or column. These two walks therefore run through successive labels on each side of the opposite mate pair for as many steps as the regular neighborhood allows.

Along the combined walk the consecutive diameter vectors turn by signed angle $\pm(\pi-\omega)$. The sign cannot switch: a switch would repeat the first of three successive step vectors at the third step, giving squared end distance $D^2(5-4\cos\omega)>D^2$. Consequently the entire local walk lies on one circle of radius
$$
                             R=D/(2\cos(\omega/2)).
$$
This follows by summing the geometric progression of its steps, or by taking the center of the rotation that advances one step. For every internal vertex its matched $X$ is on the same ray at radius $r=R-m>0$ since the inward radius bisects the two mate directions. Here and below these centers and radii refer to the local walk; only the values of $R,r,\omega$ are common across walks.

We use the order conclusion of 1899. At an active pin all rays to other active vertices lie at acute angles from a mate ray, and along each side of that ray distances strictly decrease after the first subdiameter length. Indeed all active targets are visible at scale $D$ and angular order from a strict convex vertex is polygon order. The two active unit neighbors of $i$ must therefore be $P-1$ and $Q+1$, one on each side beyond the mate pair. In particular
$$
                   1=2R\cos(3\omega/2)=D(2\cos\omega-1).              \tag{4}
$$
This gives $p=2\omega^2+O(\omega^4)$ and $m\sim\omega^2$. The next two active sites $P-2,Q+2$ have distance $2R\cos(5\omega/2)$, and all remaining active distances at $i$ are no greater.

Two additional consequences of the local arcs will be needed. First, each of the polygon neighbors $i-1,i+1$ has angular displacement $\pm2\omega$ at the local center from $i$. Choose axes centered there with $i=(R,0)$. The mates are at $(-R\cos\omega,\pm R\sin\omega)$. Any other active vertex besides $i$ and its two polygon neighbors lies on the far side of the chord through those neighbors, by strict convexity; its first coordinate is at most $R\cos(2\omega)$. The quadrilateral formed by those two neighbors and the two mates contains the rectangle
$$
    [-R\cos\omega,R\cos(2\omega)]\times[-R\sin\omega,R\sin\omega]
$$
for sufficiently small $\omega$. No other active vertex can be inside this quadrilateral or on its sides. Consequently every other active vertex is at least $R\sin\omega$ from $i$, including the four defining vertices by direct comparison. Thus distinct matched targets from radius-eight regular neighborhoods are separated by at least $R\sin\omega-2m\ge\omega/4$ for large $n$.

Second, for any matched $i$ the only possible shortest neighbor of $i$ outside $A$ is $X_i$: relative to either diameter normal the directions $(i-Z)/m$ of all such contacts satisfy the same dot-product **lower** bound $(\tau+m)/(2D)$, since $|Z-P|\le1$. The permitted interval has width $\omega<\pi/3$. This uses all shortest edges, not only the matching selected from the tiling.

## 3. Sites off the arcs and the cost of long incidences

Let $A_*$ be the sites with regular radius-eight neighborhoods and let $B_*=\{X_i:i\in A_*\}$. The discarded part of $A\cup B$ has size $O(\Delta)$ and hence meets only $O(\Delta)$ shortest edges (degree at most six). By §2 all shortest edges at $A_*$ avoiding the discarded part are the matching edges. Thus the graph of shortest edges on $B_*\cup U$ has at least
$$
                      M-|A_*|-O(\Delta)=3u-O(\Delta)
$$
edges. It is planar in its straight-line drawing: the shorter halves of two crossing edges would give a pair closer than $m$, and a point in the interior of a shortest edge is impossible.

We claim only $O(\Delta)$ vertices of $B_*$ meet any such edge. In components with at least two vertices of $B_*$, each such vertex starts a path to another one. Their separation is at least $\omega/4\gg m$ by §2. The first $\lfloor\omega/(12m)\rfloor$ steps on a simple such path give distinct vertices of $U$ inside the disk of radius $\omega/12$ about its start. These disks are disjoint over all such starts. Thus there are only $O(um/\omega)=O(1)$ starts in these components, using $m=O(\omega^2)$ and $\omega=O(1/n)$.

A component with exactly one vertex of $B_*$ and $z\ge1$ sites of $U$ has at most $3z-1$ edges, by the planar bound for $z\ge2$ and directly for $z=1$. Components entirely in $U$ cost at most three per vertex. Those with multiple $B_*$ vertices cost at most three per vertex as well, hence at most $3z$ plus a total $O(1)$ over these components. Comparing the sum to $3u-O(\Delta)$ proves the claim, including arbitrary isolated components. The degree bound now gives
$$
               e_m(U)\ge3u-O(\Delta),\qquad
               \sum_{Y\in U}(6-\deg_{m,U}(Y))=O(\Delta),             \tag{5}
$$
where $e_m(U)$ counts shortest edges within $U$.

For any realized rank $j$, at most $O(j\Delta)$ sites of $U$ meet a $d_j$-pair, including pairs with endpoints outside $U$. To see this, call sites of degree below six in (5) defects. At any other site the six vectors to its shortest neighbors in $U$ make consecutive angles exactly $\pi/3$. If $|Y-Z|=d_j$ with $Y\in U$ not a defect, choose a shortest step vector $w$ in $U$ with $(Y-Z)\cdot w>0$. Continue with the **same** vector as long as the current site has degree six: the reverse step is present there, so its opposite is also present. At each step the squared distance to $Z$ increases strictly, since
$$
          |Y+(t+1)w-Z|^2-|Y+tw-Z|^2
                     =2(Y-Z)\cdot w+(2t+1)m^2>0.
$$
The walk must reach a defect in at most $j-1$ steps, since these are distances realized in $S$ and only $j-1$ distinct larger values exist. For each defect and final incoming edge, there are at most $j-1$ possible starts, determined by the step count. Including defects themselves gives the claimed bound by (5). No global lattice alignment is assumed.

In particular all third-rank pairs involving a site in $U$ or in the discarded part of $A\cup B$ number $O(\Delta)$. Indeed let $F$ be the discarded part together with the $O(\Delta)$ sites of $U$ incident at that rank. At a pin in $F$, the [sharp pinned bound 1912](../sharp-pinned-rank-degree-1912/theorem.md) with two longer distances gives at most seven targets incident with some longer distance. If the other endpoint has no longer distance it too belongs to $F$, since it lies in $U$. When just one endpoint has a longer distance and both are in $F$, count at the lower endpoint. The remaining pairs have neither endpoint incident with a longer distance, so they are diameter pairs on their endpoint subset and number at most $|F|$.

## 4. The third-rank comparison

In a regular local walk let
$$
      s^2=R^2+r^2+2Rr\cos(3\omega),\qquad
      A_2=2R\cos(5\omega/2).
$$
Thus $s$ is realized from $i$ to the matched targets of $P-1$ and $Q+1$. Since $D^2=2R^2(1+\cos\omega)$, (4) gives $p=2R^2(\cos\omega-\cos3\omega)$. The mixed unit contact gives $1=R^2+r^2+2Rr\cos\omega$, so
$$
            s^2=1-(r/R)p,\qquad A_2^2=1-2(\cos2\omega)p.               \tag{6}
$$
Hence $A_2<s<1$ eventually, and $d_3\ge s\to1$. Also
$$
       s^2-(1-p+2m^2)=m^2(2\cos\omega-m/R)>0                         \tag{7}
$$
since $p=m(R+r+2R\cos\omega)$.

A useful comparison is that for $i\in A_*$ and $T\in S$,
$$
           |X_i-T|\ge 3/4\quad\Longrightarrow\quad
                         |i-T|>|X_i-T|                               \tag{8}
$$
for all large $n$. Indeed $|i-T|\ge3/4-m$, and with any mate $P$ the projection of $i-T$ onto $(i-P)/D$ is at least $|i-T|^2/(2D)$ since $|P-T|\le D$. Replacing the normal by $(i-X_i)/m$ changes this by $O(\omega)$ by the bisector formula, so the projection stays bounded below by an absolute positive constant. Subtracting $m$ times that unit vector strictly decreases the length.

We now count third-rank pairs within $A_*\cup B_*$.

* No pair in $A_*$ can contribute, since the local ordering in §2 bounds every subunit active distance there by $A_2<s$.
* If $|i-X_j|=d_3$ then $|i-j|>d_3$ by (8). A diameter pair would give $|i-X_j|=1$, since both mates of $j$ are contacts of $X_j$. Thus $|i-j|=1$, and $j$ is one of the two local unit neighbors of $i$. These give precisely the value $s$, with at most two choices per $i$.
* If $|X_i-X_j|=d_3$ then (8) gives $|i-X_j|>d_3$, so this latter distance must be one. The double $X_j$ has just its two prescribed contacts, hence $i,j$ are mates. Relative to the line $ij$ the two inward matching steps have axial components of magnitude $m\cos(\omega/2)$ toward each other and transverse components of magnitude $m\sin(\omega/2)$. It follows that
$$
    |X_i-X_j|^2\le(D-2m\cos(\omega/2))^2+4m^2\sin^2(\omega/2)
                =1-p+2m^2<s^2,
$$
a contradiction.

If $d_3>s$ only the exceptional pairs in §3 remain. If $d_3=s$, there are at least $2|A_*|$ distinct pairs of this length from §2: each regular-neighborhood pin has two matched targets across its active unit chords, whether or not those targets themselves lie in $B_*$. There are at most $2|A_*|+O(\Delta)$ by the preceding count and §3. Since $|A_*|=3n/8+O(\Delta)$, this proves (1).

## 5. Both limits occur

Use the [odd rings and triangular patch of 1920](../sharp-relative-gap-nine-eighths-1920/lower.md), with odd ring order $k=3n/8+O(1)$ and $\omega=\pi/k$. The radii $R,r$ are precisely those of (4) and the mixed unit identity. On the rings, order by decreasing minor angle $\pi-\omega,\pi-3\omega,\pi-5\omega,\ldots$. After the two top lengths the largest remaining outer chord has length $A_2$, and the largest mixed length still available is $s$. The inner chords have squared lengths at most $1-p+2m^2$ by the same matching-step comparison for maximally separated rays. The inequalities (6)–(7) are strict for large $k$. Every distance meeting the patch is at most $R+o(1)$, below $s$. Thus $d_3=s$ occurs exactly $2k$ times.

For the other limit start with this construction on $n-1$ sites, retaining the patch and taking an outer vertex at $(R,0)$. Choose any $s<d'<1$ and insert
$$
                            Z=(-(d'-R),0).
$$
Its radius tends to $1/2$. Its farthest ring site is uniquely $(R,0)$ at distance $d'$: the other outer vertices miss that direction and the inner radius is strictly smaller. The patch has radius $o(1)$, so its distances to $Z$ tend uniformly to $1/2$ and are below $d'$. All new distances exceed $m$: for either ring the angular deviation from the ray of $Z$ is at least $\omega$ by oddness, and hence the distance is at least $2\sqrt{r(d'-R)}\sin(\omega/2)\gg m$; patch distances are already separated from zero. No diameter, unit or shortest pair is added or lost. Thus $d_3=d'$ occurs once, while both constructions have $\tau\to2$ and $\Delta=O(\sqrt n)$.

This addresses a restricted case of the [Erdős–Pach rare-distance question](https://www.erdosproblems.com/132), using simultaneous multiplicities as in [Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3). It makes no priority assertion. The diameter itself is rare by the planar diameter bound recalled in §1.
