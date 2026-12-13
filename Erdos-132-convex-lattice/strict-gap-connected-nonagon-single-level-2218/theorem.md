# A small minimum and a single short level for connected diameter trees on a nonagon

Here a counterexample is a set of $19$ distinct planar sites with fewer than two distinct realized lengths each occurring on at most $19$ unordered pairs. Assume **exactly nine distinct lengths, nine strict convex-hull vertices and exactly one nontrivial diameter component, a tree**. Normalize the second-largest length to one. Write
$$
 D>1\quad\text{for the diameter},\qquad
 \sigma=D-1,\qquad p=D^2-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad m=\text{minimum length}.
$$

**Theorem.** Under these assumptions:

1. The range $m<\sigma$ is impossible.
2. If $\sigma\le m<w$ then $m$ is the **only** realized length at most $w$, and in fact $m>\sigma$. All occupied reduced seams, defined below, have the same chord length and turn. There is at least one such seam.

Part 2 is a structural reduction, not an exclusion of the remaining strict gap. No inference about other diameter graphs or the unrestricted nineteen-point case is intended. The strict gap $m<w$ is equivalent to $p>m^2+\sqrt3m$.

## 1. Contacts and a retained path

The diameter is rare by the forest hypothesis. Thus each other length occurs on at least twenty pairs. We use the full-set inputs of [2213 §§1–2](../weak-gap-one-two-components-nonagon-2213/theorem.md) **before** using its weak-gap assumption. In particular we keep seven, not six, as the upper bound on the total marks. Here are the facts and conventions.

* The active set $A$ of diameter endpoints consists of $a=8$ or $9$ strict hull vertices, by the seven-center bound ([1589 roll-up](../../notes/Fathom-proof-batch-2026-12-12-1589utc.md), [1857](../n19-h9-seven-marks-weak-gap-excluded-1857/theorem.md)) and [1687](../n19-h9-seven-diameter-endpoints-excluded-1687/theorem.md). A center is a hull vertex at unit distance from some nonvertex. Nonvertices cannot be farthest from any point, by strict convexity of squared distance, so all centers are active. The total number $e$ of unit pairs of strict hull vertices (marks) is at most seven by [1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md) and [1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md).
* The inactive sites split into $B$ with a unit partner and $I$ without one; write $b=|B|,\ i=|I|$. Every inactive site lies within one of every site. Every unit partner of a site in $B$ is active, since at most one inactive site is a strict vertex. Such a partner is called a support. There are at most two supports per site by [1030](../second-distance-local-degree2-1030/README.md), since there is another inactive site.
* Of the ten nonvertices let $t$ be unsupported and $j_0$ doubly supported. Then
$$
      20\le\mu(1)=e+10-t+j_0,\qquad 3+t\le j_0\le10-t,
$$
where $\mu$ counts unordered pairs of the whole set. Hence $t\le3$, $i\le3$ if $a=9$ and $i\le4$ if $a=8$. If $i=4$, the one inactive strict vertex $T$ belongs to $I$.
* Delete the strictly intermediate mates in every fan of diameter neighbors, using [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md) and [1867](../second-distance-occupancy-defect-1867/theorem.md). These $u$ vertices are leaves; both extreme mates survive at each pivot. The retained diameter graph is an induced path on $r=a-u$ vertices $P_1,\ldots,P_r$ in **path order**. The removed disks strictly contain the intersection $K$ of the retained closed unit disks: as viewed from the pivot, the radius-$D$ fan circle meets the unit disk about any point of $K$ in a short arc containing the extreme mates. In particular none of the seven centers was removed, so $7\le r\le a$. The number $e_A$ of unit pairs in the original $A$ satisfies $e_A\le r-1$ by the jump count (two ordinary candidates and $r-3$ unlike pairs). This counts possible marks at removed leaves too. The pruning is only for geometry: no multiplicity is transferred to a smaller set.

