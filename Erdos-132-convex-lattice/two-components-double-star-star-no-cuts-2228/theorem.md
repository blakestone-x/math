# A diameter double star and a star without unit cuts

Let the diameter graph of n≥19 distinct plane sites have exactly two nontrivial components:

* a double star, with adjacent pivots each having at least one pendant neighbor, **at least three pendants in all**;
* an arbitrary star of t≥1 edges, possibly a single edge.

Allow arbitrary isolates. Normalize the three largest distinct distances to D>1>d, count unordered pairs by μ, and put p=D²−1, δ=1−d², λ=δ/p. Assume no cut, meaning no unit pair of diameter isolates.

**Theorem.** For δ≤p and μ(1)>n we have μ(d)≤n. In particular there are two rare lengths (multiplicity at most n), since D is rare. We do not address the bare four-vertex path in place of the double star.

The proof is by local geometry and an exhaustive incidence bound. Two ingredients are an upper bound on λ from a quadrilateral with only one unit leg, and an accounting of restored corners against the *same* limited slots used by the core. No classification by numerical sampling is used.

## 1. Original and retained positions

We use the notation and the pruning of [2217 §1](../two-components-double-star-star-both-jumps-2217/theorem.md), which up to the unit loss require only the active graph, not the cuts. A site on a diameter is called active. By diameter disks and strict diagonal sums, the active polygon is strict and disjoint diameters cross. A diameter of the other component separates each component's two color classes. The two double-star blocks are

    P K₁ … K_k Q,       U N₁ … N_l V,

with first-block pendants at U and second-block pendants at Q, ordered as shown by the crossing of their spokes; QU is a diameter. Put h=k+l≥1. First prune the t-edge star to its extreme leaves, if necessary, removing w=max(0,t−2) vertices. By [2156 §1](../short-sibling-pruning-credit-2156/theorem.md), no unit and at most 2w original d-pairs are lost, and PQ,UV and any retained star sibling distance are strictly below one. In particular three ranks exist. Then delete the K,N lists to get a core of order n′=n−h−w; we never require n′≥19 or even that d persist.

In the frame Q=(0,0), U=(D,0), write P(a)=D(1−cos a,sin a), V(b)=D(cos b,sin b) with P=P(α), V=V(β). The K angles strictly decrease from α toward 0, the N angles strictly increase from 0 toward β. By the direction test of [2206 §1](../two-components-hinge-star-both-jumps-2206/theorem.md) on PU,QV and a star diameter, D<6/5: all cross legs are ≤1 except QU. Thus α,β<ω=acos(D/2)<π/3 by the sibling bound and D√(2−D)>1. For 0<a≤α, 0<b≤β, writing pair names also for lengths,

    P(a)V(b)² = D²−8D² sin(a/2) sin(b/2) cos((a+b)/2).           (1)

This strictly decreases in either parameter since a+b/2,b+a/2<π/2. Only the innermost cross pair, called the switch, can be unit; put v=1 then and 0 otherwise. In particular PV<1. For any K and any site Z other than U and the opposite pendants, PZ,QZ≤1. Squared distance to Z is strictly convex in angle along the short diameter arc PQ at U, since all its rays are acute to UZ by the endpoint diameter bounds. Thus KZ<1; reflect for N. Exactly v units are lost on deleting these lists and the isolates and their unit supports persist unchanged.

The active core order and star diameters are as follows (in all rows PU,QU,QV remain diameters):

    polygon H         star         L  R
    P Q A U V B        AB          A  B
    P Q A U V B F      AB,AF       A  F
    P Q A C U V B      AB,BC       C  B

The ordinary sides form two jumps: QA opposite VB, and LU opposite RP. Their respective legs are QB,VA and LP,RU. Other sides are seams PQ,UV and BF or AC when present, each with a common diameter mate called its pivot. A unit in active order immediately flanks the diameter mates at both ends by the acute diameter scan of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md). Reading the table and using PV<1 and the sibling comparisons gives only the four legs as possible core active units. In particular **all sides are subunit**. Let e be the number of unit legs. Throughout,

    d²≥1−p>.56,       D²<1+d²,       D<φd,      φ=(1+√5)/2,       (2)

