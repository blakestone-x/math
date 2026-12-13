# A true diameter double star and a star with one occupied jump

Let the diameter graph of n≥19 distinct plane sites have exactly two nontrivial components:

* a double star with adjacent pivots, each having at least one pendant neighbor, **at least three pendants in all**;
* a star of t≥1 edges, possibly a single edge.

Allow arbitrary isolates. Normalize the three largest distinct distances to D>1>d and put p=D²−1, δ=1−d². Write μ for unordered multiplicity. A cut is a unit edge between isolates. Assume exactly one of the two opposed pairs of gaps between components has cuts, as specified below.

**Theorem.** If δ≤p and μ(1)>n, then μ(d)≤n. Thus D and d are both rare (multiplicity at most n). This does not include the bare four-vertex path in place of the double star, nor the case of no cuts.

We adapt the one-jump certificate [2210](../two-diameter-stars-one-occupied-jump-2210/theorem.md), the local hinge tests [2206](../two-components-hinge-star-both-jumps-2206/theorem.md), and pruning geometry [2217](../two-components-double-star-star-both-jumps-2217/theorem.md). None of their global theorems is applied to a different graph. All thresholds throughout are the **original** thresholds, whether or not d survives deletion.

## 1. Core and unit budget

As in [1960](../unit-cut-diameter-component-ledger-1960/theorem.md) and 2217 §1, the active sites (diameter endpoints) and cut endpoints are in strict convex position. Disjoint diameters cross; a cut crosses all diameters and all disjoint unit pairs. A diameter in the other component separates opposite color classes; cuts cannot split one class. In cyclic order the double-star blocks are

    P K₁ … K_k Q,          U N₁ … N_l V,

where P and the K's are pendant mates of U, and V and the N's are pendant mates of Q. This order follows by crossing of the two sets of pendant spokes. The star blocks intervene, one on each side. There are h=k+l≥1 inner pendants to delete. First delete w=max(0,t−2) nonextreme star leaves; by [2156 §1](../short-sibling-pruning-credit-2156/theorem.md) this costs no units and at most 2w d-pairs. The sibling bound there gives PQ,UV<1, and similarly the star seam if present. Now delete the h inner pendants. Call this last cost Δ in d-pairs and v in units.

Write the retained hinge as in 2217 §1:

    Q=(0,0), U=(D,0), P(a)=D(1−cos a,sin a), V(b)=D(cos b,sin b).

P=P(α), V=V(β); the K angles decrease strictly from α toward 0, the N angles increase strictly from 0 toward β. The same three-direction bound of 2206 §1 gives D<6/5: among PU,QV and a star diameter, cross legs are ≤1 except UQ. Hence α,β<ω=acos(D/2)<π/3 by D√(2−D)>1. For 0<a≤α, 0<b≤β,

    P(a)V(b)²=D²−2xy cos((a+b)/2),    x=2D sin(a/2),  y=2D sin(b/2).    (1)

It decreases strictly in either angle (a+b/2 and b+a/2 are less than π/2). Thus only the innermost pair, the switch of the two pendant lists, can be unit. This switch is lost, if unit; PV<1, and PV=d is possible only when h=v=1. For any K and site W other than U or the opposite pendants, PW,QW≤1. On the short diameter arc PQ centered at U, squared distance to W is strictly convex in angle: every intermediate ray is acute to UW by the endpoint diameter bounds. Thus KW<1; reflect for N. This proves v∈{0,1}, with no change to the isolates, their active supports or cuts.

Let H be the retained strict polygon of active sites and cut endpoints. Interchanging the hinge ends and reversing the order together if necessary puts the cuts at the following jump. The hinge diameters are PU,QU,QV.

    row    H order                       star diameters     L   R
     0     P Q [X] A   U V [Y] B             AB             A   B
     1     P Q [X] A   U V [Y] B F           AB,AF          A   F
     2     P Q [X] A C U V [Y] B             AB,BC          C   B

