# A four-vertex diameter path and a star without unit cuts

Let n≥19 distinct planar sites have as their whole diameter graph a path P–U–Q–V, a disjoint star of t≥1 edges, and any number of isolates. Normalize the three largest distinct lengths to D>1>d; these exist since PQ is below one by the strict sibling separation recalled below. Assume **no cut**, meaning that every unit pair meets a diameter endpoint. Let μ count unordered pairs and put

    p=D²−1,       δ=1−d²,       λ=δ/p.

**Theorem.** If δ≤p and μ(1)>n then μ(d)≤n.

In particular the diameter and at least one more length are rare in this branch. This is a computer-assisted proof. The case of a double star with additional pendants uses [2228](../two-components-double-star-star-no-cuts-2228/theorem.md); its theorem does **not** cover a bare path. We use local comparisons from that note and add paired-junction tests and a radius-d lens estimate for the uncontrolled jump. The other cut patterns are not treated here.

## 1. Geometry and budget

Call diameter endpoints active. All are strictly exposed at their mates' diameter disks. Disjoint diameters cross by strict diagonal sum. The two mates of any pivot have separation <1: a diameter of the other component crosses their spokes, both mates are on the same side of it and within one of both its ends. The strict half-lens comparison in [2156 §1](../short-sibling-pruning-credit-2156/theorem.md) applies even before d is defined. Once t>2, prune the star to its two extreme leaves. This loses u=max(0,t−2) sites, no unit pairs and at most 2u original d-pairs by that same section.

Each component has its two color classes in opposite blocks, since every diameter from the other component separates them. The order in a block follows from crossing of disjoint diameters. We keep both places for the star leaves, as in [2206 §1](../two-components-hinge-star-both-jumps-2206/theorem.md):

    active polygon H    diameter edges        L   R
    P Q A U V B         PU QU QV AB           A   B
    P Q A C U V B       PU QU QV AB BC        C   B
    P Q A U V B F       PU QU QV AB AF        A   F

Write a=|H|. Pair names also stand for lengths. The seams are PQ and UV, with pivots U and Q, and AC with pivot B or BF with pivot A when present. The other four sides are ordinary. They form two jumps:

    opposite sides     crossing diameters    legs
    QA, VB             QV, AB                QB, AV
    RP, LU             RL, PU                RU, LP

The only possible active units are these four legs and PV. Indeed a unit must immediately flank the diameter mates in cyclic order at each endpoint by [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md), using the diameter scan; these five are the mutual flanks. Thus all sides are subunit. Write e for the number of actual active units, including PV if applicable.

On the three line directions PU,QV,AB, exchanging heads in consistently oriented vectors gives

    4 acos(1/D)+2 acos((1+1/D)/2) ≤ π,

since cross-component sums are ≤2 and the within-path sum ≤D+1. Hence D<6/5 as in [2206 §1](../two-components-hinge-star-both-jumps-2206/theorem.md). In particular

    p<.44,    d²≥1−p>.56,     D²<1+d²,     D/d<√(18/7)<(1+√5)/2.       (1)

Let K be the intersection of the unit disks at the retained actives. Each isolate belongs to K. We record the boundary geometry to be clear about transfers. At a seam TS with pivot O write

    T,S=(∓x/2,0),   O=(0,H₁),    J(TS)=(0,H₀),
    H₁=√(D²−x²/4),  H₀=√(1−x²/4),  x=TS.

Every point within one of both T,S has height at most H₀ and is strictly closer to J(TS) than to O. This gives strict inclusion of the junction in the other active disks except for the pivot (direct) and possible exceptional mate. Here [2206 §2 (3)](../two-components-hinge-star-both-jumps-2206/theorem.md) gives VJ(PQ)<UV and PJ(UV)<PQ, using only D<6/5, PV≤1 and the strict seams. The junction is within one of all isolates too. Thus it witnesses unit-scale visibility of the two seam supports. At remaining vertices take a unit step toward a terminal mate; it is strictly within one of the other actives by convexity and the other-mate bound (D−1)²+1/D<1. The same step covers isolates by convexity.

Consequently each active circle has a positive supporting arc, using transverse intersection at a seam. As in [2197 §1](../two-diameter-stars-no-unit-cut-2197/theorem.md), the arcs are connected by the short-arc cuts of the other disks and occur in polygon order by the rotating exposing normals. There are no triple intersections on this boundary: a middle tight normal would exclude its own circle on both sides locally, contradicting the connected positive arc. For each consecutive pair W,Z let J(WZ) be its junction. Call it selected when it is an actual isolate.

Split the isolates into E on the boundary of K and I in the interior. By absence of cuts, E consists of s singles (one active unit support) and j selected junctions. Write i=|I|. Then

    n=a+s+j+i+u,      μ(1)=e+s+2j,      i+u≤r:=e+j−a−1≤4.                (2)