by D<6/5. This replaces any stronger scale conditions associated with cuts.

## 2. Lists and controls

Here we specify the local tests used from [2197 §§1–5](../two-diameter-stars-no-unit-cut-2197/theorem.md) and [2223 §§1–3](../two-components-double-star-star-one-jump-2223/theorem.md); neither global theorem applies to this graph. Let K* be the intersection of unit disks at the vertices of H. A junction J(XY) of K* has two successive supports X,Y. Call it selected if it is an actual isolate.

For clarity, the hinge geometry needed for these terms is [2206 §2](../two-components-hinge-star-both-jumps-2206/theorem.md). At a seam TS with pivot O use coordinates

    T=(−x/2,0), S=(x/2,0), O=(0,H₁), J(TS)=(0,H₀),
    H₁=√(D²−x²/4), H₀=√(1−x²/4), x=TS.

Every point within one of T,S has height at most H₀, and is strictly closer to J(TS) than to O. The other mate of a supporting hinge vertex is covered by VJ(PQ)<UV, PJ(UV)<PQ from 2206 (3), requiring only D<6/5, PV≤1 and PQ,UV<1. So these seam junctions provide strict contacts in all other disks and unit visibility of their supports against the entire core. The remaining centers have strict radial unit steps toward terminal mates (at another mate use (D−1)²+1/D<1), also covering all isolates by convexity. Hence each boundary arc is positive. As in 2197 §1, the arcs are connected, there are no triple contacts, and the order is that of H by the rotating exposing normals.

The isolates split into I of size i with no unit, and E on this boundary, with s singles in the open arcs and j selected junctions. Write a=|H|. From μ(1)>n,

    n=a+j+s+i+h+w,          μ(1)=e+v+s+2j,
    i+w+h ≤ r+v,            r=e−1−(a−j).                        (3)

Thus 0≤r≤3, i+w≤r and h≤4. The following tests are at original d.

1. Every active-only pair at d immediately flanks the high block (D and units) at both ends. At an E pin active targets at d must immediately flank the one or two supports. Use the 1899 scan starting at a diameter or unit, with (2) and unit visibility. The angular order for exterior pins follows from the closed-exterior comparison of 2197 §2: on the closed exterior of any side every K* point is strictly closer to both ends than that side, hence ineligible there. For a seam use the common pivot disk; at an ordinary side use the opposite mates via [1963 (1)](../matching-junction-locality-1963/theorem.md), since both legs are ≤1. Thus only the ordered far chain is needed, and a unit position is inside the polygon angle at its support.
2. List unit positions at W in order from its successor ray toward its predecessor ray: active extension immediately preceding its mates, selected junction with predecessor, singles, selected junction with successor, active extension following its mates. Omit absent items. The ordering follows by strict monotonicity of predecessor and successor distances, as in 2197 §2: a preceding extension sees the predecessor at D and the corresponding junction sees it at one; reflect at the other end. To test a d-pair, in any list containing an end erase all entries high to the other end. The candidate must be first or last among survivors by short-arc clipping, specifically first for a predecessor target and last for a successor. Test both ways. Among three or more singles at W only the extremes can contribute (all W-singles survive for any partner other than W). Retain those extremes for tests, weakening constraints. Write s′ for the retained number.
3. A seam has its pivot as controller. An ordinary side has the opposite side's endpoints as controllers if at least one leg is unit; otherwise it is uncontrolled. A controlled junction tying a site at d within one of both supports requires that site high to some controller. This is the seam comparison and [2210 §3 (3)](../two-diameter-stars-one-occupied-jump-2210/theorem.md), which uses only the opposing diameters, unit leg, polygon order and the diameter bound on the actual tested site. For E pairs, also require each single to have some bounding junction beyond d from its partner, by strict interpolation. This junction must be unselected and if controlled, its partner must have a controlling support.
4. At an E pin at most two E targets are possible, and at an active pin also at most two E targets, by 2197 §2 (alternatively [1908](../golden-ratio-middle-contact-1908/theorem.md) and (2)). If two E targets share support W not supporting the E pin, every support of that pin must be a diameter mate of W. Indeed the pin lies strictly between W and the intermediate W-circle point of K* on the bisector of the target rays; the unit disk at any nonmate support would contain it strictly.
5. Each I pin costs at most 2+z core active d-pairs, where z counts core actives without any isolate unit witness: use 1908 with (2) on the others. No isolate-isolate d-pair involves I. If j=a all junctions are selected, so diam K*≤d by the strict interior-of-arc comparison for distances to any K* point and convexity in the interior, as in 2197 §2. An I pin is strictly interior. If j<a and i>0, (3) gives e≥3, hence all junctions controlled and strictly within d of the I pin. The same maximum comparison suffices.

