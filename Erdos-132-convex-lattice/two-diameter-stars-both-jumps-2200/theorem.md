# Two diameter stars with both opposite-gap pairs occupied

Let the whole diameter graph of n distinct planar sites consist of two stars with at least one edge each and arbitrary isolates. Assume at least one star has two or more leaves. Scale the largest three distinct distances to D>1>d, and put p=D²−1, δ=1−d². A cut is a unit pair between isolates. A jump is a pair of opposed gaps in the cyclic order of diameter endpoints, as specified below. Assume **both jumps have cuts** and δ≤p.

**Theorem.** If the number μ(1) of unordered unit pairs exceeds n, then μ(d)≤n. In particular at least two lengths are rare (multiplicity at most n), the other being the diameter. The theorem does not address just one occupied jump.

## 1. The cut ledger and pruning

Call diameter endpoints active. Let b∈{1,2} count stars with at least two leaves. At each such star keep its pivot and its two extreme leaves, pruning u leaves in total. By [2156 §1](../short-sibling-pruning-credit-2156/theorem.md) no unit pair is lost and at most 2u original d-pairs are lost, since each pruned star costs at most two. If d disappears, μ(d)≤4<n since even before counting the isolates the retained active count is a=4+b. Otherwise the remaining order n′=n−u has the same three ranks, the same isolates, and the same cuts. No lower bound on n′ beyond these hypotheses will be used. A retained two-leaf star is a fork.

Use the [1960 cut ledger](../unit-cut-diameter-component-ledger-1960/theorem.md). The active sites and cut endpoints form a strict polygon H by disk exposure. Every cut crosses every diameter and every disjoint unit edge. Disjoint diameters also cross, and hence the active order consists of opposite pivot and leaf blocks, one opposed pair of blocks per component. No cut separates leaves of a common star. The jumps are precisely the two pairs of opposite gaps between components, unchanged by pruning. The cyclic H-orders can be written

    P Q [X] A B [Z] U [Y] V [T]      b=2,
    P Q [X] A   [Z] U [Y] V [T]      b=1.

The diameters are PU, QU, AV and, for b=2, BV. The gaps PQ, AB (when present) are called seams. The four nonempty lists X,Y,Z,T are cut endpoints. The first jump pairs X with Y; the second pairs Z with T. Write subscripts f,l for first and last, possibly coincident.

For either jump use generic cyclic notation

    R [G] S … L [F] M … ,   RL=SM=D.

Here R,S,L,M are Q,A,U,V for the first, and B,U,V,P for the second (use A for B when b=1). Its legs RM,SL are subunit. In fact no active pair is unit by 1960 (there is neither a vacant step nor a switch). By the same ledger, the unit cut cells between G and F advance from first-first to last-last by steps (1,0),(0,1),(1,1); a simultaneous step starts a new connected component. The only possible unit arms from the actives to that jump's cut endpoints are

    RF_f, SF_l, LG_f, MG_l.

Let c count cut endpoints, ℓ count simultaneous advances in total, and f count missing arms over the two jumps (distinguished from the subscript f). Outside H let E denote unit-supported sites, with s singles and j double-supported sites, and I the i unsupported sites. All E supports are active. Only seams can give doubles, one per seam: the unit edges of a double must cross each fixed cut, putting the two supports on the same side of every cut. The blocks have distinct side signatures from the two jumps, so this requires a leaf pair; see the junction formula in §2.

Since the cut count is c−2−ℓ we get

    n=a+c+s+j+i+u,
    μ(1)−n=2−[ℓ+f+i+u+(b−j)],    ℓ+f+i+u+(b−j)≤1.           (1)

Both jumps being occupied also gives

    2D²≤4d²,      p+2δ≤1,     D²<1+d²,                      (2)

by the midpoint identity on the four endpoints of either jump, since all four cross distances are subunit.

## 2. Disks and polygon order