In the active polygon after pruning, the cyclic order up to reversal is the odd indices in increasing order followed by the even indices in increasing order: the single steps within the one run alternate between its two rows. The $r-2$ gaps $P_{i-1},P_{i+1}$, $2\le i\le r-1$, are the **reduced seams** at $P_i$; the other two gaps are ordinary.

As in 2213 §2, every seam has length $z_i=P_{i-1}P_{i+1}<1$. Indeed there is a path edge disjoint from the consecutive triple, crossing both incident edges; a unit seam would require both diagonals against this disjoint edge to be diameters, creating a cycle. The two seam circles have a genuine junction in $K$ on the pivot side, at distance
$$
                  f(z_i)=\sqrt{D^2-z_i^2/4}-\sqrt{1-z_i^2/4}
$$
from the pivot. It is strict at the other retained disks by the triangle and exceptional-mate comparison in 2213 §2. The other intersection is farther than one from the pivot. Every retained letter in our path is in a seam, so all retained circles have positive arcs. Those arcs occur in their cyclic center order, and each actual double realizes a different transition of consecutive arcs (1030 excludes extra contacts there). These geometric facts use no lower bound on $m$. Call the seam occupied if that junction is a site. Since $j_0\ge3$ and there are just two ordinary transitions, at least one seam is occupied.

## 2. Scale, active edges and an independent cap witness

Choose the three disjoint diameters with path indices $12,34,67$. For two such edges oriented through their smaller projective angle $\omega$, the norm $2D\cos(\omega/2)$ of their vector sum is bounded by the sum after exchanging heads. For the first two edges this sum is at most $D+1$, for either against the last at most two. Summing over the three projective gaps gives
$$
                4\arccos(1/D)+2\arccos((1+1/D)/2)\le\pi .
$$
Hence $D<1.20$: at $1.20$ the two angles exceed $.584$ and $.409$ respectively (use $1-x^2/2+x^4/24-x^6/720$ as a cosine lower bound) and $3.154>\pi$. In particular
$$
       \sigma<w<2\sigma/\sqrt3<.231,\qquad p=w^2+\sqrt3w.
$$
The upper bound follows by comparing $w^2+\sqrt3w=2\sigma+\sigma^2$ with its value at $2\sigma/\sqrt3$.

By the local comparison in [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md), valid in a diameter forest at $D<5/4$, two distinct active sites have separation $>w$ unless they are leaves sharing a mate. A class of sibling leaves has at most one retained leaf since $r\ge7$. Minimum pairs in a class join consecutive leaves on a short arc, so the number $\varepsilon$ of active minimum pairs is at most $u$. If $m\ge\sigma$ then even the number of active pairs at distance $\le w$ is at most $u$: a two-step chord along such an arc has length at least $\sqrt3m>w$, by the sine addition formula since each step subtends at most $\pi/3$. The entire fan subtends at most $\pi/3$, so longer chords are no shorter.

For **every** diameter $UV$ there is another diameter whose ends are each within one of both $U,V$. In the retained case remove from the path the two indices and their immediate neighbors, at most four consecutive indices. At least three remain in at most two intervals, leaving a path edge. For a pruned leaf at a pivot remove only the pivot and its two path neighbors. In either case the edge found has no diameter link to $U,V$.

Consequently if $JU=JV=1$, then
$$
       JZ\ge\sigma\qquad(Z\in\operatorname{conv}(B\cup I)).        \tag{1}
$$
Indeed the other edge is within the two unit disks and its ends are also within one of $Z$ by convexity. Contract both ends about $J$ by $1/(1+JZ)$; they stay in the first two disks and enter the unit disk at $J$. By the three-disk cap of [2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md) their separation is then at most one, proving (1). This supplies a new witness for the local argument of [2202](../strict-gap-mixed-minimum-and-nonagon-2202/mixed.md); we neither assume two components nor import that note's $D\le1.10$ theorem outside its range.

## 3. The range $m<\sigma$: boundaries and deficits