The following additional tests use local geometry alone.

* At the star fork pivot, forbid the same single tying both neighbors if each sees at least one leaf subunit (the other at most one). This is the pivot test of 2210 §4: both neighbors are within d of the pivot and δ≤p; the bisector step sees both strictly below d, and the two distances vary in opposite senses.
* Call a jump full when both legs are unit and both ordinary junctions selected. For consecutive T,S,W with TS ordinary on a full jump, SW a seam with pivot O, in either direction, suppose TO=1 and TW≤d. If J(SW) is selected the two ties TJ(SW)=WJ(TS)=d cannot coexist by the paired flanks of 2210 §4. Only that jump must be full; the seam test uses its own local frame and p≤1.
* At J(PQ) only U-supported E sites can tie. In the U arc's angular coordinate φ measured from UQ toward UP, they start at a positive angle and pass strictly through α before reaching J(LU). Distance to J(PQ) increases with |φ−α/2|. If UR=1 its ray is beyond UP and beyond every U-position of E (list order); R sees the selected junction within d, so no E tie to it. If J(LU) is selected it likewise excludes all other E ties to J(PQ). For J(UV) use QB=1 or selected J(QA).
* A Q-single cannot tie both a U-single and a V-single; reflect for U. As in 2223 §3 the radial unit bisector position of Q between U,V sees both singles strictly within d by the pivot formula. The V-single sees J(PQ) strictly within d by comparison to U. The U-single sees J(QA) strictly within d by the disjoint-support comparison of 2206 §2 (U outside Q,A,V,B); reflect using L,U,R,P disjoint from Q. That comparison uses the active polygon and legs ≤1, not cuts. Thus the ties require opposite open sides of the bisector. Also J(UV) and two Q-singles cannot make a d-triangle: the two rays to the singles at Q would be symmetric about the bisector and have spread <β, hence chord <UV/D<d. Reflect at U.

## 3. Separation by one unit leg

Any mixed or E-to-E d-contact involving a selected seam junction requires

    λ ≥ 1/(1+D).                                               (4)

Indeed the active flanks of every seam are within one of both supports by the table and are not mates of its pivot. Thus by control the other end has pivot distance one. Apply the seam-frame inequality of 2210 §4: for C the cosine at the pivot between the junction and the other end, 2H₁C≥D² by averaging support distances, giving λ=(2C−(H₁−H₀))/(H₁+H₀)≥1/(1+D).

Suppose instead one of the jumps has **exactly one** unit leg and both its junctions selected. We prove λ<1/(1+D). Use local letters with bases AB=x, RS=y, diagonals BR=AS=D and legs AR=1, BS≤d. Put A=(0,0), R=(1,0), B,S above the axis, θ=∠BAR and ψ=∠SRA. Then

    cos θ=(x²−p)/(2x),  cos ψ=(y²−p)/(2y),
    BS²=1+2p+2xy cos(θ+ψ).

Consequently −xy cos(θ+ψ)≥p+δ/2, so xy≥p, and θ+ψ≤π since cos θ+cos ψ=(x+y)(1−p/(xy))/2≥0. Both angles exceed π/3, hence both are below 2π/3.

Write θ₀=acos(x/2), ψ₀=acos(y/2), α₁=θ−θ₀, α₂=ψ−ψ₀, m=(θ+θ₀)/2, q=(ψ+ψ₀)/2. Both α's are in (0,π/3). The junction at AB has coordinates (cos α₁,sin α₁), and that at RS has coordinates (1−cos α₂,sin α₂): they are on the R and A sides of their respective bases by the polygon-angle comparison. We get

    p=4x sin(α₁/2) sin m=4y sin(α₂/2) sin q,
    δ ≤ 8 sin(α₁/2) sin(α₂/2) cos((α₁+α₂)/2)