Here X,Y are nonempty forward lists; write subscripts f,e for first,last. The occupied jump has closed lists Q,X,A and V,Y,B. The vacant sides are LU,RP, the vacant legs LP,RU. Call PQ,UV and BF or AC if present the seams. By 1960 the cut cells in X by Y run from first-first to last-last by steps (1,0),(0,1),(1,1); with c cut endpoints and ℓ simultaneous steps there are c−1−ℓ cuts. The only possible active-cut units are the arms

    Q Y_f,   A Y_e,   V X_f,   B X_e

in this order, numbered 0 through 3; let f be the number missing when used as a count. The only active units of the core are among LP,RU; let e be their number. Indeed a unit in active order must flank the mate block at both ends (the diameter scan of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md)), the occupied legs QB,VA are excluded by the cut, PV<1 and seams are subunit. The four sides of Q,A,V,B are subunit, so the midpoint identity gives

    2D²≤4d²,      p+2δ≤1,      D²<1+d².                               (2)

All H sides are subunit.

Outside H, a retained site either has no unit partner (class I, size i) or has active supports only (class E). In the intersection K* of the unit disks at retained actives, each defining circle contributes a positive arc, consecutive in active order, with no triple junction, by 2206 §2. To specify the hypotheses: at any seam TS with pivot O use the frame

    T=(−x/2,0), S=(x/2,0), O=(0,H₁), J(TS)=(0,H₀),
    H₁=√(D²−x²/4), H₀=√(1−x²/4), x=TS.

A point within one of T,S has height ≤H₀, hence is strictly closer to J(TS) than to O. The possible extra mate V of Q at the PQ seam and P of U at the UV seam are covered by the inequalities VJ(PQ)<UV and PJ(UV)<PQ of 2206 (3), which use only D<6/5, PV≤1 and PQ,UV<1. Thus seam junctions are strict at all remaining centers and also see all isolates within one. The remaining centers have positive arcs by strict radial unit steps toward terminal mates, as there. This establishes unit visibility in the retained configuration and against K* for all active vertices. Short clipping arcs and rotation of the exposing normals give the stated order. A cut partner gives unit visibility at each cut vertex.

Thus E has s singles and j selected junctions; junctions are allowed only at seams and vacant sides, since both supports must be on the same side of any cut. With a retained active count a=6 or 7 we have

    n=a+c+s+j+i+h+w,          μ(1)=e+v+c−1−ℓ+4−f+s+2j,
    i+w+h+ℓ ≤ r+v,           r=e−(a−2−j)−f.                            (3)

In particular r≥0, i+w≤r and h≤3. The core order n′=n−h−w need not be ≥19.

## 2. Local rules for arbitrary lists

Here are the specific local transfers from 2210. Call ≥1 high. H targets at d must immediately flank the pin's high block in H: mates and extensions for an active, a unit interval with possible arms for a cut endpoint, or active supports for E. Use 1899 with (2) and the visibility above. For an exterior E pin, the ordered far-chain argument in 2210 §2 applies unchanged: a point of E in the closed exterior of any H side is strictly closer to each end than the side length. For seams or consecutive cut sites sharing a witness use the common equidistant witness; at LU,RP use the opposite mates; at an active-cut side or a simultaneous step use the opposite pair in the strip, as in [1963 (1)](../matching-junction-locality-1963/theorem.md). These witnesses belong to H, see the tested point within one, and the non-common witnesses are within one of each other and of the opposite ends. The tests also put E unit rays inside the H angle at their support. On the active polygon alone the analogous claim holds for K*.

At an active W, order unit positions from its H successor ray toward its predecessor ray:

1. extension immediately preceding its mate block, if unit;
2. selected junction with the predecessor;
3. W-singles in order;
4. selected junction with the successor;
5. unit extension immediately following its mates.

As in 2210 §2, predecessor distance strictly decreases and successor distance strictly increases through this angle. An active extension at the first end sees the predecessor at D, a cut extension there sees it at one against subunit E distances; reflect for the other end. Unselected junctions at active-active sides are still bounds by the active polygon comparison. For a proposed d-pair, in every list containing one end erase all entries high to the other end. The candidate must be first or last among survivors, since the d-disk clips the unit circle to a short arc. Require first for a predecessor target, last for a successor. In particular retain at most two singles (the extremes) per support: intermediate ones cannot have d-pairs to H or E because all singles at that support survive for any partner other than the support. Denote retained count by s′.

