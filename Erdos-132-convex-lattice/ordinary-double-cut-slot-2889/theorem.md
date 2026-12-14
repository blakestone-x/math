# An ordinary double costs a slot on a true cut half

Let $S$ consist of 21 distinct points in the plane, with two largest distances $D>1$ and one. A distance is **rare** if it occurs on at most 21 unordered pairs. A site incident to a diameter is **active**; all other sites are **isolates**. A **cut** is a unit pair of isolates.

A **noncut double** is an isolate with no unit partner among the isolates and with exactly two active unit partners, called its supports. A **selected pivot** is an active site with two diameter mates supporting the same isolate. A noncut double is **ordinary** if its supports do not have a common diameter mate.

**Theorem 2889.** Suppose exactly two components of the original diameter graph contain edges, and $S$ does not determine two distinct rare distances. Fix any actual cut $UV$ and one open half-plane of its line. Write $a,s,j$ for the respective numbers there of actives, selected pivots and noncut doubles. If the half-plane contains an ordinary double, then that ordinary double is unique and
$$
               j=s+1,\qquad a+s\le5,\qquad a+j\le6.                   \tag{1}
$$

This is a conditional restriction on a putative failure, not an exclusion without the stated hypotheses. We charge no slot for another cut endpoint. In particular, a half with no ordinary double is not treated here. All marks, absences, distance ranks and multiplicities refer to the original $S$, not a smaller configuration. The proof uses the [seven-slot theorem][seven] and is independent of any further improvement to that theorem. See [inputs and reproduction](sources.md).

## 1. Ordered sites and the additional singleton

Assume the hypotheses of the theorem. Use $U=(0,0)$, $V=(1,0)$ and the upper half-plane. We recall the inputs of [2863, theorem and §§1–2][seven]:

