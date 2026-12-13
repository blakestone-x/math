# A bare diameter hinge and a star with one occupied jump

Suppose n≥19 distinct planar points have as their entire diameter graph the path P–U–Q–V, a disjoint star of t≥1 edges, and arbitrary isolates. Normalize the three largest distinct lengths to D>1>d. A cut is a unit pair between isolates. Assume exactly one of the two opposed pairs of gaps between components has cuts (§1). Put p=D²−1 and δ=1−d², and let μ count unordered pairs at a length.

**Theorem.** If δ≤p and μ(1)>n then μ(d)≤n.

Thus the diameter and at least one more length are rare (multiplicity at most n) in this low-deficit branch. This is a computer-assisted result. No vacant-only or arbitrary-forest conclusion is intended.

We adapt the one-jump analysis [2210](../two-diameter-stars-one-occupied-jump-2210/theorem.md) and the two-occupied-jump hinge [2206](../two-components-hinge-star-both-jumps-2206/theorem.md). We use their local arguments with the hypotheses checked below, not their global statements. The two final geometric exclusions are proved in [linked.md](linked.md); the finite reduction and the exact checker are in §5 and [verify.py](verify.py).

## 1. Orders, labels and counts

Keep only the extreme leaves if t>2, putting u=max(0,t−2). By [2156 §1](../short-sibling-pruning-credit-2156/theorem.md) the cost is zero units and at most 2u original d-pairs. We keep the original thresholds, even if d disappears. The cut graph is unchanged. All diameter mates at any one pivot have mutual distances <1 by the separation in that section, using the other component.

Write a=6 or 7 for the number of retained diameter endpoints (actives), H for the strict polygon of actives and cut sites. By [1960](../unit-cut-diameter-component-ledger-1960/theorem.md), disjoint diameters cross, a cut crosses all diameters and all disjoint units, and cuts occupy opposing gaps of the diameter-component jumps. The hinge blocks are P Q and U V by crossing; a star block is either the pivot or all its retained leaves. Reversing the order and interchanging hinge ends together if necessary, the orders are:

    row     H                         star diameters   L   R
     0      P Q [X] A   U V [Y] B         AB           A   B
     1      P Q [X] A   U V [Y] B F       AB, AF       A   F
     2      P Q [X] A C U V [Y] B         AB, BC       C   B

The lists X,Y of cut sites are nonempty; use subscripts f,e for first and last, possibly identical. The occupied jump has closed lists Q,X,A and V,Y,B, the vacant jump has sides LU and RP and legs LP and RU. Call PQ, UV and AC or BF when present the seams. Use J(TS) for the unit junction at consecutive active centers T,S, as specified in §2, with J=J(PQ), J′=J(UV).

The unit cells in X by Y run from first-first to last-last with steps (1,0),(0,1),(1,1). With c cut endpoints and ℓ simultaneous steps there are c−1−ℓ cuts. The only possible active-cut units are the arms

    Q Y_f,  V X_f,  A Y_e,  B X_e.

Indeed each arm must cross all disjoint cuts and each disjoint diameter unless the two cross diagonals are diameters, impossible at a cut endpoint. This gives the four extremal positions as in 1960. Write f for the number of missing arms when used as a count. On actives a unit must immediately flank the mate block at both ends by the diameter scan of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md). The two occupied legs QB,VA cannot be unit by crossing with a cut. Thus only PV and the two vacant legs can be unit. Write v=[PV=1], e=[LP=1]+[RU=1]. Every H side is subunit by these unit and diameter lists.

The three directions PU,QV and a star diameter give D<6/5 by 2206 §1: exchanging heads of two consistently oriented vectors yields sum at most two between components and D+1 within the hinge. All four sides of the quadrilateral Q,A,V,B are subunit, so the midpoint identity gives

    2D²≤4d²,      p+2δ≤1,      D²<1+d².                        (1)