If d disappeared on pruning then μ(d)≤2u≤8, so assume the ranks persist.

## 2. Ordered tests

Here are the necessary conditions for the screen. They use local geometry as in [2228 §§2–3](../two-components-double-star-star-no-cuts-2228/theorem.md), not its pruning or its bound for unsupported sites: in this problem PV can be unit. Call distances D and one high.

**Flanks and lists.** A d-target in H must immediately flank the pin's high block in H, for pins in H or E. Use 1899 starting from a diameter or unit, with visibility and (1), in both directions for an H pair. In detail, an exterior pin sees all targets at distance ≥d on the angularly ordered far chain: on the closed exterior of an H side, each point of K is strictly closer to both endpoints than the side length ≤d. For seams use the common pivot disk (in the frame above, nonpositive height gives squared norm ≤1−H₁²<x²/4); for ordinary sides use [1963 (1)](../matching-junction-locality-1963/theorem.md) with the two opposite diameter mates as witnesses, on the inner side, within one of each other and the opposite ends. The same tests put unit positions of K in the open polygon angles at their supports.

At each W in H list unit neighbors from its successor ray to its predecessor ray in the polygon angle:

1. the active extension just before its mate block;
2. the selected junction with its predecessor;
3. W-singles in angular order;
4. the selected junction with its successor;
5. the active extension just after its mate block.

Omit absent entries. Distance to the predecessor strictly decreases and that to the successor increases along the unit circle within this angle. A preceding extension is at D from that predecessor by the table, including the extension PV, and the corresponding junction at one. Reverse for the other side.

For each candidate d-pair, test both ends in every list containing them. Erase entries high to the opposite end. A candidate must be first or last among survivors by strict short-arc clipping with the opposite d-disk. For an opposite predecessor it must be first, for a successor last. In particular all singles on the same list remain unerased for any partner other than their support, so only the first and last can have d-pairs. Retain only these, with a singleton retained once, writing s′≤s for their number. This weakens tests on the remaining pairs.

**Junctions.** A seam is controlled by its pivot. An ordinary side is controlled by the two opposite endpoints when either leg is unit; otherwise it is uncontrolled. For a controlled junction the distance to any actual site distinct from and within one of both supports is strictly below the maximum of the controller distances. This is the seam comparison above or [2210 §3 (3)](../two-diameter-stars-one-occupied-jump-2210/theorem.md): the ordinary comparison uses the two opposing diameters, a unit leg, polygon order and the diameter bound on the actual tested site.

Thus such a d-target requires high distance to some controller. For E pairs this means support there. A single in an E pair needs a bounding junction **farther** than d from its partner by strict interpolation; this bound must be unselected and if controlled the partner must have a controlling support. Test in both directions.

If J(LU) is selected, the only E target possible at d from J(PQ) is J(LU). Indeed any such target must be U-supported. Measure from UQ toward UP through angle α. The U-arc starts at a positive angle by 2206 (3), passes strictly through α by the terminal radial step and ends at J(LU). Distance to J(PQ) increases with angular deviation from α/2. Thus the last position is strictly farthest, and when both junctions are selected their distance is at most d. If RU=1, R lies later still by the active extension order, and RJ(PQ)≤d because the selected junction has exactly its two stated supports. In this case there are no E ties to J(PQ). Reflect for J(QA) and QB=1 bounding ties to J(UV).

Call a jump **full** when both its legs are unit and both junctions selected, **skew** when exactly one leg is unit and both junctions selected. We use

    full ⇒ λ≤1/√3,          skew ⇒ λ<1/(1+D).                         (3)

For the first use [2210 §4 (5)–(6)](../two-diameter-stars-one-occupied-jump-2210/theorem.md); the second is the one-unit-leg inequality of 2228 §3. In either case the opposite bases are subunit, the diagonals both D, the nonunit leg if any at most d, and the two junctions are inward and within d of one another. The proof does not involve PV. A skew jump therefore excludes every H–E or E–E tie at d involving a selected seam junction: the other end T is within one of both seam supports and is not a diameter mate of the pivot O (for H targets check the two immediate flanks of each seam). Control forces TO=1. If C is the cosine of the angle at O between the junction and T, averaging the two support distances squared gives 2H₁C≥D². A tie would give

    λ=(2C−H₁+H₀)/(H₁+H₀)≥1/(1+D),

as in 2210 §4, since H₁−DH₀=p x²/[4(H₁+DH₀)].

## 3. Unsupported sites and a radius-d lens

Let z count H vertices with no unit neighbor among the isolates. Each I pin has at most 2+z active targets at d. In fact among any three targets with such neighbors the middle one in the short angular lift would require its unit witness to be at D from one of the other two, impossible for an isolate, by [1908](../golden-ratio-middle-contact-1908/theorem.md) and (1).

