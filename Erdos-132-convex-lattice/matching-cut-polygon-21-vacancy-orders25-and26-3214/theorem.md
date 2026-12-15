# Matching cuts in the weak 21-site polygon (3214)

Let $S$ have $n=25$ or $26$ distinct planar sites. Normalize its three largest distances to $D>1>d$, put $p=D^2-1$, $\delta=1-d^2$, and write the ten smaller-than-unit lengths, when present, as $\lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<\lambda_{10}=d$; $\lambda_{11}=1$. A distance is rare if at most $n$ original unordered pairs attain it. The original diameter endpoints are $A$; a cut is an original unit pair between diameter isolates and $C$ is the set of all cut endpoints. Use the original polygon $H$ on $A\cup C$, not the full convex-hull list. A jump is a simultaneous two-coordinate advance between diameter components in the original diameter word. It is occupied if a genuine cut lies in its two advancing gaps.

**Theorem.** Suppose $m\ge\sqrt{D^2-1/4}-\sqrt3/2$, $|A|+|C|=21$, the cuts form a nonempty matching, and at least one original jump is vacant. Suppose the diameter graph has $h\ge3$ edge-bearing components, one with a retained path of order $R\ge8$ after suppressing strictly intermediate original fan leaves only in its description. If $S$ does not have two distinct rare distances, there is exactly **one** actual cut at each occupied jump. In particular $c=|C|=2q$, where $q$ is the number of occupied jumps. Exactly one of the following necessary alternatives holds.

* All original active–active polygon sides are $m$ or $\ell$. Then $q=1$, $h\in\{4,5,6\}$, and the two short-side arms of the one cut are absent but both long-side arms are actual units.
* Some original active–active side is $\tau$. Then all four real arms and both real crossed $d$-legs occur at each cut. Every vacancy has exactly one $\tau$ base, and all such bases lie in the common short open arc of every cut. The occupied jumps form one consecutive block in the physical component cycle, and **$h\in\{3,4\}$**. The sharper necessary populations are given in §7.

Thus the second alternative is excluded for $h\ge5$. This is not an exclusion of the first alternative or of the displayed $h=3,4$ residuals, shared cuts, or all-occupied configurations.

## 1. Original order, ranks, and debits

Suppose failure. The diameter is rare, all other lengths are rich, the graph is a forest and $\delta<p$ by [2199][forest]. The weak long-path theorem [3200][population] implies there are exactly twelve distances and no selected seam (no diameter isolate unit to two true mates of one pivot). It gives $h+q\le8$, with equality in the cut case requiring 22 active-or-cut sites; thus $h+q\le7$. It also gives $a-h\le14$ at order 25. Put $s=n-21\in\{4,5\}$. The low-deficit part of [3202][smalloutside] excludes $\delta\le2p/3$, and its two-junction comparison in the original roles excludes two ordinary doubles at one vacancy. In particular $j\le h-q$ where $j$ counts original doubles.

A site's retained status is only a description: $u$ counts **original** strictly intermediate fan leaves, not retained sites. Write $\beta$ for the number of original multiedge components, $b$ for missing genuine switches or crossed vacant legs, $i$ for unsupported isolates, and $w$ for missing original occupied arms. In a cut matching $g=c/2\ge q$ is the number of cut components. The literal ledger from [1960][cuts], [1964][word] is
\[
  1\le\rho:=\mu(1)-n=j+2q-g-\beta-u-b-w-i,\qquad j\le h-q.       \tag{1}
\]
In particular $b\le h-2\le4$ even before controlling the arms. The long retained path supplies at least $R-3\ge5$ genuine switch positions, unchanged in number by replacing each run of original single-coordinate advances by one such advance. Therefore some actual switch is marked. Across a reference cut the two sides of each genuine switch, and the two bases of each vacancy, are on opposite shores: a switch advances each coordinate once between original diameter pairs crossing that cut, and a vacancy advances both coordinates in its two original gaps. Every edge-bearing component contributes a nonempty contiguous active block to each open shore. The closed polygon order here retains all original active sites, and contains cut sites only in the advancing gaps, not inside a component.