by subtracting the squared junction separation from one. Thus

    2λ+λ² ≤ −cos(θ+ψ) cos(θ+ψ−m−q)/(sin m sin q)
           ≤ (1−cos(m+q))/(2 sin m sin q).                       (5)

Here the second inequality is the cosine product identity. For m≥q the last ratio increases with m and decreases with q: the derivative in m has sign cos q−cos m. Interchange names if needed.

Suppose λ≥1/(1+D)>5/11. Then x,y>27p/22 since each is below one. Hence

    cos m=(2x−p/x)/(4 cos(α₁/2)) > −.236,

and the same for q, using cos(α₁/2)>√3/2. If p≥.2 the stronger bound >−.095 follows by x>27/110. In the first case p<.2 use m≥q≥π/3, sin m>.971 at the upper limiting m=acos(−.236), to bound (5) by

    1/2+(1+.236/2)/(√3·.971)<1.17,

whereas D<1.1 implies 2λ+λ²>1.17. For p≥.2 use the corresponding sine >.995 and

    1/2+(1+.095/2)/(√3·.995)<1.11 < 2(5/11)+(5/11)².

These decimals are rational bounds. This proves the strict separation and eliminates all the seam contacts of (4).

For a full jump use [2197 §3](../two-diameter-stars-no-unit-cut-2197/theorem.md). The opposite bases x,y have product p and the junction distance is

    g(x,y)=F(x)+F(y)−F(x−y),        F(x)=√(1−x²/4).

It is strictly decreasing in |x−y| at fixed product, and g≤1−p/4 by the quadratic term of the same negative-coefficient series (higher differences are positive). Also λ≤1/√3 by 2210 §4 (5)–(6).

## 4. Restored corners

Here we count **all** original cross pairs of the two pendant lists, including PV, outside the core score. A side with k>0 or l>0 is loaded, with associated seam PQ or UV. A selected load means that its seam junction is selected. The following rules allow either or both loads.

* On a loaded side at most two d-pairs to sites other than the pivot or opposite pendants are lost. On the K side these are K₁ with a P-unit partner, and K_k with a Q-unit partner. Indeed the immediate-neighbor comparison on the short diameter arc (§1) forces an adjacent higher value, hence the appropriate unit endpoint. As in 2217 §3 these unit rays lie in their core polygon angles, with the direction toward the deleted neighbor just beyond the direction toward the sibling and still in the original polygon angle. Distances to the neighbor and sibling therefore increase strictly together. This gives at most one tie per end, including possible active-unit partners. Reflect for N.
* With k=1 and J(PQ) selected only its pair to the sole extra K is possible, counted once, by extremality in both lists (or [2219, fan §1](../connected-four-edge-backbone-with-leaves-2219/fan.md)). In fact with **any** selected load, λ<.155. For a K at that seam write t=PQ and use the seam frame. Subtraction gives

      λ ≤ [1−J(PQ)K²]/p = QK·PK/[D(H₀+H₁)] < .155,

  since the product is maximal at the angular midpoint, at most t²/[2(1+√(1−t²/(4D²)))]≤1/[2(1+√3/2)], and H₀+H₁>√3. Thus in this branch also omit the seam contacts of (4) and omit opposing full-jump junction ties: d²>1−.155p>(1−p/4)².
* By (1), if v=0 the entire cross list pays at most one d-pair. If v=1, only the immediate successor of the switch in each loaded direction can tie. Call it an advance. Thus v plus the cross-pair cost is at most one plus the number of advances. When h=1 the sole possible advance is PV itself; require that it passed the core candidate tests. When h>1, PV is strictly below d.

For a side with exactly one added K, an advance has useful incompatibilities. Take the local notation in [2219, fan §2](../connected-four-edge-backbone-with-leaves-2219/fan.md) with

    U, M, B, N, P_local = U, Q, K, P, opposite innermost pendant.