At any pin the number of d-targets in E is ≤2 by [1908](../golden-ratio-middle-contact-1908/theorem.md) and (2): all their unit witnesses see all E sites within one. Use the following further tests of 2210 §3.

* A seam junction is controlled by its pivot; a vacant junction by the two opposite active endpoints if e≥1. To tie a site within one of both supports at d, some controller must be high to that site. For a seam this was proved above. For a vacant side use 2210 (3), whose hypotheses are the two opposite diameters and a unit leg, the polygon angle order and the diameter bound for the tested site. In testing an E single against another E site at least one bounding position must see that target beyond d. Present arms and selected junctions cannot do so. For an unselected junction require no control or a controller supporting the target. A missing arm leaves that side unrestricted.
* An E pin tying two E targets both supported by W with pin-to-W subunit must have all its supports among the mates of W. Indeed its ray at W bisects the two rays (acute to a common mate); the intermediate circle point belongs to K*. Strict convexity on the segment to this point from W excludes every nonmate support.
* Pairs touching I cost at most 2i+[rf>0]. If i>0, (3) gives e≥1 and at most one omitted junction or missing arm altogether, so each active has at least one inactive unit witness from its incident sides. Cut endpoints have cut partners. The angular test of 1908 therefore pays two H ties per I pin. Every virtual or selected junction is strictly within d by control. Thus only a missing arm permits an E contact, with i=f=1, at most one by short-arc interpolation from the other bound. If i=2, every side has an actual common unit witness among isolates: arm end, junction or common cut partner since ℓ=0. The unit-disk intersection at H is contained in each I pin's d-disk by the two bounding witnesses on each boundary arc, exactly as in 2210 §3 (closed-exterior comparisons above involve only H witnesses). Another I point is interior, excluding I–I ties.

Internal H pairs between Q,X,A and V,Y,B cost at most

    c−1+f+τ,          τ=[c=2 and f=0].                                 (4)

Indeed the proof of 2210 §5 uses just the two flank tests. A nonunit cut cell at d is a turn or a bridge corner across a simultaneous step. Beyond missing arms at most one extra end charge occurs at either end: at the first, QY₂ requires X₁Y₂ unit, VX₂ requires X₂Y₁ unit. A run of t cells has at most max(0,t−2) turns; a singleton run cannot give such an extra end charge. With g runs, counting also ≤2(g−1) bridges, this gives at most c−1 beyond missing arms for c>2 (sum the turns and two outer end allowances, using one extra for each internal singleton in place of its negative t−2). A leg at d needs both lists singleton and its two passing arms by mutual flanks. For c=2 the last unit τ is necessary only if both legs equal d, called saturation.

## 3. Additional exclusions

Put J=J(PQ), J′=J(UV). On the Q unit arc use X(θ)=(cos θ,sin θ), on the U arc Z(φ)=(D−cos φ,sin φ), distinct notation from the cut lists. By 2206 §2,

    J=X(θ₀), 0<θ₀=asin(PQ/2)−α/2<β/2,    J′=Z(φ₀), 0<φ₀<α/2.

The Q arc ranges from θ₀ toward its other endpoint at J(QA), passing strictly through β and ending no later than ω; reflect for U at J(LU).

**Hinge E contacts.** J can tie in E only to a U-position by control. On the latter arc distance to J increases strictly with |φ−α/2| since UJ is the bisector ray. If UR=1 the R ray is beyond UP in order from UQ, whereas every U position in E is strictly before R by the list order. Thus R is strictly farther from J than any of them (φ₀>0), and RJ≤d since J is in E with supports P,Q. Likewise if J(LU) is selected, its ray beyond UP excludes all other U-positions, since it too sees J within d. For J′ the same exclusion with QY_f=1 uses Y_f beyond QV.

