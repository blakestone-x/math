# A third-rank deficit for any number of multiedge diameter trees, with arbitrary cuts

Let $n$ distinct sites in the Euclidean plane have exactly $k\ge3$ nontrivial components in their diameter graph, **each a tree with at least two edges**. All remaining sites are isolates in that graph. Let $a$ count the components that are stars. Normalize the second largest distinct length to one and write $D>1>d$ for the largest three lengths (existence of $d$ follows below). Call diameter endpoints active, and let $\mu$ count unordered pairs.

A **cut** is a unit pair of isolates. A **selected seam** is an isolate at unit distance from two distinct diameter neighbors of one vertex. We allow arbitrary cuts, including none, but assume **no selected seam**. The latter follows in particular if the minimum is at least
$$
                     \sqrt{D^2-1/4}-\sqrt3/2.
$$

**Theorem.** With $r=\mu(1)-n>0$,
$$
 \boxed{\displaystyle
 \mu(d)\ \le\ n-2r-(k-a)-b_{\rm sw}-2\ell-
                 \sum_{g\ {\rm occupied}} |w_g-2| .}                \tag{1}
$$
Here $b_{\rm sw}$ counts missing original switch marks, $\ell$ counts simultaneous steps of the cut staircases and $w_g$ counts missing arms of occupied jump $g$; see §1. When every site has a diameter or unit partner, one can **subtract $b_{\rm leg}$ as well**, the number of missing legs at vacant jumps.

Consequently two distinct lengths have multiplicity at most $n$: the diameter and either the unit length or $d$. The bound is independent of the number of lengths, hull size and order. It does not include single-edge components, selected seams or fewer than three nontrivial components.

### Method

For the no-cut setting compare [2374][2374] and [2382][2382]. We use their local geometry at the original scales with the hypotheses checked here, not their global bounds applied to a subset. The common count is a column of two angular slots at each retained active, shared by several types of contacts. In the presence of cuts a column can also receive a contact passing a cut arm, and the terminal-pivot saving must survive this new use. Pins can now reach supported targets at an occupied jump, but only through missing arms. With several missing arms, charging all affected supported sites inside one diameter graph is cheaper than counting their contacts separately.

## 1. Order and the second rank

Use $C$ for the cut endpoints, $E$ for the other isolates with a unit partner and $I$ for the remaining isolates (**pins**), with $c=|C|,i=|I|$. Distances at least one are high and the others low. A contact is a pair at $d$.

We recall the original order of [1960 §§1–2][1960] and [1964 §§1–3][1964]. The active polygon is strict by the diameter disks at mates, and disjoint diameters cross by strict diagonal sum. In cyclic indices of period equal to the active count, the oriented diameters $(x,y)$, with $x<y<x+\text{period}$, are ordered coordinatewise in the lift. Each step advances the first coordinate, the second or both by one. A half-period interchanges the two coordinates with the period shift on the latter. A simultaneous step is a **jump**. At least one occurs since the graph is disconnected on the actives. Starting at a jump the coordinate ranges in a half-period are disjoint and each jump starts a new component; there are $k$ per half-period.

Suppress the strictly intermediate mates in every diameter fan for describing the geometry only. Each is a leaf (its intermediate coordinate occurs in just one cell of its chain), and each nonleaf retains exactly the two extremes of its fan. Suppression shortens each maximal run of identical single-coordinate steps to one. Write $u$ for the number suppressed, $t$ for the number retained and $H_0$ for the retained active polygon. The retained trees are paths on at least three vertices. The $a$ stars are exactly those reducing to three-vertex paths, called **forks**.

The sides of $H_0$ are seams between two extreme mates of one pivot, and ordinary sides $WN,RS$ at jumps
$$
                        (W,R)\longrightarrow(N,S),
$$
with cyclic order $W,N,R,S$, $WR=NS=D$. Each such diagonal is the terminal diameter of one of the two adjacent components, joining a leaf to its **terminal pivot**. Each of the $2k$ retained leaves occurs at only one jump. There are $2k-a$ distinct terminal pivots, since a fork pivot occurs twice. Different jumps share at most one terminal center: the component pairs on the $k$-cycle are distinct, and only a fork has overlapping terminal edges.

Every active side before or after suppression is low: a high side would have to cross a diameter in a component containing neither end. Indeed if a unit and such a diameter did not cross, their two cross-component diagonals would have to sum to more than $D+1$. This proves existence of $d$. Every two-step chord of $H_0$ is at most one, since a diameter must cross diameters from the two other components using distinct intervening vertices. The same low-side test applies to each seam after suppression.

By [1960][1960] a cut crosses every diameter and every disjoint unit pair. It joins the two opposed gaps of one jump. At such an **occupied** jump let the lists of cut sites be
$$
                  W,[G],N,\ldots,R,[L],S,\ldots