A marked switch with actual same-shore sides $z_1,z_2$ satisfies the [3207 §2][vacancy] three-vector identity
\[
 p=2z_1z_2v,\qquad v=\cos(\alpha+\eta),\quad
 \alpha=\arcsin(z_1/(2D)),\quad\eta=\arcsin(z_2/(2D)),
 \quad 1/2<v<1 .                                               \tag{2}
\]
Whenever their ratio (larger over smaller) is $t$,
\[
 v(1-v^2)\le (t+2+t^{-1})p/(8D^2)                              \tag{3}
\]
by sine addition. At any original vacancy Ptolemy with the real $D$ diagonals and both crossed legs at most one gives $p\le xy$ for its two actual bases $x,y$. An induced matching of $k$ original diameter edges gives $p/D^2\le\sin^2(\pi/(2k))$: order their projective headings, exchange heads at adjoining headings, and use that the two exchanged distances are at most one. The last-to-first comparison uses reversed orientation. For a pair with oriented gap $\theta$ their sum is at least $2D\cos(\theta/2)$ by the triangle inequality; summing angular gaps gives the bound. In particular we can use $k=5$ (three induced edges in the long path and one each in two other components). No suppression creates an original edge between originally retained chosen endpoints.

## 2. Every matching cut has both long-side arms

By the arc bound [2444 §1][arc], each open arc has at most ten vertices. Their counts sum to 19; hence each cut has a 9-vertex short and a 10-vertex long open arc. Between any two sites of a given open arc the distance is below one, and strictly increases when enlarging its index interval. The extension to one cut endpoint is strict as well: every active in that open arc has a diameter mate on the opposite open arc, and a cut site there has its unique original mate in the opposite open arc (it cannot be paired to either endpoint of the reference cut by matching, and disjoint actual cuts cross). Thus the opposite witness lies in precisely the convex order needed for the [2444 §1][arc] strict diagonal-sum comparison, also for a boundary site, and no wrap changes the order. A chord including one cut endpoint has length at most one.

Inside the 10-site long open arc, a span-$k$ chord consequently has rank $k$ or $k+1$: refine to a one-step subinterval and extend to the full nine-step interval, using ten possible low ranks. If any chord has the upper rank, the full long-open chord has rank 10, i.e. is $d$. Its two endpoint extensions must then be unit, the two real arms from the cut endpoints to the opposite extremes of this particular long arc. If no chord has the upper rank, all sides equal $m$ and all two-step chords equal $\ell$. Strict convexity then gives equal turns in one direction, hence a circular chain with step $2\theta$, common radius, and one traversal. In particular $18\theta<2\pi$. Strict increase $\sin(9\theta)>\sin(8\theta)$ yields $\theta<\pi/17$ by the sine-difference identity. Then $\ell/m=2\cos\theta>2\cos(\pi/12)=\sqrt{2+\sqrt3}$, contradicting richness of $m$ by [1319][gap]. Thus the long-open diameter is exactly $d$ and both long arms are actual units, for **every** cut.

The cut endpoints in a jump exhaust consecutive positions in the two opposed lists. Matching plus coordinatewise cut order pairs first to first, second to second, and so on [1960 §1][cuts]. If an occupied jump contained two cuts, its first two matching cuts would be translates by one cyclic position in both lists, even when one list wraps around the global polygon index. The first cut therefore has another cut endpoint as each of its two forward neighbors along the cyclic order, one per shore. One of those neighbors is the first vertex of its long open arc; the forced far-end long arm to that neighbor would be a second cut incident to an original matching endpoint. This is impossible. Therefore $c=2q$ and $g=q$. In particular, at each cut there are exactly four possible arm slots, with one short and one long at each terminal diameter.

In the short open arc a span-$k$ chord has rank at most $k+2$ by extending to the full eight-step open interval; every original active–active polygon side lies in an open arc of any reference cut. Hence all such sides have rank at most three, and any side of length $\tau$ lies in the short open arc of *every* cut.

The following saturation observation will also be used at endpoints. If a genuine interior side of the 9-site short arc has length $\tau$, every interval containing that side and not containing both cut endpoints has rank exactly $k+2$ for span $k$. The lower bound is its rank-three start plus $k-1$ strict steps. For the upper bound, extend to the nine-step interval ending at one of the two cut endpoints and avoiding the other, which has rank at most 11 by the strict endpoint comparisons above. Subtract the $9-k$ strict steps. In particular the full short-open span eight equals $d$, and both span-nine endpoint extensions equal one. These are the two actual short arms, and all four opposite extremes serving as arms are original actives (otherwise a cut endpoint would have a second cut partner).

