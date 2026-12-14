# A two-list terminal for supported circles, with density-dependent starting thresholds

**2737. Conditional theorem.** Let $P$ consist of $n\ge N=5{,}000{,}000$ distinct sites of the Euclidean plane. Let $U$ be the set of endpoints of the two largest distinct distances, let $g=|U|/n$, and let $H$ be the maximum number of sites of $U$ on any circle of positive radius. Under either of the following conditions, $P$ has at least two different positive distances each occurring on at most $n$ unordered pairs:

* $g\le 2/3$;
* $g>2/3$ and $H/n$ is **at least** the entry in the corresponding row.

| $g$ | required $H/n$ |
|---|---:|
| $(2/3,.68)$ | .009 |
| $[.68,.70)$ | .010 |
| $[.70,.72)$ | .012 |
| $[.72,1]$ | .015 |

No assertion here forces such a starting circle. This is a conditional result for [Erdős–Pach #132](https://www.erdosproblems.com/132), not an unrestricted resolution or an unconditional size cutoff. All terminating decimals are exact.

The method extends the separate cyclic lists and comparison counts of [2710][prev] and [2727][base]. After low-degree deletion we merge the two convex classes at the level of **ordered distances**, without assuming joint convexity. The ordering ambiguity consists of a matching; the compressed cyclic coordinates used to charge transitions do not change any distance or rank. We use these lists asymmetrically for unequal pin radii. Later we revert to the separate classes. Weighted prefix tests and a tangent bound on mixtures finish the argument. See [sources and replay](sources.md).

## 1. Supported sites and anchor pools

Suppose the conclusion fails. Write $L$ for the number of distinct positive lengths. There are at least two, since a planar equidistant set has size at most three. Normalize the largest to $D>1$, the second to one; write $XY$ for distance. The diameter occurs at most $n$ times: a diametral pair gives unique supporting extrema in its direction, and over a half-turn the pair changes only at normals of hull edges. There are at most as many such pairs as hull edges (one pair in the collinear case). Thus every other length occurs more than $n$ times. In particular
$$
 (L-1)(n+1)+1\le\binom n2,\qquad L\le n/2.
$$

Write $A$ for the diameter endpoints and $B=U\setminus A$. Every site in $B$ is at distance at most one from every site of $P$. A witness of $X$ means any diameter mate for $X\in A$, any unit neighbor for $X\in B$. The disk at the witness through $X$ contains its entire class and strictly exposes $X$ by its tangent. Each class is separately in strictly convex position. In every subset of sites the unit pairs number at most $3/2$ times its size, since if present they realize its largest or second largest distance, by [Vesztergombi][vesz] in the latter case. All unit pairs are in $U$, so $g>2/3$.

Fix $O$ the center of a circle attaining $H$. List the supported populations on the distinct positive-radius circles about $O$ divided by $n$:
$$
                    x_1=H/n\ge x_2\ge\cdots .
$$
Break ties arbitrarily and append zeros. These populations always count all supported sites, even when anchors are removed. Every circle of another center has at most $\rho n$ supported sites, $\rho=.0201$: if $H\le\rho n$ this is automatic, and otherwise use the [common-center theorem of 2483][center] on $P$, since $2+(162L^2)^{1/3}\le 2+(40.5n^2)^{1/3}<\rho n$.

### Fan facts

We use the following elementary observations (compare [2255 §2][fan] and [2727 §1][base]). A site's diameter mates lie on a fan of width at most $\pi/3$ about that site $T$: all their minor angles are at most $\pi/3$, so unwrap about one and compare the extremes. The two end mates, or the sole mate, are called extreme.

1. Only extreme diameter mates of $T$ can witness a supported site other than $T$. Indeed diameters with disjoint endpoints cross: their endpoints are exposed and if the diameters were opposite sides the diagonals would sum to more than $2D$ by strict triangle inequalities. For mates $V,W,Z$ in that fan order, $W$ is closer than $D$ to both $V,Z$ by strict chord comparison with $VZ$. A second diameter from $W$ must cross both $TV,TZ$, impossible by the convex cyclic order $T,V,W,Z$ up to reversal (its other end would need to be in two disjoint arcs). Nor can $W$ witness a $B$ site: the site's unit disk covers $V,Z$ and contains the intervening open arc strictly. A unit disk cuts a $D$-circle in at most a short arc of width less than $\pi$, by $D>1$.
2. Among sites of $A$ assigned to a single witness $T$, all except at most four have no unit neighbor. For any site $Z\ne T$, at most one diameter mate of $T$ can be at distance $D$ from $Z$: two intersections of the $D$-circles would be separated by at least $\sqrt3D>D$. So if a site has two assigned predecessors and two assigned successors in the fan, the unit disk about $Z$ covers a predecessor and successor and strictly contains the site in between. It is not a unit neighbor of $T$ either.
3. Among **all** sites of $B$ with unit neighbor $T$, at most two have another unit neighbor. They lie in a fan of width at most $\pi/3$ on the unit circle about $T$, since mutual distances are at most one. The unit disk about any other site covers both extreme sites and contains the intervening arc strictly (distinct centers). Thus intermediate sites have unit degree one.

### Two choices of pool

For every supported pin $X$ choose one witness $P_X$, fixed throughout. For anchors of class $A$ use one fixed witness each. For anchors of class $B$ use one witness in the **standard** pool. For the **mixed** pool first remove every site of unit degree at most one in the original set, in either class. Use the two extreme witnesses of each remaining $B$ anchor as defined below. If fewer than three such $B$ sites remain, omit that class; similarly we may omit a class of size below three after all restrictions. Such small-class deletions always cost at most four sites total, counting each original class at most once.

In either pool, remove every anchor having any of its chosen witnesses among the extreme diameter mates of $O$ if $O$ is a site (otherwise none by this rule). Also remove $O$ itself if present. Witnesses need not be in the pool. The following bounds already reserve the small-class deletions; additional shell removals are charged separately.

* **Standard.** Write $d_A,d_B$ for the numbers assigned to the extreme mates, by class. Each is at most $2\rho n$ by the different-center cap. In counting unit pairs, deleting just the guaranteed isolated sites and unit leaves in those groups gives
$$
                 |U|>2n/3+(d_A-8)_+ +(d_B-4)_+/3
$$
with $z_+=\max(0,z)$, since deleting $i$ isolates and $j$ leaves loses at most $j$ unit pairs. Thus after full removal we have more than $Cn$ available, $C=.6395$, using $2/3-4\rho/3-(13+4/3)/N>C$. The total debit from $U$ is at most $4\rho n+5<.081n$.
* **Mixed.** Deleting $b$ sites of unit degree at most one gives $n<3(|U|-b)/2+b$, so $|U|-b>2(n-|U|)$. After this deletion the extreme mates cost at most $8+4$ by the fan facts, even when using two witnesses at each $B$ anchor. For $g<G$, where $G=.68,.70,.72$ in the first, second, third positive-threshold rows, respectively, more than $Cn$ remain with
$$
                     C=2-2G-.0001 ,
$$
since $17/N<.0001$. This pool will be used only for those three rows.

## 2. Usability and the order of the two classes together

For a noncentral supported pin $X$ and a remaining anchor $Y$, discard the incidence if for **any** chosen witness $w$ of $Y$ one of these holds:
$$
\begin{array}{ll}
 X=Y\ \text{or}\ XY\ge1;\\
 P_X w=D &\text{and } (X\in B\text{ or }Y\in B);\\
 P_X Y=D &\text{and }X\in B;\\
 Xw=D    &\text{and }Y\in B.
\end{array}                                                     \tag{1}
$$
With pins on $s$ shells we discard at most
$$
                    (28s+9)n                                    \tag{2}
$$
apart from incidences with pin and anchor radii $1,D$ in either order. For the standard pool $(18s+8)n$ suffices. Indeed the first row costs at most $6n$ globally. Every noncentral witness is assigned to at most $4s$ pins by circle intersections with the two witness radii. In row two, $P_X=O$ would force $w$ to be an extreme mate of $O$ since $Y\ne O$, and these assignments were removed. For any fixed $w$ there are at most $8s+1$ other possibilities for $X$: only extreme mates of $w$ can witness a site other than $w$. This row has a factor of at most two for the witnesses of $Y$. Row three costs at most $8s+1$ per anchor with $P_X\ne O$, by the same argument at $Y$. Row four costs at most $2s$ per noncentral $w$ per anchor since its $D$-circle meets each pin shell in at most two points. In the remaining cases in rows three and four the two radii are $1,D$ and $D,1$, respectively. This gives (2).

### A protected comparison

Call an anchor $Y$ protected against $Z$ by a chosen witness $w$ if its disk through $Y$ covers $Z$. The protection is automatic within a class and from $A$ toward $B$. When each protects against the other, select one protecting witness each. Translate $X$ to zero and put $p=P_X$; use lower-case vectors for other sites. For a usable $y$ we have $|y-p|\le|p|$, and its witness disk contains $0,p$. Thus $0,y,z$ are strictly exposed in their union with $p$ for two mutually protected usable anchors. Also $0<y\cdot p<|p|^2$ by $|y-p|\le|p|$ and $0<|y|<1\le|p|$, so $y$ lies strictly on one side of the line through $0,p$ (otherwise it is between them). Every exposing witness normal $y-w$ lies on that same side as a direction: it is positive on the vector from the projection of $y$ on $[0,p]$ to $y$.

On either side of that line, order the two rays by increasing angular deviation from $p$. If $y$ precedes $z$, then $|y|>|z|$. Otherwise write $y=\alpha p+\beta z$ with both coefficients positive. Perpendicular projection gives $\beta<1$, and exposure gives $\alpha+\beta>1$. For the protecting witness $w$ of $y$, (1) gives
$$
 |w-p|\le |p|,\qquad |w-p|, |w-z|\le |w-y|.
$$
Subtracting squares using $|p|>|y|$ gives $w\cdot p\ge0$, $w\cdot p>w\cdot y$, $w\cdot z\ge w\cdot y$, contradicting the expression for $y$.

The order of the protecting normals is the same as the order of these rays on that half-circle. Indeed in the strictly convex triangle $0,y,z$ the exposing normals occur in the vertex order (the open normal cones occur in that order), and $-p$ exposes $0$. Thus on each side the normal order read away from $p$ gives strictly decreasing distances. For an $A$ anchor any strictly exposing normal obtained as a positive combination of its diameter normals may also be used for this order comparison: all those disks cover $P$. Its chosen witness is still used in (1) and in the inequality just proved.

It follows already that using the two classes separately there are at most four strictly monotone lists, two in each convex cyclic order, as in [2710 §1][prev]. We now show how to get **two** lists in the mixed pool.

### Extreme normals and the twin matching

For a $B$ anchor $Y$ in the mixed pool take the directions of $Y-T$ over **all** its unit neighbors $T$. They lie in an open semicircle: each normal has positive dot product with $Y-Y'$ for any other $B$ anchor $Y'$. There are at least two distinct directions. Let $I_Y$ be the closed arc they span within that semicircle; use the two end witnesses $T_1,T_2$ as the chosen ones. These arcs for different $B$ anchors are disjoint: every direction of the arc is a positive multiple of a nonnegative combination of its end normals and strictly exposes that $B$ anchor in the $B$ class. At a usable anchor for a given pin the entire arc is on its angular side of the line through $X,P_X$.

Use orientation-preserving coordinates, specific to $Y$, in which
$$
 T_1=(-s,0),\quad T_2=(s,0),\quad Y=(0,b),\quad b=\sqrt{1-s^2}>0 .
$$
Here the witnesses are labeled so $I_Y$ runs counterclockwise from $(s,b)$ to $(-s,b)$. An $A$ site $Z$ not protected by either end must have $ZT_1=ZT_2=D$. It is
$$
                       Z=(0,c),\qquad c=\sqrt{D^2-s^2}>b .
$$
Indeed the other intersection $(0,-c)$ is too far from $Y$: $s\le D/2$ gives $c\ge\sqrt{3}D/2$, so $b+c>1$ (if $c\le1$, then $s\le1/\sqrt{3}$). In this case call $Y,Z$ **twins** if both are anchors.

There is at most one twin $Z$ for $Y$ and conversely. In fact all diameter mates of $Z$ must be in the unit disk of $Y$, so the two intersection points $T_1,T_2$ are precisely the extremes of its diameter fan. They determine $Y$ uniquely: of their two common unit neighbors, only the one nearer to $Z$ can be at distance at most one from it. Moreover no third unit neighbor of $Y$ is possible, since it would be on the open short arc between $T_1,T_2$ about $Y$ on the side away from $Z$; it would then be strictly farther than $D$ from $Z$. These assertions use only the original set for witnesses.

For every pin usable at $Y$, the last row of (1) places it within both closed unit disks at $T_1,T_2$. Its vertical coordinate is at most $b$, so
$$
                             XZ>XY .                            \tag{3}
$$
In particular a tie cannot occur, even at the boundary of a disk. Use the upward vertical as normal at $Z$, the direction of the sum of the two diameter normals there. It lies strictly inside $I_Y$. When both twins are usable they are on the same angular side.

### One cyclic reference order

Fix the above normal at each twinned $A$ anchor, and a diameter normal at every other $A$ anchor. All these directions are different since they expose the individual sites in $P$. Consider those in $I_Y$ in the coordinates just used. Their vertical components are positive, and their sites occur in **strictly decreasing horizontal coordinate** in counterclockwise normal order. Indeed if $(u,1),(v,1)$ are normals scaled to vertical component one with $u>v$, the two strict exposure inequalities add to give $(u-v)(Z_x-Z'_x)>0$, where $Z,Z'$ are their respective sites.

None of these $A$ sites with normal in $I_Y$ is protected by both end witnesses. The intersection of the two closed unit disks lies in the two supporting half-planes at $Y$ and every other point of it is strictly behind $Y$ in every direction of $I_Y$, precluding exposure there. A site with positive horizontal coordinate is nearer to $T_2$ than to $T_1$, so it is protected by $T_2$ and not $T_1$; a site with negative coordinate is protected by $T_1$ and not $T_2$. A site with zero coordinate can only be the twin.

Insert $Y$ in this arc after the positive-coordinate sites, before the negative-coordinate sites, and adjacent to the twin if present. More precisely choose a direction in the arc between those groups, equal to the twin's normal when there is a twin, breaking that block tie arbitrarily; choose it distinct from every other normal. This is possible simultaneously since the arcs are disjoint; ties with an arc endpoint cause no problem, since a site protected by that endpoint cannot have that same normal. For an $A$ normal in $I_Y$ apart from a twin, the insertion agrees with using the **protecting** end normal at $Y$: $T_2$ places $Y$ after the positive sites, $T_1$ before the negative ones. For an $A$ normal outside $I_Y$ there is a protecting end (a twin's normal would lie inside), and either protecting end gives the same order on the common angular side. Comparisons between $B$ sites agree by disjointness. Thus this is one cyclic order, independent of the pin. It need not be the boundary of a convex polygon.

Take the resulting cyclic ranks at unit spacing on a circle of circumference $u$, the number of anchors. For each twin block replace the two ranks by their common midpoint. This contraction is used **only for accounting gaps**. For each pin the usable sites on either side traverse their portion of this reference order with strict distance monotonicity: apply the protected comparison away from $P_X$, putting the farther twin first there by (3). Delete missing entries and reverse if necessary for the traversal direction. The two portions have total traversed span at most $u$, because every used normal or used arc lies in its own open angular half-circle; an unused arc crossing a cut contributes no entry from that $B$ site. If just one of two twins is usable, assigning it the common rank still preserves the order: the block direction is the normal of the outer twin and belongs to the inner twin's arc, so it is in the proper half-circle in either case. One can equivalently draw the two cuts after deleting all unused entries and then measure spans in the full ranks. Within a twin block the gap is zero, never a tie in length.

**Control.** The matching size bound is attained. Take a regular odd $h$-gon of radius one, $h\ge3$, and a concentric, aligned copy at radius $r<1$ sufficiently close to one. The outer diameter has square $2+2\cos(\pi/h)$ and the next length has square $1+r^2+2r\cos(\pi/h)$. The latter exceeds the inner squared diameter and, by continuity, all other nonmaximal angular offsets. Each inner site has exactly its two angularly most opposite outer sites as witnesses, the two diameter mates of its aligned outer site. All sites have degree two at the second length, and every inner site has a twin. Its second-length count is $n$, not more than $n$; this tests the ordering geometry, not the counterexample hypothesis.

## 3. Mixed and separate successive comparisons

Choose finitely many supported noncentral pin shells with nonnegative weights summing to one, uniform on the supported sites of each shell. Use a common restricted anchor set of size $u=\xi n$, excluding $O$, with each class empty or of size at least three. All restrictions are made before applying (1). Write $\lambda n$ for the average number of usable anchors and $\mathcal E$ for the expected number of ordered equal-length comparisons between the usable anchor lists of two independent pins. By Cauchy–Schwarz on the length masses and $L\le n/2$,
$$
                          \lambda^2\le\mathcal E/(2n).           \tag{4}
$$
Call a comparison *ordinary* if the two unordered pairs of radii (pin and anchor, with repetitions) about $O$ differ. Write $\mathcal E^o_{ij}$ for the conditional mean ordinary count at pin shells $i,j$ of positive population. For every integer $T\ge2$,
$$
 \frac{\mathcal E^o_{ij}}{2n}
 \le \frac{40}n+\frac{2\eta\xi}T
                +\frac{4\xi^2}{nx_ix_j}
   \begin{cases}
       D_T,& i=j,\\
       Q_T,& i\ne j .
   \end{cases}                                                  \tag{5}
$$
With $d_T=(T-1)(T-2)/6$ the parameters are
$$
\begin{array}{c|ccc}
 &\eta&D_T&Q_T\\ \hline
 \text{standard}&2&d_T&d_T\\
 \text{mixed}&1&d_T+(T-1)/T&(T-1)(4T-5)/12+(T-1)/(4T).
\end{array}
$$
The mixed line requires the mixed pool and (1) for **both** chosen witnesses of every $B$ anchor. Equal and unequal refer to the **pin radii**, not to the convex classes of the anchors.

### Charging

Fix the two pins. Use the four separate lists on both sides in the standard case. In the mixed case use the two combined lists on both sides for $i=j$, but for $i\ne j$ use the two combined lists only on the first side and **the four separate lists on the second**. In this last case the same usable anchors on the second side are simply read in their original separate orders.

For each list pair the ordinary matches form a partial matching ordered by strictly increasing lengths on both sides. Join each match to its successor. Where there are separate lists, omit transitions if that side's successive anchors are collinear with $O$. There are at most two omissions per such side per list pair. In fact a strictly convex class excluding $O$ admits two cyclic cuts so that no two vertices of one chain are collinear with $O$. For interior $O$ take a line avoiding vertices. For $O$ in an edge separate its endpoints, the only offending pair. For exterior $O$ take the near and far chains between the tangent rays, each interior ray hitting each chain once; split any tangent edge at its interior, assigning a single tangent vertex to just one chain. No opposite rays both hit in that case. A linear subsequence in cyclic order crosses at most two cuts.

Use the positive gaps in the corresponding full class cycles on separate sides and the nonnegative contracted gaps in the full mixed reference cycle on combined sides. Weight the retained transitions by
$$
                  (1-j_1/T_1-j_2/T_2)_+ .
$$
Take $T_1=T_2=T$ except for the unequal-pin mixed case, where $T_1=2T,T_2=T$. Per pin pair, final matches and omissions cost at most $16\cdot5=80$. The two gap losses total at most $8u/T$ in the standard case and $4u/T$ in the mixed case. Indeed the lists within a side telescope over disjoint spans of total at most $u$ before repeating for the lists on the opposite side. In the asymmetric case these losses are $4u/(2T)+2u/T$.

For two fixed **unordered** pairs of anchors there are two possible correspondences. Each allows at most four pin pairs in a retained transition. For each side the two squared distances as the pin runs around its circle trace a translated linear image of that circle. If the two anchor vectors from $O$ are independent this is an injectively parametrized ellipse. Distinct such ellipses meet in at most four points by restricting the second quadratic to a parametrization of the first (trigonometric degree two); an identity forces coincidence. Coincidence is impossible: the extrema in the first coordinate determine the sum of squares and product of the two radii, contrary to ordinariness. A degenerate image is a nonconstant segment with at most two preimages for each point, still giving at most four pin pairs against an ellipse.

Both images can be segments only in the mixed case $i=j$. On one side write the anchor vectors as $a,\alpha a$, $\alpha\ne0,1$. With common pin radius $R$, the line of the image has slope $\alpha$ and intercept $(1-\alpha)(R^2-\alpha|a|^2)$. Therefore coincident lines would force equal first anchor radii as well, again impossible. Distinct lines give at most one intersection with at most four pin pairs above it. This argument is **not** used for different pin radii. A correspondence with a given pin pair is counted at most once since the two matched lengths are distinct and list membership is fixed.

### Summing the gap weights

Use the shorter circular gap of each unordered pair for an upper bound. On a separate side there are at most $u$ candidate pairs for each positive integer gap, summing over classes. On a mixed side for every nonnegative convex nonincreasing tent $f(d)=(a-bd)_+$, $b\ge0$, of bounded support on the nonnegative half-line, we have
$$
 \frac1u\sum_{\{Y,Z\}} f(d(Y,Z))
   \le \sum_{j\ge1}f(j)+\tfrac12(f(0)-f(1)) .                  \tag{6}
$$
Indeed for *different* blocks (singletons included), replacing each block by its midpoint cannot increase the summed weight. Unwrap between blocks and apply Jensen's inequality to
$f(\min(t,u-t))$ on $[0,u]$, convex as a maximum of two convex functions, using pair displacements $t$ from one block to the other. Within each twin the change is $f(0)-f(1)$; there are at most $u/2$ twins. This proves (6) because before contraction each positive shorter gap occurred at most $u$ times.

In effect the positive-integer counting measure on a mixed side is replaced by masses $1/2,1/2,1,1,\ldots$ at $0,1,2,3,\ldots$ respectively. Apply (6) successively in the two coordinates. For two unmodified sides the weight sum at scales $(T,T)$ is $d_T$, by summing on the gap sum. The two modifications add $(T-1)/T$ by telescoping (the second difference at $0,1,2$ is zero). At scales $(2T,T)$ the unmodified sum is $(T-1)(4T-5)/12$, by summing first over the first gap, and the first-side modification adds $(T-1)/(4T)$. Thus the weighted counts are bounded by $8u^2D_T$ or $8u^2Q_T$ including correspondences and pin choices. Divide by $n^2x_ix_j$, add the loss terms, and divide by $2n$, proving (5).

## 4. A weighted prefix inequality

Use the first $s$ shells as pin shells. Put
$$
 x=x_1\ge h,\qquad v=\sum_{i\le s}x_i,\qquad y=x_{s+1}.
$$
Zero-population terms are ignored, and using $s$ as a count still upper-bounds the costs. Exclude the pin shells from the anchor pool. If just one of the two radii $1,D$ occurs in the prefix, exclude the opposite shell as well, of supported fraction at most $y$. After the small-class exclusions of §1 we have
$$
                           \xi\ge C-v-y .                        \tag{7}
$$
There are no exceptional radii left in (2). For a nonordinary match the two pin radii must be equal and the two anchor radii equal, since pin and anchor shells are disjoint. Given one incidence, there are at most $yn$ second anchors on the required shell and then at most two second pins (the anchor is noncentral). Conditionally on both pins being on shell $i$, the contribution to $\mathcal E/(2n)$ is therefore at most $\xi y/x_i$.

Choose $w\ge1$ and put a fixed **extra mass** $(w-1)h$ on the first shell. That is, use weights proportional to $a_i x_i$, where
$$
 a_1=1+(w-1)h/x\le w,\qquad a_i=1\ (i>1).
$$
The total mass and a bound for the squared-multiplier sum are
$$
 m=v+(w-1)h,\qquad \sum_{i\le s}a_i^2x_i\le q=v+(w^2-1)h ,
$$
by $x\ge h$. Thus the nonordinary part is at most $\xi yq/m^2$. From (2) each discarded incidence costs at most $w/(n^2m)$ in the normalized average, so
$$
                 \lambda\ge \xi-\frac{w(28s+9)}{nm}.             \tag{8}
$$

Use four integer lags $t,u_0,r,l$ in (5): respectively for $(1,1)$, pairs with exactly one index 1, equal remaining indices, and unequal remaining indices. The letter $u_0$ denotes a lag, not an anchor count. For $s>1$ require
$$
 t\ge u_0,\qquad r\ge l,\qquad
             \frac{1/r+(s-2)/l}{s-1}\ge 1/u_0 .
$$
Define
$$
\begin{aligned}
 R&=\frac4N\left(w^2 D_t+2w(s-1)Q_{u_0}
                   +(s-1)(D_r+(s-2)Q_l)\right),\\
 J&=\frac{(wh)^2}{t}+\frac{2wh(v-h)}{u_0}
          +\frac{(v-h)^2}{s-1}\left(\frac1r+\frac{s-2}l\right).
\end{aligned}                                                   \tag{9}
$$
For $s=1$ use $w=1$ and all lags equal, with $J=v^2/t$.

After weighting, the ordinary part of $\mathcal E/(2n)$ is at most
$$
                  \frac{40}n+\frac{2\eta\xi J+\xi^2 R}{m^2}.
$$
For $R$, cancel $x_ix_j$ against the weights and use $a_1\le w$. For $J$, in the remaining group, $1/r-1/l\le0$ allows us to replace $\sum_{2\le i\le s}x_i^2$ by its lower bound $(v-x)^2/(s-1)$. With that replacement the first-shell mass is $x+(w-1)h$ and the remaining mass $v-x$. For fixed sum $m$, moving mass into the first shell cannot increase the resulting quadratic form, as its three successive coefficients $1/t,1/u_0,(1/r+(s-2)/l)/(s-1)$ are nondecreasing (the middle coefficient multiplies twice the product). Evaluate at $x=h$ for the stated bound.

Take any valid affine upper bound $Y(v)$ on $y$ and set $z=C-v-Y(v)$. On any interval with $z>0$ and $m^2>R$ a necessary inequality is
$$
 F(v)=\left((m^2-R)z-qY(v)-\frac{2wm(28s+9)}N-2\eta J\right)z
                              -\frac{40m^2}N\le0 .             \tag{10}
$$
Indeed combine (4), (5), (8) and $\lambda^2\ge \xi^2-2\xi w(28s+9)/(nm)$, multiply by $m^2/\xi$, and replace $y$ by $Y$, $n$ by $N$, $\xi$ by the lower bound $z$ in (7). The expression $(m^2-R)\xi-40m^2/(N\xi)$ is increasing. Multiply by $z$ for (10).

## 5. Exact population tests

All entries below are rational. They provide interval certificates, not sampled points. In each interval $[a,b]$, substitute $v=a+(b-a)t'$ into the polynomial $F$ in (10) and write it as
$$
     \sum_{j=0}^4 B_j\binom4j (t')^j(1-t')^{4-j}.
$$
For the tables here and in §6 all five Bernstein coefficients exceed $10^{-7}$ in each interval, making (10) impossible. Also $z>0$ and $m^2>R$ at both ends and hence throughout (affine $z$, positive increasing $m$). All 52 intervals can be checked by the rational substitutions in [verify.py](verify.py), which recover the coefficients by evaluating at $t'=0,1/4,1/2,3/4,1$ and checking the basis identity at those five distinct points.

**Table conventions.** For compactness the population entries and endpoints in the next two tables, but **not** $C$, are in units of $10^{-5}$. A choice is $(10w,t,u_0,r,l)$, or a single integer for $w=1$ and all lags equal to it. In each row start at $v=x_1\ge h$ given by the first entry of the population chain. Each arrow in the chain asserts a strict lower bound on the next prefix sum. Use one choice per arrow, in order.

| pool, $C$ | population chain | choices |
|---|---|---|
| mixed .6399 | $900\to1208\to1550\to1930\to2390$ | $10$; $(25,10,6,6,6)$; $(25,10,6,6,5)$; $(25,10,6,6,5)$ |
| mixed .5999 | $1000\to1322\to1670\to2040\to2420$ | $11$; $(25,11,6,6,6)$; $(25,11,6,6,5)$; $(25,11,7,6,5)$ |
| mixed .5599 | $1200\to1580\to2000\to2460\to3000$ | $13$; $(25,13,7,7,7)$; $(25,13,7,7,5)$; $(25,13,8,7,6)$ |
| standard .6395 | $1500\to1940\to2420\to2960\to3560\to4700$ | $18$; $(25,18,12,9,9)$; $(25,18,13,9,9)$; $(25,18,13,9,9)$; $(20,18,14,11,11)$ |

Explicitly, for the $s$-th arrow $a\to b$ suppose $v+y\le b$ after restoring population units. Use $Y=b-v$ on $[a,b]$ for $s=1$. For $s>1$ use
$$
 Y=(v-h)/(s-1)\ \text{on }[a,q_*],\qquad
 Y=b-v\ \text{on }[q_*,b],\qquad q_*=\frac{(s-1)b+h}{s}.
$$
Indeed $v\ge h+(s-1)y$. The two bounds agree at the indicated split.

Apply this next table beginning at the end of the chain in each row; the breakpoints give consecutive intervals and the choices apply in order. Here R means $Y=(v-h)/(s-1)$, A means $Y=v/s$, and S means $Y=.30-v$.

| $C$ | $s$ | breakpoints | modes | choices |
|---:|---:|---|---|---|
| .6399 | 5 | $2390,4500,7500$ | R, A | $(18,10,7,8,5)$; $(14,11,9,11,8)$ |
| .5999 | 5 | $2420,3065,3710,5000,7500$ | R, R, R, A | $(20,11,7,8,6)$; $(17,12,7,8,6)$; $(14,12,8,9,7)$; $(12,12,10,12,9)$ |
| .5599 | 5 | $3000,4500,6000,7500$ | R, R, A | $(16,13,8,9,7)$; $(13,13,9,11,8)$; $(12,14,11,14,10)$ |
| .6395 | 6 | $4700,9000,180000/7,30000$ | R, A, S | $(20,18,15,12,12)$; $28$; $44$ |

For the applicable mixed row the table excludes all $v\le.075$ at $s=5$ after its chain. Thus $x_1\ge v/5>.015$. In the last supported-density row $x_1\ge.015$ was already assumed. We can now always use the standard row. Assuming the first seven shells have total fraction at most .30 would give $v\le.30$ at $s=6$ and justify S; R and A always hold by ordering. Thus the standard row proves
$$
                           \sum_{i\le7}x_i>.30 .               \tag{11}
$$

## 6. How many large shells?

Put $\tau=.029$. Suppose $x_6\ge\tau$. Use the standard pool with no shell exclusions, of size $\xi n$, and pin weights $1/6$ per shell on the first six. Write $v=\sum_{i\le6}x_i,\ \delta=(x_1+x_2)/6$. By §1,
$$
 \xi>.6395,\qquad v\le \xi+.081,\qquad
 \delta\le(v-4\tau)/6\le(\xi-.035)/6.
$$
By the standard version of (2), applied to one pin shell at a time, the cost in $\lambda$ is at most $26/(N\tau)<.00018$ apart from the $1,D$ radii. Both orders of those exceptional radii cost at most $\delta$ combined, since each pin direction has weight at most $1/6$ and the two relevant anchor fractions sum to at most $x_1+x_2$. Thus
$$
                        \lambda\ge\xi-.00018-\delta .
$$
For the standard case of (5), the same proof permits real $T>0$ upon replacing $d_T$ by $T^2/6$, bounding the tent sum by its integral on the nonnegative quadrant using the unit squares with the gaps as upper corners. Set $T^3=3n x_i x_j/\xi$. The ordinary part of $\mathcal E/(2n)$ is at most
$$
       \frac{40}N+\left(\frac{72}{N\tau^2}\right)^{1/3}\xi^{4/3}
                         <.000008+.258\xi^{4/3}.
$$

Here the nonordinary charge must include exchanges of radii. For both pins on shell $i$, the anchors must share a shell. Given the first incidence, for second anchors on that shell and second pins on $i$ there are at most $2nx_i$ choices of the pair, by fixing the second pin. This gives a conditional bound $\xi$ after normalization by $2n^3 x_i^2$. For pin shells $i\ne j$ the first anchor must be on $j$ and the second on $i$. There are at most $n^2 x_i x_j$ first incidences and $2n\min(x_i,x_j)$ matching second incidences by fixing either end. This gives the conditional bound $\min(x_i,x_j)$. After weighting, the total nonordinary charge is at most
$$
 \frac{\xi}{6}+\frac{2}{36}\sum_{j=1}^6(j-1)x_j
                  \le\frac{\xi}{6}+\frac{7v}{36}-\delta ,
$$
by averaging coefficients $0,1$ on the first two and $2,3,4,5$ on the last four in decreasing population order.

This contradicts (4): $(\xi-.00018-\delta)^2+\delta$ decreases up to the bound $\delta=d=(\xi-.035)/6$, since $\xi-.00018-d>1/2$. The remaining margin
$$
 (\xi-.00018-d)^2+d-\frac{\xi}{6}
       -\frac{7(\xi+.081)}{36}-.258\xi^{4/3}-.000008
$$
is above $.0017$ at $\xi=.6395$ (use $.6395^{4/3}<.552$) and increasing through $\xi=1$ by differentiation using $\xi^{1/3}\le1$. Therefore $x_6<\tau$.

Let $k$ count the shells of fraction at least $\tau$. Then $1\le k\le5$ by (11). For each $s$ in the following table, whenever $x_{s+1}<\tau$, (11) gives $v>.30-(7-s)\tau$. Apply (10) in the standard pool with $h=.015,\ C=.6395,\ Y=\tau$, from that lower endpoint to the indicated $M_0$, splitting at the midpoint with a single common lag on each half. The same Bernstein tests exclude this interval. These entries are **not** scaled.

| $s$ | $M_0$ | first lag | second lag |
|---:|---:|---:|---:|
|1|.54|79|396|
|2|.53|59|236|
|3|.515|51|167|
|4|.50|48|129|
|5|.49|56|107|

In particular $M=\sum_{i\le k}x_i>M_0$ for the corresponding row $s=k$.

## 7. A diagonal-suppressed mixture

We spell out the needed bounds from [2727 §§5–6][base] with the present constants. On any shell, quotient the group generated by all noncentral site angles (in turns modulo one) by its torsion subgroup. Each torsion coset on the shell has fewer than $pn$ sites, $p=.0084$. Otherwise their angles are in a rotated regular polygon by a finite common denominator of differences, of order at least three. With population $u\ge pn$ we have $u^2\ge352n$, and [2690, arbitrary-order case][poly] gives more than $u/18>1$ rare lengths. The quotient is finitely generated free abelian, so take a translation-invariant total order on it.

For a shell angle set $C$ of size $a$, translating a least quotient element to zero and including both signs gives at least $2a-pn$ different angular differences (the overlap is wholly torsion). There are at most $2L+1\le n+1$ since each chord determines at most two differences. In particular $x_1<.505$, excluding $k=1$.

For $i\le j\le k$ take the distance distribution $P_{ij}$ from independent uniform samples of the supported sites on the two shells, including distance zero. Use $n$ times the ordinary inner product on labels, with associated squared norm $\|\cdot\|_n^2$. Two estimates are
$$
 \begin{aligned}
 \|P_{ij}\|_n^2
 &\le \frac2{x_i}\left(1-\frac{x_j}{3x_i}+\frac p{x_i}\right), \\
 \langle P_{ij},P_{i'j'}\rangle_n
 &\le .0048+.0307(x_i x_j x_{i'} x_{j'})^{-1/3}
                         \quad ((i,j)\ne(i',j')) .              \tag{12}
 \end{aligned}
$$

For the first estimate take angle sets $C,E$ of sizes $a=x_i n\ge b=x_j n$. Write $r_C(t)$ for the number of ordered differences equal to $t$. For $l$ shifts with positive quotient, the total number of representations is at most $\int_0^a\min(l,x)\,dx$: for each subtracted element the count is at most $l$ or the number of elements in higher classes, whichever is less. Summing in decreasing quotient order gives the lower rectangle sum. Thus the decreasing rearrangement $R_C(j)$ of the positive-quotient multiplicities has partial sums bounded by those of $s_a(j)=(a-j+1/2)_+$, $j\ge1$, whose sums equal the integral. Here positive and negative describe the quotient only. Partial summation gives the same comparison against nonnegative decreasing finite weights. By rearrangement and $s_a\le a-b+s_b$,
$$
 \sum_{t\text{ positive}} r_C(t)r_E(t)
 \le (a-b)\sum_j R_E(j)+\sum_j s_b(j)^2
 \le (a-b)\sum_j R_E(j)+b^3/3 .
$$
If $\Gamma$ is the mass of $r_E$ on torsion shifts then $\Gamma\le pnb$ by squaring the coset sizes and $2\sum R_E=b^2-\Gamma$. Including negative shifts and at most $a\Gamma$ from torsion gives $\sum_t r_C(t)r_E(t)\le ab^2-b^3/3+pnb^2$. This counts equal differences across the two sets by rearranging the equality. Combining at most two angular differences into a single distance at a cost of at most a factor two in the squared count proves the first line of (12).

For the second line let $a,b$ now denote fractions $x_i,x_j$, and $c,d$ denote $x_{i'},x_{j'}$. Use $a,c$ for the target circles and $b,d$ for pins. By the cosine formula each target cycle splits into two strictly monotone lists at each pin, assigning endpoints once. Repeat §3 with separate circular target orders, real lag scales $T_1,T_2$, and all matches, which are ordinary by the distinct tags. Each of the four list pairs costs at most five ends or omissions. The lag costs per pin pair are at most $2an/T_1+2cn/T_2$; the tent sum is at most $T_1T_2/6$ by integration. With at most $2acn^2$ corresponding target choices per gap pair and four pin pairs per correspondence, division by $abcd n^3$ gives
$$
 \frac{20}{acn}+\frac2{cT_1}+\frac2{aT_2}+\frac{4T_1T_2}{3bdn}.
$$
Equalizing the last three terms gives their sum $(144/(abcdn))^{1/3}$. Use $a,c\ge\tau,\ n\ge N$ for (12).

### Suppress the diagonal before applying Hölder

Mix the $J=\binom{k+1}2$ distributions with respective weights $x_i/S$, where
$$
          S=\sum_{i\le j\le k}x_i,\qquad Z=\sum_{j\le k}j/x_j .
$$
Here $J$ is the tag count, unrelated to (9). The diagonal terms of the squared norm contribute at most $8/(3S)-((2/3)(k+1)M-2pJ)/S^2$ by (12), since $\sum_{i\le j}x_j=(k+1)M-S$. For any nonnegative list $a_\alpha$ of length $J$, its ordered off-diagonal products sum to at most $(1-1/J)(\sum a_\alpha)^2$ by Cauchy–Schwarz. Apply this separately to both terms of the second bound in (12), using
$$
                    \sum_{i\le j}x_i^{2/3}x_j^{-1/3}
                                   \le S^{2/3}Z^{1/3}
$$
by Hölder. With $\theta=1/S,\ W=Z/S,\ A_0=(2/3)(k+1)M_0-2pJ>0$, the total squared norm is therefore at most
$$
     \frac{8\theta}{3}-A_0\theta^2
            +(1-1/J)(.0048+.0307 W^{2/3}) .                    \tag{13}
$$

Reduce the excesses $x_i-\tau$ proportionally until their populations sum to $M_0$ (all rows have $M_0>k\tau$). This can only increase the bound: $W$ increases, and since $S\ge (k+1)M_0/2$ by ordering, the quadratic in $\theta$ is increasing on the relevant range. On this ordered simplex use the affine upper bounds
$$
             -\theta^2\le t^2-2t\theta,\qquad
             W^{2/3}\le (2W/q+q^2)/3,\quad q>0 .
$$
After multiplication by positive $S$ the assertion that this majorant is at most a given constant is a convex-function upper bound, since $S$ is affine and $Z$ convex with positive coefficient. It suffices to check the vertices:
$$
 x_1=\cdots=x_i=\frac{M_0-(k-i)\tau}i,\qquad
 x_{i+1}=\cdots=x_k=\tau,\qquad 1\le i\le k.
$$
Indeed the nonnegative successive differences with $x_{k+1}:=\tau$ satisfy $\sum i(x_i-x_{i+1})=M_0-k\tau$.

| $k$ | $M_0$ | $t$ | $q$ | upper bound at all vertices, rounded up |
|---:|---:|---:|---:|---:|
|2|.53|1|4|1.984954|
|3|.515|.73|4.8|1.859491|
|4|.50|.61|5.4|1.875807|
|5|.49|.50|6|1.944358|

All are below $1.99$. Any probability distribution on these at most $L+1$ labels has squared norm at least $n/(L+1)>1.99$. This contradiction proves the conditional theorem. $\square$

[prev]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md
[base]: https://github.com/blakestone-x/math/blob/23551a1d25951bd7847e44215a9f0f5da6d573d2/Erdos-132-convex-lattice/supported-circle-terminal-2727/theorem.md
[center]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[poly]: https://github.com/blakestone-x/math/blob/bc48af137f4dd53a3a5c35feadc1f82ce986c8f3/Erdos-132-convex-lattice/sparse-regular-polygon-2690/theorem.md
[fan]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[vesz]: https://doi.org/10.1016/0012-365X(87)90027-6