For a fork P,Q with pivot U use coordinates

    P=(−v/2,0), Q=(v/2,0), U=(0,H₁),   v=PQ,
    H₁=√(D²−v²/4), H₀=√(1−v²/4), J=(0,H₀).

Only J can be a site at one from P,Q, since the other junction lies beyond one from U. Every point W within one of both leaves satisfies WJ<WU, by its height at most H₀. Thus the disk at J of radius one encloses the reduced set: for W=U use H₁−H₀<1 from (2), and for W=P,Q equality. Each pivot and each simple-edge endpoint also has an enclosing disk touching it at unit radius: take a unit step toward a pendant mate. Strict convexity on the diameter segment gives all other inclusions except a possible second mate, at squared distance at most (D−1)²+1/D<1. Cut endpoints have the unit disk at a cut partner. Thus every H site is visible at unit scale in the sense of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md).

Use the following local angular argument (compare [2131, cuts §2](../two-component-induced-two-diameter-rarity-2131/cuts.md)). Every H side is subunit by the order and arms. For an E point on the closed outer side of a polygon side, both distances to its ends are strictly below that side length. For a seam or two consecutive cut endpoints with a common cut partner, use the corresponding common witness at equal distances ≥1 on the inner side. With the ends at (±l/2,0) and witness (0,h), a point of nonpositive height in its unit disk has squared norm ≤1−h²≤l²/4; it differs from the ends. On an active-to-cut side use as two witnesses the active's facing mate and the first or last opposite cut site as appropriate. On consecutive cut sites across a simultaneous step use their respective opposite cut partners. In each case the two witnesses are on the inner side, within one of each other, the opposite end and the E point, and at least one from their own ends. This is exactly the elementary exterior comparison (1) of [1963](../matching-junction-locality-1963/theorem.md).

At any H pin its high polygon targets (at D or one) form a consecutive block: a mate block possibly extended by arms, or a cut interval possibly extended by arms. At an E pin they are its one or two supports. Any d-target in H must immediately flank the block. Start from a diameter at an active pin, a unit at a cut or E pin. Deviations to d-targets are acute by (2), so the acute scan of 1899 excludes an intervening subunit polygon target. Ray order follows polygon order, taking the inward sector at a boundary pin. For an exterior E pin the closed exterior tests place all targets at least d on the ordered far chain, with both ends of a tangent side excluded. Apply the flank requirement at both ends for polygon pairs.

A directed slot W→N from an active W to an immediate H neighbor N counts pairs ZN=d with WZ=1. It has capacity one: all possible Z are in the polygon angle by the exterior test or polygon order, and the cosine law fixes one angle from the bounding ray WN. All E-to-H pairs use slots: at a single take W its sole support, at a seam use the support bordering N.

At W a present arm to C (a cut endpoint) provides one bound for its singles: if N is the adjacent cut site paired to C in the first or last cut cell, NC=1 while every single S₀ at W has NS₀<1. Thus on the unit circle about W its ray is strictly closer to WN than WC, by angular order inside the polygon angle. In other words, C is the bound **away from** N. A selected seam junction supplies the analogous bound away from the sibling, comparing unit distance to the sibling. Thus two intact bounds put the singles strictly between them. This uses different cut cells at the two sides of a pivot or a simple-edge endpoint, not a virtual replacement of any missing arm.

## 3. The pairs internal to jumps

For each jump call a polygon pair internal if it goes between the two closed lists R,G,S and L,F,M (including the named active ends). Call a jump saturated if both cut lists are singletons, all four arms are unit, and both legs equal d; let τ count saturated jumps. The internal d-pairs cost at most

    c−2+f+τ.                                                  (3)

