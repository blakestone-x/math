# Two arbitrary diameter stars with no unit cut

Let the entire diameter graph of n distinct planar sites consist of two nontrivial stars and arbitrary isolated sites. A single edge is a star. Normalize the largest distinct distances to D>1 and one. Assume **no cut**, meaning every unit pair touches an active site (a diameter endpoint). Let μ count unordered pairs.

**Theorem.** For n≥19, write d for the third largest distinct length, p=D²−1 and δ=1−d². Then

    δ≤p,   μ(1)>n    ⇒    μ(d)≤n.

**Corollary.** At every order n≥5 there are two distinct lengths each occurring at most n times. The high-deficit and small-order branches need not give these particular witnesses.

At n≥19 three lengths exist by the planar two-distance bound (or directly: with at most two lengths, deleting one pivot per component leaves at least 17 equidistant sites). The diameter is rare. For δ>p use [2160](../all-high-deficit-diameter-forests-2160/theorem.md); for two single edges the rank assertion is already in [1937](../no-unit-cut-third-rank-1937/theorem.md). For n=5,…,18 use the [1937 finite bridge](../no-unit-cut-third-rank-1937/finite.md) with its stated classification inputs, including the computer-assisted seven-distance preprint. We do not reverify those classifications. Through n=16 its pair budget and exclusions need only at least two diameter edges. At n=17,18 delete the two pivots, choosing one end on any single-edge component. No diameter remains, so under sole rarity there are at most seven lengths on the remaining 15 or 16 sites. They must give exactly seven by the classifications, exhausting all nondiameter labels, so the same two-site extension tests apply.

## 1. The actual reduced polygon

Assume the theorem's hypotheses and at least one star with two or more leaves. At each star with ≥3 leaves prune to its two extremes by [2156 §1](../short-sibling-pruning-credit-2156/theorem.md). If u sites are removed, the remaining order is n′=n−u. No units and at most 2u original d-pairs were lost (in fact ≤4 such pairs). If d disappears we are done. Otherwise the actual ranks persist, as do all isolated sites and absence of cuts. No lower bound n′≥19 will be needed.

The active polygon is strict by exposure at diameter mates. Every disjoint pair of diameters crosses by strict diagonal-sum comparison. Thus the retained cyclic order, up to reflection, is as follows: the two color classes of each component are opposite blocks, since a diameter of either separates the pivot and leaves of the other. A retained two-leaf star is called a fork. The number a of retained active sites is 5 or 6. For a=5 and u=0 the analytic assertion follows from [2012](../three-diameters-path-and-edge-no-cut-2012/theorem.md), applied to original order n. Thus require u≥1 when a=5.

| a | cyclic order | diameters | ordinary gaps of jump 1 : legs | ordinary gaps of jump 2 : legs | seams |
|---|---|---|---|---|---|
|6|P Q A B U V|PU QU AV BV|QA, UV : QV UA|BU, VP : PB UV|PQ, AB|
|5|P Q A U V|PU QU AV|QA, UV : QV UA|AU, VP : PA UV|PQ|

Here pair names denote sites or lengths as appropriate. The legs are the **only** possible active units. In fact starting at an active pin from its diameter ray(s), the lengths to active targets decrease strictly in either direction after the last mate, by [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) at scale D. Every other ray from this pin lies in the open semicircle about a mate ray by the mate's disk. A unit must therefore immediately neighbor the mate block at both pins; the table lists those pairs, excluding seams by the strict sibling bound in 2156 §1. In particular UV has a dual role, as a side of the first jump and a leg of the second, not two independent statuses. For a=5 this also applies to AU. The four endpoints of any jump have D-diagonals with all sides ≤1, hence D≤√2 by the midpoint identity.

Let K be the intersection of the unit disks at the active sites. Every isolate is in K. Use the following facts, as in [2012 §1](../three-diameters-path-and-edge-no-cut-2012/theorem.md); we give details for this polygon.

* At the seam PQ the junction L supported by P,Q lies inside triangle PQU, on the bisector from U. In the frame P=(−x/2,0), Q=(x/2,0), U=(0,H) it is L=(0,H₀), with H²=D²−x²/4, H₀²=1−x²/4. For any point Y in both leaf disks its height is at most H₀, so YL<YU. This applies to all other active sites except U (whose distance to L is itself <1); thus L is strictly inside all other disks. The other seam is identical.
* At each pivot and each endpoint of a single-edge component, a unit step toward a leaf mate is strictly inside the other disks: use strict convexity along the diameter, and for the additional mate if any use squared distance at most (D−1)²+1/D<1. These witnesses and the transverse seam intersections give every center a positive arc on ∂K and K nonempty interior. Each arc is connected since the other disks cut short arcs on its circle. There is no triple junction: tight normals lie in an open semicircle by the interior, so a middle normal would forbid its circle from offering a positive arc in either local direction, contrary to connectedness. Arcs occur in polygon order, since at a point Z of the arc of W, W−Z strictly exposes W among the centers by the unit inequalities; boundary normals rotate in cyclic order. Write J(XY) for the junction supported by successive centers X,Y.
* Every active site is visible at unit scale in the reduced set: each leaf uses the seam junction as disk center (its disk covers isolates by YL<YU and other centers as above); each other site uses the radial step just given, which covers isolates too by convexity.

