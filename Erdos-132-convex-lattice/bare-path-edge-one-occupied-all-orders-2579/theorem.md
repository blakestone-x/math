# A bare diameter path and an edge: one occupied jump without a palette bound

Let $S$ be a set of $n$ distinct Euclidean plane sites. Suppose the whole diameter graph, apart from isolates, is a path $P_1,\ldots,P_t$ on $t\ge5$ **vertices** and one disjoint edge. Normalize the two greatest distinct distances to $D>1$ and one. A **cut** is a unit pair of diameter isolates. The two opposed gap pairs between the path and the edge are the **jumps**, as in [1960 §1][1960]; a jump is occupied if cuts join its two gaps.

Write $\mu$ for unordered multiplicity, $m$ for the minimum distance and $d$ for the third greatest distinct distance (its existence with a cut follows below). Put
$$
   p=D^2-1,\quad \delta=1-d^2,\quad \sigma=D-1,\quad
   w=\sqrt{D^2-1/4}-\sqrt3/2,\quad p=w^2+\sqrt3 w .
$$
A **selected seam** is an isolate at unit distance from both mates of a common path pivot, where mates are diameter neighbors. A **pin** here is a site with neither a diameter nor a unit partner.

**Theorem.** Suppose exactly one jump is occupied, $\delta\le p$ and $\mu(1)>n$.

1. If $m\ge w$, then $\mu(d)\le n$.
2. If there is no selected seam and there is at least one pin, then there is exactly one pin and $\mu(d)\le n-1$, with **no** condition on $m$.

**Corollary.** With at least one cut, whether one or both jumps are occupied, there are two distinct distances each occurring on at most $n$ pairs if either

* no seam is selected, or
* every site has a diameter or unit partner.

In particular this holds without a support hypothesis at $m\ge w$. There is no palette, hull-size or order cutoff. We make no assertion here for the simultaneous presence of a selected seam and a pin, or for a vacant pair of jumps.

The method is to charge contacts at $d$ to individual neighbor slots, sharing those slots between contacts inside the polygon and contacts to unit-supported isolates. A single actual double at the vacant jump leaves one boundary missing. Two angle estimates compensate for it: one rules out simultaneous equalities on that boundary, the other forces a spare interior slot when the occupied strip might overrun. Compare the nine-distance result [2570][2570] and the two-occupied proofs [2278][2278], [2566][2566]. We use local arguments from those proofs, [2304][2304] and [2313][2313], not a fixed-order global theorem applied to a subset.

## 1. The original-site ledger

Call diameter endpoints **active**. Let $A,B$ be the separate edge, put
$$
             W=P_t,\quad R=P_{t-1},\quad Z=P_{t-2},\quad V=P_{t-3},
$$
and choose path direction from the occupied toward the vacant jump. With $b=1$ for odd $t$, $b=2$ for even $t$, and $a=3-b$, the active and cut vertices have the following strict cyclic order, up to reflection and labeling $A,B$:
$$
       P_b,P_{b+2},\ldots,W,A,[G],P_a,P_{a+2},\ldots,R,B,[L].     \tag{1}
$$
Here $G,L$ are the nonempty forward lists of cut endpoints. Indeed every cut crosses every diameter and every disjoint unit edge by [1960][1960]. Open the diameter-cell list at the occupied jump. The path cells alternate their moving coordinate (a repeated motion would give three mates), then both coordinates advance from $(W,R)$ to $(A,B)$, and the wrap advances to the reversed initial cell. Hence (1), including the parity convention. Active and cut sites are strictly exposed by the diameter or unit disk at a partner. Write $H$ for this strict polygon and $c=|G|+|L|$. The other isolates are $E$, with at least one unit partner but no cut partner, and $i$ pins.

All active same-chain pairs in this cut opening are below one, since a cut strictly separates the ends of any disjoint unit edge or diameter. In particular the two-step path chords are below one and $d$ exists. All four active cross lengths between the diameter edges $AB$ and $P_aP_b$ are below one. The occupied legs $AP_b,BP_a$ are same-chain pairs. The ordinary sides $AP_a,BP_b$ are not unit-mark slots: by [1960 §2][1960] the only possible cross-component active units are the vacant legs $WB,RA$. The sum of their squares is at least $2D^2$ by expanding about the two diameter midpoints. Hence $D\le\sqrt2\,d$, in particular $D^2<1+d^2$. The three edges $P_1P_2,P_{t-1}P_t,AB$ form an induced matching, also at $t=5$. They cross properly in pairs by strict convexity and the diagonal-sum inequality. In each of the three gaps $\theta$ in projective direction order orient the two diameter vectors to have angle $\theta$. Exchanging heads gives two nondiameter lengths with the same vector sum, so $2D\cos(\theta/2)\le2$. The gaps sum to $\pi$, giving
$$
                        1<D\le2/\sqrt3<6/5 .                       \tag{2}