A Q-single cannot tie both a U-single and a V-single. The bisector position X(β/2) is strictly within d of either single by the bisector formula of 2206 §5: the single sees Q within d, U,V within one with at least one subunit, and δ≤p. A V-single sees J strictly within d by comparison to U. A U-single sees J(QA) strictly within d by the disjoint-support comparison of 2206 §2: U lies outside Q,A,V,B. Hence the V tie requires θ>β/2 and the U tie θ<β/2. Reflect for a U-single: the remote ordinary endpoint J(LU) uses L,U,R,P disjoint from Q. The cited endpoint comparison uses only the active polygon: the opposite ordinary gap is an active side, and when the virtual junction inserts outside that side, its endpoint distances are strictly smaller than the side by 1963 (1). The visibility and side comparisons on that augmented polygon in 2206 §2 use cross legs ≤1, allowing either vacant leg unit; they need no cuts in the vacant gap.

Two Q singles tying J′ have rays symmetric about β/2, thus angular spread strictly below β since θ₀>0. Their mutual distance is then below UV/D<d. Reflect at U. Thus the three edges of either such triangle cannot all be taken.

**Mixed conflicts.** The following rules cost one when both indicated mixed candidates are counted in full.

* For the star pivot of degree two, exclude a single tying both H neighbors if each neighbor sees the pivot within d and the leaves within one, at least one leaf subunit. This is 2210 §4's pivot test, using the bisector comparison above and opposite monotonicity at the two neighboring rays.
* If e=2 and both vacant junctions are selected, use 2210 §4's paired flanks on consecutive T,S,W (either direction), TS vacant, SW a seam with pivot O. Require TO=1, TW≤d, and J(SW) selected. Then TJ(SW)=WJ(TS)=d is impossible. This argument uses only the two opposing equal legs at one, both selected vacant junctions (hence δ/p≤1/√3), the specified local frame and (2), not uniqueness of the mate at W.
* If e=0 and both vacant legs are d, all possible junctions are selected by (3). Then δ/p≤1/(2√3−1)<.406 by 2210 §4 (5)–(6) with both legs d, so no E tie to a seam junction. In fact if a site T sees both seam supports within one, sees the pivot at one and ties the junction at d, the same seam-frame calculation gives

      δ/p ≥ 1/(1+D) > .414.                                    (5)

  This uses only the three stated bounds: for C the cosine at the pivot between T and the junction, averaging the squared support distances gives 2H₁ C≥D², and δ/p=(2C−(H₁−H₀))/(H₁+H₀). The lower bound follows by H₁−D H₀=p x²/[4(H₁+D H₀)]. No absent unit leg is presumed to be d.

**A PV conflict.** With J,J′ selected and PV=d, a Q-single W cannot tie both P and X_f at d, nor can a U-single tie both V and L. Here is the check of 2206 §6's local argument without a central-list assumption. Write W=X(θ) and x=PQ. Since PX(β)<d by strict interpolation on QV (PQ≤d, PV=d), strict decrease gives θ₀<θ<β when PW=d. Subtraction gives

    sin(β+α/2)−sin(θ+α/2)=(D−1)(D+1−x²−δ)/(2Dx).

Since D+1>2x²+δ, the mean-value theorem gives β−θ>(D−1)x/(2D√(1−x²/4))≥θ₀. Thus WJ′<JJ′≤d by the bisector. Put T=X_f; T sees P,Q,U within d by the arm table. If VT≤d too, both radial unit steps on QU,QV are strictly within d of T, so WT<d by interpolation. Otherwise VT=1. At V the rays VP,VQ,VJ′,VT occur in this order: VT sees U within one at its endpoint, clipping the ray beyond VJ′ as in 2206 §6, and VQ separates VP from the X_f ray in the polygon. VW is on the J′ side of VQ since θ<β. All these rays are acute to VQ; with ρ=VW<1,

    cos ∠PVT ≥ 1/(2d) > ρ/(2d) = cos ∠PVW.

Thus VW lies beyond VT, and WT≤WJ′<d. Reflect for the other assertion with L in place of X_f: L sees V,U,Q within d by the table, and if LP=1 its ray at P is beyond PU on the side opposite PV, clipped by Q's disk. In both cases the order uses actual core vertices.

**Saturation.** When (4) needs τ, none of the following mixed contacts can occur:

    J′ to Y,        J(BF) to Y,        J(AC) to X