Here is the turn argument, with no lower bound on the list lengths. A missing cut cell at d must flank its row and column intervals; hence it is a vacant corner of a turn or one of the two empty corners at a simultaneous step. Apart from missing arms, possible active-to-cut d-pairs are at most one extra at each end: RF₂ requires G₁F₂=1 and LG₂ requires G₂F₁=1, so they require incompatible initial steps, and likewise at the last end. If there is one component with h cells, it has at most max(0,h−2) turns and h+1 sites. For h≥2 add the two end charges, giving at most h. If there are two components (the most allowed), each of h_i cells contributes ≤h_i−1 turns and external end charges combined, since an end needs h_i≥2. Add two bridge corners. A leg at d requires both cut lists singleton by the flank tests (and the two passing arms present). For these lists no turn or extra end charge is possible; allow one leg, or two only in saturation. This proves (3).

## 4. External slots

The only noninternal polygon d-pairs possible by the flank tests are

    b=2:   PY_f, QZ_l, BY_l, AT_f;
    b=1:   PY_f, QZ_l, X_l T_f, Y_l Z_f.                     (4)

Indeed each cut vertex can pass only a present bounding arm into a different block. From X the options are Z_l past U or T_f past V; from Y they are P past Q or B past A (Z_f past A for b=1); from Z they are Y_l past V or Q past P; from T they are A past B (X_l past A for b=1) or Y_f past U. Intersect with the reverse flanks, preserving first and last even if coincident. Active-to-active d-pairs can only be legs, since beyond a mate block and at most one arm the first active on that side is the other bounding end of a cut list. This gives (4).

* For b=1, X_l T_f and Y_l Z_f each consume two of the four slots at A,V: respectively V→T_f and A→X_l, or A→Z_f and V→Y_l. Each mixed pair through A,V consumes one slot, at most two per single there. So their combined cost is ≤2 plus the singles at A,V. For b=2 there is no such term.
* Each pivot has only mixed slot costs, by (4). Its singles cost at most **one** each. Indeed in the P,Q,U frame its neighboring cut sites N are Z_l,Y_f. They have NU≤d, one distance to P,Q at most one and the other ≤d by the arm list. At W₀=(0,H₁−1) we have NW₀<d by [2064 geometry §2](../low-deficit-single-fan-diameter-2064/geometry.md), directly:

        H₁(NW₀²−d²)=(H₁−1)NU²+(NP²+NQ²)/2−D²+H₁δ.

  If H₁≥1 the right side is ≤D−D²+p/2<0; if H₁<1 it is ≤−p+(H₁−1/2)δ<0. From U the two neighboring rays bound the polygon angle containing both the singles and W₀ (the bisector of the mate rays). On this angle, distances on the unit circle to the two neighbors vary strictly in opposite directions. Thus a tie to each would require opposite sides of W₀. At the other fork the same proof uses the corresponding cut rays.
* Each fork has four leaf slots, two toward siblings and two outward toward neighboring cut sites. These include all remaining pairs in (4), every seam-to-H contact and all mixed pairs through the leaves. We next justify replacing one outward slot per saturated jump by a charge only to singles at its leaf.

### Payment for saturation

Every jump touches the first fork, and a different leaf of it at each jump. Use that leaf P, reflecting and interchanging P,Q if necessary, so the neighboring singleton M₀ is just before P in polygon order and the opposite singleton N₀ is just before U. Write x=PM₀, y=UN₀. Saturation puts M₀N₀=PN₀=UM₀=1. We show J M₀≠d, even if an arm is missing on the **other** jump.

Here are the local identities used in [2040 §1](../pure-matching-all-cut-pairs-2040/theorem.md). The two opposed active bases have lengths 2 sin α, 2 sin β, with α,β∈(0,π/6) since they are subunit. As the two diagonals are D and legs d, subtraction of squares in base coordinates gives an isosceles trapezoid (the endpoints on the opposite base have opposite projections about the first midpoint and equal heights). The singletons are opposite exterior junctions on the normal through the base midpoints. They are at distance one: N₀ is at unit distance from both endpoints of the first base and M₀ from both of the other. Thus the base separation is cos α+cos β−1, and

    x=2sin(α/2),     y=2sin(β/2),      0<x,y<.52,
    p=2xy cos((α−β)/2),      δ=2xy cos((α+β)/2),      p−δ=x²y²,