$$

Every isolate belongs to the intersection of the active unit disks. This intersection has interior by the midpoint of a cut. No active center is an inner fan mate. Thus by [2255 §2][2255] all active centers have positive connected tight arcs, no point has three tight centers, and the arcs follow cyclic center order: the negative outward normal on a smooth arc strictly exposes its center by the other disk inequalities. Each member of $E$ is a **single** with one active unit support or a **double** at one of the junctions of consecutive centers.

On any active seam of span $z<1$, place the two mates at $(\pm z/2,0)$ and their pivot at height $\sqrt{D^2-z^2/4}$. The inward unit junction is at height $F(z)=\sqrt{1-z^2/4}$ (the other choice misses the pivot disk). Its distance to the pivot is strictly less than $w$, since the difference of heights increases strictly with $z$. Moreover any isolate is strictly closer to that junction than to the pivot because its height is at most $F(z)$. This forbids seam selections even at $m=w$.

Assume henceforth no selected seam, as in both parts of the theorem. Neither occupied shore can be selected by a double: its active ends are strictly separated by a cut, whereas both unit arms of the double would have to cross it. Thus the only possibilities are
$$
                 J=J(W,A),\qquad K=J(R,B)
$$
at the vacant jump; these letters also denote the **geometric** junctions if absent. Let $j$ count those actually in $E$ and $s$ be the number of singles.

Here is the complete unit inventory from [1960 §§1–2][1960], with subscripts $1,e$ meaning first and last in a list:

* The two possible vacant legs are $WB,RA$; write $l$ for the number missing at unit length.
* The switches are $P_hP_{h+3}$ for $1\le h\le t-3$; write $b_0$ for the number missing.
* The four arms are $AL_1,BG_1,P_aL_e,P_bG_e$; write $k$ for the number missing.
* The cut cells between $G,L$ are coordinatewise ordered and exhaust every row and column. With $g$ connected components of this cut graph on its endpoints, there are $c-g$ cut cells and $g-1$ simultaneous steps. Each other step advances one coordinate by one.

Using the $s+2j$ remaining unit pairs gives
$$
 \begin{aligned}
 n&=t+2+c+s+j+i,\\
       \mu(1)-n&=j-l-b_0-k-(g-1)-i .
 \end{aligned}                                                     \tag{3}
$$
Consequently strict excess means either $j=1$ and every subtraction is zero, or $j=2$ and the total subtracted is at most one. All subsequent uses of full marks and arms will respect this restriction.

## 2. Contact slots and the occupied strip

For the contact estimates assume $\delta\le p$. Call a pair at $d$ a **contact**; a distance at least one is **high**. Every side of $H$ is below one, by the unit and diameter inventory. All vertices of $H$ are visible at unit scale: there is a closed unit disk containing $S$ and tight at that vertex. For $A,B$ use a unit step toward the other end: every other site is within one of both ends, and $D-1<1$. For cut sites use their cut partner. For each path vertex use any incident geometric seam junction as disk center. It sees all actives within one by construction and the other isolates strictly within one by the comparison to the pivot above.

We spell out the angular rule, including the possible missing arm or disconnected staircase. From any point of $E$ in the closed exterior half-plane of an $H$ side, distances to both ends are strictly shorter than that side. For a seam use the common pivot; for a pair of consecutive cuts on the same shore with a common partner use that partner. In either case center the side of length $x$ at the origin. The inner witness is equidistant from the ends at radius at least one, and the exterior point is in its unit disk, hence has norm at most $x/2$ by subtraction of squared heights. Equality in a distance of $x$ would require an endpoint. Otherwise use [1963, comparison (1)][1963]: on an active–cut side choose a diameter mate and a cut mate respectively, and on a same-shore cut–cut side with no common partner choose their two different opposite partners. The witnesses are distinct on the inner side, each at least one from its own end and at most one from the other end, from the other witness and from the tested point. This does not require the arms to be marked.