Let E be the remaining unit-supported isolates, whose supports are therefore active. Write I for sites with no diameter or unit, i=|I|. By §2, E has s singly supported sites and j selected junctions, the latter among the a−2 seams and vacant sides. Indeed a junction's two supports must be on the same side of every cut, by unit crossing. We have

    n=a+c+s+j+i+u,      μ(1)=e+v+c−1−ℓ+4−f+s+2j,
    i+u+ℓ ≤ r := e+v−(a−2−j)−f ≤ 3.                          (2)

The last bound uses μ(1)>n. All incidences priced below concern the retained configuration unless the loss for u is explicitly restored.

## 2. Visibility and ordered contacts

Here are the local transfers used in the checker. Call a pair high if its length is D or one.

* Write K for the intersection of the active unit disks. The geometry of 2206 §2 gives positive connected boundary arcs in active cyclic order, with no triple tight point. In detail, for seam TS of length x with pivot O put T,S=(∓x/2,0), O=(0,H₁), J(TS)=(0,H₀), where H₁=√(D²−x²/4), H₀=√(1−x²/4). Points within one of T,S have height ≤H₀, hence are strictly closer to the junction than to O. The possible exceptional mate satisfies VJ<UV or PJ′<PQ by 2206 (3), which uses only D<6/5, PV≤1 and the two subunit seams. Every seam intersection so chosen is strict at all other actives and sees all isolates within one. At remaining centers use a unit step toward a terminal mate as in 2206. Clipping by short arcs and rotating the outward normals gives connected arcs in order: their negatives strictly expose the centers, and a middle normal at a triple point would preclude a positive arc. This proves the assertions about E. It also gives unit-scale visibility at each active in the retained set; a cut partner gives it at every cut endpoint.
* An E or I site on the closed exterior of an H side is strictly closer to each endpoint than that side length. As in 2210 §2, for seams or consecutive cut sites sharing a partner use the common equidistant inner witness at distance ≥1. Otherwise use [1963 comparison (1)](../matching-junction-locality-1963/theorem.md): opposite diameter mates on a vacant side, the facing mate and opposite cut partner on an active-cut side, and the two opposite partners across a simultaneous step. These witnesses are within one of each other, of the opposite ends and of the tested site, and at least one from their own ends. The analogous statement for K on the active polygon uses the opposite diameter mates on both ordinary gaps of either jump. In particular the unit rays of E at a support are in the open polygon angle.
* At a pin in H the H targets at high lengths form a consecutive block (mates and extensions, or a cut interval and possible arms); at an E pin they form the support block. Any H target at d must immediately flank this block, by 1899 and (1), starting at a diameter for an active and a unit otherwise. For an exterior E pin the near chain, including tangent sides, loses its vertices as targets ≥d by the preceding exterior test, leaving the angularly ordered far chain as in 2210 §2. Apply the flank test both ways to H pairs.
* For each active W order its unit positions from its H successor toward its predecessor inside the polygon angle. The order is the extension before the mate block, the selected predecessor junction, the W-singles, the selected successor junction, then the extension following the mate block, omitting absent entries. Distances to the predecessor strictly decrease and those to the successor strictly increase there. A preceding active extension sees the predecessor at D and a preceding cut extension sees it at one, against subunit distances of E to a cut site. Reverse for the other end. These checks use just the displayed table; unselected junctions at active sides still bound the singles in the active polygon angle.
* To test a d-pair, in every list containing one end erase all entries high to the other. The candidate is first or last among survivors by short-arc interpolation: a d-disk clips a unit circle to a short arc with strict intermediate points. If the other end is the predecessor it must be first, for successor last. In particular only the first and last singles per support can contribute d-pairs to H or E: all singles at that support survive for any partner other than the support. Let s′ count them, counting a singleton once.

For a seam give its junction the pivot as controller. For a vacant side give its junction the two opposite endpoints as controllers if e≥1, otherwise leave it uncontrolled. For any actual site T distinct from and within one of the two supports the junction is strictly closer to T than the maximum of the controller distances, when controlled. This is the seam comparison or 2210 (3): in the latter use the two opposing diameters, one unit leg, the active polygon order and the diameter bound on T. Thus for a junction to tie an H or E target at d, if neither support is at diameter from the target some controller must be high to it. An E-single tying an E target also needs a bounding position farther than d. A present arm and a selected junction cannot provide this. A missing arm is unrestricted; an unselected junction must be uncontrolled or have a controller supporting the target.