$$
in forward order. These sites are strict vertices by the unit disks at their cut partners. The cut cells are ordered coordinatewise from first-first to last-last, exhausting each index. The staircase steps are the two single advances and the simultaneous advance. Write $q$ for the number of occupied jumps, $v=k-q$ for the number vacant, $\ell$ for the total number of simultaneous cut steps. Thus there are $c-q-\ell$ cuts. With subscripts $1,e$ for first and last, the only possible active-to-cut unit pairs are the **arms**
$$
                      WL_1,\quad NL_e,\quad RG_1,\quad SG_e .
$$
Write $w_g$ for the number missing at occupied jump $g$, and $w=\sum_g w_g$ over these jumps.

An active unit pair (a mark) is possible only at a vacant leg $WS,NR$ or the fourth corner at a switch of consecutive unlike single steps in the **original** order. This is the mark argument of [1964 §2][1964]: orient a mark with its row preceding its column. An intervening diameter would force both exchange diagonals to be diameters, so monotonicity permits at most one intervening cell, giving a switch, or none, giving a jump. Occupied legs fail by cut crossing. The switch count on a path of retained size $l$ is $l-3$: repeating a step can change the letters of a switch but not the count. Write $b_{\rm leg},b_{\rm sw}$ for the unused vacant legs and original switches, $b=b_{\rm leg}+b_{\rm sw}$. Thus active marks number $2v+t-3k-b$.

Three diameters in different components have projective direction gaps $\theta$ satisfying $2D\cos(\theta/2)\le2$ by exchanging oriented heads. Their gaps sum to $\pi$, so
$$
                             D\le2/\sqrt3<1.155 .                   \tag{2}
$$
Thus the intersection $K$ of all active unit disks has interior (the active bounding-box center is strict). All isolates belong to $K$. By [2255 §2][2255] the suppressed constraints are strict there; precisely the retained centers have positive connected arcs, and no point has three tight centers. The arcs follow cyclic center order since the negative outward normal on a smooth arc strictly exposes its center. Write $J(UV)$ for the geometric junction at each retained side $UV$; it need not be a site.

At a seam of span $z<1$ put the mates at $(\pm z/2,0)$, with pivot at height $F_D(z)$ where $F_\rho(z)=\sqrt{\rho^2-z^2/4}$. The junction is at height $F_1(z)$ since the other choice violates the pivot disk. The height difference increases strictly with $z$, proving the minimum criterion. Every point in $K$ is strictly closer to this junction than to the pivot, by its height at most $F_1(z)$.

Each site of $E$ is a single with one support (active unit partner) or a double at a junction. Doubles cannot use an occupied side, since the two unit segments must both cross a cut separating the supports. There are no selected seams. Hence with $s$ singles and $j$ doubles let $f=2v-j$ be the count of unselected vacant sides. Summing actual units, including $s+2j$ from $E$, gives
$$
 \begin{aligned}
      n &=t+u+c+s+2v-f+i,\\
      r &=v-f-b-u-i-w-\ell .                                      \tag{3}
 \end{aligned}
$$

### The compulsory full vacancy

Assume $r>0$. Since $f+b_{\rm leg}<v$, at least one vacant jump is **full**: both legs marked and both junctions actual doubles. Put
$$
               p=D^2-1,\quad \sigma=D-1,\quad
               \delta=1-d^2,\quad \lambda=\delta/p.
$$
The four active sites are an isosceles trapezoid with low bases $x,y$, product $xy=p$ and height $F_1(x-y)$, by squared-distance subtraction. The unit junctions face inward (the other choices miss the opposite disks), and both are in $E$, so their separation is at most $d$. By [2210 §4 (5)][2210],
$$
       d\ge F_1(x)+F_1(y)-F_1(x-y)\ge1-p/(2\sqrt3).
$$
This is the local inequality there for $0<x,y<1$, legs one; it uses no other sites. To recall it briefly, at fixed product $p$, each $x^{2l}+y^{2l}-(x-y)^{2l}$ is nondecreasing with $x\ge y$ by logarithmic differentiation (the geometric sum contains $x^{2l-2}\ge(x-y)^{2l-2}$). The negative nonconstant coefficients of $F_1$ give the minimum at $x=1,y=p$. The derivative of $F_1(1)+F_1(p)-F_1(1-p)$ is at least $-1/(2\sqrt3)$ since $F_1(z)\ge\sqrt3/2$ on $[0,1]$. Thus
$$
   \lambda\le1/\sqrt3,\qquad d>0.89,\qquad D+d>2,\qquad
                   D^2<2d^2<1+d^2 .                               \tag{4}
$$
Indeed $p\le1/3$, and $(D+1)/\sqrt3<3-D$.

## 2. Visibility, angular order and the cut strip

Use three orders: the original active polygon for active pairs, $H_0$ for the active disk intersection, and $H$ formed from $H_0$ by inserting all cut vertices for the supported-site count. Every side of $H$ is low by the lists and arms: across a cut gap the immediate active and cut site on the same shore are not an arm pair.