At a vertex of $H$ its high targets in $H$ form a consecutive block. At a path vertex the opposite-row indices at offsets one and three form the block with available end extensions by arms or vacant legs; missing switches only remove outside entries. In particular the arm at $P_a$ or $P_b$ extends at the end adjacent to its **mate**, not beyond the three-step mark. At $A,B$ the block is the other end of the edge, extended by the available arm and leg on the two sides. A cut vertex has a contiguous cut interval extended by the available arms, also across a one-time simultaneous step. At a single or double the high block consists of its one or two supports.

**Flank rule.** A contact to an $H$ target from $H$ or $E$ must immediately flank the source's high block. Impose this at both ends for pairs in $H$. Indeed the angle from a high ray of length $M\in\{1,D\}$ to such a target is acute by $D^2<M^2+d^2$ (the forward ray cannot contain the shorter exposed target). Any skipped subunit vertex on that scan, of distance at most $d$, contradicts the strict acute scan in [1899][1899], since the vertex is visible at scale $M$. The order at an $H$ vertex is its convex angle order; at an interior $E$ point use cyclic order, and on a side use the inward semicircle excluding the two endpoints by the exterior comparison. From outside, the near-side endpoints including any tangent-side endpoints are excluded by the same comparison. On the remaining far chain, directions run in polygon order in a sector of width less than $\pi$, so each skipped vertex on the chain would be an intervening ray.

For an active $U$ and immediate $H$ neighbor $N$, the slot $U\to N$ counts contacts $QN$ with $UQ=1$ on the inner side of $UN$. Each slot has capacity one by the cosine rule fixing the angle and radius. Eligible $Q$ are strictly inner by convexity for polygon sites and by the exterior comparison for $E$. Thus every $E$-to-$H$ contact has a slot.

### The strip

Call a pair internal to the occupied strip if it joins the opposed closed lists
$$
                          (A,G,P_a),\qquad (B,L,P_b).
$$
Let $\tau$ be one when both lists of cut sites are singleton and both active crossed legs $AP_b,BP_a$ are contacts, zero otherwise. Internal contacts cost at most
$$
                            c-1+\tau+k .                           \tag{4}
$$
To see this, a noncut cell between $G,L$ must flank both cut intervals. For example, if $(u,v)$ is just after its row and just before its column, the two neighboring cuts are $(u,v-1)$ and $(u+1,v)$. The staircase between them either takes a simultaneous step or turns through $(u+1,v-1)$, since $(u,v)$ itself is absent. Reflect for the other orientation. Flanking both starts or both ends would require incomparable cut cells. Thus each turn between two single steps supplies at most one contact, and a simultaneous step at most two.

At the starting end a further active-to-cut contact other than a missing arm can only be $AL_2$ or $BG_2$, where present. These require $G_1L_2$ or $G_2L_1$ respectively by the reverse flank: the cut interval must reach the first opposite index. These two cells are incompatible. Reverse the argument at the other end. Each extra needs at least two cut cells. A crossed active leg at $d$ requires both cut shores singleton by the two flanks: otherwise a low cut site would intervene after an arm, and a missing arm on that route only blocks it earlier.

For $g=1$ there are $h=c-1$ cells. If $h\ge2$ there are at most $h-2$ turns and two end contacts besides any missing arm. For $h=1$ there are only the possible crossed legs and the missing arm. This proves (4). For $g=2$ there are $h=c-2\ge2$ cells, one simultaneous step and no missing arm. If $h=2$ only its two legs are available (no initial or terminal single advance). If $h\ge3$ the $h-2$ single steps give at most $h-3$ turns, hence at most $(h-3)+2+2=c-1$ contacts in total.

### Charges outside the strip

Besides a possible contact at each missing leg or switch and the five-step pairs discussed below, the complete slot table for **noninternal** $H$ contacts and double-to-$H$ contacts is
$$
\begin{array}{c|l}
 \text{slot}&\text{possible contacts}\\ \hline
 P_b\to P_{b+2}&G_eP_{b+2}\\
 P_a\to P_{a+2}&L_eP_{a+2}\\
 W\to Z&BZ,\ JZ\\
 R\to V&AV,\ KV\\
 A\to G_1&RG_1,\ JG_1\\
 B\to L_1&WL_1,\ KL_1 .