A final angular restriction on E pairs: when RU=1 no E contact at d uses J; when QY_f=1 none uses J′. To see the first, such a target must be supported by U. Its ray at U is between the positive initial angle of J′ and the ray to R, measuring from UQ toward UP (2206 (3)). The R ray is beyond UP by polygon order, and every E position is strictly before R by the unit order. Therefore R has strictly greater angular distance from the bisector UJ and hence greater J-distance, impossible since RJ≤d. Reflect for the second, using Y_f beyond QV.

## 3. Paying the unsupported sites and the occupied strip

Let b₀ be zero if r=0, and otherwise the number of actives with no inactive unit witness. This number is unchanged by retaining just the extreme singles. Each active has two incident sides, each offering such a witness by a selected junction or a present arm. Thus b₀>0 requires at least two omissions among junctions and arms and then r=1. Every I pin sees at most two H targets with inactive unit witnesses at d by the middle-contact theorem [1908](../golden-ratio-middle-contact-1908/theorem.md): D/d≤√2 and no inactive witness can have a diameter to another target. Hence all I–H costs are ≤2i+b₀.

For internal H pairs (between Q,X,A and V,Y,B) use 2210 §5. Excluding the missing arms themselves the cost is ≤c−1 unless c=2 and f=0. In fact a nonunit cut cell at d must be a turn or a bridge corner across a simultaneous step. A run of t cells has ≤max(0,t−2) turns, each bridge costs ≤2 and the outer runs allow at most one further active-to-cut charge at either end, none at a singleton run at that end. Summing gives ≤c−1 for c>2. A d-leg requires two singleton lists and both passing arms by mutual flanks. For c=2, f>0 only one leg can qualify. For c=2, f=0 instead count both legs separately as candidate edges, leaving zero internal allowance. Thus writing τ=[c=2 and f=0], the allowance excluding missing arms and the two separately tested legs when τ=1 is c−1−τ.

We show the f missing-arm charges suffice together with ℓ to pay both actual d-arms and all I–E and I–I ties. It is enough to consider i>0, so at most two omissions or simultaneous steps altogether by (2).

Any target T in E or I tied at d to Y in I is strictly exposed by the d-disk at Y, hence inserts outside an H side, uniquely since H remains strict. Suppose the side has an inner common equidistant witness O at radius l≥1 with OY≤d and OT≤1. Taking O as origin and A₀,B₀ for the ends, insertion gives T=λA₀+νB₀ with λ,ν>0 and λ+ν>1 by diagonal crossing. Then

    2Y·A₀, 2Y·B₀ ≥ |Y|²+l²−d²,
    YT² < OT²−l²+d² ≤ d²,

a contradiction. This protects seams (their pivots), present arm sides (opposite cut endpoints), consecutive cuts sharing a partner, and vacant sides. For the latter use the selected junction, or if absent the virtual junction, since then e≥1 by (2) and control gives OY<d, OT≤1. Thus only missing arms or simultaneous steps permit insertion.

If i≥2 and ℓ=0 there is at most one exceptional side, since f≤1. No I–I tie is then possible: both ends would insert at the same side, and both see its ends strictly closer than its length ≤d. In the same open half-plane this forces their distance below that length by the half-lens calculation of 1960 §1. When ℓ>0 and i≥2, (2) forces i=2 and f=0, so at most one I–I tie is paid by ℓ.