Here there is no active-inactive minimum edge: a diameter mate of the active endpoint is within one of the inactive endpoint. We will count minimum pairs inside the inactive set. Angles are in degrees in this section.

First if $X,Z\in B$ are within $2m$, any respective supports $U,V$ satisfy $UV\le1$. Suppose instead $UV=D$, put $U,V=(\mp D/2,0)$, and set $H=\sqrt{1-D^2/4}>.8$. Then $X=(s,y_1), Z=(-t,y_2)$ with $s,t\ge0$, $s+t\le2m<.4$, since $UX=VZ=1$ and $VX,UZ\le1$. The smaller of $s,t$ is at most $m<.2$, so the corresponding absolute height exceeds $.6$. Thus both heights have the same sign; reflect to make them positive. The case $s+t=0$ contradicts (1). At the point $(0,y_0)$ of $XZ$, the weighted mean-square identity gives
$$
 H^2-y_0^2=\frac{2Dst}{s+t}+\frac{st}{(s+t)^2}|XZ|^2
           \le Dm+m^2<\sigma(2H-\sigma),
$$
since $D+2\sigma\le1.6<2H$. Thus $0\le H-y_0<\sigma$, contradicting (1) at $J=(0,H)$.

Choose a support $U$ for each $X\in B$ and write $N_X=X-U$. This unit vector strictly exposes $X$ against every other inactive $W$, since
$$
                    N_X\cdot(X-W)\ge |X-W|^2/2.                  \tag{2}
$$
Hence the normals of any $B$ neighbors on a minimum circle about an inactive point all lie in an arc shorter than $90^\circ$: any two have difference at most $1+2m<1.4<\sqrt2$ by the support comparison just proved. Pairwise angular separation below $90^\circ$ gives the arc by unwrapping around any one direction.

On such a minimum circle the rays are separated by at least $60^\circ$. A neighbor's normal lies in the interior of its ray's angular cell (the directions nearer to that ray than to the other chosen rays), by (2). In fact its angular distance from either bounding bisector is at least
$$
                           \gamma=\arcsin(m/2).
$$
Indeed dividing (2) by $|X-W|$ for the neighboring ray $W$ gives the dot product with the unit normal to that bisector line at least $m/2$.

Four $B$ neighbors are impossible, since an arc meeting all four cell interiors would traverse at least two whole cells of width at least $60^\circ$ each. For three, take angular lifts $0,\alpha,\lambda$ in cell order along the short arc, so the arc crosses $\alpha/2$ and $(\alpha+\lambda)/2$. Its length is at least $\lambda/2+2\gamma$, whence $\lambda<180^\circ$; the two inner gaps are both at least $60^\circ$ and less than $120^\circ$. The cell order is unambiguous here: returning to the first cell after traversing the others would take at least $120^\circ$.

No $X\in B$ has three $B$ minimum neighbors. In that event $-N_X$ lies between $\lambda-90^\circ$ and $90^\circ$ by (2), and the middle neighbor's normal between $\alpha/2$ and $(\alpha+\lambda)/2$. The intervals put the two directions within $60^\circ$ of one another, using $\alpha,\lambda-\alpha\ge60^\circ$. This contradicts the distance between the middle normal and $N_X$ being at most $D+m<1.4$.

Also no cycle on at most seven vertices occurs in the minimum graph of $B$. Indeed the edges do not cross (the two opposite sides at a crossing would have sum below $2m$), and all $B$ sites are strictly exposed. Thus a cycle follows the convex order of its vertices: a diagonal would require the return path to cross it. Their normals occur in that order within the exterior cones. As the interior angles are at least $60^\circ$, consecutive normal turns are less than $240^\circ$, the bound from two cones. Since consecutive normals have vector difference at most $D+m<1.4$, each turn is actually below $90^\circ$. But every pair on the cycle lies within $3m$, so the corresponding normal differences have length at most $D+3m<1.8<2\sin(64.5^\circ)$. All normals would avoid the arc of width $102^\circ$ opposite any one of them, impossible. The sine comparison follows from $\cos(25.5^\circ)\ge1-(17\pi/120)^2/2>.9$.