\end{array}                                                       \tag{5}
$$
Here a double must actually be present and the indicated slot's unit support must exist. To verify completeness, a cut site can reach beyond its closed opposite list only immediately beyond an available arm, giving the first two entries or $RG_1,WL_1$. The latter also require $RA,WB$ respectively from the active flank. At $A$ and $B$ an active flank on the path side of the diameter block is either the missing leg or the next site $V,Z$ respectively; the other side remains internal to the strip. A path-to-path pair must reach across to the opposite row. Outside the diameter neighbors its first possible positions are an absent three-step mark or the next opposite-row site, five steps away. At either row end the continuation instead encounters the edge or cut sites. Finally the two flanks of $W,A$ are $Z,G_1$, and of $R,B$ are $V,L_1$. This also checks all four terminal assignments when $t=5$; the six source vertices in (5) are distinct.

A five-step contact $P_hP_{h+5}$ requires the two outer switches $P_hP_{h+3}, P_{h+2}P_{h+5}$ marked. It is impossible if the middle one is marked too, by the local calculation of [2278 §2][2278]. Here are the details with the precise local hypotheses. Orient the diameter vectors along the path from the same parity row to the other. Their consecutive turns have one sense by convex order (first one end advances, then the other), with each turn in $(0,\pi/3)$ since the corresponding two-step chord is below one. For consecutive turns $2\alpha,2\beta$, the three-step mark gives by expanding the alternating sum
$$
                 p=8D^2\sin\alpha\sin\beta\cos(\alpha+\beta).        \tag{6}
$$
The right side increases strictly in each variable, since $\cos(2\alpha+\beta)>0$ and symmetrically. Thus the four turns alternate, and with $\theta=2(\alpha+\beta)$ the five-step squared length is $1-2p\cos\theta$. Indeed, with $z=e^{2i\alpha},u=e^{2i\beta}$, the normalized three- and five-edge vectors are $1-z+zu$ and $1-z+zu-z^2u+z^2u^2$; their squared moduli differ by $(|1-z+zu|^2-1)2\cos\theta$.

If $D+d\ge2$, the middle diameter and the proposed five-step contact are opposite sides of a strict quadrilateral whose diagonals are the two unit marks, impossible. Otherwise put $\alpha\ge\beta$ by reversal and suppose $\alpha+\beta\ge\pi/6$. Then
$$
     \pi/12\le\alpha<\alpha_*=\arcsin((2-D)/(2D))<\pi/6
$$
by $2D\sin\alpha\le d<2-D$. Lowering $\beta$ to $\pi/6-\alpha$ in (6), and using strict decrease of $\sin x\sin(\pi/6-x)$ from $\pi/12$ to $\pi/6$, gives
$$
 p>4\sqrt3D^2\sin\alpha_*\sin(\pi/6-\alpha_*)
    \ge2\sqrt3(2-D)\sigma>p .
$$
The middle bound uses $\sin(\pi/6-\alpha_*)\ge1/2-\sin\alpha_*=\sigma/D$, and the last uses (2). Thus $\theta<\pi/3$, so the chord square is below $1-p\le d^2$. Only a missing middle switch can therefore permit a five-step contact, at most one per such missing switch.

Write $s_U$ for the number of singles supported by active $U$. Counting its single-to-$H$ contacts and the assignments in (5) costs at most $1+s_U$: there are only two neighbor slots, and if $s_U=0$ at most one slot in the table. This accounts for the entire contribution outside the strip among $H$ and between $E$ and $H$, up to $l+2b_0$ exceptions. The bound is
$$
                  t+2+s+l+2b_0-\varepsilon ,                      \tag{7}
$$
where $\varepsilon=1$ if $j=1$ and $\delta\ge4p/5$, and zero otherwise.

To justify the saving, for $j=1$ all switches are marked by (3). At an interior column $P_h$, $3\le h\le t-2$, there is **no** table assignment. Saturation of $1+s_{P_h}$ forces exactly one single and contacts to both row neighbors $P_{h-2},P_{h+2}$. Put the central turn at $P_h$ equal to $2\alpha$; the two adjacent turns agree, say $2\beta$, by (6) and its strict monotonicity. Take $P_h=0$ and its two mates at $D(\cos\alpha,\pm\sin\alpha)$. Its row neighbors are
$$
                   2D\sin\beta\,(\sin(\alpha+\beta),\pm\cos(\alpha+\beta))