The latter is the first N of our other block, or V. It has diameter to Q crossing UP, distance ≤1 to U and unit distance to K because the switch is unit. The angles are at most 2 asin(1/(2D)) by the sibling comparisons. Its distance to P would equal d for the advance. The selected-junction transfer there forbids this when J(PQ) is selected. Otherwise its missing-junction debit forbids **any isolate W with PW=1 and QW=d**, since KW≤d by §1. These are exactly the local hypotheses; no connected-tree theorem is being used. Reflect at the other load.

For a sole K with no selected PQ we also use the following tests separately for its two end restorations. If the P end restores and an isolate W with PW=1 ties Q, it must itself be the restoring site: all core P-units see Q and K within d (no J(PQ), PV<1), and their distances increase together. Thus WQ=WK=d. If the Q end restores, the analogous coincidence is W′Q=1, W′P=W′K=d.

For clarity, these coincidences force singles as in 2223 §5. In the first case the ray UW bisects UQ,UK by equality and acuteness. Write κ for K's parameter, ρ=UW≤1, θ=α−κ/2<ω. Then

    G(ρ)=0,     G(t)=t²−2Dt cos θ+p,     G(1)<0,     G(p)=pG(1)<0.

Hence ρ<p<.44, strictly below the bisected chord's distance from U, and W lies strictly inside UKQ. For W′ use θ=(α+κ)/2 and triangle UKP. For W, the only possible second support besides Q is R, which sees all three vertices within one; this is impossible by strict convexity. For W′ the only possibility besides P is A, also seeing U,K,P within one. Thus neither coincidence uses a junction.

There are further conflicts even with a single. W cannot tie R when RU<1 and RQ<1 because R then sees U,K,Q within d. W′ cannot tie A when AP<1 and AU<1 because A then sees U,K,P within d. Reflect for the other side, replacing (P,Q,K,U,R,A) with (V,U,N,Q,B,L), respectively: the additional tests are when both BQ,BU are below one or both LV,LQ are below one, respectively. Each uses strict containment in the triangle, not an assumed angular genericity.

## 5. The symmetric six-vertex test

Suppose a=6, e=4 and both pairs of opposing ordinary junctions are selected and at d. The two full jumps give the same g with the same product p. Thus their base pairs agree as unordered pairs. If QA=BP and VB=AU, the perpendicular bisector of AB exchanges Q with P and U with V, by QB=AP=BU=AV=1 and the polygon order. This is impossible since QU=D but PV<1. Therefore QA=AU and VB=BP; reflection across AB exchanges Q,U and P,V.

Put A=(0,0), B=(D,0), Q below the axis, so Q,U=(D−F(D),∓D/2). The A arc passes strictly through Z=(1,0) by the radial step to B. We have

    QZ²=UZ²=1−(D−1)(2F(D)−(D−1)) < d²

because 2F(D)−(D−1)>1.4 and δ≤p/√3 by the full-jump estimate. On this arc from J(AU) to J(QA) the distance to Q increases strictly and that to U decreases (the endpoints correspond to one unit distance each). In particular Q cannot tie J(AU), U cannot tie J(QA), and no single at A can tie both. The angular direction from A to J(AU) is negative, on the Q side of AB, by the core polygon angle and monotonicity.

Finally P,V lie at angles ∓ψ from A, with 0<ψ<π/6 by BP<1 and PV<1. Write Z′=J(BP). The ray AZ′ is acute to AB because BZ′=1<D, and makes angle acos(AZ′/2)≥π/3 with AP since PZ′=AP=1 and AZ′≤1. Thus its angle from AB is positive and exceeds π/6. The unit ray AV therefore lies strictly between the rays to J(AU) and Z′, all acute to AB. The cosine law gives

    VZ′ < J(AU)Z′ = d.

This last comparison uses only the reflected core, not symmetry of its isolates or of the inner leaves.

## 6. Exact integer bound

Run **python3 -IB verify.py** and compare with [replay.txt](replay.txt). The checker is part of the proof. It generates 1,599,426 masks including the selected-load flag, checking the admissible inner counts within them. All lists have been reduced analytically; no bound on their original lengths is assumed beyond (3) for the pruned counts.