All vertices of $H$ are visible at scale one: a closed unit disk covering the whole set is tight at each. For a cut vertex use its cut partner. For a retained center on a seam use the junction of that seam, by §1. At a fork pivot $B$ take a unit step toward a retained leaf $A$. Against any other active the squared distance is at most $(D-1)^2+1/D<1$ by expanding at that step, since $A$ is a leaf. The step sees all of $K$ within one by convexity. These witnesses for the retained centers also cover every virtual point of $K$.

We use the following local angle facts as in [2374 §2][2374] and [2210 §2][2210].

* A point of $K$ in the closed exterior half-plane of an original or retained active side sees both ends strictly closer than the side length. At a seam, including each piece before suppression, use the inner pivot as a common witness. At an ordinary side use the opposed diameter mates in [1963 comparison (1)][1963]. The same assertion on $H$ holds for a site of $E$. For consecutive cut sites with a common partner use that partner as common witness. For an active-cut side use the active diameter mate and opposite cut partner from the first or last cell; across a simultaneous step use the two opposite cut partners. These are inner witnesses at least one from their corresponding ends, within one of the opposite ends, each other and the tested site, so the same comparison applies, even if arms are missing. For a common witness, on a side of length $x$ subtract squared heights in its midpoint frame: the exterior point has norm at most $x/2$ and equality in an end distance of $x$ would require an endpoint.
* The active high block at a vertex of the original active polygon consists of its consecutive mates and at most one mark extending each end. An earlier extension is a diameter mate of the preceding vertex, a later one of the following vertex, by the adjacent-cell description of the mark. In $H$ a cut source has the cut interval extended by any available arms; a source in $E$ has one or two consecutive supports. A contact to the indicated polygon must immediately flank this high block. For active-active contacts test both ends in the original active polygon. This is the acute scan of [1899][1899]: start at a diameter from an active, a unit otherwise. The contact ray is acute by (4); any intervening low visible vertex forces a strict decrease below $d$. Original active targets have diameter-scale witnesses. Order is by the polygon angle at a vertex, cyclic at an interior point, or by the inward semicircle on a side excluding its ends. From outside, closed facing sides lose all their ends by the preceding test; the remaining far chain is in polygon order in a sector narrower than $\pi$.
* A unit ray at a retained center from a site of $E$ lies strictly in the polygon angle in both $H,H_0$, by the same exterior test. On unit rays in that angle distance to one neighbor increases strictly and distance to the other decreases strictly. A $d$-disk clips the unit circle in at most a short arc, so intermediate points between two positions within $d$ are strictly within $d$ when the list spans less than $\pi$.

### Strip charge

At each occupied jump count contacts between the opposed closed lists $(W,G,N)$ and $(R,L,S)$. With $c_g=|G|+|L|$ their number is at most
$$
                              c_g-1+w_g .                         \tag{5}
$$
First allow each missing arm once. The two crossed active legs can tie only if both lists of cut vertices are singleton: from either end scan past its diameter mate and at most one arm, since every further cut site is low and visible. For singleton lists and all arms present both legs cannot tie. Otherwise the occupied bases $x=WN,y=RS$ have a centered trapezoid with equal legs $d$, $xy=p+\delta$, height $H'=F_d(x-y)>1/2$ and actual junction separation $z=F_1(x)+F_1(y)-H'=1$ by the cut. The identity of [2304 §2][2304], by substitution,
$$
        \delta+(1-z^2)=xy/2-2(F_1(x)-z)(F_1(y)-z),
$$
would give $\delta>4xy/9$ using $1-F_1(x)<x^2/6$, contradicting (4). A missing arm itself blocks the leg scanning through it.

Otherwise the only further active-to-cut pairs at the first end are $WL_2$ and $RG_2$ when present. The reverse flank requires $G_1L_2$ or $G_2L_1$ respectively, incompatible first steps. Similarly at the last end. A noncut cell between cut lists must flank its row and column intervals. The neighboring cuts must be comparable, so for a cell $(j,l)$ they are $(j,l-1),(j+1,l)$ or the reverse orientation. This charges a turn through the other corner or one of the two sides of a simultaneous step. If there are $z_1$ single steps and $z_2$ simultaneous steps, $c_g=2+z_1+2z_2$. For $z_1>0$ the two end charges, at most $z_1-1$ turns and $2z_2$ simultaneous-step charges sum to $c_g-1$. For $z_1=0$ there are no end charges and the singleton case was covered separately. This proves (5).

## 3. The shared active columns

Let $s_U$ count singles at retained center $U$. Let $L_g$ count terminal leaves of jump $g$ with at least two singles and $L=\sum_g L_g$, counting each leaf once. We claim that outside the strips, contacts among active and cut sites and from $E$ to those sites cost at most
$$
                   t+s+b-(2k-a)-L+3u .                            \tag{6}
$$

### Active pairs