$$
by the turn order. The equidistant single is $(1,0)$ (the opposite choice misses the mate disks). Hence
$$
 \frac{\delta}{p}
 =\frac{\sin(\alpha+\beta)-D\sin\beta}
        {2D\sin\alpha\cos(\alpha+\beta)}
 <\frac{1}{2D\cos(\alpha+\beta)}<\frac8{11}.
$$
Indeed $\cos(\alpha+\beta)>1/2$, so (6) gives $\sin\alpha\sin\beta<p/(4D^2)\le1/16$ by (2). Therefore $\cos(\alpha+\beta)>3/4-1/16=11/16$. At $\delta\ge4p/5$ no interior column saturates and at least one exists even for $t=5$. This proves (7).

## 3. Two equal-diagonal comparisons

For two opposite sides of length $u$ in a quadrilateral with diagonals $D$, let the other two sides be low bases $x,y$. The base endpoints can be placed at $(\pm x/2,0)$ and $(\pm y/2,H_0)$, by subtraction of squared distances and convex order. Then
$$
              xy=D^2-u^2,\qquad H_0=\sqrt{u^2-(x-y)^2/4}.
$$
We use $u=1$ or $d$. In either case $1/2<H_0\le1$ by (2) and $\delta\le p$. Unit junctions on the two bases must face inward to see the other active endpoints within one. Their separation $z=F(x)+F(y)-H_0$ is positive. As in [2304 §2][2304], substitution gives
$$
       (1-u^2)+(1-z^2)=xy/2-2(F(x)-z)(F(y)-z).                    \tag{8}
$$

* If $j=2,l=0$, apply this at the vacancy with $u=1$, $x=WA,y=RB$ and $z=JK\le d$ because neither double is a cut site. Here $xy=p$ and
$$
        F(x)-z=H_0-F(y)=\frac{x(2y-x)}{4(H_0+F(y))}.
$$
Both denominator sums exceed $\sqrt3$ and $|2y-x|,|2x-y|<2$. Thus $\delta\le1-z^2<2p/3$.
* If $\tau=1$ and $k=0$, both singleton cut endpoints are the actual unit junctions at the occupied bases $AP_a,BP_b$ by all four arms. Now $u=d$, $z=1$, $xy=p+\delta$. Since $1-F(x)<x^2/6$ and similarly for $y$, (8) gives $\delta>4xy/9=4(p+\delta)/9$, so $\delta>4p/5$. If an arm is missing, its low pair already prevents a leg on that flank, so $\tau=0$.

In particular $j=2,l=0$ implies $\tau=0$, while for $j=1$ the saving in (7) covers $\tau$. These are strict estimates where needed; equality $\delta=4p/5$ is not a gap.

## 4. Contacts inside $E$

We prove the following bounds:
$$
   \#\{\text{contacts inside }E\}\le
     \begin{cases}
       1+k,& j=2,\\
       2,& j=1,\ m\ge w .
     \end{cases}                                                 \tag{9}
$$
The second line is the only contact estimate using $m\ge w$ after seam selection has been excluded.

### Bracketing a single

At a single's support $U$, take the two neighboring vertices of $H$. On the unit circle at $U$ the single lies strictly between the respective inward circle intersections at those two sides. Indeed for neighbor $N$ it lies on the strict inner side and sees $N$ below one, so its angular deviation from $UN$ is less than $\arccos(UN/2)$. In an angle of width $\psi<\pi$ these constraints read
$$
                    \psi-\arccos(UN_2/2)<\theta<\arccos(UN_1/2).
$$
The two bounds enclose an interval of length less than $\pi$. At a seam the bound is the geometric seam junction. At a vacant side it is $J$ or $K$. At an occupied side it is the opposite arm endpoint when that arm is present, by the first or last cut cell. We **do not** require the bound of a missing arm to be an actual site.

For a second member $T$ of $E$ all actual arm and actual double bounds are within $d$ of $T$, allowing zero. A seam bound is strictly within $d$ unless $T$ is unit-supported by the seam pivot, by the height comparison in §1. The disk of radius $d<1$ about $T$ clips a unit circle in at most one arc of width less than $\pi$ (the cosine threshold is positive). Thus if both bounds are within $d$, every intervening single is strictly within $d$. Even one such bound allows only the extreme single **away** from that bound to tie: all other singles are within $d$ of $T$ by absence of cuts, so use the same clipping between that bound and the extreme. The extreme is the same for every target with the same good bound.