Allow a reserve η=1 when r>0 and some side is both uncontrolled and unselected (its junction is absent); set η=0 otherwise. If η=1 then

    r=1,    e=3,    j=a−1.

Indeed the uncontrolled jump misses both legs as units, so e≤3, and j≤a−1. Thus PV=1, the other jump is full, and just one junction of the uncontrolled jump is absent.

**Insertion.** At most η isolate pairs at d can touch I. To see this take Y in I and an isolate T with YT=d. All H vertices lie in the closed d-disk about Y. Strict convexity puts T outside their polygon. All vertices of H remain strict by their diameter disks, so T inserts across a unique side MN. In particular M,N are both strictly closer than d to T by the closed-exterior test of §2.

Suppose MN has a controlled or selected junction. Take O to be the pivot at a seam, and J(MN) otherwise. It is strictly on the inner side of MN, by the polygon angle test for a junction. Write l=OM=ON≥1. Then OY≤d and OT≤1: for a virtual controlled junction use §2 with Y,T actual, for a selected one use absence of cuts, and for a pivot use Y unsupported and T inactive. The segment OT crosses MN strictly. Indeed M,N remain strict vertices even with O added (a virtual junction belongs to K), while O,T are on opposite sides of the line. Thus with O as origin we have T=αM+βN with α,β>0 and α+β>1. Now

    2Y·M, 2Y·N ≥ |Y|²+l²−d² >0,

so YT²<OT²−l²+d²≤d², impossible.

We therefore have η=1, MN is the unselected uncontrolled side, and i=1. If T is a single, one of its bounding junctions is beyond d from Y by strict interpolation. Only J(MN) can be such a bound, forcing T supported by M or N, already excluded. If T is a selected junction, it cannot be controlled, so it must be the unique junction on the side opposite MN. This proves the reserve bound.

**Both missing legs at d.** In the η=1 row, if both nonunit legs attain d the reserved isolate pair is impossible. Write x=MN and y for the opposite side length. The diagonals of their quadrilateral are D and both legs d. Subtracting squared distances to M,N gives an isosceles trapezoid with

    xy=p+δ,     height F_d(x−y),      F_c(b)=√(c²−b²/4).

In coordinates M,N=(∓x/2,0) the opposite endpoints are (∓y/2,F_d(x−y)). The only T just identified has height F_d(x−y)−F₁(y) on the vertical axis. This must be negative for insertion. As Y is within d of M,N, its norm is at most F_d(x). Hence

    d=YT ≤ F_d(x)+F₁(y)−F_d(x−y)
         ≤ d−xy/(4d)+δ/(√3 d) < d.                                (4)

For the second inequality use x,y≤d. In the convergent expansion of F_d(b) about zero all nonconstant coefficients of even powers are negative. The quadratic contribution to F_d(x)+F_d(y)−F_d(x−y) is −xy/(4d), and all higher contributions are nonpositive since x,y>0 and |x−y|≤max(x,y). Also F₁(y)−F_d(y)=δ/(F₁(y)+F_d(y))≤δ/(√3d). The last strict sign uses δ≤p/√3 from the other full jump, so 4δ/√3<p+δ.

For counting, keep the reserve η in all cases. When η=1 and both missing legs attain d, omit one of these two active pairs from the counted set and pay it instead from the unused reserve. Thus that set may always be required not to contain both legs in this row. This does **not** prohibit their simultaneous geometric attainment.

## 4. Conflicts in the counted set

The following rules concern pairs with both ends in H or E. They are inherited by any subset, so the omission in §3 cannot break them.

**Triples and common supports.** Among three d-targets at a fixed pin, the middle target in angular order is not in H. Indeed all d-rays are acute to a diameter ray for an H pin, or to a unit ray at an E pin by (1). The lift within this open semicircle agrees with the short lift of 1908 since its width is less than π. By 1899 a visible H target can only be last on its side (not on the reference ray by strict exposure). Therefore the three targets include an E target all of whose supports have a diameter to some H target of the triple: apply 1908 to the middle target. In particular a triple cannot be entirely in E or entirely in H.

Disjoint E pairs at d must cross in the cyclic order of the arcs and junctions: they are diameters among the E sites, which are strictly exposed by their support disks. If two E targets of an E pin at d share a support W not supporting the pin, every support of the pin must be a diameter mate of W. Indeed as in 2210 §3 the pin lies strictly between W and the intervening unit position in K on the angle bisector. All three rays at W are acute to a diameter ray, so the other bisector direction is excluded. A nonmate support of the pin has both ends of this segment in its unit disk, impossible.