## 3. If no active side has rank three

Every actual active–active side is then $m$ or $\ell$. For any vacancy $p\le\ell^2$. A marked switch with two $\ell$ sides gives $p>\ell^2$ by $v>1/2$. For a mixed switch $t=\ell/m\le\sqrt{2+\sqrt3}<2$, (3) and the five-edge induced matching give $v(1-v^2)<9/160$. The concave function $v-v^3$ exceeds $9/160$ at both endpoints of $[1/2,97/100]$; hence $v>97/100$. Thus $2v>97/50>\ell/m$, again giving $p>\ell^2$. Consequently the genuine marked switch is $m,m$, and (2) gives $p=2m^2-m^4/D^2<2m^2$.

At a singleton cut with *both* arms at one terminal present, put the cut at $(0,0),(1,0)$. The same-shore original sides $a_0,b_0$ between the cut and the terminal active sites are in $[m,1)$ by strict endpoint order. The actual arms are both one and the terminal diameter goes between opposite shores. Subtracting squared distances as in [3207 §2][vacancy] gives
\[
       p=a_0^2b_0^2/2+2a_0b_0F(a_0)F(b_0),\qquad
       F(x)=\sqrt{1-x^2/4}.                                     \tag{4}
\]
The right side increases in both variables on $(0,1)$: $xF(x)$ has derivative $(1-x^2/2)/F(x)>0$. At $m,m$ it equals $2m^2$. This contradicts the marked switch. Since the long arm at each terminal is already present, each short arm is missing, $w=2q$. Using $g=q$ and (1) now gives $j\ge q+2$, hence $h\ge2q+2$. With $h+q\le7$, we get $q=1$ and $4\le h\le6$. This proves the first alternative and also gives $\beta+u+b+i\le h-3$. No third-rank bound about those residuals is asserted.

## 4. Rank-three sides: the actual fully armed reflection

Assume an original active polygon side equals $\tau$. Every cut has all four arms and both same-shore extreme chords $d$ by §2, so $w=0$. Since $g=q$, (1) gives
\[
             \beta+u+b+i\le h-1,\qquad
             a=21-2q,\qquad a\ge R+2h+\beta+u-3 .               \tag{5}
\]
Here the last inequality leaves two retained sites per companion and a third in each additional multiedge component, then restores all original suppressed leaves. If $\beta=1$, it is the exact equality $a=R+2(h-1)+u$.

We first get a six-edge induced matching in every rank-three case. When $h\ge4$, use three edges in the long path and one in each of three companions. When $h=3$, $q\le2$ since one jump is vacant; hence $a\ge17$. If a six-edge matching were absent, $R\le10$ (a retained $P_{11}$ has four induced edges) and each companion would have retained order at most four (a retained $P_5$ has two induced edges). These implications also apply to original trees since the retained original vertices induce the compressed path, without any new diameter edges. In (5), $\beta=1$ permits at most one original omission and gives $a\le10+2+2+1=15$; $\beta=2$ permits none and gives $a\le10+4+2=16$. There is no $\beta=3$ row by (5). This is contradictory. Thus
\[
                       p/D^2\le(2-\sqrt3)/4<67/1000.              \tag{6}
\]

The refined two consecutive rich-gap bounds of [1319][gap] give $\ell^2/m^2\le M=2+\sqrt3$ and
\[
             \tau^2/m^2\le\max(M^2,4M-1)=M^2 .
\]
For any actual marked switch its side ratio in (3) is at most $M$ and $t+2+t^{-1}\le6$ using $M+M^{-1}=4$. By (6) and the same concavity test as §3, $v>97/100$. There is at least one vacancy, with one base on each shore, so Ptolemy gives $p\le\tau\ell$. A marked switch $\tau,z$ would have $p=2\tau z v>\tau\ell$ since $z\ge m$ and $\ell/m<97/50$. Therefore no marked switch uses $\tau$. At a fully armed cut (4) gives $p\ge2m^2$, so a marked $m,m$ switch is also impossible. Each marked switch is mixed or $\ell,\ell$, and has $p>\ell^2$ by (2) and the same $v$ bound. Therefore **every** vacancy has exactly one base of length $\tau$, and that base lies in the short open arc of **every** cut.