Let E be the isolates having an active support, I the remaining isolates, i=|I|. Count j selected junctions in E, s singles (sites on open arcs), e unit legs. Then

    n=a+j+s+i+u,     μ(1)=e+2j+s,     i+u≤r=e+j−a−1.         (1)

In particular e≥1 and r≤3.

## 2. Unit lists and junction control

At each active W, every point of K on the unit circle at W is strictly inside its polygon angle. Indeed on the closed exterior side of a polygon side XY any Z in K has ZX, ZY < XY. For a seam this follows in its frame above: on height ≤0 the condition ZU≤1 gives norm squared ≤1−H²<x²/4. On an ordinary side apply the elementary comparison (1) of [1963](../matching-junction-locality-1963/theorem.md) with the two opposite centers: each is at D from its own end, within one of the other end, the opposite center and Z. The side itself has length at most one. This proves the angular assertion at supports.

At W order unit neighbors from the ray of its polygon successor to that of its predecessor. They are, omitting absent entries:

1. the active unit immediately preceding the mate block;
2. the selected junction with the predecessor;
3. singles at W in angular order;
4. the selected junction with the successor;
5. the active unit immediately following the mate block.

Indeed the first entry is at D from the polygon predecessor (read the two rows), and on W's unit circle distance to that predecessor strictly decreases in this angular order. The junction supported by that predecessor is at one from it; no other K entry ties. Reverse for the other end. This includes arms along actual polygon sides.

For a proposed d-pair X,Y test every list containing X. Erase all entries at high distance (D or one) from Y, leaving Y itself if present. Then X must be first or last: a d-disk cuts a short arc on this unit circle and the open arc between two retained points is strictly inside the disk. If Y is the polygon predecessor, X must be first by angular monotonicity; for the successor it must be last. Test the reverse also. In particular among three or more singles at one support, only the first and last can have any d-neighbor. The other singles can be forgotten: deleting extra entries only weakens the tests for surviving pairs. Write s′≤s for the number of retained singles, coded by 0,1,2 per support.

For a seam junction L, any Y in K has YL<YU, with U the corresponding pivot. For an ordinary gap XY opposite ZW, XZ=YW=D, **if either leg is unit**, then

    BJ(XY) < max(BZ,BW)   for all B in K.                    (2)

Here B in formula (2) denotes an arbitrary K point, not the labeled vertex. Suppose XW=1 (otherwise reverse). At X the ray to J(XY) lies strictly between XZ and XW. Indeed the unit step toward Z is strictly inside the disk at Y by convexity along XZ, whereas W lies outside that disk. In the polygon angle from Y toward W the distance from Y on X's unit circle strictly increases, and the junction is in the polygon angle by the preceding exterior test, so the value one is attained strictly between the two comparison rays. Thus its distance to B is strictly below the greater of the distances from B to the two unit rays' endpoints, by angular comparison in the open semicircle about XZ (including XB). Extending the radial step out to Z cannot decrease its distance from B because XB≤1. This proves (2) and its opposite-gap version.

Call the controlling centers of a seam junction its pivot, and of an ordinary junction in (2) its opposite gap's endpoints; at an ordinary gap with both legs missing impose no control. For a d-pair X,Y within E:

* If X is a junction with control, Y must have a controlling support by strict comparison.
* If X is a single, one of its two bounding geometric junctions must have distance **greater** than d to Y by the short-arc test. This junction is unselected and, if controlled, Y needs a controlling support there.

Apply both ways. Each pin in E has at most two d-targets in E: their mutual distances are ≤d and they lie on a ≤60° arc at the pin. At a middle target its active unit witness would have to be farther than d from all three targets (the ray opposite the witness is inside the arc, since the middle attains the maximum distance to the witness). All three distances would equal one, impossible. Similarly each active pin sees at most two E targets by the open-semicircle comparison of [1937 §1](../no-unit-cut-third-rank-1937/theorem.md).

**No isolate-isolate pairs at d involving I.** When j=a, the diameter of K is attained only at junctions on both ends, as in 1937 §2: from any K point distance on a supporting arc is strictly less at an interior point than the larger endpoint distance. Since every junction is selected, diam K≤d. When j<a and i>0, (1) gives e≥3, so every junction is controlled. Each has distance strictly below d to each I site by (2) or the seam comparison. The same maximum argument suffices.