where each cut list is a singleton and the relevant seam must be selected. These are precisely the adjacent terminal cases of [2200 §4](../two-diameter-stars-both-jumps-2200/theorem.md) and 2206 §5. To specify the local hypotheses, in notation (terminal, pivot, sibling, adjacent cut, opposite cut) the tuples are (V,Q,U,Y,X), (B,A,F,Y,X), (A,B,C,X,Y). The adjacent cut sees the pivot at one; the opposite cut sees the terminal at one and the sibling within d by the arm table; the cuts are at one. The facing active bases QA,VB are subunit and both legs d. Thus the trapezoid calculation gives δ>√3 p/2 and D<1.17 by (2); the seam height and turn contradiction of 2206 §5 excludes the displayed ties even at the nonterminal sibling U. It does not use any cut in the other gap.

## 4. Restorations

We need an upper bound on the correction

    B = Δ+v−2h.                                                  (6)

The following cases are geometric, before running the finite certificate.

For sites other than U and the opposed pendants, the strict convexity on the diameter arc of §1 forces any lost K d-pair to be at the P end K₁ with partner a P-unit, or at the Q end K_k with partner a Q-unit. Indeed at least one immediately neighboring position must be farther, and interior positions are subunit. Each end costs at most one. As in 2217 §3 the P-unit rays lie in the **core** polygon angle from PQ toward PR; this includes any active-leg unit by polygon order. PK₁ lies just before PQ inside the original polygon angle, so distances on those rays to K₁ and to Q increase strictly together. At Q reflect, using the ray to P and the cut side toward X_f. In these comparisons the relevant units are retained: the switch is excluded and the star has already been pruned. Reflect for the opposite block. If k=1 and J is selected, J is simultaneously extremal at both ends (QJ=PJ=1). Then JK₁≤d implies that the **only** possible such restoration is JK₁ itself, once. Similarly with J′.

Between opposite pendant lists, (1) allows at most one lost d-pair if v=0, and at most one adjacent to the switch in each nonempty extra direction if v=1. Hence:

* h=1: the opposite cost is at most 1−v. Thus B≤0 except possibly when the corresponding seam is omitted and **both** end restorations occur, giving B≤1.
* h=2 on one side: B≤0. For h=3 we have v=1, all junctions selected, by (3); even with a split the nonopposite cost is ≤3 and the opposite cost ≤2, again B≤0.
* h=2 on opposite sides: at most one junction is omitted. If both hinge seams are selected, v=0 gives B≤0 directly; for v=1 use the shorter-side test in 2217 §4. Namely with K=K₁, N=N₁, z=QK≤UN (interchange sides if necessary), KN=1 implies z²≤D²−D<.24. If PN=d then δ/p>(PK/z)/4 by (1), whereas JK=d gives δ/p=(PK/z)z²/[D(H₀+H₁)]<(PK/z)/4. This uses α,β<π/3 and D<6/5, includes equality of the inner chords, and needs no cuts. Thus the two end-seam pairs and both opposite flanks cannot all tie, giving B≤0.
* For h=2 on opposite sides with one hinge seam omitted, (3) gives v=1, e=2, j=a−3, f=0. Unless the **selected** seam restores its own d-pair, B≤1, and positive B again requires both end restorations on the omitted side. If the selected seam does restore, allow B≤2 and use the special calculation below.

**Special calculation.** For JK=d, the seam-frame subtraction gives δ/p=QK·PK/[D(H₀+H₁)]. At fixed x=PQ the product maximizes at the angular midpoint by the sine product formula, hence

    QK·PK ≤ x²/[2(1+√(1−x²/(4D²)))] ≤ 1/[2(1+√3/2)].

Thus δ/p<.155 since H₀+H₁>√3. Reflect for J′. In this case PV<d, saturation is impossible, and every core E–E or H–E candidate involving a seam junction as E endpoint may be omitted. Indeed E targets see the supports within one; the possible H targets flanking each seam do too, and none is a mate of the pivot (for PQ use R,X_f; for UV use L,Y_f; for BF use Y_e,P; for AC use X_e,U). Hence control and (5) exclude them.

## 5. Two restorations with a missing seam