Call a vertex of $I$ saturated if it has three minimum neighbors in $B$. We prove that no two saturated vertices $Y,Z$ are at distance $m$. Their contact normals form two clusters each of width less than $90^\circ$ as above. All cross differences are at most $D+3m$, so the pairwise angular distances are below both $129^\circ$ and $120^\circ+2\gamma$. For the latter use
$$
 D+3m<\sqrt3\sqrt{1-m^2/4}+m/2=2\sin(60^\circ+\gamma),
$$
since $D+5m/2<1.7<\sqrt{2.97}$. The clusters fit in a common arc shorter than both angle bounds. To see this unwrap about a member of the first. The first lies in $(-90^\circ,90^\circ)$; the second lies in $(-129^\circ,129^\circ)$ and cannot wrap its own short arc since $258^\circ<270^\circ$. Extremes in different clusters are less than $219^\circ$ apart and cannot use the long way around ($360^\circ-129^\circ=231^\circ$).

Let $v$ be the midpoint of that common arc. Use the three lifts at $Y$ as before. The extreme normals lie on the respective outer sides of the two bisectors, with margin $\gamma$, and within $60^\circ+\gamma$ of $v$. Hence
$$
               (\alpha+\lambda)/2-60^\circ<v<\alpha/2+60^\circ .
$$
Thus $v$ is within strictly less than $30^\circ$ of $\lambda/2$. The ray $YZ$ cannot enter either inner gap and must stay at least $60^\circ$ from both extreme rays. Its angle from $\lambda/2$ is therefore at least $120^\circ$, giving an obtuse angle with $v$. The reverse ray at $Z$ would also be obtuse with $v$, impossible.

Let $E_B,E_I,E_{BI}$ be the minimum edge counts within $B$, within $I$, and between the two. Put $M=3i-E_{BI}$. The nonsaturated vertices cover the minimum graph of $I$, and each loses at least one contact, so $M$ bounds its minimum vertex-cover size from above. For $i\le3$ this gives $E_I-M\le1$ by inspection (three edges need two vertices, one or two edges need at least one). For $i=4$ the strict vertex $T\in I$ has total minimum degree at most three, as its rays lie in an open semicircle. Thus its loss is at least its degree within $I$, and the same three-vertex argument after omitting it still gives $E_I-M\le1$. We have proved
$$
 \mu(m)=\varepsilon+E_B+3i-M+E_I\le u+b+3i+1=20-r+2i .       \tag{3}
$$
For $i\le3$ this is at most $19$. For $i=4$, $a=8,\ b=7$, there is no cycle, so $E_B\le6$ saves one. This suffices for $r=8$. Only $r=7$ with $E_B=6$ remains.

## 4. Six short boundary arcs are impossible in the last row

Continue with $m<\sigma,\ a=8,\ i=4,\ r=b=7,\ E_B=6$. Since $e_A\le r-1=6$ and $T$ is unsupported, the unit count requires all seven sites of $B$ to be doubles ($20\le6+7+j_0$). Thus they are precisely the seven corners of the retained disk intersection $K$.

A minimum chord between two such corners joins consecutive ones. The normals chosen at the two have smaller angle below $90^\circ$. Any other $B$ corner on that shorter normal route would subtend an angle at most $60^\circ$ at that corner in the triangle with the two ends, since the chord is a shortest side. Its exterior turn in that triangle is at least $120^\circ$, impossible between those two supporting directions. Here the orders of the corners on $K$, their convex hull and their exposing normals agree, and exposure against the other two corners is strict. Thus six of the seven positive boundary arcs of $K$ have endpoint chord $m$ and angular length
$$
              L=2\arcsin(m/2)<1.01\sigma ,
$$
since each arc lies in a short arc of its circle and the arcsine derivative up to $.1$ is below $1.01$.