Now fix an original cut $UV$ and label the extremes of the short shore $X_1,X_9$, ordered from $U$ toward $V$. Label the opposite, long shore also from $U$ toward $V$ as $Y_1,\ldots,Y_{10}$. The original terminal diameter pairs are $X_1Y_{10}$ and $X_9Y_1$: they are the terminal cells before/after the genuine singleton cut in its two original advancing lists. All four extremes are actual active neighbors at this cut, so the two $d$ pairs from §2 are precisely $X_1X_9$ and $Y_1Y_{10}$. The perpendicular bisector of $X_1Y_1$ reflects $X_9$ to $Y_{10}$: they are on the same strict side of the line through $X_1,Y_1$ by convexity and have reversed prescribed distances $d,D$ to its endpoints, so the two-circle intersections give that unique reflection. The bisector is consequently also the perpendicular bisector of $X_9Y_{10}$. The four original arms give $V$ equidistant from $X_1,Y_1$ and $U$ equidistant from $X_9,Y_{10}$. Thus their line $UV$ is this true reflection axis; no assumed geometric symmetry is used.

Write $a_0=UX_1=UY_1$ and $b_0=VX_9=VY_{10}$. Each is $m$ or $\ell$: the long-side prefix from $U$ to $Y_1,\ldots,Y_{10}$ has ten strict ranks up to the unit arm, so $UY_1$ has rank at most two, and the reverse prefix from $V$ does the same for $VY_{10}$. In coordinates $U=(0,0),V=(1,0)$ the two short extremes are
\[
 (1-\cos x,\sin x),\quad(\cos y,\sin y),\qquad
 x=2\arcsin(a_0/2),\quad y=2\arcsin(b_0/2).
\]
The long extremes are their reflections. The vertical differences for the actual crossed $d$ and actual terminal $D$ are $\sin x-\sin y$ and $\sin x+\sin y$, with the same horizontal difference. This proves, together with (4),
\[
       p-\delta=a_0^2b_0^2,\qquad
       p+\delta=4a_0b_0F(a_0)F(b_0).                            \tag{7}
\]
In particular all occupied cuts have the same unordered pair $\{a_0,b_0\}$: their positive product is fixed by the first identity and $F(a_0)F(b_0)$ by the second; squaring this last product fixes $a_0^2+b_0^2$ after expanding $(1-a_0^2/4)(1-b_0^2/4)$. The pair is determined by its positive product and sum of squares, including the repeated case.

## 5. A universal angular separation in the rank-three alternative

For an actual marked switch, its $m,\ell$ product tier is strictly above the occupied cut's product tier. Indeed the expression (4) for identical two side lengths $a_0,b_0$ is $2a_0b_0\cos(\arcsin(a_0/2)-\arcsin(b_0/2))$. The angle difference is at most $|a_0-b_0|/\sqrt3 < (a_0+b_0)/(3\sqrt3)$, using the derivative on $(0,1)$ and their ratio less than two. It is strictly below the sum $\arcsin(a_0/(2D))+\arcsin(b_0/(2D))\ge (a_0+b_0)/(2D)$ since $D<2$. This also covers $a_0=b_0$ with zero difference. Thus the cut expression at the switch's type is strictly greater than its switch value (2). Since the cut expression increases in both lengths, and the unordered families $m,m;\ m,\ell;\ \ell,\ell$ are coordinatewise ordered, the actual cut type must be strictly smaller. The switch expression is itself strictly increasing in both sides: after dividing its first derivative by $2z_2\cos(\alpha+\eta)>0$, one gets $1-\frac{z_1}{\sqrt{4D^2-z_1^2}}\tan(\alpha+\eta)>0$ as the two factors are strictly below $1/\sqrt3$ and $\sqrt3$. Thus all actual marked switches have a single unordered type.

Because consecutive product tiers differ by $\ell/m$, (2) and $p\le2a_0b_0$ now give $\ell/m\le(z_1z_2)/(a_0b_0)\le1/v<100/97$. Also $p\ge2m^2$ and $p\le\tau\ell$ imply $\tau/m>97/50$. The next-gap formula of [1319][gap] then yields $\tau/m<200/97$, since both $\sqrt{M\,(\ell/m)^2}$ and $\sqrt{4(\ell/m)^2-1}$ are strictly less than $2\ell/m$. In particular
\[
       \ell/\tau<5000/9409,\qquad m/D<37/200 .                    \tag{8}
\]
The last inequality follows from $p\ge2m^2$ and (6), since $(2-\sqrt3)/8<(37/200)^2$.