by expanding the squared diagonal and leg with the horizontal displacements sin α±sin β. Hence δ>√3xy≥√3p/2, so (2) gives p<1/(1+√3), D<1.17.

As in the saturation test of [2064 §5](../low-deficit-single-fan-diameter-2064/theorem.md), in the seam frame of §2 the height h of M₀ would, by subtracting UM₀² and JM₀², satisfy

    0<h=(p−δ)(H₁+H₀)/(2p) < 2.17p/6 < .37p,
    h < 2.17·.52 x/(2√3) < .33x.

The ray PN₀ points strictly into the first quadrant: N₀ is above PQ, with positive first coordinate since PN₀=1 and QN₀≤d. The ray PM₀ must point left. Otherwise its positive elevation is <π/6 by h<.33x. In polygon order M₀,P,N₀ the turn from PM₀ to PN₀ is clockwise of size arccos(x/2)>π/3, impossible. But with M₀ left of P we have

    UM₀² ≥ D²−2H₁h > 1+p−.74H₁p >1,

a contradiction. This payment uses only intact arms of the saturated jump. The outward slot P→M₀ therefore can only cost a P-single: the seam junction cannot serve it and (4) contains no outward leaf slot. The two choices of leaf are distinct even when both jumps use the same fork; no charged single is reused.

Summing §4 gives

    noninternal polygon plus E-to-polygon cost
         ≤ (4b−τ)+2(2−b)+s = a+b+s−τ.                         (5)

## 5. Outside the polygon

A seam junction J is strictly nearer than U to every isolate, so can tie at d within E only toward its own pivot's singles. A single with both bounds intact (present cut arms, or one such arm and a selected seam) cannot meet any E site at d: both bounds are within d of that site by the definition of E, and the open short arc is strictly within d of it. This remains true for an I target. For I, J itself cannot tie by the strict comparison.

If the only defect is an absent seam, its two leaves still have their cut bounds. Singles on these leaves cannot tie one another either: the unselected geometric seam J is strictly closer than U is to any single on these leaves, hence strictly within d. This supplies the other bound. If instead one arm is missing, only one center has a broken row, still with one intact bound. Two singles there cannot tie: their mutual distance is strictly less than the distance from that intact bound to the farther one in angle, at most d. The only remaining E pair possibility is from a pivot single on a broken pivot row to its own seam. This costs at most one: on the unit circle of that pivot the d-disk at the seam contains the intact cut bound and intersects in a short arc. All the singles on the row are on one angular side of that bound within less than a half-turn, so there is at most one exit. Thus E-E costs at most f.

If i>0 then i=1, all rows are intact, and every H site has an inactive unit partner (an arm or a cut). By (2) the d-neighbors in H of this I pin fit on a ≤90° arc. There are at most two: a middle neighbor has a unit witness within one of the entire list. The direction opposite this witness from the pin must be strictly inside the arc, since otherwise its distance maximum could not be attained at a middle point. Consequently all list points are farther than d from the witness by the cosine law; each is therefore at distance one from it, impossible for three distinct points on two distinct circles. Thus I costs ≤2i in total.

Add (3), (5), the E-E and I charges, and at most 2u original d-edges on restoring the pruned leaves. By (1),

    μ(d)−n ≤ (b−j)+i+u+2f−2 ≤ 0.

This includes the possibility of a single pruned leaf even at full third-rank cost. No simultaneous charge was made for a missing seam and a missing arm.

Run **python3 -IB verify.py** and compare with [replay.txt](replay.txt). The checks are diagnostics only: all two-list words of at most three steps per jump satisfying the simultaneous-step and arm budget, the rational saturation guards, and the defects in (1). The argument above applies at arbitrary list lengths without this truncation.
