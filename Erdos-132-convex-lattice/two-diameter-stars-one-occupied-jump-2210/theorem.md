# Two diameter stars with one occupied jump

Suppose the diameter graph on n≥19 distinct plane sites consists of two nontrivial stars and arbitrary isolates. A star may be a single edge, but require at least one with two or more leaves. Normalize the three largest distinct distances to D>1>d and write p=D²−1, δ=1−d². Count unordered pairs by μ. Call a unit pair between isolates a cut, and assume exactly one of the two pairs of opposite gaps between components has cuts (notation below).

**Theorem.** If δ≤p and μ(1)>n, then μ(d)≤n. In particular there are two rare lengths (each of multiplicity at most n), since the diameter is rare.

This is the one-occupied case only. We give the geometric bounds and a finite integer certificate, allowing arbitrary lengths of all cut and single-support lists.

## 1. Order, units and remaining budget

Call diameter endpoints active. Prune each star with three or more leaves to its two extreme leaves and pivot, removing u sites altogether. By [2156 §1](../short-sibling-pruning-credit-2156/theorem.md) no unit is lost and at most two original d-pairs per pruned star (at most 2u and at most four) are lost. If d disappears the result follows. Otherwise the actual ranks persist. The retained order n′=n−u is **not** assumed ≥19. All isolates and cuts persist.

Active sites together with cut endpoints form a strict polygon H by diameter and cut disks. Disjoint diameters cross; every cut crosses every diameter and every disjoint unit pair. Use the [1960 cut ledger](../unit-cut-diameter-component-ledger-1960/theorem.md), or the geometry in [2200 §1](../two-diameter-stars-both-jumps-2200/theorem.md) for the individual occupied jump. Stars have opposite blocks, pivot versus leaves, since a diameter in the other component separates them. Cuts cannot separate leaves. Thus the following rows cover the orders up to cyclic relabeling and reflection. A two-leaf star is called a fork. Its leaf side is a seam; write a for the number of retained active sites.

| row | active order | diameters | occupied R S L M | vacant gaps | vacant legs |
|---|---|---|---|---|---|
|0|P Q A B U V|PU QU AV BV|Q A U V|BU VP|BP VU|
|1|P Q A B U V|PU QU AV BV|B U V P|QA UV|QV UA|
|2|P Q A U V|PU QU AV|Q A U V|AU VP|AP VU|

The occupied jump has H-order R [X] S … L [Y] M …, with nonempty lists X,Y of cut endpoints and RL=SM=D. Its legs RM,SL are subunit. A side of one jump that is a leg of the other has just its actual status, not two independent labels. The only possible active units in this table are the two vacant legs: as in [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) scan the active order from a mate, using the diameter disks (all rays are acute to the mate ray). A unit must immediately flank the mate block at both ends, and seams are strictly subunit by 2156. Cuts exclude the occupied legs. Write e for the number of unit vacant legs.

The c cut endpoints have c−1−ℓ unit cut pairs: the unit cells on X by Y go from first-first to last-last by steps (1,0), (0,1), (1,1), with ℓ simultaneous steps (1,1). The only active-to-cut units are the possible arms

    R Y_first, S Y_last, L X_first, M X_last.

Write f for their number missing. All H sides are subunit: in particular each vacant gap is subunit (if also a leg, it belongs to the occupied jump). Among the other isolates let E consist of the unit-supported ones, all supports necessarily active; the rest form I of size i.

In the intersection K of unit disks at active centers every center has a positive single arc, arcs in active order and no triple junctions. The elementary arguments of [2197 §1](../two-diameter-stars-no-unit-cut-2197/theorem.md) concerning K use only the active polygon, not absence of cuts. To recall them, in a fork use the seam frame

    P=(−a₀,0), Q=(a₀,0), U=(0,H₁), J=(0,H₀),
    H₁=√(D²−a₀²), H₀=√(1−a₀²).