For internal path indices $i=2,\ldots,6$ write
$$
 \theta_i=\angle P_{i-1}P_iP_{i+1},\qquad
 z_i=2D\sin(\theta_i/2),\qquad
 \kappa_i=\arcsin(z_i/2)-\arcsin(z_i/(2D)).
$$
Set $\kappa_1=\kappa_7=0$. Let $L_i$ be the angular length of the boundary arc centered at $P_i$. In radians we have
$$
               \theta_i\le L_i+\kappa_{i-1}+\kappa_{i+1}.        \tag{4}
$$
To justify both endpoint conventions, set the ray to the next hull neighbor in the retained cyclic order at zero and the ray to the previous one at $\phi\in(0,\pi)$. The rays to $P_{i-1},P_{i+1}$ occur in that increasing order, by the odd-then-even order. For the previous and next gap lengths $x_-,x_+$ the corresponding junction rays have angles
$$
            h_-=\phi-\arccos(x_-/2),\qquad h_+=\arccos(x_+/2).
$$
Indeed the junction lies on the active side of its base: a point on the opposite side would be at angular distance at least $\arccos(x_\pm/2)\ge\pi/3$ from the ray to a diameter mate at $P_i$, and thus farther than one from that mate. Here the base lengths are $\le1$ since $r=7$ and neither ordinary gap is a diameter. As $|h_+-h_-|<\pi$, this absolute difference is $L_i$.

On a previous seam the ray to $P_{i-1}$ has angle $h_- -\kappa_{i-1}$ by the isosceles triangle; on a next seam the ray to $P_{i+1}$ has angle $h_++\kappa_{i+1}$. At the ordinary previous gap ($i=2$, previous neighbor $P_7$), $P_1P_7\le1$. The angle between the rays to $P_7$ and $P_1$ has cosine at least $(p+x_-^2)/(2Dx_-)>x_-/2$, so the ray to $P_1$ is at angle at least $h_-$. At the ordinary next gap ($i=6$, next neighbor $P_1$) the reversed comparison gives angle at most $h_+$ for the ray to $P_7$. Subtraction proves (4).

Each $\kappa_j\le\sigma/\sqrt3$ by the arcsine derivative up to $1/2$ and $z_j\le1$. Among $i=2,\ldots,6$ all but at most one have $L_i=L$, so two consecutive indices $i,i+1$ do. First (4) gives both turns $<2.17\sigma$. At either of these indices $j$ we now have $z_j/2=D\sin(\theta_j/2)<.261$, and therefore
$$
 \kappa_j\le\frac{\sigma\sin(\theta_j/2)}{\sqrt{1-z_j^2/4}}<.23\sigma .
$$
Using this on the shared side in (4) gives both turns $<1.83\sigma$.

But the four consecutive path vertices give the hinge inequality
$$
        (\theta_i+\theta_{i+1})/2\ \ge\ \arccos((1+1/D)/2).
$$
Indeed orient the two disjoint terminal diameters consistently across the two turns; their vector sum has norm $2D\cos((\theta_i+\theta_{i+1})/2)$ and exchanging heads gives sum at most $D+1$ (equivalently [2180 §1](../three-components-one-hinge-2180/theorem.md) by the hinge frame). This contradicts the turn bounds since $1.83^2\sigma D<1$ implies $1-\cos(1.83\sigma)<\sigma/(2D)$. This completes part 1.

## 5. The range $\sigma\le m<w$: one short level

Call a pair **short** if its length is at most $w$. We count the entire short graph, not just minimum pairs.