Use the original active order. For a contact $YX$, if at both ends the adjacent high partner toward the mate block is a diameter mate, this is an unused mark position. Indeed orient the pair with the row ending before the column starts. The last row cell and first column cell differ by one in both coordinates by the two flanks, hence the passage is simultaneous or through the other corner. Occupied legs have been counted in (5); the rest cost at most $b$.

Otherwise say $XW=1$ with $Y$ immediately preceding $W$, reflecting as needed. As in [2365 §3][2365], $X$ is the later extension at $W$: the earlier would be diametral to $Y$. For every mate $P$ of $W$ the cyclic order is $Y,W,P,X$. Strict diagonal sum gives
$$
                          YP+WX>YX+WP=d+D>2 .
$$
Thus $YP=D$. So $W$ is a leaf (two shared mates would make a cycle) and $WY$ is a fan side. Charge one such **fallback** to $W$. If retained, $W$ is a terminal leaf and $X$ its mark partner on the leg of its jump, necessarily vacant. There is at most one such charge. It requires no single at $W$ and no selected ordinary junction at $W$: any such unit partner sees $Y$ within $d$ by no seam selection or suppression, yet is farther from $Y$ than $X$ is, since $X$ sees the other neighbor of $W$ at $D$ and that partner sees it within one. This uses the polygon angle in the original order, including a possibly suppressed $Y$.

A suppressed leaf cannot own two fallbacks. We include the argument from [2382 §2][2382] since the cost per suppressed site matters. If $M$ at pivot $O$ owns two, its neighboring mates $U,V$ and its two extensions $A',B'$ satisfy
$$
                  A'U=B'V=D,\quad A'M=B'M=1,\quad A'V=B'U=d .
$$
Neither $U$ nor $V$ is suppressed since each has a second mate. The tree path $A',U,O,V,B'$ has distinct vertices, $x=UV<1$, $y=A'B'\le1$. The swapped distances and same side of $UV$ give
$$
 U,V=(\mp x/2,0),\qquad A',B'=(\pm y/2,z),\qquad
 xy=p+\delta,\quad z=F_d(x-y)>0.73 .