J is the unit junction of P,Q. For any site Z within one of P,Q, ZJ<ZU by its height at most H₀. Thus J is strict at all other centers (UJ<1), giving positive leaf arcs. Each remaining center has a strict radial unit step toward a pendant mate, by convexity and, for a second mate, squared distance at most (D−1)²+1/D<1. Here D≤√2 by the diagonal midpoint identity. The arcs are connected by the short-arc test on each unit circle; a middle tight normal at a triple contact would prevent a positive arc. Their order follows from rotation of normals, since at a position Z tight at W the direction W−Z strictly exposes W among the centers. These witnesses also prove visibility at unit scale in the **whole reduced set** for each active vertex (for a leaf use J's strict comparison on all isolates). Every cut endpoint has a cut partner witnessing the same visibility.

Thus E consists of s singles (one active support) and j selected junctions (two consecutive supports). The latter can be only at seams and vacant gaps: two supporting unit edges must both cross any cut, placing the supports on the same side. There are a−2 possible such junctions. Hence

    n=a+c+s+j+i+u,    μ(1)=e+c−1−ℓ+4−f+s+2j,
    i+u+ℓ ≤ r := 2−[(2−e)+(a−2−j)+f].                         (1)

In particular, if e=0, **all** possible junctions are selected and all arms present.

For the two diameters RL,SM at most one of the four other distances among their ends is unit, by the table. The midpoint identity gives

    2D²≤1+3d²,   d²≥3/5,   D²<1+d²,   D<φ d,                  (2)

where φ=(1+√5)/2 and the second bound uses δ≤p.

## 2. Directions and ordered tests

Call ≥1 high. A pin in H has one consecutive high block in H: mates and their immediate extensions, or a cut interval and its possible bounding arms. At an E pin the high block is the one or two supports in H. Every d-neighbor in H must immediately flank this block. This is the [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) acute scan, starting at a diameter for an active pin and a unit otherwise, using (2) and unit visibility of intervening sites. For an E pin the order is valid even outside H: every side facing the pin, including tangent sides, loses both endpoints as targets at least d, so only the angularly ordered far chain matters. Indeed any E site on a side's closed exterior is strictly closer to both ends than the side length. On a seam or on consecutive cut sites sharing a partner use the common equidistant witness on the inner side, at radius ≥1. With ends (±l/2,0), witness (0,h), an exterior point in its unit disk has squared norm at most 1−h²≤l²/4 and differs from the ends. On a vacant side use the two opposite diameter mates. On an active-to-cut side use its facing diameter mate and the opposite cut endpoint from the first or last cell. Across a simultaneous step use the two respective cut partners. In each such case these inner witnesses have distance ≥1 from their own ends, ≤1 from one another, the opposite ends and the E site, so [1963 comparison (1)](../matching-junction-locality-1963/theorem.md) applies. The same argument on the active polygon alone, with opposite diameter mates on both ordinary gaps of each jump, puts any position of K at unit distance from W in its active polygon angle.

At each active W list its unit neighbors from the ray to its H successor toward the ray to its H predecessor, inside the polygon angle. Omit nonexistent entries:

1. the high extension immediately before the mate block (active leg partner or cut arm);
2. a selected junction with the predecessor;
3. the W-singles in order;
4. a selected junction with the successor;
5. the high extension immediately after the mate block.

To check this order, distance on the unit circle to the predecessor decreases strictly and distance to the successor increases strictly. A preceding active extension is at D from the predecessor (read the table); a preceding cut arm sees the corresponding predecessor cut site at one, while all E entries see that cut site below one. The opposite argument applies for the following extension. The two possible extensions are ordered by the polygon. Junctions are ordered by the same comparisons. On a side with no intervening cuts an unselected geometric junction can likewise be used as a bound for singles: use the active polygon angle for this comparison. On the side with intervening cuts, a present arm is the actual bound instead.

For any proposed d-pair test every list containing either end. Erase entries high to the other end. The candidate must be first or last among remaining entries, since the d-disk about the other end cuts a short arc on this unit circle with intermediate positions strictly inside. If the other end is the predecessor the candidate must be first; for successor, last. Thus among three or more singles in a list only the two extreme ones can meet any d-pair: for a partner different from W all the singles remain unerased. Keeping only those extremes weakens tests on surviving pairs. Denote retained single count by s′.

At any pin there are at most two E targets at d by [1908](../golden-ratio-middle-contact-1908/theorem.md) and (2): the middle of three targets would need each unit witness to have a diameter to an extreme, impossible for isolate extremes.

## 3. Junctions and unsupported sites

Write J(XY) for the junction supported by successive active centers X,Y. Give a seam junction its pivot as controlling center. For a vacant gap XY opposite ZW with XZ=YW=D, give J(XY) controllers Z,W **if at least one leg is unit**. Then for a site T distinct from X,Y and within one of both,

    T J(XY) < max(TZ,TW).                                      (3)

Here and for the seam use the comparison only when indicated. For (3), suppose XW=1, reflecting if necessary. On the unit circle at X its step toward Z lies strictly inside Y's disk by convexity, whereas W lies outside. The rays toward Y,Z,W occur in order in the active polygon angle. Its junction therefore lies strictly between the last two rays, by comparison to Y. From T, distance along that short arc is strictly smaller internally than the larger endpoint distance (all rays from X involved are acute to XZ, including XT). Extending the radial step out to Z does not decrease the endpoint distance since XT≤1. For a seam use the stricter one-pivot inequality of §1.

Consequently a selected controlled junction can meet a d-target within one unit of both its supports only if the target is high to some controller. For an E-single meeting an E target at d, at least one bound on the single's arc must be farther than d from that target. A present arm or selected junction cannot do this. An unselected junction can do so only if uncontrolled or if the target is supported by a controller. If an arm is missing there is no test at that side.

A second restriction on E pairs: a pin T in E seeing two E targets at d with common support W must, if WT≤d, have **all** its supports among the diameter mates of W. The ray WT bisects the shorter arc between the two targets on W's unit circle; the outer bisector is impossible since all three directions are acute to a mate ray. The intermediate unit point belongs to K by the short-arc test. T lies strictly between W and that point. For any support of T not a mate of W, both ends of this segment lie in its unit disk, contradicting strict convexity.

When i>0, (1) gives e≥1, and at most one missing arm or omitted possible junction altogether. Each active W has an inactive unit neighbor: its two incident H sides offer arms or selected junctions, at least one intact. Each cut endpoint also has such a neighbor. Hence an I pin sees at most two H targets at d by 1908. Every seam and vacant junction, even virtual, is strictly within d of the pin by the controls above. All E singles are then strictly within d by their bounds, except possibly at a missing arm. In that case i=f=1, with just one broken list, whose other bound is intact. At most one single there can tie, by the short-arc test starting from that bound.

If i=2 every bound is present and ℓ=0. There is no I–I tie. Indeed every H side has a common unit witness among actual isolates: selected junction, present arm endpoint, or common cut partner. On the intersection of unit disks centered at H, every boundary position on the W-circle is confined between the two such witnesses for W (possibly identical). To see this, it is in the polygon angle by the same closed-exterior comparison of §2, since the witnesses used in those comparisons are themselves in H (for a position in H this angle inclusion is immediate). On W's unit circle inside this angle the distance to the successor is increasing and that to the predecessor decreasing. The two neighboring disks therefore impose the angular interval with these witnesses as ends. Each I pin is within d of both bounding witnesses, hence of this whole arc. Thus the intersection is contained in its d-disk by convexity, and the other I site is strictly interior to the intersection since d<1.

Including restoration, all pairs touching I or lost by pruning therefore cost at most

    2(i+u)+[rf>0].                                            (4)

## 4. Three conflicts

**Pivot.** A single at a fork pivot U cannot tie both H neighbors of U if each neighbor N satisfies NU≤d and sees at least one leaf below one, the other at most at one. In the seam frame W₀=(0,H₁−1) lies between the mate rays, and

    H₁(NW₀²−d²)=(H₁−1)NU²+(NP²+NQ²)/2−D²+H₁δ < 0.

For H₁≥1 use the upper bound D−D²+p/2<0, and otherwise −p+(H₁−1/2)δ<0. This is the bisector calculation of [2064 geometry §2](../low-deficit-single-fan-diameter-2064/geometry.md). On the unit circle inside the polygon angle the distances to the two neighbors vary strictly in opposite senses. Their ties require opposite sides of W₀.

**Opposite junctions.** Suppose the two vacant legs have equal length t, either 1 or d, and both corresponding junctions are selected. Write x,y for the two vacant gap lengths. Subtracting squared distances in coordinates on the first base gives opposite projections about its midpoint and equal positive heights on the second, with xy=D²−t². Thus the trapezoid has height √(t²−(x−y)²/4). With F(x)=√(1−x²/4), the junctions lie on the common normal on the inward sides of their bases by §2. They are E sites, so

    d ≥ F(x)+F(y)−√(t²−(x−y)²/4)
      ≥ 1−xy/(2√3)+(1−t²)/2.                                (5)

For the second line the height loss from t=1 is at least (1−t²)/2 by rationalizing. At fixed product u=xy, the expression F(x)+F(y)−F(x−y) is at least F(1)+F(u)−F(1−u). Indeed for x≥y with x increasing and product fixed, each x^(2j)+y^(2j)−(x−y)^(2j) is nondecreasing for j≥1: its derivative in log x equals

    2j(x−y)(x+y)[Σ_{l=0}^{j−1}x^(2l)y^(2j−2−2l)−(x−y)^(2j−2)] ≥ 0.

Apply the negative-coefficient expansion of F after its constant term on [−1,1]. Finally the derivative of F(1)+F(u)−F(1−u) is at least −1/(2√3) on [0,1], giving (5).

Write k=δ/p. Since d≤1−δ/2, (5) gives

    t=1 ⇒ k≤1/√3<.58,          t=d ⇒ k≤1/(2√3−1)<.406.         (6)

**Full vacancy, paired flanks.** Take t=1 under the preceding hypotheses. Relabel a fork so that T,P,Q are consecutive in H with TP a vacant gap and PQ the seam, U the pivot. Then TU=1 and TQ≤d (also directly from the table). Reverse order if necessary. When J=J(PQ) is selected and Z=J(TP), the two ties

    TJ=QZ=d

cannot coexist. We rederive the equal-base step of [2064 geometry §3](../low-deficit-single-fan-diameter-2064/geometry.md) with different scale estimates. Put b=TP, w=PQ, α_l=acos(l/2), β=∠ZPJ. The rays are PT,PJ,PZ,PQ by §2 and 0<β<π/3 since JZ≤d. Thus ∠TPJ=α_b−β, ∠ZPQ=α_w−β. The cosine law at P yields

    δ=4b sin(β/2)sin(α_b−β/2)=4w sin(β/2)sin(α_w−β/2).

But l sin(α_l−β/2)=sin(2 asin(l/2)+β/2)−sin(β/2) is strictly increasing for 0<l<1. Hence b=w. Write θ=∠TPQ. The seam-frame height of T is b sin θ, so subtracting squared distances to U,J and expanding TU²=1 give

    (1−k)H₁(H₀+H₁)=2H₁ b sin θ=p+TQ²/2≤p+(1−kp)/2.

Here H₁(H₀+H₁)≥1.5+1.39p since H₀²≥3/4 and H₀/(H₀+H₁)≥1/(1+√(7/3))>.39. The left minus the right endpoint decreases in k. At k=.58 it is at least .13−.1262p>0 since p≤1. This contradicts (6).

**Empty unit-leg mask.** If e=0 and **both** vacant legs equal d, (1) supplies both selected junctions required for t=d. No E–E d-pair can then touch a seam junction. Indeed in the seam frame the other E site T must have TU=1 by the controller test. With η=H₁−H₀ and C the cosine between UT and UJ, averaging TP²,TQ²≤1 gives 2H₁ C≥D². A tie TJ=d would give

    k=(2C−η)/(H₁+H₀) ≥ (H₀+a₀²/H₁)/(H₁+H₀)
     ≥ 1/(1+D) > .414,

because H₁−DH₀=p a₀²/(H₁+DH₀) and D≤√2. This contradicts (6). Nothing here forces an absent unit leg to equal d: if either is shorter the two leg charges themselves are not both available.

## 5. Inside the occupied jump

Call H pairs between the closed lists R,X,S and L,Y,M internal. Their d-count is at most

    c−1+f+τ,     τ=[c=2 and f=0].                             (7)

For clarity the turn argument of [2200 §3](../two-diameter-stars-both-jumps-2200/theorem.md) extends as follows. By the two-sided immediate flank test, a vacant d-cell of X by Y lies at a turn in the unit path (the missing corner of a horizontal and a vertical step), or is one of the two bridge corners at a simultaneous step. In fact an empty cell must immediately adjoin a unit interval on each coordinate; the two adjacent unit cells must be coordinatewise comparable and differ by one in each coordinate. Besides f possible missing arms, at the first end at most one extra pair is possible: R Y₂ requires X₁ Y₂ unit, L X₂ requires X₂ Y₁ unit, incompatible initial steps. At the last end reflect. A d-leg across this occupied jump requires singleton lists with both adjacent arms present by the mutual flanks; a high extension on the vacant side of the mate block cannot bypass either list. These arguments concern the flanks facing the strip, not the other jump's units.

For one component with h≥2 cells allow h−2 turns and two end charges, totaling h=c−1. For several components each with h_j cells allow h_j−1 turns and external end charges combined (a one-cell component has neither). Add two per simultaneous step: the total is at most c−2 since Σ h_j=c−1−ℓ. For c=2 allow one leg, or two when f=0. This proves (7).

## 6. Exact remaining certificate

Run **python3 -IB verify.py** and compare to [replay.txt](replay.txt). This integer checker is part of the proof. The maxima below are nonpositive in all 556,956 masks. Here are the coverage and pricing details.

* Use the three rows of §1. Vary all possible arm, leg and selected-junction masks with r≥0. Code each cut list by its first and last only (coinciding or distinct). When both have distinct ends allow neither or either of the other two corner cells as units; they cannot both be units by staircase order. All retained high pairs are therefore exact in the actual mask. An omitted interior cut site has no external H d-pair: its high interval is on the opposite list, without arms, so both flanks are internal. Nor does it flank any active support for an E pin. Every retained H high interval still contains a retained site (in particular the corresponding end cell). Deleting internal entries cannot destroy a surviving flank.
* Vary 0,1,2 retained singles per support as in §2. The dictionary J indexes selected junctions by the first support in cyclic order. The list test filt stores preceding and following blocker masks after erasures. Both masks hitting present sites forbids a candidate. For a forced first or last entry replace the other mask by −1 (automatic hit).
* Count external H pairs pa by mutual flanks and erasures. Mixed H–E lists pb use the flanks of each E support block, erasures and §3 control whenever the H target has no mate among the two supports. Cap at two per H pin. Subtract one for each listed conflict from the pivot test (only the first single tested) or paired flanks of §4 when both candidates survive and their H lists are individually of size at most two. Thus these particular candidates have not been discounted by capping. The checker verifies the conflicting pairs of entries are disjoint. Call the result mc.
* E pairs pc use erasures and the control tests in both directions. In the degree sum cap each pin at two; when exactly two candidates remain but the second restriction of §3 forbids taking both, cap at one. Halve and round down to obtain ec. When e=0, both vacant legs survive in pa and ec exceeds the number of pc candidates avoiding seams, subtract **just one** from the combined bound. Either a leg is not paid or the final conflict of §4 applies.
* Before this last subtraction the excess score is

      |pa|+mc+ec+r+[rf>0]+τ+f−(a+j+s′+1).

  This bounds μ(d)−n by (4), (7), n=a+c+j+s+i+u and i+u≤r, with unused slack at least (r−i−u)+(s−s′). If c=2, additionally subtract max(0,19−(a+j+s′+2+r)): the unused slack is at least this much because the **original** n is at least 19. No assertion uses n′≥19, and the population subtraction is not used when c is unbounded.

The resulting score is at most zero throughout, proving the theorem.