First an inactive $X$ has at most one **retained** short active neighbor. Suppose there are two, $P,Q$. If they share a diameter mate $U$, put $u'=UX\le1$. The angle at $U$ from $UX$ to either of $UP,UQ$ has cosine at least
$$
         \frac{D^2+(u')^2-w^2}{2Du'}\ge\frac{D^2+1-w^2}{2D},
$$
by monotonicity since $D^2-w^2>1$. Thus
$$
           PQ^2\le4D^2-(D^2+1-w^2)^2=4w^2-(p-w^2)^2=w^2.
$$
This contradicts the retained active separation in §2.

Without a common mate choose $PU=QV=D$. The four sites are distinct since $PQ\le2w<D$ and the mates are distinct, and $PV,QU\le1$. We have
$$
       1-\eta\le UX,VX\le1,\qquad
       \eta=w-\sigma<.155\sigma,\qquad \eta<.134w.
$$
The case $UV=D$ is impossible by (1). Indeed put $U,V=(\mp D/2,0)$, $X=(x,y)$ with $y\ge0$, $H=\sqrt{1-D^2/4}>.8$. The squared distance difference gives $|x|\le\eta$, and their average gives $H^2-2\eta\le y^2\le H^2$. Thus $y>.75$ and $H-y<1.3\eta$, so $X$ is within $1.65\eta<\sigma$ of $(0,H)$.

When $UV\le1$, Ptolemy gives $D^2\le PQ\cdot UV+PV\cdot QU\le PQ+1$, hence $PQ\ge p$. Since $p>w$, the cosine-law upper bound $(XP^2+XQ^2-p^2)/(2XP\cdot XQ)$ for $\cos\angle PXQ$ is maximized at $XP=XQ=w$ (differentiate in either adjacent length with the other at most $w$). Thus, in radians,
$$
 \angle PXQ\ge2\arcsin(p/(2w))
       =2\arcsin((\sqrt3+w)/2)\ge2\pi/3+2w,
$$
where an argument above one would already be impossible. On the other hand
$$
 \cos\angle UXP\le\frac{1+XP^2-D^2}{2XP}
                 \le \frac{w^2-p}{2w}=-\sqrt3/2 ,
$$
by monotonicity in $UX\le1$ and then $XP\le w$. Similarly for $VXQ$. Yet
$$
 \angle UXV\le2\arcsin(1/[2(1-\eta)])<\pi/3+.2w .
$$
For this last bound use $1-\eta>.969$, the derivative bound $1.18$ up to $.517$ and $1.18\cdot.134/.969<.2$. The two rays $XP,XQ$ differ from the opposites of $XU,XV$ by at most $\pi/6$ each, contradicting the lower bound on $\angle PXQ$.

A pruned leaf $P$ has at most two short inactive neighbors. All such rays from $P$ lie within strictly less than $\pi/6$ of its ray to a fixed mate $U$: writing $r'=PX\le w$ gives
$$
 \cos\angle UPX\ge\frac{p+(r')^2}{2Dr'}\ge
              \frac{p+w^2}{2Dw}=\sqrt{1-1/(4D^2)}>\sqrt3/2 .
$$
Three rays would include two at most $\pi/6$ apart, their endpoints then having squared separation at most
$$
                 (w-\sigma)^2+4w^2\sin^2(\pi/12)<\sigma^2\le m^2,
$$
impossible.

Finally the short graph inside $B\cup I$ is straight-line planar: $w<\sqrt2m$, whereas a crossing quadrilateral has some interior angle at least $\pi/2$, forcing its opposite diagonal to have length at least $\sqrt2m$. An edge cannot pass through another site either. All $B$ sites are strictly exposed there by (2), which uses only the support condition. Hence there are at most $2b+3i-3$ short inactive pairs by the planar triangulation bound $3(b+i)-3-b$ (one may augment to a triangulation including collinear sites; in the collinear case the count is immediate). Including both other classes, the total number of short pairs is at most
$$
       (2b+3i-3)+(b+i+2u)+u=54-3r+i\le37.
$$
Every short length must occur on at least twenty pairs, so $m$ is the only one. An occupied seam has $m=f(z_i)$ since $\sigma<f(z_i)<w$. As $f$ is strictly increasing on $(0,1)$, all such chords agree, and so do their corresponding turns $2\arcsin(z_i/(2D))$. This proves part 2. $\square$