If e=0, then i>0 forces f=ℓ=0 and all junctions selected, and there is no insertion. Otherwise every junction is strictly within d of an I pin by control. Thus only singles at supports of missing arms can be E targets: the present arm or junction bounds at both ends of every other list see the pin within d, giving strict interpolation. Each broken list can have at most one tie per pin by its other bound. When f=1 and ℓ=0 insertion on that very arm side is impossible: its endpoint is the support, at one from the target. When f=1 and ℓ>0 necessarily i=ℓ=1; pay the one possible E tie by ℓ. Finally f=2 forces i=1 and ℓ=0. Each E target must then insert on the *other* missing-arm side, injecting these ties into missing arms. Each such insertion forces the corresponding absent arm strictly below d. For example for insertion between Q and X_f use Y_f as origin. If QY_f≥d, the two endpoints have norms ≥d and the same diagonal-crossing calculation gives 2Y·T>|Y|², hence YT<Y_f T≤d, impossible. The other three cases are identical (cf. [2000 §4](../high-deficit-pure-matching-cuts-2000/theorem.md)). This proves the promised payment.

## 4. Conflicts among candidate edges

The remaining pairs are external H pairs, H–E and E–E, plus the two internal legs only for τ=1. A conflict means a group of candidate d-pairs which cannot all occur. We use the following tests.

1. **Angular triples.** At each H or E pin all d-directions are acute to a high ray by (1). An H target cannot be the middle of three d-rays: the acute scan of 1899 would make a later target strictly closer, by H visibility. The three rays have a common short lift by (1), so a middle E target must have every one of its supports at diameter from some extreme by 1908. Only H extremes can furnish such a diameter. Forbid a triple unless it contains both kinds of targets and some E target has every support among the mates of its H targets.
2. **E restrictions.** Two disjoint E pairs at d must cross in the boundary order of K: the E sites are strictly convexly positioned with all distances ≤d. Also, if an E pin ties two E sites sharing support W and is not itself supported at W, all of its supports must be mates of W by 2210 §3. Indeed its ray at W bisects the shorter arc between those sites, and the pin is strictly between W and the corresponding intermediate unit point of K. A nonmate support gives a contradiction by strict convexity.
3. **Pivot and paired flanks.** Apply the pivot test of 2210 §4 at a degree-two pivot if each H neighbor is within d of it and sees both mates within one, at least one within d. The unit bisector step is strictly within d of both neighbors by the bisector formula there (δ≤p), so a single cannot tie both by opposite monotonicity. Only the first retained single is tested. With both vacant legs unit and both vacant junctions selected, apply the paired-flank test of 2210 §4: for consecutive T,S,W in either order, TS vacant and SW a seam at pivot O, with TO=1, TW≤d, one cannot have TJ(SW)=WJ(TS)=d. The proof uses these local hypotheses and δ/p≤1/√3 from the two selected opposing junctions, not uniqueness of the mates. Here (T,S,W) ranges over (R,P,Q), and in rows 1,2 respectively also (P,F,B), (U,C,A).
4. **Subunit switch.** If PV<1 and J,J′ are selected, no Q-single Z can tie both P and X_f; reflect for a U-single tying V and L. We verify the version with PV≤d below.
5. **Saturation.** For τ=1 with both QB=AV=d, exclude ties at d from J′ to Y_f, J(BF) to Y_f or J(AC) to X_f when selected. This is 2206 §5's saturated terminal calculation (also [2200 §4](../two-diameter-stars-both-jumps-2200/theorem.md)). In its notation (terminal, pivot, sibling, adjacent cut, opposite cut) use (V,Q,U,Y_f,X_f), (B,A,F,Y_f,X_f), (A,B,C,X_f,Y_f). The pivot sees the adjacent cut at one and the sibling sees the opposite cut within d; the two cuts are at one and the terminal sees the opposite cut at one. The active trapezoid gives δ>√3 p/2 so D<1.17 by (1). Its seam-height contradiction uses just these data and subunit facing bases, permitting the nonterminal U.
6. **Linked and mixed exclusions.** Use both lemmas of [linked.md](linked.md) with L as in the table. They are applied only in rows 0,2.