$$
Here $M$ is the only vertex between $U,V$ on the other side. Thus $O=(0,H')$, $H'=F_D(x)$, and $M=(0,H'-D)$ by equidistance from $A',B'$. Subtracting $A'M^2$ from $A'U^2$ gives $p=xy/2+2(D-H')(H'-z)$. Since $H'^2-z^2=y(2x+y)/4$,
$$
 \frac{p-\delta}{p+\delta}
     =\frac{x(2x+y)}{4(D+H')(H'+z)}
     <\frac{3}{4(1+0.866)(0.866+0.73)}<2-\sqrt3 ,
$$
contrary to (4). The suppressed fallback cost is therefore at most $u$.

### All supported contacts outside the strips

Contacts to a suppressed mate from $E$ **or $C$ together** cost at most $2u$. In a fan with extremes $U,V$, the isolate must be at unit distance from one extreme or the $d$-disk about it clips the intervening $D$-arc strictly inside. If supported at $U$ it sees $V$ within $d$ by no seam selection. It also sees the first suppressed neighbor from $U$ within $d$ by strictness of that constraint. Clipping between these last two sites shows only this first neighbor can tie. At most one isolate supported at $U$ can do so by strict angular monotonicity in the original active polygon. Reflect for $V$.

For remaining charges use $H$. A slot $U\to P$ from a retained active to one of its two neighbors in $H$ pays a contact $TP$ with $TU=1$. Its capacity is one by the cosine rule and the strict inner-side condition in §2. The following assignments cover the remaining contacts.

1. A single charges its own support, with targets only the two neighbors by the flank test.
2. A double on a vacant side charges an end for a contact to its outside neighbor, by its two flanks.
3. A cut site can reach beyond its closed opposite strip list only through a filled arm. For instance $G_1$ can reach beyond $R$ only when $G_1R=1$, and only to the immediate predecessor of $R$ in $H$. Charge $R$ toward that predecessor. Here $G_1L_1=1$, so $G_1$ is at one from $R$ and its **other** neighbor $L_1$. The same reading holds at each end. The target can be another cut site when a fork pivot adjoins two occupied jumps. A singleton cut list can have two end readings, which use different arms. These are all exits because the high interval at a cut site has just the possible bounding arms. Suppressed targets have already been counted.

In cases 2 and 3 the charged partner is unit to $U$ and to the neighbor on the side away from the target. A single at $U$ would see that neighbor below one, and so would be farther from the target by angular monotonicity, although it sees the target within $d$. Thus these charges require $s_U=0$. They come from at most one direction except at a fork pivot, and are incompatible with a retained active fallback at the same leaf: its jump must instead be vacant with its junction absent. Hence a nonterminal vertex or leaf costs at most $1+s_U$ and saves one if $s_U\ge2$, giving all $L$ savings.

### Pivot savings including cut neighbors

Every terminal pivot $B$ costs at most $s_B$. Here is the angle proof with the modified neighbors, following [2382 §2][2382]. Take a terminal leaf $A'$ at $B$, and let $P,S$ be the neighbors of $B$ in $H$. Then
$$
                        A'P,\ A'S,\ PS\le1 .
$$
For a nonstar pivot, the seam neighbor is three steps from $A'$ on the retained path, and the other neighbor is in a different component or is a cut site. For a fork the two neighboring components are distinct since $k\ge3$, with either neighbor possibly replaced by a cut site. This check is why insertions in the polygon pose no loss here.

Compare the ray $BA'$ with a unit ray at $B$ tying $Z=P$ or $S$. Put $z=BZ$. The difference between the complementary angles from $BZ$, in the order unit ray minus diameter ray, is
$$
  b_z-c_z=\arcsin\frac{z^2+\delta}{2z}
             -\arcsin\frac{z^2+D^2-A'Z^2}{2Dz}.
$$
Both angles to $BZ$ are acute by these cosine laws. With $c_*=(D+1)(1-D\lambda)>0.715$ by (2),(4), the sine difference is at most
$$
                       \frac{\sigma}{2D}(z-c_*/z).
$$
A positive difference requires $z^2>c_*>\delta$, whence $\sin b_z\le1/(2d)<0.6$ by monotonicity up to $d$. Thus the angle difference is then at most $0.285\sigma/(1.6D)$. A nonpositive angle difference is at most its sine difference.

A single tying both neighbors would force the two angle differences to sum to zero, by splitting the polygon angle at the unit ray and at $BA'$ in turn. Both rays are strictly inside. Neither span can be at most $0.68$, since
$$
                 0.68-0.715/0.68+0.285/0.8<0 .
$$
Now both spans exceed $\sqrt\delta$, so both angles from the single ray to the two neighbors have cosine below $0.6$. They are on opposite sides and sum to less than $\pi$, forcing
$$
 PS^2=(BP-BS)^2+4(BP)(BS)\sin^2(\angle PBS/2)>
                              4(0.68)^2(0.8)^2>1 ,
$$
a contradiction. If instead a double or a cut exit ties one neighbor, the angle term at the other uses first sine $z/2$ in place of $(z^2+\delta)/(2z)$. Its difference is at most $-\sigma(D+1-z^2)/(2Dz)\le-\sigma/2$, again impossible. A pivot cannot own an active fallback. Therefore an empty pivot costs zero, one single costs at most one and two or more cost at most two. The $2k-a$ distinct pivot savings complete (6).

## 4. Locating contacts inside $E$

All distances within $E$ are at most $d$. We use the geometry of $K$ and $H_0$ here, not a claim that there are no cuts in the original set.

### A virtual comparison

For either side of any jump, if $U\in E$ has no support at $W,N$, then
$$
                              UJ(RS)<d .                          \tag{7}
$$
We give the argument of [2374 (6)][2374] with the weak two-step comparison of [2382 §1][2382]. Let $J=J(RS)$, with $U=J$ trivial. If $J$ lies outside $H_0$, adjoining it preserves all active vertices by the diameter disks. Its two unit segments to $R,S$ must cross $NS,WR$ respectively by strict diagonal sum: a noncrossing pair would require more than $D+1$ with one diagonal touching $J\in K$. Thus $J$ inserts between $W,N$ and sees both strictly closer than $WN$ by the exterior test. On the inserted sides $WJ,JN$ the witnesses $R,S$ in that order satisfy [1963 comparison (1)][1963], now with one witness distance equal to one. Thus from $U$ the targets at least $d$ still lie on the angularly ordered far chain if $U$ is exterior. If $UJ\ge d$, its ray is acute to a unit support ray since $J$ sees the support within one. One of $W,N$ must intervene in the scan, a low visible vertex with its witness still covering $J$. This contradicts the local acute scan of [1899][1899], which after a visible low vertex needs only the acute order, not an upper bound $UJ<1$.

If $J$ lies in the retained hull, it stays there upon deleting the one or two supports of $U$. Indeed if one of these is $R$ or $S$, the patch removed is in the convex hull of vertices within two polygon steps of that support. Each is within one of it by §1, whereas $J$ is not a vertex and has distance one from the support. Strict convexity excludes $J$ from the patch. Otherwise $W,N,R,S$ remain, and $J$ belongs to their quadrilateral: exterior insertion would again place it beyond $WN$, contrary to membership in the retained hull. The remaining vertices are within $d$ of $U$, and $J$ is not one of them; strict convexity proves (7).

### Unique jump and extreme singles

A single tying another member of $E$ needs one bound of its supporting arc farther than $d$ from the partner, by short-arc clipping. For a seam bound this requires the pivot to support the partner by §1. For an ordinary bound it requires an opposite-shore support by (7), and this far bound cannot be an actual isolate since the partner is in $E$.

Two singles cannot need seam bounds in both directions. Their supports would be adjacent nonleaves $B,C'$ on a retained path with other mates $A',P$ respectively. We recall the local adjacent-pivot test of [2278 §2][2278] in our range. Put $B=(0,0), C'=(D,0)$ with $A',P$ above by crossing. Write the singles $U=(\cos e,\sin e),V=(D-\cos h,\sin h)$. For $y=BP=2D\sin(\beta/2)$, $\beta=\angle BC'P$, the inequality $UP\le d$ gives
$$
      2y\cos(\beta/2)\sin e\ge\delta+y^2(1-\cos e/D)
                    \ge\delta+\sigma y^2/D .
$$
Thus $\sin e,\sin h\ge\sqrt{\delta\sigma/D}$ and $0<e,h\le\omega=\arccos(D/2)$ by the opposite disks. The function
$$
     UV^2-(1-p)=2((D-\cos e)(D-\cos h)-\sin e\sin h)
$$
is strictly convex separately on $[0,\omega]^2$. If $\delta\le\sigma$ its maximum $D\sigma=p-\sigma$ occurs only at the mixed corners, unavailable since both angles are positive (the other values are $2\sigma^2,D^2-2$). Otherwise both sines exceed $0.9\sigma$. On the square with lower angle $\arcsin(0.9\sigma)$ the lower diagonal value is below $2\sigma^2$ since $D-\sqrt{1-0.81\sigma^2}<1.17\sigma$. The mixed values are below $(1.2\cdot1.17-2\cdot0.9\cdot0.8)\sigma<0$ and the upper diagonal is negative. Since $2\sigma^2<p/3<p-\delta$, in either case $UV<d$.

Consequently every contact between two singles is across the two shores $\{W,N\},\{R,S\}$ of one jump, unique since different jumps share at most one terminal center. For a single and a double use (7) from the double to put the single on the opposite shore. Two doubles would each have to meet the opposite shore of the other and so must be at the same jump: different jumps would then share two terminal centers.

A pivot single can tie across its jump only at the extreme of its single list toward the corresponding ordinary junction. Indeed the other bound is good (within $d$ of the partner). At a nonstar pivot the other bound is a seam with pivot the next interior vertex, not an opposite-shore support. At a fork pivot the other ordinary side faces the other leaf and the other neighboring component, neither supporting this partner; use (7). Thus the ordinary junction must be absent, and only the indicated extreme can tie, by clipping all other singles between that extreme and the good bound. For singles in different components the same rule holds also at a leaf, since its seam pivot cannot support that partner. For any leaf, only the two extremes of the single list can tie any member of $E$ or any pin, since all the singles are within $d$ of that partner.

At an occupied jump, a present arm at a center **protects** that center's ordinary direction. For example $WL_1=1$ places $L_1$ on the $W$-arc toward $J(WN)$ beyond all the singles there, allowing coincidence with the junction. Indeed $G_1L_1=1$ while every single sees $G_1$ below one. Among points of $K$ at unit distance from $W$, distance to $G_1$ increases in the same sense as distance to $N$: their rays are inside the active angle from $WN$, and $WG_1$ precedes $WN$ in the larger angle of $H$. The exterior comparison on $H$ places each single inside this larger angle, as is $L_1$ by convexity. This proves the order. Since $L_1$ sees every $E$ site within $d$, it replaces the geometric bound. Hence a matched pair of singles (supports $W,R$ or $N,S$) needs the pivot arm missing, and a different-component pair needs **both** of its arms missing.

### Common support and the two-junction test

A member $X$ of $E$ cannot tie two distinct members $U,V$ of $E$ with a common support $B$. Write $2\theta=\angle UBV<\pi/3$ and $z=BX$. Equal distances force $BX$ to bisect the short angle, not its opposite since $d<1$. If $z<1$, the unit point on this bisector is in $K$ by clipping between $U,V$. Then $X$ is strictly between $B$ and that point, so every support of $X$ is a diameter mate of $B$: otherwise both ends of this segment are in its unit disk, a contradiction to strict convexity. Thus $z\ge\sigma$. Also allowing $z=1$, concavity gives
$$
            \delta=2z\cos\theta-z^2>
          \min\{\sigma(\sqrt3-\sigma),\sqrt3-1\}>p/\sqrt3
$$
by (2), contradicting (4).

At a vacant jump with **both** junctions in $E$, there can be no single-single contact since each matched pair has a pivot. Only a leaf single could tie the opposite junction. In fact this too is impossible, even with unmarked legs. To check this, rename the leaf $W$, its mate $R$, and its retained seam neighbor $Z$; put $W=(0,0),R=(D,0)$ with $Z$ above. Then $N$ is below the line and $S$ above by the order of $H_0$. Write $J=J(WN)$, $J'=J(RS)$. As in [2304 §4][2304], the ray $WJ$ is above $WR$: the rays $WN,WJ$ make acute angles with $WR$ with cosines at least $(p+x^2)/(2Dx)>x/2$ and $D/2>x/2$ respectively, where $x=WN$. On the same side or with $WJ$ horizontal their separation could not be $\arccos(x/2)$ as required by $NJ=1$. Likewise $J'$ is below. The seam bound at $WZ$ has positive angle $\arccos(WZ/(2D))-\arccos(WZ/2)$; $J$ is closer to $Z$ than one by no triple contact. Hence a single at $W$ has angle strictly between zero and $\angle RWJ<\pi/3$. The ray to $J'$ is between $-\pi/2$ and zero by $RJ'=1$. Distance from the single to $J'$ is strictly less than $JJ'\le d$. Only $RN,WS\le1$ were needed for the signs.

It follows that a vacant jump with $j_g$ selected sides has at most $3-j_g$ contacts within $E$:

* With neither junction selected, each matched pair gives at most one by the pivot extreme and common support. Each of the two different-component readings gives at most one by the two extremes. The two readings cannot coexist: their pairs would be disjoint and noncrossing on the strictly convex boundary of $K$ in support order, impossible for two pairs at $d$ among sites mutually within $d$.
* With just $J(WN)$ selected, the singles at $R$ give at most one. If $R$ is a leaf they can tie only the junction, at most once by common support at $R$. If $R$ is a pivot only its extreme can tie and all possible partners, the junction and $W$-singles, share $W$. Similarly for $S$. Singles on the selected side cannot tie its own junction by (7).
* With both selected use the two-junction test above.

## 5. Pin targets and pooled charges

Each pin has at most two contacts in the **combined** set of actives and cut vertices. Indeed (4) puts all contact rays into an angle at most $\pi/2$, by the extreme pair after unwrapping around any ray. By [2169][2169] no active is intermediate since $k\ge3$. For a cut site use [2579 §5][2579]: put the pin at zero and write an intermediate cut target $Q$ between targets $X,Z$ as $Q=s'X+t'Z$ where $0<s',t'<1$ and $s'+t'>1$ by the sine rule. For a cut partner $U$ of $Q$, if $UX\le d$, then $U\cdot X\ge |U|^2/2>0$, $U\cdot X>U\cdot Q$, $U\cdot Z\ge U\cdot Q$ by $UQ=1$ maximal. This contradicts $(1-t')U\cdot Q\ge s'U\cdot X$. Likewise $UZ>d$, impossible since the two circles about $U$ and the pin cannot have three common points.

### Locating targets of pins in $E$

If a pin $Y$ sees $X\in E$ at $d$, its $d$-disk covers the entire set and exposes $X$ strictly, so $X$ inserts outside one side of $H_0$. Call its jump, identified below, its insertion jump. We give the radial test of [2374 §6][2374] and its cut extension.

If $X$ inserts beyond $ab$ and a point $O$ on the inside has $Oa=Ob=L'\ge1$, $OX\le L'$ and $OX$ crosses $ab$ properly, this is impossible. Indeed putting $O$ at zero gives $X=\alpha a+\beta b$, $\alpha,\beta>0$, $\alpha+\beta>1$. Since $Ya,Yb\le d$,
$$
    2Y\cdot a,\ 2Y\cdot b\ge |Y|^2+(L')^2-d^2>0,
$$
hence $YX^2<OX^2-(L')^2+d^2\le d^2$. For an active side crossing holds when $O$ is active or in $K$ on the inner side: its ends remain strictly exposed in the enlarged hull, so intersection on the line outside the open segment would put one end in the triangle of the other three points.

Taking the pivot excludes seams. Thus insertion is beyond an ordinary side, say $WN$, and every support of $X$ is in $\{R,S\}$ by the two unit-diameter crossings as in (7). At a vacancy take $O=J(WN)$, on the inner side by the exterior test. If it is selected, $OX\le1$. The same holds if at least one leg is marked: for $WS=1$, on the unit circle at $W$ the radial step toward $R$ lies strictly inside the disk at $N$ by convexity, while $S$ lies outside. The rays to $N,R,S$ are in order in the polygon angle, so $J(WN)$ lies on the short arc between the step and $S$. Both ends are within one of $X$ and clipping gives the result (the local argument of [2210 §3][2210]). Thus at a vacancy a target can insert only on a side missing its junction and both legs.

At **any** jump, either $X=J(RS)$ or $X$ is a single at $R$ or $S$ extreme toward $J(RS)$ with that junction absent as a site. Indeed on its supporting arc at say $R$, the $d$-disk about $Y$ clips the circle by an arc of length less than a semicircle ending at $X$, or is tangent. In one direction the entire supporting subarc to the end except $X$ lies outside that disk since the supporting arc too is shorter than a semicircle. All those points are in $K$ outside the retained hull. They insert beyond the same side $WN$ by continuity: each exterior point has a unique such side since the retained vertices stay exposed. The ending junction must have both supports at $R,S$ by the two crossings, and there cannot be an actual site on that portion beyond $X$. This also handles a shared fork pivot.

At an occupied jump no double of $E$ can insert. If $X$ has support $R$, it must lie before $G_1$ in the gap $WN$ since $XR$ must cross every cut, and every $G$ vertex is used. In the order $W,X,G_1,L_1$, the segment $XL_1$ crosses $WG_1$. Thus $WL_1$ must be a **missing arm** by the radial test with $O=L_1$ ($L_1G_1=1$ and $L_1X\le1$). Similarly a single at $S$ inserts after $G_e$ and requires the missing arm $NL_e$. Repeat on the opposite side. Hence there are at most $w_g$ distinct targets at an occupied jump, one extreme per failed arm.

### Paying jointly for targets and contacts

For each jump $g$ take a set $T_g$ of members of $E$, initially all its insertion targets. We enlarge some of these sets below. Let $m_g$ count contacts assigned by §4 to this jump **except** those with both ends in $T_g$. Write $T=\bigcup_g T_g$. All distances on $I\cup T$ are at most $d$, since no site there has a cut. Hence at most $i+|T|$ pairs at $d$ occur there by the planar diameter bound ([1899][1899]). This pays for all contacts from pins to isolates and all excluded $T_g$-internal contacts. The sets need not be disjoint.

**Vacant jumps.** Write $f_g=2-j_g$, and $b_g$ for the missing legs there. As in the local count [2382 §4][2382],
$$
                      m_g+|T_g|\le1+f_g+b_g+L_g.                   \tag{8}
$$
If $T_g$ is empty this holds even without $b_g$ by §4. Otherwise both legs are missing. With exactly one selected junction the only target is that junction and $m_g\le2$. With both missing there are at most four targets, one per opposing center. There are at most $4+L_g$ candidate sites including these targets and all participants in contacts assigned there: at a pivot only the relevant ordinary-facing extreme, at a leaf at most one plus its extra credit. Since $m_g\le3$, only $|T_g|=3,L_g=0$ or $|T_g|=4,L_g\le1$ need attention. There is then at most one outside candidate, with at most two ties by common support (one per opposite center); if $|T_g|=4,L_g=0$ there is none. This proves (8).

**Occupied jumps.** We claim
$$
                       m_g+|T_g|\le\min(2w_g,4)+L_g .              \tag{9}
$$
With at most one failed arm there is no different-component single pair by §4, and at most $w_g$ matched pairs: each requires a missing pivot arm, its extreme can tie at most one opposite single by common support. The target count is at most $w_g$, proving (9). If $w_g\ge2$, put **all** members of $E$ participating in contacts assigned to this jump into $T_g$ as well. Again there are only $4+L_g$ candidates in total since the insertion direction at a pivot agrees with the relevant extreme from §4. Thus $m_g=0$ and (9) follows. In particular we do not have to count both the degree of a pin at each target and the degree of that target among supported sites.

Summing and allowing $2i$ active or cut contacts at pins, the cost beyond (5),(6) is at most
$$
             3i+v+f+b_{\rm leg}+L+
                        \sum_{g\ {\rm occupied}}\min(2w_g,4).
$$
If $i=0$, the vacant target sets are empty, so $b_{\rm leg}$ can be omitted. Adding the strips $c-q+w$ and the columns in (6) and using (3) gives
$$
 \begin{aligned}
 \mu(d)-n
   &\le -3k+a+2(u+i+f+b)-b_{\rm sw}+w+
                          \sum_{g\ {\rm occupied}}\min(2w_g,4)\\
   &=-(k-a)-2r-b_{\rm sw}-2\ell-
                          \sum_{g\ {\rm occupied}}|w_g-2|.
 \end{aligned}
$$
Here $\min(2w_g,4)=2+w_g-|w_g-2|$ and $v=k-q$. This proves (1) and the stated strengthening.

## Reproduction

Run **python3 -IB verify.py** with assertions enabled and compare [replay.txt](replay.txt). The finite diagnostics check original diameter words with suppression, switch and extension labels, disconnected staircases and all arm masks through five steps, local charge bounds, scalar margins and the final algebra. These are checks on the formulas, not geometric realizability tests, a proof by finite cutoff or formal verification. No claim of priority or external peer review is made.

[1899]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1963]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2169]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/no-active-third-distance-mark-2169/theorem.md
[2210]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[2278]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
[2304]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/n19-diameter-four-tree-edge-high-hull-weak-with-cuts-2304/theorem.md
[2365]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/two-nonstar-diameter-trees-no-cuts-no-selected-seams-all-orders-2365/theorem.md
[2374]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/many-nonstar-diameter-trees-no-cuts-no-selected-seams-large-palette-2374/theorem.md
[2382]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/many-multiedge-diameter-trees-including-stars-no-cuts-no-selected-seams-large-palette-2382/theorem.md
[2579]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