Outside the special calculation a possible positive B requires a side with one extra leaf K and no selected J, with both P-unit and Q-unit restorations; or the reflected situation for N. We record constraints for **full use** of this allowance. A retained P-unit tying Q at d must be the same site as the P-unit restoring a K tie. Indeed all retained P-units see Q and K within d (no J, no PV unit), and both distances increase strictly together on the rays above. The reflected statement holds for a Q-unit tying P, among Q-units other than the excluded opposite pendants (which are mates, not units).

Consider the first coincidence, PW=1, WQ=WK=d. Write K=P(κ). The internal bisector from U gives angle κ/2 from UQ, since UW is acute to UQ. Here ρ=UW≤1: only P,Q are retained diameter mates of U, and W is neither. With φ=α−κ/2<ω,

    G(ρ)=0,     G(t)=t²−2Dt cos φ+p,    G(1)<0,    G(p)=pG(1)<0.

Thus ρ<p<.44, so W is strictly inside triangle UKQ (base at distance D cos(κ/2)>√3/2). It cannot be active or a cut endpoint by strict exposure, and it is a P-single: by the consecutive-support table its only possible second support besides Q is R, which sees U,K,Q within one, impossible by strict convexity. Similarly a Q-unit W′ with W′P=W′K=d lies inside UKP, with φ′=(α+κ)/2 and bisector direction (α+κ)/2 from UQ; a second support other than P is impossible by the table. Reflect in the other block.

It follows that the two restorations are incompatible with any one of these additional demands:

* a selected junction supported by P tying Q, or one supported by Q tying P;
* the same Q-single tying P and X_f: X_f sees U,K,P within d, hence W′ strictly within d;
* when RU<1, the same P-single tying Q and R: R sees U,K,Q within d.

Reflect to interchange P,Q,K with V,U,N and X_f,R with L,Y_f respectively. In particular L sees Q,N,V within d, and if QY_f<1 then Y_f sees Q,N,U within d. Subunit distances to the deleted sites in these tests follow from §1.

**Midpoint obstruction.** Suppose h=v=1, PV=d, and both coincident singles above are required along with the two restorations. Then KV=1. Subtracting squares on the U circle,

    δ=(ρ/D) PQ·PK=(ρ′/D) PQ·QK,                            (7)

where ρ′=UW′. As κ increases from 0 to α, PK and φ decrease, hence ρ·PK strictly decreases:

    ρ=p/(D cos φ+√(D² cos²φ−p)).

Conversely ρ′·QK strictly increases by reflection; equality holds only at κ=α/2. Now φ=3α/4 and PK=PQ/[2cos(α/4)]<2sin(π/12). Hence

    δ/p=PQ·PK/[D(2D cos(3α/4)−ρ)] < √2 sin(π/12),

since D(√2D−p)≥√2 by p(√2−D)≥0. But subtracting (1) between PV and KV gives

    δ/p=cos(3α/4+β/2)/cos(α/4+β/2) > √2 sin(π/12).

Indeed this ratio equals cos(α/2)−tan(α/4+β/2)sin(α/2); it decreases in both angles and at α=β=π/3 equals cos(5π/12)/cos(π/4). This is the desired contradiction.

## 6. Certificate and coverage

Run **python3 -IB verify.py** (no optimization flags) and compare to [replay.txt](replay.txt). The integer checker is part of the proof. It prices upper bounds, not presumed realizations. We spell out the exhaustive reduction.

1. For each table row vary every arm, vacant-leg and selected-junction mask with r≥0. A junction is labeled by its two supports in order, keyed by the first. Compress each cut list to first and last, identical or distinct. When both have distinct ends, vary neither, first-last, or last-first extra unit corner; both cannot occur by staircase order. Otherwise all retained corner statuses are forced. Every retained H high block still contains a retained vertex, by the end cells and mates. An omitted interior cut vertex has no external H pair at d: its unit block is inside the opposite list without arms so both flanks are internal. It cannot flank any E support block. Deletion cannot destroy a surviving immediate flank and does not change any active's H neighbors. Internal pairs are always paid separately by (4), at the **actual** c. This covers arbitrary cut paths including simultaneous steps. Vary 0,1,2 retained singles at each support, as justified in §2; deleting intermediate ones can only weaken the erasure tests. Codes are in active order.