## 3. Full trapezoids and two further junction tests

In a jump with both legs unit, let x,y be the opposite gap lengths. Its quadrilateral is an isosceles trapezoid: with first gap endpoints at (±x/2,0), subtracting the squared opposite distances D² and one puts the other two at opposite horizontal coordinates ±p/(2x) and equal positive heights. Hence xy=p and the height is f(x−y), where f(t)=√(1−t²/4). The distance of the opposing junctions is therefore

    g(x,y)=f(x)+f(y)−f(x−y)>0,                               (3)

since each junction is on the inner side by §2. At fixed product it is strictly decreasing in |x−y|. In fact f(t)=1−Σ_{j≥1} c_j t^{2j} with c_j>0 on [−1,1]. For x=√p exp(t), y=√p exp(−t), t>0, the derivative of x^{2j}+y^{2j}−(x−y)^{2j} is

    2j(x−y)(x+y)[Σ_{l=0}^{j−1} x^{2l}y^{2(j−1−l)}−(x−y)^{2j−2}],

zero at j=1 and positive for j≥2. Compare the series termwise.

In particular, for a=6,e=4 the two opposite junction pairs cannot both tie at d. Jump 1 has bases 1,p; jump 2 has bases BU,VP **both strictly below one**, not necessarily equal, so its (3) is strictly greater.

A separate test when all junctions are selected is useful. If a junction Y sees both endpoints of a unit arc centered at W at distance d, both supports of Y must be diameter mates of W. Indeed Y is not one of these endpoints or on this arc, so WY≤d. The equality puts WY on the internal bisector of the two endpoint rays: all three rays lie in the same open semicircle about a mate ray. The unit point on this ray is on the short arc between the endpoints and so belongs to K. Y lies **strictly between** W and this point. For any support of Y which is not a mate of W, its unit disk contains both, contradicting strict convexity.

## 4. Prices for the unsupported sites

For a=6 we claim

    D²<1+d²,      D<φd,       φ=(1+√5)/2.                     (4)

With e≤3 use the crossing pairs PU with BV, PU with AV, QU with BV. Among the four cross distances in each comparison the only possible units are respectively {PB,UV}, {UA,UV}, {QV,UV}. A missing leg gives some comparison with at most one unit. The midpoint identity yields 2D²≤1+3d². Combined with δ≤p this gives d²≥3/5 (in particular >1/2) and (4).

With e=4 put U=(0,0), V=(1,0), Q=((1+p)/2,h) and A=((1−p)/2,h), h²=1+p−(1+p)²/4 by the first trapezoid. Here 0<p<1 by the second. After reflection/relabeling we may take BU≤√p≤VP. On V's circle of radius D, B lies angularly between U and A as seen from V, with Q farther around from U than A. The point B₀=(0,√p) on this circle has B₀U=√p, hence its ray is between VB and VA (AU=1). Thus

    d²≥BQ²≥B₀Q²=1+2p−2√p h>max(p,2(1+p)/5).

Indeed after subtracting p the expression is (√p−h)²+1−h²>0. For the second bound .6+1.6p≥2√(.96p) suffices for p≤9/16 since h²<.96 there. For p≥9/16 use .6+1.6p≥2√p and h<1. This proves (4).

Let z be the number of active sites without isolate unit neighbors. By (4) and [1908](../golden-ratio-middle-contact-1908/theorem.md), an I pin can have at most 2+z active d-neighbors. Indeed an intermediate one on the ≤108° arc with a unit partner among isolates would require that partner to have a diameter edge. The total allowance for active-to-I pairs plus d-pairs lost in pruning is therefore r(2+z).

For a=5, recall u≥1. With j<5 we have i=0 except possibly at e=j=4, where i≤1. Allow 2r as usual when i=0; at e=j=4 allow 7, enough for five contacts and two lost pairs at the only pruned star. For j=5 use 2r. To justify this last allowance if i>0, (1) implies e≥3, so one jump has two units. At least one of its bases is subunit (QA or VP), hence d≥p. Also d≥g(x,y) since both junctions are selected. Therefore D<√3 d: for p≥.77 use 3p²>1+p, otherwise (3) gives d≥g(1,p)≥f(1)+f(.77)−1>.78 and 3(.78)²>1.77.

Here every active target has **two** selected junctions. All d-targets at an I pin fit on an arc of width <120°: pairwise angular gaps are below this, and unwrapping about one target leaves span <240°, forcing the span below 120° by the extremes. Suppose three active targets in order are X,W,Y, with gaps 2α,2β. Each of W's two junctions has unit distance to exactly one of X,Y: not both by circle intersection, and not neither since a d-disk containing X,Y contains the short d-arc between them about the pin (the junction differs from the pin). The two junctions use **different** extremes by the distinct supports at neighboring transitions. The junction unit to X,W is on their angle bisector at the pin, on the negative ray since otherwise Y would be farther from it than one. Its distance ≤d to Y thus forces α+2β>90° by the cosine law. Similarly 2α+β>90°, impossible as α+β<60°. This proves the two-contact price.