* Vary all three core rows, all leg and junction subsets with r≥0, all (k,l) with 1≤k+l≤r+1, and all single counts 0,1,2 per support in cyclic order after compression. Junctions are labeled by their two consecutive supports in order and keyed by the first. The flag small means at least one selected load; skew means the one-unit-leg hypothesis of §3 on some jump. Full records jumps with both units and both junctions.
* The dictionary high includes all core unit and diameter pairs (prospective singles are filtered by the site mask). For each candidate, filt stores the two order-blocker masks after erasure in §2; both masks hitting present positions forbids the contact, with −1 an automatic hit to force first or last. Compute pa of core active pairs from mutual flanks and list tests, and pb of mixed candidates at each active pin from support flanks, list tests and junction controls if no supporting mate. For pc, the E pairs, apply list tests and controls both ways, including the allowed bounds for singles and the hinge junction exclusions in §2. Apply §3–4 seam and full-jump deletions where indicated.
* For mc cap each mixed list at two and reduce by one per pivot conflict (testing the first single) and full-jump paired flanks of §2 when both entries are counted in full. Function conflict verifies the charged pairs are disjoint and records their entries as paid. For ec cap each E degree at two, lowering to one if exactly two candidates survive but using both violates the common-support or split-single rule of §2. Halve and round down. Only if ec equals the whole pc count subtract one for a forbidden triangle as in §2.
* With z from §2, set

      C=|pa|+mc+ec+(1+z)r−(a+j+s′)
         −max(0,19−(a+j+s′+r+1)).

  The last term uses s−s′≥19−(a+j+s′+r+1) from original n and (3). Before charging the deleted active pairs, the budget has allowed (2+z)i for I and 2w for star pruning. Indeed subtracting n yields the term (1+z)i+w−h≤(1+z)r+v−2h because i+w≤r and i+w≤r+v−h. Remove PV from pa if present to charge all cross pairs together, and add one for v plus the possible non-advance cost. Thus the starting excess bound is C−[PV in pa]+1, with each loaded direction still to add its nonopposite restorations, any advance and the term −2 per inner pendant.
* For a load of size k≥2 add 3−2k (two restorations and one possible advance). For size one with selected junction add −1 (≤1 restoration and no advance). Otherwise apply the following size-one rule with local x,y the terminal and sibling (P,Q or V,U). A mixed entry at a pin is **free** if its list has size ≤2 and it is not in paid. Let d₁ indicate a free entry at y from an x-supported junction, or a free entry there from an x-single with a second free tie at the extra pin prohibited under the corresponding condition of §4. Let d₂ be the reverse test, and b indicate any free x-supported entry at y (direct in the code). Each positive d₁ or d₂ costs one in the joint bound for mixed pairs and its own end restoration: either the restoration is absent or at least one indicated entry must be absent. The witnesses use disjoint mixed entries, since the two kinds of singles have different supports, junction tests are only at the respective sibling pin, and the two loads have disjoint terminal/sibling pairs. Even if the extra pin is shared the entries are different.
  
  With no advance add −d₁−d₂ after the two possible restorations and −2 cancel. With an advance add 1−b−d₂ instead: §4's missing-junction debit replaces the first test; the reverse test is disjoint. The code's adv flag records eligibility, not realization: only an actual advance forces the loss of the direct entry. The code maximizes these two bounds, replacing 1 by 0 in the second when h=1 and PV did not pass the core test (an advance is then impossible, so this only relaxes the maximum). The total correction to C is at most three, hence masks with C<−3 can stop immediately.
* All resulting bounds on μ(d)−n are nonpositive except the **50** rows printed, each at +1. In each the code checks a=6, e=4, j=5, no selected load, and exactly the two ordinary opposite pairs constitute pc and are counted by ec. If either is absent we already save one. If both are realized use §5. The checker verifies no paired conflict has been paid and identifies, respectively, (1) both Q to J(AU) and U to J(QA), (2) the same A-single to Q and U, or (3) both P to J(VB) and V to J(BP), counted at uncapped pins. Each case loses at least one by §5. These particular entries are also disjoint from the restoration debits: at Q or U the tested entry here has no P or V support respectively; at P or V it has no Q or U support respectively. No A-single or ordinary junction entry at a star pin is used in this final test.

The bound is therefore μ(d)≤n at the original order throughout.