For test 4 take the coordinates Q=(0,0), U=(D,0), P=D(1−cos α,sin α), V=D(cos β,sin β) from 2206. Put x=PQ and X(θ)=(cos θ,sin θ). On this unit arc J=X(θ₀), θ₀=asin(x/2)−α/2, with 0<θ₀<β/2. If Z=X(θ) ties P, then θ₀<θ<β by strict decrease and PX(β)<d on the segment QV. Since PV≤d, subtraction as in 2206 §6 gives

    sin(β+α/2)−sin(θ+α/2) ≥ (D−1)(D+1−x²−δ)/(2Dx).

By D+1>2x²+δ and the derivative bound cos(θ+α/2)<√(1−x²/4), we get β−θ>(D−1)x/(2D√(1−x²/4))≥θ₀. Hence ZJ′<JJ′≤d by the bisector. The site N=X_f sees P,Q,U within d. If VN≤d as well then N sees the radial unit steps on QU,QV strictly within d, so NZ<d by interpolation. Otherwise VN=1. At V the rays VP,VQ,VJ′,VN occur in that order by polygon order and clipping at VJ′ by U's disk. Indeed ∠UVQ=acos(UV/(2D))>acos(UV/2)=∠UVJ′, so VN lies between VU and VJ′. The ray VZ lies on the J′ side of VQ since θ<β. The rays are acute to VQ. Put ρ=VZ<1 and l=PV≤d. Then

    cos ∠PVN ≥ (l²+1−d²)/(2l) > (l²+ρ²−d²)/(2lρ) = cos ∠PVZ,

the strict inequality by monotonicity since l≤d. Thus VZ lies beyond VN and ZN≤ZJ′<d. The reflection uses L seeing V,U,Q within d, with PL the possible unit leg, as read directly from the table.

## 5. Integer certificate

Run **python3 -IB verify.py** (Python 3.10 or later) and compare with [replay.txt](replay.txt). Only integers are used. The following explains why the finite screen covers arbitrary orders.

Compress each cut list to its first and last entries. If both lists have distinct ends, besides first-first and last-last there can be neither, first-last or last-first as additional retained unit cells, but not both by staircase order. With a singleton list the retained cells are forced. These are exactly the six representatives in the checker; an endpoint pair in the representative records unit incidence, not how many interior sites are suppressed. Interior cuts can have no external d-pair in H, since both flanks of their high interval are internal. They cannot adjoin any active support block. Deletion preserves every surviving immediate flank, since each retained high block remains nonempty. Internal pricing always uses actual c. Compressing the singles as in §2 weakens erasure tests, preserving all necessary candidates.

For every row, cut pattern, subset of PV and the two vacant legs at one, arm mask and selected-junction subset with r≥0, price all 3^a retained-single codes. The labels W−,W+ mark the ordered extremes at W, taking only W− if there is one. Use the candidates from §2. For τ=1 add both possible legs without further erasures. Let M count these candidates. Subtracting n from the total of §3 plus M and 2u, and using (2), gives

    μ(d)−n ≤ M+r+f+b₀−1−τ−a−j−s′.

When c=2 replace s′ on the right by max(s′,19−a−j−r−2), because n≥19 and i+u≤r. In all other cases no population saving is used.

Each bit represents one single code, indexed in lexicographic order in the active alphabet. The function candidate takes the intersection of its endpoint masks minus all codes with blockers on both sides in some list. The forced-first and forced-last tests use a permanently present blocker on one side. In screen the masks in bars are a disjoint histogram of the displayed upper score, initialized with the negative adjusted single count and fixed terms; each candidate and each uncovered active when r>0 adds one on its mask.

For a positive score q we need at least q missing candidate edges. Compile each forbidden group by intersecting its edge masks. The function impossible proves the required deletion count by branching on one surviving group: every realization must omit some member, and omitting it discharges precisely the groups containing that member. Recurse with cost q−1 in every branch. This is a cover lower bound, so no conflict can be double spent. Passing the screen is not a realizability test.

Among 8,861,724 codes, 81,985 have positive price before conflicts, at most four. After tests 1–5 just 227 still require a saving. The linked-end conflict leaves 51, the mixed vacant-leg conflict none. This proves μ(d)≤n. □