We need two elementary local exclusions.

1. Singles at adjacent path pivots cannot tie by the adjacent-pivot calculation of [2278 §2][2278], also given in the [2566 appendix][2566]. The same applies if the point on one side is a double, provided each site sees the *other* mate of the opposite pivot within $d$. To check the scope, the calculation takes two adjacent pivots distance $D$ with the two other mates on the same side by crossing. In coordinates at the pivots the supported sites have unit vectors $(\cos e,\sin e)$ and $(-\cos f,\sin f)$. The only distance inputs for the inequalities are the unit supports, distances to opposite pivots at most one, distances to opposite other mates at most $d$, and $D<6/5,\delta\le p$. These give $\sin e,\sin f\ge\sqrt{\delta\sigma/D}>0$, $e,f\le\arccos(D/2)$ in the positive angle convention, and the strict comparison $2((D-\cos e)(D-\cos f)-\sin e\sin f)<p-\delta$ there. This includes equality $\delta=p$.
2. Place $W=(0,0),R=(D,0)$, with $Z$ above. By cyclic order $A$ is below and $B$ above. The ray $WJ$ is above $WR$: both $WA$ and $WJ$ make acute angles with $WR$, with cosines at least $(p+x^2)/(2Dx)>x/2$ and $D/2>x/2$, respectively, where $x=WA$. If on the same side, including a zero angle for $WJ$, their angular separation could not be $\arccos(x/2)$ as required by $AJ=1$. Similarly $K$ is below the line. Write $\chi=\angle RWJ\in(0,\pi/3)$. Every single at $W$ has angle $e$ strictly between zero and $\chi$: the inward seam bound on $WZ$ has positive angle $\arccos(WZ/(2D))-\arccos(WZ/2)$, and $J$ is the other bound, strictly nearer to $Z$ than one by absence of triple contact. From $W$ the ray to $K$ has negative angle greater than $-\pi/2$ by the disk at $R$. Hence distance to $K$ increases strictly along this single list toward $J$. In particular, if both doubles are present no single at $W$ can tie $K$.

### Two actual doubles

First suppose every arm present. For a contact between two singles, bracketing forces each to be supported by a seam pivot adjacent to the other's support. These are adjacent pivots, impossible by test 1 above. A contact between a single and a double requires the double to have support at a seam pivot. Only $K$ at $R$ qualifies, leaving a single at $W$ or $Z$. Test 2 excludes $W$. At $Z$ use test 1 with $Z,R$; the single sees $W$ below one and $K$ sees $V$ below one. Thus only $JK$ remains. This argument permits a missed switch, a missing leg, a pin or a break in the staircase.

We record an **opposite-base test** whenever $j=2,l=0$, including the missing-arm and pin cases. For an isolate $T$,
$$
                  TR,TB\le d\quad\Longrightarrow\quad TJ<d,          \tag{10}
$$
and symmetrically $TW,TA\le d$ implies $TK<d$. Use the coordinates of §3 with $W,A$ on the lower base, $R,B$ above, $J=(0,F(x))$, $K=(0,H_0-F(y))$. If $F(x)\le H_0$, the height of $T$ is at most $F(x)$ by the two lower disks, so $TJ^2$ is strictly below the average of $TR^2,TB^2$. Otherwise translate $K$ to zero: $R,B=(\pm y/2,F(y))$, $J=(0,z)$ with $F(y)<z\le d<1$. For $T=(u,v)$ the average bound gives $2F(y)v\ge |T|^2+1-d^2>0$. Hence $TJ^2=|T|^2-2zv+z^2<d^2$.

Now suppose an arm is missing, so $l=0$ by (3). Let $U$ be the one active whose arm is missing. Contacts involving only singles at other vertices and actual doubles are still bounded by $JK$, since their bracketing argument is unchanged. Two singles at $U$ cannot tie each other: the other bound is good for both, and the nearer one is strictly between that bound and the farther one.