## 5. Polygon pairs, mixed pairs, and the UV exception

At an active pin every d-target in the polygon immediately flanks the high block by the diameter scan of §1. Test both directions, and apply the list erasures of §2. For the mixed count use 2a unless a=6,e≤3.

In the latter case the mixed candidates also obey a flank test: at X in E an active d-target must immediately flank the one or two supports of X. Indeed (4) makes the d-ray acute to the initial unit ray, and each intervening active vertex is unit-visible (§1). Apply the acute scan [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md). For clarity regarding cyclic order, for an interior pin use ray order, for a side pin the inward semicircle. For an exterior pin all unit targets are on the far chain by §2's closed-exterior test; the same holds for d-targets except possibly at endpoints of the **only** possibly unit side UV. An endpoint of that side which is on another exterior or tangent side is strictly closer than d by the other side test. Otherwise if UV faces the pin, its relevant endpoint is itself an end of the angularly ordered far chain. A tangent along UV from a pin beyond the segment is impossible since the farther endpoint would be beyond one. Thus the angular scan is valid, with no intervening skipped near-chain vertex, on the side from a unit ray to the d-ray. The forward collinear case is excluded by visibility. Apply the list erasures again. At a seam junction the active d-target also needs high distance to the pivot, by the strict seam comparison (§1), since in the table neither active flank of that seam is its pivot or has a diameter to either supporting leaf.

One extra rule suffices, needed only for a=6,e=3,j=6 with UV missing. No U-single may serve both its mixed slots, i.e. tie at d to B and V. Use the seam coordinates of §1, with W₀=(0,H−1) the unit step on the U-bisector. Both unit steps toward the leaves belong to K and so does W₀ on their short arc. For Y=B or V we have YU≤d and of YP,YQ one is ≤1 and the other ≤d. As in [2064, geometry §2](../low-deficit-single-fan-diameter-2064/geometry.md),

    H(YW₀²−d²)=(H−1)YU²+(YP²+YQ²)/2−D²+Hδ.

If H≥1 this is ≤D−D²+p/2<0; if H<1 it is ≤−p+(H−1/2)δ<0. Since from U the rays to B,V bound the angle containing the U-arc, distances on it to B,V are strictly monotone in opposite directions. A tie to each would require opposite sides of W₀. The same applies to V with neighbors U,P.

## 6. Finite certificate

Run **python3 -IB verify.py** and compare with [replay.txt](replay.txt). The checker is part of the proof and uses only integers. Its variable n denotes a, **not** n or n′ above. The output gives a,e,j, count of masks, maximum score for that row.

* Choose all leg and junction masks satisfying (1), with u≥1 if a=5. Vary all retained single counts 0,1,2. A junction is named by its two consecutive supports in polygon order; the two single representatives at a center are numbered 0,1. The support, mate and active high incidences are exact. The masks need not be realizable.
* For each provisional pair the endpoint test stores the mask of preceding and following actual unit-list entries not high to the other site. Both masks hitting retained entries forbids the pair. A forced first or last entry is implemented by replacing the other blocker mask by −1. The compressed counts preserve every possible d-pair by §2.
* Count active pairs and mixed pairs as in §5, capping mixed counts at two per active pin. In the UV exception, if 12 mixed pairs remain, each active pin has exactly two candidates (checked). Reusing a U- or V-single for both slots then reduces 12 by one. Otherwise the checker verifies s′≥6, each single counted at its unique support. Thus if the full allowance r=2 is needed in (1), this particular branch has n≥6+6+6+2=20. The general score below handles n=19 also when i+u<r.
* For E pairs use both controls and list filters of §2. Cap each degree at two and halve the sum rounding down. With six selected junctions there are only junction pairs. For e=4 check that the only remaining candidates are opposing ordinary junctions, so allow just one by (3). For any e with six selected junctions decrease the count until a subset that large passes the two-endpoint test at the end of §3. The test is hereditary.
* To these counts add the allowance in §4. Denote this sum by T. Subtract max(0,a+j+s′+r−19) to get the score. The maximum in every row is at most 19. Indeed, this proves the desired result: T bounds the original μ(d) with i+u inflated to r. For a=6 we may decrease T by **at least** r−(i+u) for unused allowance, since the actual extra cost is ≤(2+z)(i+u). For a=5 the uncorrected T itself is always ≤19 (each of the indicated rows already has that bound before the subtraction, also checked directly). For a=6 the corrected bound is at most max(19,a+j+s′+i+u)≤n. This uses original n≥19 throughout.

The no-cut condition is essential to the account here. We make no claim about the unresolved cases with cuts or about priority.