* The actual ranks are $m=\lambda_1<\cdots<\lambda_8=d<\lambda_9=1<\lambda_{10}=D$, with $m<1/5$, $D>16/15$, and $\lambda_2^2\le(2+\sqrt3)m^2$. The diameter graph is a forest with a nonstar.
* Every nonendpoint has abscissa strictly between zero and one. Two nonendpoints on the same closed side have distance strictly below one. Thus every active is in an open half-plane opposite all its diameter mates.
* Every selected pivot $Z$ has a unique inward isolate $Y$ on the same side at distance $m$, with exactly two unit partners, both diameter mates of $Z$. Each other site is strictly closer to $Y$ than to $Z$. These inner sites are distinct. They are exactly the nonordinary noncut doubles, paired with their corresponding pivots. Indeed, any such double defines a selected pivot by its common mate. Write a **block** for an active alone if unselected, or for $Z,Y$ together if selected. On each side the active-plus-inner count is $a+s\le7$ (using that side's counts).
* Actives, $U$ and $V$ are all strictly exposed relative to $S$. Blocks are strictly ordered by increasing distance from $U$, decreasing distance from $V$, and increasing abscissa. Within a pair both endpoint distances increase from $Y$ to $Z$.

Let $E$ be an ordinary double in the upper half. Its supports $L,R$ are on the lower half, ordered by increasing abscissa. Insert $E$ as its own singleton block. We prove the same strict order, initially allowing all such extra blocks.

For a fixed site in the opposite open half the distance increases strictly under increase of the pair of endpoint distances coordinatewise, with at least one strict increase. This is the radial comparison in [2863, §1][seven]: at fixed distance from $U$, increasing the other distance increases the angle at $U$ with the base, hence the angle to the opposite site, still below $\pi$. The other partial comparison follows by reversal; interpolate linearly in the two radii for the simultaneous comparison, preserving the strict triangle inequalities and both unit upper bounds. Thus a site dominating $E$ would be farther than one from both its supports, hence a common diameter mate, impossible. No isolate can dominate an active or an inner site, as the former has a diameter mate and the latter has unit supports in the opposite half. Equal endpoint pairs determine the same point on one open side. This proves the strict opposite orders between blocks: as in [2863][seven], a point between $Y$ and $Z$ in $U$-distance would have to be simultaneously below $Y$ and above $Z$ in $V$-distance. The abscissa order follows by subtracting squared distances.

### One-sided exposure

For $Q=E$ or an inner $Y$, use $L,R$ temporarily for its two supports in increasing lower abscissa. The perpendicular bisector of $LR$ passes through $Q$ and meets $UV$ at an interior point $B$, since $UL<UR$ and $VL>VR$. The unit disk at $R$ covers $U,V$ and all later blocks. Indeed, a later point $P$ missing this disk has $PR=D$ and $PL\le1$: it cannot be a common diameter mate, by ordinariness or by uniqueness of the inner site's own outer pivot. The latter uniqueness also follows from acyclicity. Thus $P$ lies on the left side of $BQ$ at its own height, but $x_P>x_Q$.
* If $P$ is no higher than $Q$, it belongs to the triangle $UBQ$, which is covered by the disk at $R$.
* Otherwise, at the height of $Q$ the segment $BP$ is left of $Q$ and $VP$ is to its right. Thus $Q$ belongs to triangle $BVP$, contradicting strict exposure of $Q$ by the unit disk at $L$, which contains $B,V,P$.

Both are impossible. Reverse the argument to cover all earlier blocks by the disk at $L$. Both disks also contain every isolate. An active has the stronger two-sided exposure from any diameter disk at a mate.

For later use, suppose now that an upper point $Q$ in a block is equidistant from lower actives $L,R$ in that order, and let $B$ again be the intersection of their bisector with the base. Every earlier block point $P$ must lie **strictly** left of $BQ$, hence $PL<PR$. In fact if on or to the right at height at most that of $Q$, then $P$ is inside or on triangle $BVQ$ since $x_P<x_Q$; this contradicts its exposure toward $Q,U,V$. At greater height, $Q$ would be in the closed triangle $UBP$, again impossible by one-sided exposure. All points being tested are distinct from the corresponding triangle vertices. Reflection gives the strict reverse comparison for later blocks. The endpoints $U,V$ themselves have the requisite strict signs as well.

### Which lower supports are possible?

Return to the original notation $E,L,R$. Every upper diameter mate of $L$ lies later than $E$: for such $X$, $XL=D>XR$ by ordinariness, so the strict comparison at $E$ rules out earlier blocks. Every mate of $R$ lies earlier than $E$. In particular there are active blocks on both sides of $E$.

Along the lower list of actives in increasing abscissa each component occupies an interval, and consecutive sites within that component share an upper diameter mate. This is [1960, §1][word]: in the two forward orders, disjoint diameters cross, so the diameter cells are ordered in both coordinates. Each step advances by one in one or both coordinates. A simultaneous advance separates components; a lower advance alone shares the upper mate. Reversing the lower list for increasing abscissa does not change either assertion.

If $L$ has a successor $L'$ within its lower component, some upper $X$ has $XL=XL'=D$. As just shown $E$ is earlier than $X$. Applying the strict comparison at $Q=X$ to $L,L'$ yields $EL<EL'$, impossible since $EL=1$ and $E$ is an isolate. This includes the boundary possibility $EL'=1$; $L'=R$ would already contradict ordinariness. Likewise $R$ has no predecessor in its component. With exactly two components, $L,R$ must border the unique component change. There is at most one possible ordinary double, since the two unit-circle intersections would have mutual distance $2\sqrt{1-LR^2/4}>1$ (here $LR<1$). This proves $j=s+1$.

## 2. The seven sites to retain

It remains to rule out $a+s\ge6$. Choose exactly six slots from the active and paired blocks, retaining complete blocks, as follows. If $a+s=6$ take all of them. If it is seven and $s>0$, omit one singleton active, which exists by parity. In either case with $s>0$ at least one full pair remains.

In the unpaired case choose **before** any deletion a lower active $W$ with two distinct upper diameter mates. Such a $W$ exists: a nonstar tree has a three-edge path whose two internal vertices are on opposite sides. Keep both of those upper mates of $W$ and, if necessary, omit one different upper active. The selected six then contain both actual mates. We make no assumption on possible further mates outside the list.

Add $E$ in its ordered position to obtain seven open slots. Blocks with two sites are read outer then inner in the **left** reading, and inner then outer in the **right** reading; singletons including $E$ are unchanged. Add slots $0$ and $8$ for $U$ and $V$. For slots $i<j$ in distinct blocks let $r(i,j)$ be the rank of the distance from the left reading at $i$ to the right reading at $j$.

Every one-slot extension of such an interval strictly increases the rank, except for extension to $[0,8]$ itself. To check the cross-block step let $P,Q,T$ belong to distinct successive blocks in the sense of order, not necessarily adjacent. Then $PQ<PT$. Indeed, if $P\ne U$, one-sided exposure puts $P$ strictly above $UQ$ at its abscissa, for otherwise it lies in the triangle $UVQ$. Similarly $Q$ lies strictly above $UT$ (also true for $T=V$). Thus the polar angles at $U$ of $P,Q,T$ strictly decrease, while $UP<UQ\le UT$. The cosine rule gives the strict conclusion. If $P=U$ use just the radial order, allowing the final cut tie. Reverse the argument for left extensions. Within a pair the extension follows from strict outer-versus-inner comparison. All these arguments are inherited after deleting any complete blocks.

It follows that every interval on distinct blocks except the cut itself has
$$
             r(i,j)=j-i+e(i,j),\qquad 0\le e(i,j)\le2,               \tag{2}
$$
with integer slack nondecreasing on extension. Indeed each such interval contains a one-step boundary and can extend to a span of seven. Only span seven can have rank nine, and then its open endpoint must be active since $E$ and the inner sites have no isolate unit partners. The within-pair distances have rank one and are recorded separately.

## 3. A finite rank certificate

Store sites in left reading order. For three distinct sites in that order, take positive sign to mean counterclockwise orientation. Use the following side information:

* In three different blocks the sign is negative when the middle point is active. It is also negative when the middle point is $E$ or an inner member and at least one outside point is an isolate (including $U,V$). The middle point is strictly exposed relative to both outside points and $U,V$, by choosing the disk toward the active outside point if necessary. Its intermediate abscissa therefore puts it strictly above the outside chord; at or below it the point would lie in the convex hull of those four sites.
* For sites $Z,Y$ of one pair and a later $P$, the sign of $Z,Y,P$ is positive. For an earlier $P$ the sign of $P,Z,Y$ is negative. Indeed the bisector of the two lower support sites passes through $Z,Y$ and the interior base point $B$ of §1. Since the lower support midpoint lies below the base and $Z$ is farther from it, $ZY$ points down the bisector toward $B$. Earlier and later blocks are strictly to its left and right in horizontal position by the comparison of §1.

For a baseline $A,B$ and two further sites $C,F$ with both signs known, the five ranks of $AB,AC,BC,AF,BF$ together with the product of the two orientation signs determine $CF$. The projections on the baseline and the absolute heights are fixed, and the product distinguishes the same and opposite sides. Thus occurrences of the same key, including after exchanging baseline ends or the two further sites, require the same sixth rank.

The [exact verifier](verify.js) performs the following steps.

1. Take all words of total size seven in blocks of one and two, marking any one singleton as $E$. Even positions not needed for an actual ordinary double are allowed. Set within-pair and cut ranks. Test (2) by increasing span, using both immediate subintervals when defined. Forbid a mixed active-isolate minimum on different blocks: at an inner member its only active minimum is the paired pivot, and at $U,V,E$ a mixed minimum is impossible by [2797][mixed]. Indeed all unit partners would need to be diameter mates of one active, impossible for a cut endpoint or an ordinary double.
2. Check the five-rank keys as soon as the sixth rank is assigned as well. On a completed matrix also use the following inputs from [2863, §1][seven]: an inner member at $m$ from one endpoint must be strictly below $d$ from the other; an active minimum pair consists of two true leaves of the same mate, so neither can be a selected pivot. Three actives cannot have successive distances $m,m$ and third distance $\lambda_2$: they would be three such leaves on the same radius-$D$ circle with third squared length $m^2(4-m^2/D^2)>(2+\sqrt3)m^2$.
3. The unpaired matrices satisfying the exact step tests of §4 below are set aside for that argument. For any other surviving rank matrix $M$ use $z_0=0$ and $z_i=\lambda_i^2$ for $1\le i\le9$. The matrix
   $$
       G_{ij}=z_{M_{0i}}+z_{M_{0j}}-z_{M_{ij}},\qquad 1\le i,j\le8
   $$
   is twice a planar Gram matrix after translation by $-U$. All $3\times3$ minors vanish, also for different row and column triples. Expand their integer coefficient rows in the 165 monomials of degree three in the nine $z_i$. Eliminate over the rational span by exact integer row operations and normalization by nonzero common divisors. A row with just one nonzero coefficient is a contradiction, since the corresponding monomial is strictly positive. If the first ordering produces no such row, repeat with $z_4$ in place of $z_1$ as the last variable. The change affects only the monomial order. Matrices cached for this test must agree in every entry.

The [exact replay](replay.txt) gives:

| pairs | words | through keys | after filters | Gram exclusions |
|---:|---:|---:|---:|---:|
| 0 | 7 | 109 | 105 | 16 |
| 1 | 30 | 0 | 0 | 0 |
| 2 | 30 | 144 | 139 | 139 |
| 3 | 4 | 154 | 70 | 70 |

Of 216 distinct surviving matrices, the first Gram order excludes 196 and the second another three. The remaining 17 are unpaired. In particular only the case $s=0$ of §2 can remain, with both chosen mates of $W$ still present.

## 4. Rigidity without assuming exposure at the extra site

Write $P_0=U,P_8=V$, with $P_1,\ldots,P_7$ the six active sites and $E$ in order. On the 17 matrices the verifier tests the following property. Put $v_0=0$, and $v_i=v_{i-1}+q_i$ using one of these step lists:

* all $q_i=1$ (eight matrices);
* one step of size two, all others one (eight matrices);
* the two end steps of size two, all others one (one matrix).

Put $M=v_8=8,9,10$ respectively. There is a single function $F$ on the occurring positive differences such that
$$
                P_iP_j=F(v_j-v_i) \qquad(i<j).
$$
Indeed equality of the differences forces equality of the tested ranks on each of the listed matrices. The labels $F(1),\ldots,F(8)$ all occur, with
$$
            F(1)<F(2)<\cdots<F(7)\le F(8)=F(M)=1.                   \tag{3}
$$
No length for a missing step difference is posited.

We prove that all these points are on one circle, even though $E$ was not assumed exposed among the actives. Every list contains a run of at least four consecutive steps of size one. Let $Q_0,\ldots,Q_4$ be five consecutive points on such a run. The first three are noncollinear. Otherwise every consecutive triple in the run is collinear by (3), so the five are collinear, impossible since at least four are strictly exposed. Let $\Phi$ be the isometry taking the first three in order to the next three, which exists by the matched distances. Then $\Phi Q_3=Q_4$ as well, by equality of the three distances to $Q_1,Q_2,Q_3$ and uniqueness relative to noncollinear centers.

Index the model $\Phi^k Q_0$ by integer steps from $Q_0$, allowing negative integers. Distances at steps one through four are now precisely $F(1)$ through $F(4)$. The isometry is not a translation, by noncollinearity. If orientation-preserving it is a rotation. Otherwise, in coordinates along the two eigendirections of its linear part, it is $(x,y)\mapsto(x+b,-y)$ after shifting the origin. Here $b\ne0$ by $F(2)>0$, and the orbit uses both parallel lines by noncollinearity.

In either case **every** triple of consecutive listed model positions is noncollinear: in the rotation case the three points are distinct on a circle, and in the other case there are both parities since no two successive steps are two. The points on the same line are distinct by $b\ne0$. Any extension by a listed point uses distances to the preceding three at differences at most four, since three successive steps contain at most one two. These three distances match the model, and determine the point uniquely. Extending forward and backward from the run proves the model for the whole list. The orientation-reversing alternative would put eight strictly exposed points on two lines, impossible.

Let $R$ be the rotation radius and take the angular step to be $2t$, $0<t<\pi/2$, choosing direction and excluding a half-turn by $F(2)>0$. Thus $F(k)^2=4R^2\sin^2(kt)$ at every occurring difference. From (3)
$$
    \sin^2(kt)-\sin^2((k-1)t)=\sin((2k-1)t)\sin t\ge0,\quad 2\le k\le8.
$$
Successively $t\le\pi/(2k-1)$: the previous bound keeps the new angle below $2\pi$, starting with $3t<3\pi/2$. Hence $t\le\pi/15$. If $M>8$, then
$\sin((M+8)t)\sin((M-8)t)=0$ by (3), giving $t=\pi/(M+8)$. In all cases the model advances monotonically by less than a full revolution in total.

## 5. The actual opposite fan

The circle about $W$ of radius $D$ meets the model circle in the two retained mates. It cannot coincide with the model circle since $WU\le1$. Thus no third listed point is a mate. The two mates are consecutive in the list: otherwise $U$ and an intervening point would be on opposite arcs between the intersections, one strictly outside the diameter disk. On at least one side of this pair an adjacent listed point lies one ordinary step beyond it, possibly $U$ or $V$, by the three explicit step lists and the fact that the mates are internal.

Suppose the mate pair spans $q=1$ or $2$ steps. Use the minor-arc midpoint direction from the rotation center as the positive axis. The bisector places $W$ on this axis, at a **negative** coordinate $-b$, $b>0$: a positive coordinate would put the ordinary neighbor, at absolute angle $(q+2)t$, farther from $W$ than the mates, and zero is excluded. The neighbor is not another mate, hence is at most one from $W$. Therefore
$$
 D^2-1\le2Rb(\cos(qt)-\cos((q+2)t)),\qquad
 D^2=(b+R\cos(qt))^2+R^2\sin^2(qt).
$$
Since $b\le D-R\cos(qt)$, completing the square gives
$$
 \frac{31}{256}<1-D^{-2}
       \le\frac{\cos(qt)-\cos((q+2)t)}{2\cos(qt)} .
$$
The strict inequality uses $D>16/15$. For $q=1$ the last expression is $2\sin^2 t<2(22/105)^2<31/256$. For $q=2$ the long step is internal, so $M=9$ and $t=\pi/17$. Now $\cos(2t)-\cos(4t)=2\sin(3t)\sin t<6t^2$ and $\cos(2t)>1-2t^2$, giving an upper bound $3(22/119)^2/(1-2(22/119)^2)<31/256$. Both cases contradict the displayed strict bound. This proves (1). $\square$

[seven]: https://github.com/blakestone-x/math/blob/07a09927aad7a5bcc902eaeb1e730b0014990811/Erdos-132-convex-lattice/weighted-true-cut-half-2863/theorem.md
[word]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