For a pivot with two mates suppose each polygon neighbor is within d of the pivot and within one of both mates, with at least one subunit mate distance for each neighbor. A single there cannot see both neighbors at d, by the pivot calculation in 2210 §4: the unit step along the bisector between the mates is strictly within d of both neighbors using δ≤p, and neighbor distances vary strictly in opposite senses in the polygon angle. It suffices to test just the first single.

**Adjacent junctions.** Take three consecutive vertices T,S,W in either orientation, with both J(TS) and J(SW) selected. Consider simultaneous ties

    TJ(SW)=WJ(TS)=d.                                              (5)

They require TS=SW. Indeed let ψ be the separation of the junction rays at S, in (0,π/3) by absence of cuts. In order the rays are ST, SJ(SW), SJ(TS), SW. For each of x=TS,SW the cosine law gives

    δ=4x sin(ψ/2) sin(acos(x/2)−ψ/2).

The factor x sin(acos(x/2)−ψ/2)=sin(2 asin(x/2)+ψ/2)−sin(ψ/2) increases strictly for 0<x<1.

If TS belongs to a full jump and SW is a seam with pivot O, forbid (5) when TO=1 and TW≤d. This is the paired-flank calculation of 2210 §4 with exactly those hypotheses: in the seam coordinates at SW, equality of the sides gives

    (1−λ)H₁(H₁+H₀)=p+TW²/2≤p+(1−λp)/2,

incompatible with H₁(H₁+H₀)≥1.5+1.39p, λ<.58 and p<.44.

We need two additional comparisons.

* Suppose QB=BU=1 and **some** jump is full. In these rows BP is a side. Forbid (5) for (T,S,W)=(B,P,Q) and (B,V,U). In the first, x=BP=PQ>1/2 by BQ=1. At U, ∠BUQ=ω=acos(D/2) and UP lies between UB and UQ. Put a₀=∠PUQ/2, so sin a₀=x/(2D). The cosine C between UB and UJ(PQ) is cos(ω−a₀). The tie BJ(PQ)=d then gives

      λ=(2C−H₁+H₀)/(H₁+H₀)
       =1/2+F₁(D)x/[D(H₁+H₀)]−p/[2(H₁+H₀)²]
       >1/2+.4/(1.2·2.2)−.44/6 > 1/√3,

  using √3<H₁+H₀<2.2 and F₁(D)>.8. This contradicts (3). Reflect at Q for the second triple.
* For a=6 take (T,S,W,Z)=(Q,A,U,B) or (P,B,V,A), with ZT=ZW=1 and some jump full or skew. Again forbid (5). Indeed TS=SW puts SZ on the perpendicular bisector of TW, with S,Z on opposite sides since the polygon is strict. The radial unit step M from S toward Z lies strictly inside the S arc, as SZ=D is a terminal diameter. With σ=D−1,

      MT²=MW²=1+σ²−2σ F₁(TW)<1−1.4σ<d²,

  since TW≤D<1.2 and δ≤p/√3<1.4σ. The distance to T at J(SW) is even smaller by strict monotonicity along the arc. This rules out (5).

## 5. Exhaustive certificate

Run `python3 -IB verify.py` with assertions enabled and compare with [replay.txt](replay.txt). The [integer checker](verify.py) uses no numerical geometry.

* Use all three orders, every subset of the five possible active units and every subset of the a junctions with r≥0. For each support independently use 0, 1 or 2 retained singles (the first and last, coinciding if just one). The 3^a single codes are indexed by bits. In each code the retained high pairs are exact. The compression does not change z, which uses any isolate witness, not just junctions.
* Generate H, mixed and E candidate pairs by §2. The list tests store the sets of possible blockers before and after each candidate after erasing high positions. Presence of both a before and an after blocker rejects the candidate. For a required first or last position mark the opposite obstruction automatic. Each E pair must pass the bound and controller tests both ways. For a mixed pair the controller test is used only when neither support is a diameter mate of the target.
* Let M be the candidate set before the conflicts of §§3–4. In the absence of any forced deletions, the excess μ(d)−n is at most

      |M|+(1+z)r+η−a−j−max(s′,19−a−j−r).                         (6)

  Indeed 2u+(2+z)i≤(2+z)(u+i), with η covering either an isolate pair or one omitted leg as in §3. Subtract n using (2); then i+u≤r gives (6), including the population bound on s from the **original** n. Every candidate absent from the counted set improves (6) by one.
* For each positive score use all forbidden groups whose members survive as candidates. The function `impossible` checks that meeting every such group requires deleting at least the score many pairs. Given a current group, branch over all ways to delete one member and remove every group it hits. This covers every deletion set; it never treats overlapping conflicts as independent debits.

The three orders respectively have 409,698, 1,736,478 and 1,736,478 codes. Of the 3,882,654 codes in total, 44,421 start with positive score, the largest 6. All close at zero or below, proving the theorem. No claim of realizability of the masks, of priority, or of a resolution of the general rare-distances problem is needed.