2. The function filt records the tests on both ends of a pair: blockers before and after, omitting high partners. Both masks hitting selected entries excludes the pair. A forced first or last uses −1 for an automatic hit on the other side. The lists pa count external H pairs by mutual flanks and erasures. Lists pb at H pins give mixed candidates by flanks of each support block and erasures, using control for junctions when the pin has no mate among the supports. The pc pairs in E use erasures, controls and single-bound tests in both directions, plus the hinge junction exclusions of §3. The flag small implements only §4's special calculation, deleting PV, the indicated seam entries and τ.

3. For mc cap each mixed list at two. For the star-pivot test (first single only) and paired flanks of §3, subtract one for the two incompatible candidates if both counted in full, that is, each list has size ≤2. The function conflict asserts their disjointness and records both as paid. For ec cap each E degree at two, lowering to one if the degree is exactly two and the common-support test of §2 or split-single test of §3 excludes simultaneous use. Halve and round down. Only if ec is still the whole pc count subtract one for a forbidden hinge triangle if present.

4. Form the score before final reductions

       C = |pa|+mc+ec+r+[rf>0]+τ+f−(a+j+s′+1).

   Then μ(d)−n≤C+B: add Δ+2w, the I count of §2 and the internal count (4), subtract n, and use i+w≤r+v−h. The slack includes s−s′. When c=2 subtract also max(0,19−(a+j+s′+2+r+1)), at most s−s′ by (3) and **original** n≥19. No population saving is used when either cut list has distinct ends.

5. Use the following further reductions of C.
   * If e=0 with both vacant legs in pa and ec greater than the number of pc pairs avoiding seam junctions, subtract one: either a leg is not realized or §3 excludes the seam contacts.
   * With both hinge junctions selected and PV in pa, subtract one for §3's PV conflict if the script finds one of its conflicting mixed pairs counted in full and not paid: either PV is absent or a mixed candidate must be omitted.
   * With τ=1 subtract one if any saturation-forbidden mixed candidate is counted in full and not paid. Either (4) saves one or the candidate is impossible. This uses only a seam-to-cut entry, disjoint from the previous single entries. In particular the explicit check in the script for row 1, sole unit leg FU, selected FP,PQ,UV,BF, all arms, singleton cut lists and code (0,1,2,1,0,0,1) has score +1 before this reduction, 0 after. The immutable Y list is exactly ('y',); its mixed candidates are UV and BF, with UV unspent. Thus §3 applies to the actual Y-side slot, not a placeholder.

   These debits are disjoint: the first uses the vacant legs and E budget, the second PV and hinge singles, the last the internal allowance and a seam at a cut pin. None of these specific mixed entries has been used by conflict.

The ordinary scan verifies C≤0 on 2,003,292 masks. The separate small scan for opposite extras and a restored selected junction in the one-omitted case tests 61,236 masks with e=2, f=0 and just one missing hinge junction, giving C≤−2, enough even at B=2.

Otherwise only C=0 and B=1 need attention. As proved in §4, a side with an omitted hinge junction must then restore **both** end contacts at its sole extra. To exceed n, all unspent candidates counted in full at the pins tested in §5 must also be realized, or the score saves one. Indeed the paired/pivot reductions explicitly mark both their entries paid; the PV reduction needs both hinge junctions, e=0 permits no missing seam, and the saturation debit uses neither the singles tested here nor a junction at an active pin. Thus crosses tests the first additional demand of §5 and shock tests the other two, requiring the same single and two unspent, uncapped entries. Variables overP and overV allow the respective omitted side only when none of those contradictions is available.

Exactly 41 masks remain, printed in full. All have only the P side eligible, row 0, both vacant legs unit, J′ selected but J absent, one missing arm and r=0. Thus h=v=1 by (3). The script checks PV in pa and both unspent, uncapped mixed single demands at Q and P. No prior debit used PV in these rows. Hence to exceed n requires PV=d and both coincidences of (7), ruled out by the midpoint obstruction. This proves μ(d)≤n.