At a genuine vacancy choose its **actual** short base $AX=\tau$, with true terminal mates $B$ of $A$ and $Y$ of $X$ and actual opposite base $BY=b_0'\le\ell$. Set $A=(0,0),X=(\tau,0)$ and take $B,Y$ on the same positive side (reflect if necessary). The crossed pairs $AY$ and $BX$ are at most one, whether marked or not. Subtracting squares gives
\[
  0<(\tau^2+p)/(2\tau)\le B_x\le Y_x+b_0'
                \le(\tau^2-p)/(2\tau)+b_0'<\tau/2+\ell .
\]
Dividing by $D$ bounds the inward cosine of the short ray relative to its own true diameter ray. By (8) it is below $37/97<\sin(\pi/8)$. Thus the departure from a tangent, on the inward side, is nonnegative and strictly below $\pi/8$. The same holds at the other end by reversing this setup. Neither crossed leg is assumed marked.

Here is the corresponding rank comparison at an actual consecutive pair of $\tau$ sides anywhere in one short arc. Take the maximal **full polygon** run of sides of length $\tau$ containing this pair, not just its active–active subrun. All interior short-arc sides have rank at most three, and both end sides at $U,V$ are $m$ or $\ell$ by the reflection and the long prefix. Therefore there is a genuine boundary two-step interval consisting of a $\tau$ side and an adjacent side at most $\ell$. This interval contains a genuine interior $\tau$ and never both cut endpoints; the rank proof in §2 makes its length exactly $\lambda_4$, even if it includes one cut endpoint. The consecutive pair of $\tau$ sides also gives $\lambda_4$. The boundary interval proves $\lambda_4\le\tau+\ell$.

In particular no original **bare** component lies between two vacancies. Its sole short vertex has the same true diameter mate on the opposite shore for both short bases; the two neighbor rays lie on opposite sides of that diameter by strict convex order (their positions before and after the center are on different arcs of the diameter chord). Their perpendicular components add, or equivalently their included angle is greater than $\pi-2(\pi/8)$. Here and in the next paragraph this gives a span-two distance exceeding $\tau(1+5000/9409)$, a contradiction to the boundary $\lambda_4$.

The same argument excludes any component with only **one original short-side active** between two vacancies when $u\le2$. If it is not bare it is an original star centered at this sole site, with every original mate on the long side, since all diameter edges cross the reference cut. Its number of leaves minus one is at most $u+1\le3$: in retention only the two true extremes remain. Between consecutive original mates there is no cut site or other active in the diameter word's run, and each mate side is at most $\ell$ on the long arc. The two extreme true terminal diameter rays are thus separated by less than $3\pi/16$: each intervening step is at most $2\arcsin(\ell/(2D))<\pi/16$ because $\ell/(2D)<37/388<\sin(\pi/32)$. Both true spokes lie strictly inside the inward polygon angle at the common short center. In the order between its neighboring short-base rays, replacing each tangent by its own inward spoke changes the angle by less than $\pi/8$ at each end, and changing from one spoke to the other costs less than $3\pi/16$. More explicitly their angle is $\pi-\gamma_1-\gamma_2$ plus the signed difference between the two true spoke directions in that inward sector, with $0<\gamma_j<\pi/8$. Thus it is greater than $\pi-7\pi/16$. The chord between the outer neighbors consequently has length greater than
\[
                2\tau\cos(7\pi/32)>\tau(1+5000/9409)>\tau+\ell ,
\]
again contradicting $\lambda_4$. The comparison also includes the preceding bare case by zero spoke separation. The elementary constants here can be checked with the rational Taylor bounds in the companion checker.

## 6. The rank-three population restriction

In the cyclic 21-site list a short open arc, viewed as a continuous interval between its cut endpoints, has length ten index steps, less than half the circumference. Any two such short arcs have connected intersection: their union has length at most 20, so one may unwrap outside both before intersecting them. On a fixed reference short arc each intersection with another short arc is therefore an interval, and their total intersection is an interval as well. Each vacant base of length $\tau$ lies in this common interval. With respect to the reference cut each other occupied jump places its one actual crossing cut endpoint between its two incident component blocks on the short shore. This cut site is omitted from its own short open arc, so it cannot separate two $\tau$ bases in the common interval. Every vacancy has one such base and the projections of the component cycle preserve order after deleting the reference cut. It follows that all vacant jumps are consecutive in the physical component cycle, hence so are the occupied jumps. These statements concern the actual original sites, not optional arm or support placements.