* If $U=A$ or $B$, a single there cannot tie a single at another support: that other single would require support at a seam pivot. By (10) at most the **opposite** double can tie, and only to one extreme single by the actual near double bound.
* If $U=P_1$ or $P_2$, both doubles are strictly too close by (10). For a tie to a single at a different support, the other single requires $U$ to be a pivot, hence $U=P_2$ with the other support $P_1$ or $P_3$. The latter is ruled out by test 1. At $P_1$ the arm is a good bound; at $P_2$ the remaining seam bound has pivot $P_3$, hence is good against every $P_1$ single. Thus at most one extreme at each end can participate.

This proves the first line of (9).

### One actual double

Now both vacant legs and every arm are present. Here is a bound for the **absent** geometric junction $K$ when $J$ is actual; it holds with the bases exchanged as well. If $T=(u,v)$ is a single supported at $R$ or $B$, then
$$
                        TK<\max(TW,TA)\le d .                       \tag{11}
$$
Indeed for $K=(0,h)$, $h=H_0-F(y)$ in the same lower-base frame, we have $h\le v\le F(x)$ by the four unit disks. The difference of squared lengths on the right and left of the strict comparison is
$$
                        x^2/4+x|u|+2hv-h^2.
$$
This is positive for $h\ge0$. For $h<0$,
$$
                  |h|=\frac{x(x-2y)}{4(H_0+F(y))}<3x^2/20 .
$$
For $v\le1/2$ positivity follows from $1/4-3/20-(3/20)^2>0$. For $v>1/2$, the unit support on the upper base gives $|u|\ge\sqrt{1-(v-H_0)^2}-y/2>\sqrt3/2-1/2>1/3$. Now $v<1$ and $1/4+1/3-6/20-(3/20)^2>0$ suffice. This proves (11).

Call the two supports on the absent side **open**. Two singles at open supports cannot tie: the absent bound is good by (11), and the other bound is an arm or a seam whose pivot is not an open support. For two nonopen supports the adjacent-pivot exclusion still works. A nonopen single tying an open single requires the open support to be a pivot. Similarly a nonopen single tying the actual double requires one of its supports to be a pivot.

If $J$ is absent, the open supports $W,A$ are not pivots. A nonopen single tying $K$ could only be at $Z$ and test 1 excludes it. For open singles at $A$ the arm is a good bound, giving at most one tie to $K$. At $W$ test 2 gives at most one such tie even with $J$ absent. Hence the bound is two.

If $K$ is absent, the open supports are $R,B$. The actual $J$ has no pivot support. The only possible single–single tie is between $R$ and $W$, since one between $R$ and $Z$ fails test 1. At $B$ only one single can tie $J$ by the arm bound. At $R$ the seam toward $V$ has pivot $Z$, so it is good against $J$ and all singles at $W$. Only one extreme $T$ at $R$ can tie any of those sites. At $W$ the bound $J$ is good against $T$, so at most one single $Q$ there can tie $T$.

It remains to exclude $TJ=TQ=d$ simultaneously. This is where $m\ge w$ is used. In the angle frame of test 2 put $v=WT\in[w,1]$. Since $RT=1$, its ray at $W$ has signed angle $\phi$ from $WR$ strictly between $-\pi/2$ and $\pi/2$. Equidistance gives $\phi=(\chi+e)/2$ with $0<e<\chi<\pi/3$. Now
$$
      2D\cos\phi=v+p/v\le2w+\sqrt3=2\sqrt{D^2-1/4}.
$$
The function is convex and its other endpoint value $1+p=D^2$ is smaller by (2). Consequently $\sin\chi>\sin\phi\ge1/(2D)$. But in the trapezoid frame,
$$
   2D\sin\chi=(x+y)F(x)-xH_0
        =yF(x)+x(F(x)-H_0)< y+\frac{p}{4\sqrt3},
$$
since $F(x)-H_0=y(y-2x)/(4(F(x)+H_0))$ and $xy=p$. Thus $\delta\le1-y^2<p/(2\sqrt3)<p/3$. The contact $TJ=d$ would give
$$
  \sqrt3<2\cos((\chi-e)/2)=v+\delta/v
           <1+(w+\sqrt3)/3<5/3 ,
$$
using $w<1/4$ from (2). This contradiction proves (9).

## 5. An unsupported pin

If $i>0$, then (3) forces $i=1$, both doubles, both legs, all switches and arms and a connected staircase. Write $Y$ for this pin. It sees every site within $d$. Both doubles are strictly within $d$ by (10), and so is each single by bracketing (all seam bounds are strict against a pin). The only possible targets are vertices of $H$.

