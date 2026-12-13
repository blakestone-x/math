# Three disjoint diameters: two occupied pairs of gaps

Let $n$ distinct planar sites determine exactly three diameter pairs, with all six endpoints distinct. Normalize the second-largest distinct length to one; write $D>1$ for the diameter and $\mu$ for unordered multiplicity. Put $A$ for the six active diameter endpoints, $F$ for the other sites. A **cut** is a unit pair in $F$, an unsupported site one without a diameter or unit neighbor.

**Theorem.** Suppose cuts occupy exactly two opposite pairs of active gaps, and at least one site is unsupported. If $\mu(1)>n$, the third-largest distinct length $d$ occurs at most $n$ times.

In particular two distinct realized lengths, including $D$, occur at most $n$ times each. For this last statement the unsupported-site hypothesis may be removed, by the [three supported diameters theorem](https://github.com/blakestone-x/math/blob/68b646ba507ee2d5f2d37de1ee5059d396e2426b/Erdos-132-convex-lattice/three-supported-diameter-edges-1922/theorem.md), which may give a short rare distance instead. There is no order threshold here. One or zero occupied gap pairs are not treated in this proof.

## 1. Geometry and deficits

Assume $\mu(1)>n$ and at least one unsupported site. By the [unit-cut component ledger](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md), the cut endpoints $C$ and the active sites form a strictly convex polygon $H=A\cup C$. Use pair names for lengths. Disjoint diameters cross and match opposite active indices, so the cyclic order is
$$
     P,X_1,\ldots,X_s,S,Z_1,\ldots,Z_u,Q,U,
               Y_1,\ldots,Y_t,T,W_1,\ldots,W_v,R,
       \qquad PU=ST=QR=D,
$$
with $s,t,u,v\ge1$. We call the two opposite lists $X,Y$ a strip; the other strip is $Z,W$. In each, cut cells $(r,l)$ advance monotonically from the initial to the final cell of its array by increasing either or both coordinates by one. A simultaneous advance starts a new component.

Besides cuts the only possible unit entries inside $H$ are the following marks:
$$
\begin{array}{l|cc}
\text{arms}&\text{start}&\text{end}\\\hline
 X,Y& PY_1,\ UX_1 & SY_t,\ TX_s\\
 Z,W& SW_1,\ TZ_1 & QW_v,\ RZ_u
\end{array}
\qquad
   \text{legs}\quad PQ,\ UR.                                  \tag{1}
$$
Write $k_C,k_A$ for missing arms and legs respectively, $k=k_C+k_A$. Every side of $H$ is subunit, so $d$ exists. All four sides of $PSUT$ are at most $d$, since none is a leg. Their squared sum is at least the squared diagonal sum by the midpoint identity; hence
$$
                  D^2\le 2d^2<1+d^2 .                          \tag{2}
$$

Write $c=|C|$, and $g$ for the number of components of the graph of cuts on $C$. Outside $H$ let $b,j,i$ count respectively singles with one unit support, junction sites with two, and unsupported sites. The component ledger gives
$$
 \begin{gathered}
    n=6+c+b+j+i,\qquad
    \mu(1)=c-g+10-k+b+2j,\\
   g\ge2,\qquad 1\le i,\qquad g+i+k\le3+j,\qquad 0\le j\le2.
 \end{gathered}                                                 \tag{3}
$$
In particular $k\le j$, $i+k\le1+j$. When $k=2$ necessarily $j=2,i=1,g=2$.

## 2. Arcs, actual and virtual

Let $K$ be the intersection of the closed unit disks about $A$. On the unit circle of each active center $M$ the feasible directions form one positive closed arc $C_M$. Indeed the radial unit step toward the mate $M'$ is strictly inside every other active disk: excluding the center and mate, both $M,M'$ are within one of its center, and the step is interior on $MM'$. Feasibility on each circle is an intersection of short arcs, hence connected. Moving a strict step slightly inward gives interior to $K$. The arcs occur in active order: at a point $Y$ of $C_M$, direction $M-Y$ strictly exposes $M$ among the centers, and the outward normals $Y-M$ rotate in order on the convex boundary. Triple junctions are impossible since the active normals at a boundary point are in an open semicircle; an intermediate one would lose both local directions of its arc to the other two disks, contradicting connectedness and positivity.

All site rays at $M$ are in the open semicircle about $MM'$ by the mate's enclosing diameter disk. The same holds for points of $K$ by its mate disk. The unit step on a ray to a nonmate active is outside $K$: it reaches or passes that active, which is outside its own mate's disk, while $M$ is in this disk. Thus the arc straddles the mate ray strictly between the rays to the two active neighbors of the mate. Its endpoints are identified by increasing distance to the next and decreasing distance to the preceding active, as the rays sweep from next toward previous in polygon order. In what follows the angular comparison on any such unit circle is strict: a point at an intermediate angle is strictly closer to any fixed site other than the center than the larger endpoint distance, by cosine order in the open semicircle. At a cut pin the same angular comparison works about a cut ray by the enclosing disk of its cut partner.

Let $J,V$ be the geometric junctions of $K$ with supports $P,R$ and $Q,U$ respectively. Each junction site outside $H$ must be one of these: both supports must be on the same side of every cut since the two incident unit edges cross that cut. In fact the two bipartitions are $\{S,Q,U\}\mid\{T,R,P\}$ and $\{Q,U,T\}\mid\{R,P,S\}$. Neither $J$ nor $V$ can be a cut endpoint by (1). Call one **selected** if it is a site. On the four relevant arcs the ray orders, or their reverses, include
$$
 \begin{array}{c|ccc}
 P&Q&J&U\\
 R&U&J&Q\\
 Q&P&V&R\\
 U&R&V&P .
 \end{array}                                                  \tag{4}
$$
If at least one leg is retained, then for any $B\in K$,
$$
            BJ<\max(BQ,BU),\qquad BV<\max(BP,BR).               \tag{5}
$$
For $PQ=1$ compare at $P,Q$ using (4) between the leg and the unit step toward the mate. Extending the step to the mate increases distance to $B$ since $B$ is within one of the center. For $UR=1$ use $R,U$.

We also use the products $C_P\times C_Q$ and $C_R\times C_U$, even if a leg is missing. Both arcs in either product are on the same side of the leg line by (4) and the adjacent rays. If the leg length is $z$, the angular deviations $\alpha,\beta$ from it satisfy $0<\alpha,\beta<\phi=\arccos(z/2)$ by the disk constraints and nonadjacency of these supports. Squared separation
$$
        2+z^2+2\cos(\alpha+\beta)-2z(\cos\alpha+\cos\beta)
$$
strictly decreases in each deviation: for instance $\sin(\alpha+\beta)/\sin\alpha>\cos\beta+\cot\phi\sin\beta\ge z$ by concavity between $0,\phi$. The unique maximizing pair is $J,V$. When two lists of actual positions have all their cross distances at most $d$, a pair at $d$ must use both nearest positions to that leg.

### Row bounds

For each center $M$, use the following neighbor and endpoint table:
$$
\begin{array}{c|cccc}
 M&N&B_0&B_1&N'\\\hline
 P&X_1&J&Y_1&R\\
 R&W_v&J&Z_u&P\\
 Q&Z_u&V&W_v&U\\
 U&Y_1&V&X_1&Q\\
 S&Z_1&Y_t&W_1&X_s\\
 T&W_1&X_s&Z_1&Y_t .
\end{array}                                                   \tag{6}
$$
Here $N,N'$ are the two neighbors in $H$, the rays appear in this order or the reverse by (4) and polygon order, and $N'B_0=NB_1=1$. The open list of $M$-singles is strictly between $B_0,B_1$ in angle. Indeed each single is strictly within one of both $N,N'$. For a unit endpoint, its neighbor disk thus bounds the list strictly. For a shortened end, say $MB_1=e<1$, put $z=MN$; a single $B$ still satisfies
$$
        \cos\angle NMB>z/2>(z^2+e^2-1)/(2ze)
                      =\cos\angle NMB_1.
$$
The reflected test works at $B_0$, including when both ends are shortened. Along the list from $B_0$ toward $B_1$ distance to $N$ increases strictly and to $N'$ decreases strictly, including any actual unit endpoints.

A virtual replacement for a shortened cut endpoint $B_1$ is available if the other arm of the same strip end is present, so $NM'=NB_1=1$. On the short unit arc at $N$ from $M'$ to $B_1$, distance to $M$ runs strictly from $D$ down to $e$, by polygon order. Write $\widehat B_1$ for its unique intermediate point at distance one from $M$. This is not a counted site. It lies on the polygon side of $MN$, and
$\cos\angle NM\widehat B_1=z/2$. Thus every $M$-single lies on the $N$ side of this replacement ray in angular order. The replacement ray is acute to $MM'$ since $M'\widehat B_1<M'B_1\le1$. For an unsupported site or a single $L$ not supported by $M'$,
$$
               L\widehat B_1<\max(LM',LB_1)\le d .             \tag{7}
$$
Reverse at $B_0$ if needed. With two replacements the same two bounds enclose the list whenever it is nonempty. In using (7) to exclude a contact by angular comparison, the other row endpoint must also be within $d$ of $L$.

## 3. Polygon and flank accounts

Every vertex of $H$ is visible at unit scale: for a cut vertex use a cut partner, and for an active vertex the radial unit step above, within one also of every member of $F$ by convexity. Thus at each $H$ pin a partner in $H$ at $d$ must immediately flank the single block of longer entries, by the [acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md) starting at a diameter or cut partner. Indeed all site rays are acute to that starting ray and an intervening subunit target would be visible and within $d$. Use the test at both ends.

The same flank restriction holds for singles and junction sites looking into $H$. Here is the exterior check. For any side whose outer closed half-plane contains the site, both ends are strictly closer to it than that side length. Apply comparison (1) of [junction locality](../matching-junction-locality-1963/theorem.md), using as witnesses the mates for $PR,QU$, the respective cut partners on the opposite list for consecutive cut vertices, and for $PX_1$ use $U,Y_1$, with the reversed, exchanged and second-strip versions on all analogous sides. In each case the inner witnesses contact the endpoints at distances at least one, with the cross distances and witness separation at most one, and the tested site is in both witness disks. For a common witness of equal radius at least one use coordinates $(\pm l/2,0)$ for the side endpoints: an exterior point within one of the witness has norm at most $l/2$, giving strict inequalities except at the endpoints.

Hence relevant vertices trace the far chain in angular order: outside the polygon, far endpoints of rays through it traverse the inward-facing sides with both ends of any tangent side excluded; on a side use the inward semicircle and inside use cyclic order. By (2) the $d$-ray is acute to a unit support ray, a nearer point on that support ray could not be a strictly exposed polygon vertex, and an intervening subunit vertex would again force strict decrease. Thus each single can meet only its $N,N'$ at $d$ and the possible contacts for $J,V$ are respectively
$$
                    JX_1,\ JW_v;\qquad VY_1,\ VZ_u .           \tag{8}
$$
For example $VY_1=d$ requires $PY_1=1$: if not, (5) applies and $Y_1R\le d$. Likewise the other three require $UX_1,QW_v,RZ_u$ respectively in display order omitting $VY_1$. With both junctions selected all four are excluded by product comparison against $JV$ on the retained-arm positions, even if both legs are absent.

### Two staircase counts

At an active pin the long block in $H$ is the mate extended on either side by the retained marks. At a cut pin it is its opposite cut interval extended by retained arms. Deleting a mark replaces a flank by that absent mark itself. Apart from the $k$ missing marks, the within-strip allowance is
$$
                       c-2+\sigma-\eta,                       \tag{9}
$$
where $\sigma$ counts saturated strips and $\eta=1$ if both arms at a single end of either strip are missing, zero otherwise. Saturation means both lists consist of one site each and both cross lengths of the active quadrilateral, $PT,SU$ for the first strip or $SR,QT$ for the second, equal $d$.

For clarity, consider $X,Y$ with $c_0=s+t$. A vacancy must be immediately next to a cut in its row and column. This gives at most one per turn and two per simultaneous advance. At the start allow one of $PY_2,UX_2$ according as the first step increases just the second or just the first index. At the end allow likewise $SY_{t-1}$ or $TX_{s-1}$ according to the last step. Ignore nonexistent indices. With one component of $l\ge2$ cells this gives at most $l-2$ turns and two ends, hence $c_0-1$. With several components each contributes at most $l-1$ turns and outside ends combined since an end component of one cell cannot claim its outside end. Adding two per simultaneous advance gives $c_0-2$ at most. For a single cell replace the two end charges by $PT,SU$, thus allowing $c_0-1$ unless saturated. Both cross lengths at $d$ require all four arms by the flank tests. Losing both arms at one end precludes that end charge, and on a single cell precludes both cross lengths; here $g=2$ by (3), so (9) follows. Repeat for $Z,W$.

The remaining polygon positions are
$$
     X_sW_1,\ Y_tZ_1;\qquad PZ_u,\ RY_1,\ QX_1,\ UW_v .         \tag{10}
$$
Indeed these flank the cut intervals beyond the adjacent active marks; no same-list pair passes. The first two require respectively $TX_s,SW_1$ and $SY_t,TZ_1$. The last four require respectively
$$
       (PQ,RZ_u),\quad(UR,PY_1),\quad(PQ,UX_1),\quad(UR,QW_v).
$$
When $V$ is selected the first two of these last four positions are excluded: if the marks are present, $PZ_u<VZ_u\le d$ by comparing on the unit circle at $Q$ using (4) and polygon order, and $RY_1<VY_1\le d$ at $U$. Likewise $J$ excludes $QX_1,UW_v$.

## 4. Row costs, excluding unsupported sites

Give each row in (6) a slot toward each neighbor. Single contacts to that neighbor and the listed unit-row endpoint contacts in this direction are mutually exclusive by strict monotonicity. Denote a pair at distance $d$ by a tie. In particular $X_sW_1$ uses both the $S$ slot toward $X_s$ and the $T$ slot toward $W_1$, and likewise $Y_tZ_1$ uses the other two slots. Write $b_M$ for the number of singles in a row.

We use the following elementary test, as in [the three-target obstruction](../three-diameters-one-cut-two-junctions-2021/theorem.md) §3. Three distinct targets mutually within $d$ cannot all be at $d$ from one point if each has a unit witness at distances in $[0,d]\cup\{1\}$ from the other two. Indeed their rays about that point lie in an arc of width at most $\pi/3$. More generally width at most $\pi/2$ suffices: translating the pin to zero, write $E,B,G$ in angular order and $L$ for the middle target's witness. Then
$$
               L\cdot B\le\min(L\cdot E,L\cdot G).
$$
The nonzero vector $-L$ points between the internal bisectors of the two subintervals cut by $B$, strictly inside the arc. Both extreme dot products with $L$ are negative, forcing $LE,LG>d$ and therefore equal to one. The three targets would be on two circles of different radii, impossible.

We claim the total of (8), (10), all single contacts into $H$, and all pairs among singles and junctions at $d$ is at most
$$
                    6+b+\mathbf1_{\{j=2\}}-\omega,             \tag{11}
$$
where $\omega$ counts active centers without any actual unit neighbor in $F$.

**No selected junction.** Then $k=0$. Any $S,T$ single is strictly between actual endpoints, both within $d$ of any other single. For $P$ the wider unit arc from $Q$ to $Y_1$ contains its singles strictly inside, by (4),(6). This excludes a tie with any single other than a $Q$-single, and likewise with $P,Q$ exchanged and on the $UR$ leg. To exclude these last ties apply the [full-jump lemma](../separated-missing-cross-legs-1939/theorem.md) locally to $P,R,U,Q$ in that order. Its proof uses only equal diagonals $PU=RQ=D$, equal legs $PQ=RU=1$, active sides $PR,QU\le d$, and the two singles on the same side of their unit leg toward the opposite vertices with distances to all other active sites at most $d$. These hypotheses follow from (1),(4) and the product setup; neither a fourth diameter nor assumptions on the other jumps are used in that lemma. In the rows $P,R,U,Q$ at most one nonsingle entry per row is possible, respectively $RY_1,PZ_u,QX_1,UW_v$, so each costs at most $1+b_M$.

**One selected junction.** Suppose it is $V$, exchanging mates and their lists if needed. Here $k\le1$. There is still no single-pair tie. An intact row (neither arm endpoint missing) with both endpoints actual immediately excludes the tie. Between rows incident to the unselected $J$ (including the same row), the missing geometric endpoint is strictly within $d$ of the tested single by (5), and a shortened cut end can use (7) since neither $P$ nor $R$ is the other's mate. Two singles on the same shortened row away from $J$ have an actual endpoint and are strictly closer to each other than the larger of their distances to that endpoint. This leaves a shortened row away from $J$ tested against a single at $P$ or $R$. By (7) this requires the mate pair $U,P$ or $Q,R$. In that case both legs are present and the intact single at $P$ or $R$ can use the wider unit arc as above: its active endpoint $Q$ or $U$ is not the support of the tested single.

By (5) a single tying $V$ must be supported by $P$ or $R$. Add to the $P$ row a group consisting of these $V$ to $P$-single pairs and $VY_1$. This contributes at most one by the product on $PQ$, and $VY_1=d$ is impossible if a $P$-single exists: the arm $PY_1$ is required and this single would be nearer the leg. Similarly add $V$ to $R$-singles and $VZ_u$ to the $R$ row. As $RY_1,PZ_u$ are suppressed, each of these two rows costs at most $1+b_M$. For $b_M\ge2$ use the two slots and one additional group; for $b_M=0$ use only the group. For $b_M=1$ three charges require the single to meet all of one triple:
$$
\begin{array}{c|c}
\text{targets} &\text{witnesses}\\ \hline
 V,R,X_1& U,\ Z_u\text{ or }U,\ Y_1\\
 V,P,W_v& Q,\ Y_1\text{ or }Q,\ Z_u.
\end{array}
$$
For the middle witness use the second choice only if the corresponding arm is absent, forcing both legs. The targets in either row are pairwise within $d$ by (1) and non-cut status of $V$. The active witnesses cover all three targets at distances at most one since their diameter mates are absent. The three-target test excludes these triples. Rows $U,Q$ cost at most $1+b_M$ each, since only $QX_1,UW_v$ respectively can enter besides singles.

**Two selected junctions.** Allow $JV$ itself once. There are no other junction contacts beyond the unit supports. For junction-single ties when all arms are retained use the actual endpoints of the single's row; when an arm is missing use (5), which restricts $V$ to singles at $P,R$ and $J$ to singles at $Q,U$, then excludes these by the two products against $JV$. Here (8) and the last four positions of (10) are already suppressed.

Only shortened rows can give a single-pair tie. For two such singles with the same support they are strictly closer to each other than the larger of their distances to an actual endpoint if one exists. If both arms of that support are missing use both virtual endpoints by (7). For distinct shortened rows not at mates, the replacements in (7) are available since missing both arms at the same end would shorten mate rows. The two actual or replacement endpoints on either row then exclude the tie.

For two shortened **mate** rows allow one single-pair tie: each row has an actual endpoint, and the only candidate is the last single from it, by strict angular comparison with that endpoint and the last single. This includes $S,T$ shortened at *opposite* ends. Even where the virtual points exist, (7) does not exclude these pairs since the tested single is at unit distance from the mate.

The $P,R,U,Q$ rows have only single slots and each costs at most $1+b_M$. A mate-row single tie between $P,U$ is covered in this cost. Indeed the $P$ row saves one unless $b_P=1$ and its sole single meets both $R,X_1$. Then the three targets $R,X_1$ and the opposing $U$-single have witnesses $J,Y_1,U$ respectively, satisfy the three-target hypotheses and cannot all tie. The case $R,Q$ reverses this.

**Shared rows and absent witnesses.** For $S,T$ with $l$ of the two shared positions in (10), the slots contribute at most
$$
         l+\min(4-2l,\ 2b_S+2b_T)\le2+b_S+b_T .
$$
If there is also the single-pair tie between these rows, both have singles. The same budget covers the extra one unless $l=0$, $b_S=b_T=1$ and both use both slots. But then the $S$-single meets $X_s,Z_1$ and the $T$-single, with witnesses $Y_t,W_1,T$. These are again three pairwise subunit targets covered by the indicated witnesses, impossible.

For $j=0$ every active center has an arm. For $j=1$ as oriented above, only $P$ or $R$ can lack a unit neighbor in $F$, requiring its missing arm and zero singles. Its row is then empty including the added group, saving one. For $j=2$ only $S$ or $T$ can lack the neighbor, requiring both arms of that center absent and zero singles there. Both shared positions disappear; the other row costs at most one plus its singles. Thus $\omega\le1$, $\omega>0$ implies $i=1$, and (11) follows.

## 5. Unsupported contacts

All targets at $d$ from any unsupported site $B$ lie on an angular arc of width at most $\pi/2$ by (2): unwrap about one ray and compare the extreme separation again. In any three such targets an intermediate one cannot have a unit witness in $F$, by the dot product argument in §4 since these witnesses are within one of every site. In particular at most $2+\omega$ contacts go to $H$.

If $k_A\le1$ there is no contact to $J,V$ by (5); even the unselected positions are strictly within $d$ of $B$. If no end has both its arms missing, then by (6),(7) there are no contacts to singles either.

### Both arms of the same end missing

Here $\eta=1$, $i=1$, $j=2$, $\omega=0$. Only the two affected mate rows can give single contacts, and at most the last single in each using its actual endpoint. We prove that **all** contacts of $B$ cost at most three.

First, in **any** of the configurations under consideration, no mate pair $M,M'$ can both be at $d$ from $B$. Each mate pair lies in an occupied strip's quadrilateral, so some other diameter $L,L'$ has
$$
                 ML,ML',M'L,M'L'\le d
$$
by (1); also $BL,BL'\le d$ since $B$ is unsupported. If $BM=BM'=d$ the shorter circular arc from $M$ to $M'$ centered at $B$ has angle greater than $\pi/3$ and at most $\pi/2$. Every point of the arc is within $d$ of $L,L'$: each of those $d$-disks clips the circle in a short arc containing both ends. Take two arc points separated by $\pi/3$. Together with $B$ these form an equilateral triangle of side $d$, and $L,L'$ lie in the three $d$-disks about its vertices. That intersection has diameter at most $d$. Indeed at each vertex the two normals from the other vertices span a $60^\circ$ sector of directions supported there; the opposite width bound is $d$ by the disk at that vertex. These three sectors and their negatives cover all directions. Thus $LL'\le d$, impossible.

Four contacts of $B$ would now require both candidate singles intermediate and two targets of $H$ as extremes. For a single supported at $M$ to be intermediate, its mate $M'$ must be an extreme; otherwise the unit witness $M$ covers both extremes at distances at most one and the same dot product contradiction applies. Thus the two extremes would be mates, just excluded. The possible third contact is paid by $\eta$ in (9).

### Both legs missing

Here $i=1,j=2,\omega=0$, all arms are present, and only $J,V$ can add contacts outside $H$. If $J$ is intermediate the extremes must be $U,Q$, by the preceding unit-witness reasoning at both $P,R$. If $V$ is intermediate they must be $P,R$. Thus there are at most three contacts. Any third contact can be paid from the missing-leg allowance $k$ unless both legs are at $d$.

In the latter case the swapped distances put
$$
     P,R=(\mp x/2,0),\qquad Q,U=(\mp y/2,h),
        \qquad h^2=d^2-(x-y)^2/4,\qquad h>0,
$$
where $x=PR,y=QU\le d$. Write $a=\sqrt{1-x^2/4},\ a'=\sqrt{1-y^2/4}$. Then $J=(0,a), V=(0,h-a')$ by the inner-side choices in (4). If $BU=BQ=d$, we have
$$
                    B=(0,h-\sqrt{d^2-y^2/4}),
$$
since the other sign gives height at least $\sqrt3\,d$, contradicting $BP\le d$. Thus $B$ lies strictly between $V$ and $J$: the height is greater than $h-a'$ and at most $d(1-\sqrt3/2)<a$. Therefore $BJ<JV\le d$. Reverse for $V$; no third contact is possible.

### Between unsupported sites

If $i\ge2$, then $g+k\le3$. For $g=3$ there are just two unsupported sites and we allow one pair. For $g=2$ there is no such tie, as follows.

Consider the intersection of the unit disks about $H$. For an unsupported site $B$, every point of the boundary lies in its closed $d$-disk. To verify this take a tight center $M\in H$. At active centers the same neighbor constraints as in (6) enclose any feasible direction between the two row bounds, now weakly. Use $J,V$ even if absent by (5) and for the possible single missing arm use its replacement (7), which bounds the direction by the same cosine test with weak inequality. All bounding positions are then within $d$ of $B$.

At a cut center use its first and last cut partners in polygon order. The preceding neighbor shares the first and the following neighbor the last, since the cut path has only single-coordinate steps. This includes active neighbors by the corresponding arms, with one possible exception. If an arm $MB_1$ in (6) is missing, the exception is precisely at the cut center $N$ shared by $M'$ and $B_1$; use $\widehat B_1$ instead of $B_1$ there, reversing the notation if needed. For example with $PY_1$ absent, at $X_1$ replace its first cut partner $Y_1$ by the unit point between $U,Y_1$ at distance one from $P$. This restores the bound toward the preceding neighbor, and it is within $d$ of $B$ by (7).

In detail, the following neighbor ray comes before the first contact and the preceding neighbor ray after the last. Extension before the first would exceed one to the preceding neighbor, and analogously after the last; all these rays are in the same open semicircle about a cut ray, including the virtual position by construction on a short arc. This argument permits equal first and last cut partners. At either type of center the angular comparison now proves the boundary assertion. Convexity gives containment of the entire intersection in the same $d$-disk. Each other unsupported site is interior to the intersection, so is strictly within $d$.

## 6. Saturation and total

Write $p=D^2-1,\ \delta=1-d^2$. We use only the local comparisons of [the three-strip proof](https://github.com/blakestone-x/math/blob/87b56e5e114145baf8180e640b369529965aaf81/Erdos-132-convex-lattice/three-edge-matching-three-cut-pairs-2026/theorem.md) §4. Every saturated strip has all four arms and its singleton cut, the two active diagonals of length $D$, cross lengths $d$ and active sides at most $d$. Thus its identity (6) and estimate (7) give
$$
                            \delta>p/D .                        \tag{12}
$$
If both strips are saturated, their common mate pair $S,T$ has all four arms, the four neighboring vertices on the indicated sides of $ST$, and the two independent strip identities. The shared-mate comparison there, equations (8)–(9), therefore applies: there are no singles at $S,T$ and $X_sW_1,Y_tZ_1<d$. This saves two in (11), independently of the other rows. No third occupied strip is used by these local estimates.

If $j=2$, even **one** saturation is impossible. The step $B_*=P+(U-P)/D$ gives, by $UV=1$,
$$
       VB_*^2=(1-1/D)VP^2+1/D-(D-1)\ge1-p/D>d^2 .
$$
The points $J,V$ lie on opposite sides of $PU$ by (4), so $VJ>VB_*$ by angular order at $P$, impossible.

Combine (9), (11) and §5, allowing the missing marks at most $k$ ties. The absent-witness loss pays for itself since $\omega>0$ implies $i=1$. The two exceptional three-contact cases are separately paid by $\eta$ or the untied missing leg. Hence
$$
 \mu(d)\le c-2+\sigma+k+6+b+\mathbf1_{\{j=2\}}
       -2\mathbf1_{\{\sigma=2\}}+2i+\mathbf1_{\{g=3,\ i=2\}} .
$$
For $j\le1$ use $\sigma-2\mathbf1_{\{\sigma=2\}}\le1$ and $i+k\le1+j$. For $j=2$ use $\sigma=0$ and $i+k\le5-g$. In both cases the bound is at most $n$ by (3). This proves the theorem.

Run **python3 -B verify.py** and compare with **replay.txt** for finite inventory and arithmetic checks. They are diagnostics, not a substitute for the geometric proof. No formal verification, external review or priority claim is asserted.