Initially the bare exclusion in §5 alone gives $h-\beta\le2q$, since a bare cannot have two neighboring vacancies. As $h+q\le7$, if $h=6$ then $q=1$, $a=19$ and (5) gives $\beta+u\le2$, contradicting $h-\beta\le2q$. At $h=5,q=1$, the same bare bound gives $\beta\ge3$, and $a=19$ gives $\beta+u\le4$, so $u\le1$. At $h=5,q=2$, $a=17$ gives $\beta+u\le2$, so again $u\le1$. For $h\le4$, (5) gives $u\le2$. Thus the star extension in §5 applies in every remaining rank-three roster.

There are precisely $h-q-1$ components bracketed by two vacancies in the consecutive vacancy block. Each has at least two original short-shore actives by §5; the rest contribute at least one each. The retained long path alternates across the cut and contributes at least four original short-shore actives, so it contributes at least two **additional** slots beyond its preceding allocation (at least three if not bracketed). The reference short open arc has nine slots, exactly one endpoint from each of the $q-1$ other disjoint crossing cuts, hence $10-q$ original actives. Consequently
\[
              10-q\ \ge\ h+(h-q-1)+2=2h-q+1 .
\]
This forces $h\le4$. Since $h\ge3$, this concludes the claimed rank-three exclusion. Also the occupied block touches only $q+1$ components, giving the sharper $h-\beta\le q+1$.

## 7. Necessary residuals, not realizability claims

In rank three, let a bracketed component mean one incident with two actual vacancies. Per reference short arc, a bracketed component must have at least two original actives there, a nonbracketed at least one, and the long component at least four. The short count is exactly $10-q$, the complementary open arc has $11-q$ original actives, and all original actives number $21-2q$.

* **$h=3$, $q=1,2$.** We have $\beta\le2$. If $\beta=1$, then $u\le1$ and both companions are bare. For $q=1$ the unique occupied jump is between those two bare components, and the original long component has shore sizes $7,8$ (short first). For $q=2$ those sizes are $6,7$. If $\beta=2$, then $u=b=i=0$, $j=h-q$ and both nonbare original components are retained paths without omissions. The companion nonbare path has order at least three; the two path orders sum to $19-2q$ after the one bare component is removed. Their owners on each shore obey the preceding bracketed count and alternate along each path.
* **$h=4$, $q=1,2,3$.** If the long component is bracketed, there is exactly one original short slot above the baseline assigning four to it, two to each other bracketed component and one to each of the rest. Otherwise those minima exhaust the short shore exactly. For $q=1$, $\beta\ge2$; when $\beta=2$, the occupation lies between the two bares and both multiedge components are bracketed. For $q=2,\beta=1$ the long component is bracketed, with original shore sizes $5,6$, and $u\le2$. For $q=3$, (5) gives $\beta+u\le2$: if $\beta=1$ the original long shore sizes are $4,5$ and $u\le1$ because $R\ge8$; if $\beta=2$, $u=0$, the original long path is $P_8$ with sizes $4,4$, and the other nonbare component is $P_3$ with its center on the short shore and its two mates on the long shore. There are then two other bare components.

Since $a=21-2q$, the [3200][population] count $a-h\le14$ at order 25 also requires $h+2q\ge7$. In particular the rank-three rows $(h,q)=(3,1),(4,1)$ can occur only at order 26.

In rank two the surviving parameters from §3 are $c=2,q=1,w=2$, $h=4,5,6$, $a=19$, and $\beta+u+b+i\le h-3$; the $h=4$ row can occur only at order 26. No root of any listed roster is asserted to exist. All comparisons above use original sites and ranks, and no result for an unrestricted order or for the full conjecture is inferred. $\square$

**Reproduction.** Run sha256sum -c 3214.sha256 and python3 -IB verify.py | diff -u replay.txt -. The exact rational and ordinal diagnostics do not replace the directed convexity and circular-order proof.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