The rays of all $d$ targets at $Y$ lie in a sector of angle at most $\pi/2$ since $D\le\sqrt2\,d$: unwrap about one and then compare the extremes. A cut vertex cannot be a strictly intermediate target. Indeed let its cut partner be $U$, translate $Y$ to zero and call the intermediate target $T$ between $X_0,Z_0$ on the radius-$d$ circle. Then $T=s_0X_0+t_0Z_0$ with $0<s_0,t_0<1$, $s_0+t_0>1$ by the sine rule. If $UX_0\le d$, then $U\cdot X_0\ge|U|^2/2>0$, $U\cdot X_0>U\cdot T$ and $U\cdot Z_0\ge U\cdot T$ since $UT=1$ is maximal at $U$. This contradicts $(1-t_0)U\cdot T\ge s_0 U\cdot X_0$. Reflect to get $UX_0,UZ_0>d$, hence both are unit, impossible for three common points of the two circles about $U,Y$.

For an active intermediate target use the **local** proof of [2169, last paragraph][2169], not its three-component theorem. Its numerical assumptions are exactly $\delta\le p$ and $D\le\sqrt2\,d$. It gives sites $U,X_0,Z_0$ with $UX_0=D$, $UZ_0=1$, $X_0Z_0\ge1$, such that the three closed unit disks there have intersection of diameter at most one. If $Z_0$ belongs to the other diameter component it must make two cross-component unit marks at $U,X_0$, impossible since $WB,RA$ form a matching. Otherwise both ends of a diameter in that other component belong to the three disks, impossible. Thus no target is intermediate, so at most two contacts touch the pin. This argument did not use the minimum separation.

## 6. Summation and the corollary

For $j=1$ under $m\ge w$, (4), (7), (9) and (3) give
$$
       \mu(d)\le(c-1+\tau)+(t+2+s-\varepsilon)+2
                      =n+\tau-\varepsilon\le n
$$
by §3. For $j=2$ the same bounds and §5, without using $m\ge w$, give
$$
                \mu(d)\le n-2+\tau+2k+l+2b_0+i .
$$
If $l=0$ then $\tau=0$ and at most one of $k,b_0,i,g-1$ is nonzero, with value one. In particular a pin yields at most $n-1$. If $l=1$ all other deficits vanish and $\tau\le1$. This completes both claims of the theorem.

For the corollary, the diameter occurs $t$ times and is rare. If the unit is rare we are done. At $\delta>p$ use [2160][2160] for two rare lengths. At $m\le w$ with full support use [2106, Theorem 1, case 1][2106]: the graph is a forest, (2) ensures $D<5/4$, there are no unsupported sites, and no two leaves have a common diameter neighbor. Indeed the path leaves have distinct mates $P_2,P_{t-1}$ even at $t=5$, and the two separate-edge leaves have different mates. This gives the minimum as the second rare witness, not necessarily rank three.

For one occupied jump the theorem now covers every remaining case of the corollary. With both jumps occupied the scale bound (2) still follows from the same three induced edges and a seam still has span below one by opening at a cut. At $m\ge w$ use [2566][2566] for $t=5$ and [2278][2278] for $t\ge6$. At $m<w$ with no selected seam there is no double, since both jumps are occupied. The original-site ledger of [1960][1960] gives $\mu(1)-n\le1-i$ (two occupied jumps, at least two cut components and one multiedge component). Strict excess forces full support, already treated. This proves the corollary.

## Reproduction

Run **python3 -IB verify.py** with assertions enabled and compare [replay.txt](replay.txt). The finite layout tests in the file are supplementary checks on the formulas, not an order cutoff, a geometric realizability claim, or a formal proof. The arguments above are analytic. No priority claim or external peer review is asserted.

[1899]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1963]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[2106]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2160]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/all-high-deficit-diameter-forests-2160/theorem.md
[2169]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/no-active-third-distance-mark-2169/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[2278]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
[2304]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/n19-diameter-four-tree-edge-high-hull-weak-with-cuts-2304/theorem.md
[2313]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/diameter-four-tree-edge-weak-with-cuts-all-orders-2313/theorem.md
[2566]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/five-vertex-path-edge-weak-gap-both-jumps-2566/theorem.md
[2570]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/one-occupied-jump-nine-labels-all-orders-2570/theorem.md
