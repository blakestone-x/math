# A five-vertex diameter path and an arbitrary star: no unit cuts

**Theorem.** Let n≥19 distinct sites in the Euclidean plane have as their entire diameter graph, apart from isolates, a path P–U–Q–V–W of four edges and a disjoint star of t≥1 edges. Normalize the second-largest distinct distance to one. Suppose no pair of diameter isolates has length one. Then two different positive distances occur on at most n unordered pairs each.

This is a computer-assisted proof. The diameter is already rare. Crucially we test the **failure of every other distance** to be rare, not just the next two. The [example at nineteen sites](../regular-path-forest-top-three-obstruction-small-orders-2251/theorem.md) with a five-vertex path and an edge shows why a third-rank implication alone would fail. No assumption on the hull size is made. This result does not treat unit cuts, other trees in place of the bare path, or the unrestricted conjecture.

Write μ for unordered multiplicity, d for the third-largest distinct distance, m for the minimum and

    D > 1 > d,      p=D²−1,      δ=1−d²,      λ=δ/p,      σ=D−1,
    w=√(D²−1/4)−√3/2,      w²+√3w=p.

There are at least three lengths: two diameter neighbors of a pivot are at distance below one by the half-lens argument of [2156 §1](../short-sibling-pruning-credit-2156/theorem.md), using a diameter of the other component. By [2160](../all-high-deficit-diameter-forests-2160/theorem.md) we need only δ<p. Assume for a contradiction that all lengths except D have multiplicity at least n+1. In particular **μ(1), μ(d), μ(m) > n**. All ranks and thresholds in the proof refer to the original set.

## 1. The reduced polygon

Call all diameter endpoints active. Prune the star to its extreme leaves, removing u=max(0,t−2) vertices. By 2156 §1 this loses no unit pair and at most 2u original d-pairs. The vertices of the retained active polygon H are in strict convex position by the diameter disks. The orders and labels, up to reflection and reversing the path, are

    H in cyclic order      extra diameters     L     a=|H|
    P Q W A U V B               AB             A       7
    P Q W A C U V B             AB, BC         C       8

Indeed disjoint diameters cross, a diameter from the other component separates each tree's color classes, and the runs within the blocks follow from the successive shared ends. Equivalently apply the two-component diameter-word construction in [2234 §2](../two-caterpillars-low-third-rank-structure-2234/theorem.md): the path cells run PU, QU, QV, WV, then after a simultaneous step the star cells run AB and possibly CB. Reversing the path interchanges the two choices of block for a star fork.

The sides PQ,QW,UV and (if present) AC are called seams, with pivots U,V,Q and B. The four other sides occur in two jumps:

    opposite sides      crossing diameters       legs
    WA, VB                 WV, AB               WB, AV
    BP, LU                 BL, PU               BU, LP

The active unit candidates are the four legs and the two switches PV,UW. This is the first-cell mark rule of [1867](../second-distance-occupancy-defect-1867/theorem.md), or one can test the immediate flanks of the mate blocks at both ends. Here and below a mate is a diameter neighbor. In particular every side of H is subunit. Let e count actual active units.

The three diameters PU,WV,AB give an induced matching. Orient the closest two of their unoriented directions at angle at most π/3, and add their vectors. Exchanging heads bounds the norm by two, so

    D≤2/√3,   p≤1/3,   d²>2/3,   D²<1+d²,   D/d<√2,   σ<w<.176.      (1)

Let K be the intersection of the unit disks at H. The deleted leaves' disks strictly contain K by short-arc clipping at their common pivot. We use the local geometry of 2234 §2, which does **not** need its later condition d≤2−D. Each center in H gives one positive arc on K, in cyclic center order, with just two tight circles at each transition J(TS) between consecutive centers T,S. In the frame of a seam TS with pivot O,

    T,S=(∓x/2,0),    O=(0,h₁),    J(TS)=(0,h₀),
    x=TS,    h₁=√(D²−x²/4),    h₀=√(1−x²/4),    f(x)=h₁−h₀.

The pivot displacement is f(x) in (σ,w), strictly increasing for x>0. Every point within one of both T,S lies at height ≤h₀ and hence strictly closer to J(TS) than to O. In particular a seam junction witnesses unit visibility of each support against H **and all of K**: it is within one of all these points. For the H part, the exceptional mates of T or S are handled by the crossing comparison cited in 2234 §2, using only the three-edge path, subunit sibling distances and the fourth leg ≤1. A center not incident to a seam has a terminal mate; a unit step toward it witnesses visibility, covering K by convexity. These witnesses suffice also when adding a virtual junction to a scan.

All isolates lie in K. Partition them into E on its boundary and I in its interior, with i=|I|. By the no-cut assumption E consists of s singles supported by one active and j actual junctions with two active supports. Call a side selected when its junction is actual. There is only one junction per side. We have

    n=a+j+s+i+u,      μ(1)=e+2j+s,
    i+u ≤ r:=e+j−a−1 ≤5.                                          (2)

## 2. Candidate pairs at d

This section describes the exact screen in [verify.py](verify.py). We restate its local rules because some earlier global theorems concern a shorter path or a star in place of the path. A pair at D or 1 is **high**.

**Active targets and unit lists.** For a pin in H or E, any H target at d immediately flanks its high block in H; test both ways for H pairs. This is the acute scan of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) starting at a diameter or a unit, using (1) and the witnesses above. For an exterior pin of K only the far chain is needed. Indeed on the closed exterior of a side, any point of K is closer to both endpoints than the side length ≤d. For a seam use the pivot disk in the frame above (nonpositive height gives squared norm <x²/4); for an ordinary side use [1963 (1)](../matching-junction-locality-1963/theorem.md), witnessed by the two opposite mates. Thus all far targets are angularly ordered as in the angular scan of 1963. Unit rays from a support to K lie within its open polygon angle.

At W₀ in H list its unit positions from its successor ray to its predecessor ray:

1. the active unit immediately before its mates;
2. the selected junction with its predecessor;
3. the singles supported by W₀ in angular order;
4. the selected junction with its successor;
5. the active unit immediately after its mates.

Omit missing entries. Distance to the predecessor strictly decreases and that to the successor increases. An earlier active extension sees the predecessor at D by the table and the corresponding junction at one; reverse for the later extension. This proves the order. As in [2232 §2](../two-components-hinge-star-no-cuts-2232/theorem.md), for either end of a candidate pair in each such list, erase entries high to its partner. The candidate must be first or last among survivors by clipping the unit circle with the partner's d-disk. For a predecessor partner require first, for a successor last. A single other than an extreme in its list therefore has no d-pair: all singles on that same list survive for every possible partner. Retain only the first and last, once for a singleton. This cannot introduce new obstructions on the retained pairs. Let s′ be the retained number.

**Controllers.** A seam has its pivot as controller. Each ordinary side at a jump with a unit leg has the two opposite endpoints as controllers. For an actual site distinct from and within one of both supports, its distance to the junction is strictly smaller than its maximum distance to the controllers. This is the seam comparison or [2210 §3 (3)](../two-diameter-stars-one-occupied-jump-2210/theorem.md), using the two diameters, a unit leg, polygon order and the diameter bound on the **actual tested site**. Hence for a d-pair from a selected controlled junction to H, require a high controller distance unless the target is a mate of a support.

For a d-pair within E, test in both directions. For a single an endpoint of its supporting arc must be **farther** than d from its partner: the maximum occurs only at an endpoint since all rays to K at the support are acute to a fixed mate ray. This bounding junction must be unselected, since all isolates are mutually at distance ≤d. For a double use its own junction. In either case, if the junction under test is controlled, require the partner to have a controlling support.

For an uncontrolled ordinary junction Y=J(MN), with opposite side RS, we use the following additional test on an E partner X. If X has no support in R,S, then XY<d, with just this relaxation: when X is a double sharing a support with MN, allow the candidate if **every** shared support has a high distance to some vertex of the cap consisting of X's two supports and their immediate outside neighbors.

Here is the transfer from 1963, not assuming a matching on all of H. If Y lies outside conv H, it inserts across RS. Indeed the two unit edges to M,N must each cross the opposite diameter, by strict diagonal sum since no diagonal incident to Y can exceed one. This places Y between R and S. The closed-exterior comparison of 1963 (1) applies to both inserted edges: their witnesses are M,N with one witness distance one and the other D, the remaining comparisons ≤1. Those edges are shorter than RS. The augmented far-chain scan from a unit support of X to Y, if XY≥d, has acute deviation since the support is within one of Y. From the nearest unit ray on this scan some intervening active, at least R or S, must be strictly subunit to X. Visibility against Y therefore contradicts XY≥d by 1899.

If Y belongs to conv H, delete the supports of X. When M,N both survive, the four letters M,N,R,S survive. Were Y outside the smaller polygon the same crossing argument would put it strictly outside the unchanged side RS. All remaining vertices stay strictly exposed by their original diameter disks including against Y. If M or N is deleted, the removed portion is in the cap of the deleted block and its two outside neighbors. For a single, the entire cap is within d of that shared support by the side bounds. For a double this holds at some shared support unless the relaxation applies. Then Y cannot lie in the removed part since its distance to that support is one. Thus outside the relaxation, Y belongs to the hull of remaining vertices, all within d of X, and is not a vertex. Strict convexity gives XY<d as required.

**Additional E tests.** The following use the actual unit arcs, even when some endpoints are virtual.

* If LU is selected, the only possible E target of J(PQ) at d is J(LU); if BU=1 there are none. Indeed a target must be U-supported. Measure from UQ toward UP through angle α. The U arc begins strictly on the positive side at J(UV), by the adjacent-pivot calculation of [2206 §2 (3)](../two-components-hinge-star-both-jumps-2206/theorem.md): the step at Q toward the bisector of U,V is on the P side of UQ. The arc passes strictly through the direction UP by the terminal radial witness and ends at J(LU). Distances to J(PQ) increase with deviation from α/2, making the latter endpoint uniquely farthest. If BU=1, B is farther still by the extension order and BJ(PQ)≤d. Reflect for J(QW) using VB and AV=1.
* For the fork, any E target of J(AC) must be B-supported. If WB=1 and BP is selected, the only possible target is J(BP). The B arc is bracketed by the unit extension W and this junction, both within d of J(AC); interior positions are strictly closer by short-arc clipping. Use BU=1 and VB selected for the reverse bracket. If WB=BU=1, both bounds are active extensions so no E target is possible.
* Say the **high-sum** condition holds if D+d>2. In this case J(UV) has no E target at d. The only relevant arc is the one at Q, ending at J(PQ), J(QW). The two distances from J(UV) to those endpoints are <2−D by [2219, vacancy (15)](../connected-four-edge-backbone-with-leaves-2219/vacancy.md), which uses only the successive path turns, subunit seams and the hinge bound PV,UW≤1. Use strict interpolation on the arc.
* To invoke high-sum, note that d≤2−D requires at most one selected ordinary side per jump and no active unit at a pivot of a selected seam by 2234 §3. If either condition fails, the checker also rejects an H pair when some disjoint noncrossing diameter has neither exchange diagonal a diameter, by strict diagonal sum (cf. [2238 §2](../near-diameter-active-strip-classification-2238/theorem.md)).

## 3. Unsupported pins and a reserve

Let z count the vertices of H without **any** isolate unit witness. The total number of d-pairs between I and H is at most

    2i + z·[r>0].                                                  (3)

At each I pin take the angular order of its H targets at d. Their rays lie in a short arc by [1908](../golden-ratio-middle-contact-1908/theorem.md) and (1). A target W₀ strictly between two others has no isolate unit witness: such a witness would need a diameter to one of those extremes by 1908. Moreover W₀ can be an interior target at **only one** I pin. The pin lies in the intersection of the closed d-disks at H. On the circle at W₀ the two other tight disks exclude the two local directions of motion, since the W₀ normal lies strictly between their normals in a sector of width below π. The feasible part of this circle is connected: the other disks cut short arcs sharing this pin. Thus only this pin remains on the circle. Summing proves (3), with i=0 when r=0.

Let h count the ordinary sides both uncontrolled and unselected. Allocate a reserve η for d-pairs within the isolates touching I:

    η=0        if r=0 or h=0;
    η=r        if r>0 and h=1;
    η=2        otherwise.

Indeed if r,h>0 then e≤4 and j≤a−1 so r≤2. There is just one jump with neither leg unit (two such would give e≤2 and r≤0). If h=2 then r=1. The following verifies the reserve and a possible saving; compare the shorter-path argument of 2232 §3.

Take Y in I and an isolate T at d from Y. All of H is within d of Y. Hence T lies outside conv H and inserts across one side MN since all active vertices remain strict; TM,TN<MN≤d by §2. If the side is controlled or selected, put O at its pivot for a seam and at its junction otherwise. Then O lies on the inner side of MN, OM=ON=l≥1, OY≤d and OT≤1. For a virtual ordinary junction these comparisons use the controller rule with the actual Y,T; for a selected junction they use absence of cuts. The segment OT crosses MN strictly: M,N stay strictly exposed with O,T added, and the two points are on opposite sides. Thus with O as origin,

    T=αM+βN,      α,β>0,     α+β>1,
    2Y·M, 2Y·N ≥ |Y|²+l²−d² >0.

It follows that YT²<OT²−l²+d²≤d², a contradiction. Consequently MN must be uncontrolled and unselected.

When h=1, two I pins at distance d would both insert across this side; their distances to M,N are strictly below MN and they are on the same side, so their separation is <MN by the half-lens comparison. If T is a single, it has an unselected bounding junction farther than d from Y. A controlled junction is impossible, leaving only J(MN), which would make T supported by M or N, also impossible. Hence T is a selected uncontrolled junction, necessarily the opposite one. This gives at most i≤r pairs. When h=2 we have i≤1 and at most two E targets, since a third forces a middle one with a unit witness diametrically adjacent to another isolate by 1908.

**Reserve saving for λ≤1/√3.** If η>0 and both legs of the uncontrolled jump are d, no reserve is needed for isolate pairs. Indeed a selected uncontrolled target opposite MN, or a virtual opposite endpoint farther than d in the single case, would have to be a junction Z on the opposite side with YZ≥d. For h=2 a single cannot use J(MN) by TM,TN<d, so this covers both cases. The point Z is outside conv H by strict convexity at Y and inserts across MN by the crossing argument in §2.

Write x=MN, y for the opposite side length, and F_c(t)=√(c²−t²/4). The isosceles trapezoid with diagonals D and legs d has xy=p+δ, height F_d(x−y), with the bases centered on a common perpendicular. By insertion, Z lies at height F_d(x−y)−F₁(y)<0 relative to MN. Since Y is within d of both ends of MN, its norm from the midpoint is at most F_d(x). Thus

    d≤YZ≤F_d(x)+F₁(y)−F_d(x−y)
        ≤ d−xy/(4d)+δ/(√3 d)<d.

The series for F_d has negative coefficients after its constant term, so the quadratic term bounds F_d(x)+F_d(y)−F_d(x−y)−d from above. Also x,y≤d gives F₁(y)−F_d(y)≤δ/(√3d), and 4δ/√3<p+δ. This proves the saving. Keep η in the bound even then and omit one of those two legs from the counted d-pairs if both occur. The resulting prohibition of counting **both** legs does not forbid their geometric coexistence.

## 4. Conflicts and three ranges

A conflict is a group of candidate d-pairs not all of which can be counted. They are preserved on taking a subset. The following rules concern H and E. First use the local comparisons in [2232 §4](../two-components-hinge-star-no-cuts-2232/theorem.md) and [2210 §4](../two-diameter-stars-one-occupied-jump-2210/theorem.md) with these hypotheses:

1. At an H or E pin any three d-targets have an E middle target, every support of which has a diameter to some H target in the triple. In fact all rays are acute to the diameter or unit reference ray by (1), an H target cannot be intermediate by the visibility comparison 1899, so the middle target belongs to E; apply 1908 to each of its supports. In particular all-H and all-E triples are forbidden.
2. Disjoint E pairs at d cross in boundary order: they are diameters of E. If two E targets of an E pin share a support T not supporting the pin, every support of the pin must be a mate of T. Indeed the pin lies strictly between T and the intervening T-circle point of K on the angle bisector, by equal distances and the acute sector toward a fixed mate of T. The pin cannot be on a support circle whose closed disk contains both these endpoints.
3. A single at a pivot with two retained mates cannot tie both polygon neighbors if each neighbor is subunit to the pivot and within one of both mates, strictly for at least one. The bisector step in 2210 §4 is strictly within d of both neighbors by δ≤p, and their distances vary in opposite senses. Testing just the first single suffices for the bound.
4. For a jump with equal legs of length t₀ in {1,d} and both sides selected, [2210 §4 (5)–(6)](../two-diameter-stars-one-occupied-jump-2210/theorem.md) gives

       t₀=1 ⇒ λ≤1/√3,      t₀=d ⇒ λ≤1/(2√3−1)<.406.

   Here the bases are subunit, the diagonals D, and the two inward junctions are within d of one another. For exactly one unit leg and both sides selected, the **skew** estimate of [2228 §3](../two-components-double-star-star-no-cuts-2228/theorem.md) gives λ<1/(1+D); it uses only this quadrilateral, the other leg ≤d and the same junction bounds.
5. For consecutive T,S,R in either direction, if TS belongs to a jump with both legs unit and both junctions selected, SR is a selected seam with pivot O, TO=1 and TR≤d, forbid simultaneous ties TJ(SR)=RJ(TS)=d. The adjacent-junction calculation of 2210 §4 uses these exact hypotheses: the two equalities force TS=SR by angular order at S, and the resulting height identity is incompatible with λ≤1/√3.

Use three ranges:

    L:  λ<1/(1+D),        M:  1/(1+D)≤λ≤1/√3,        H:  λ>1/√3.

The letter H for a range will always be qualified to distinguish it from the retained polygon. Rule 4 means a skew jump can occur only in L, a jump with two unit legs and both sides selected cannot occur in range H, and in M or H a jump with both sides selected cannot have both legs at d.

**Range L.** No d-pair involving a selected seam junction and another site of H or E is possible. The possible H flanks at each seam, from the displayed polygon, are within one of both supports and not mates of its pivot. Thus the other end T must be unit to the pivot O by control. For C₀ the cosine between OT and OJ in the seam frame, averaging the squared distances of T to the supports gives 2h₁C₀≥D². A tie would give

    λ=(2C₀−h₁+h₀)/(h₁+h₀)≥1/(1+D)

as in 2210 §4 (use h₁−Dh₀=px²/[4(h₁+Dh₀)]). This is impossible.

**Ranges L and M.** We have D+d>2 since 3−D>(D+1)/√3, so apply the high-sum rule for J(UV). Use the reserve saving of §3. Two further tests are useful.

* **Central flanks.** The pairs WJ(PQ), PJ(QW) cannot be at d. For the first, necessarily WU=1 by control. Thus WQ≤PQ=x since the two hinges with common side UV have respectively UW=1, PV≤1. Explicitly a three-edge path of diameter steps with consecutive turns α,β gives squared end distance

      D²−8D² sin(α/2)sin(β/2)cos((α+β)/2),

  strictly decreasing in each turn below π/3. In the seam frame at PQ, averaging WP² and WQ² and using WU=1, WJ=d gives

      (1−λ)h₁(h₁+h₀)=p+(WP²+WQ²−x²)/2 ≤ p+(1−λp)/2.

  Here PW is subunit by the active slot list. As in 2210 §4, h₁(h₁+h₀)≥1.5+1.39p by h₀²≥3/4 and h₀/(h₀+h₁)>.39. The left minus right endpoint is decreasing in λ and already positive at .58. Reflect for the second pair.
* **Radial two-target test.** Let W₀,V₀ be mates. Let X,Y be distinct unit neighbors of W₀, and Z a unit neighbor of V₀ not diametrically adjacent to W₀. Then XZ=YZ=d is impossible. Indeed r₀=W₀Z lies in [σ,1]. Both W₀ and Z are on the perpendicular bisector of XY, with W₀ at height h₀′≥√(1−D²/4)≥√(2/3). Since Z is closer to X than W₀ is, Z lies toward the chord, giving

      δ=2h₀′r₀−r₀² ≥ min(2h₀′σ−σ², 2h₀′−1) > p/√3

  by (1), a contradiction. This test uses unit neighbors of either type, active or inactive.

## 5. Counting and expanding the codes

For each active order take every subset of the six unit candidates, every selection of junctions with r≥0, and independently 0,1,2 retained singles at each center. The symbol 2 denotes **at least two**, so the two retained extremes are distinct. Each of the 3^a codes is represented by its own bit. The presence of a candidate requires both endpoints, both directional list tests, and the tests of §2. A blocked list direction is a disjunction of the presence bits of the unerased entries in that direction; both directions blocked excludes the pair. For required first or last place mark the opposite obstruction automatic. This works even for a singleton serving both extremes.

Let M₀ be the resulting candidates before conflicts, and put s₀=max(s′,19−a−j−r). In the absence of deletions an upper bound on μ(d)−n is

    score = |M₀| + r + η + z·[r>0] − a − j − s₀.                 (4)

Indeed the original pairs lost to pruning cost at most 2u and I costs at most 2i+z·[r>0]+η by §3, including any omitted leg paid out of η. Subtract the original n, then use i+u≤r and s≥s₀. Every deletion from M₀ saves one.

For each positive bit the checker tests the relevant ranges from §4. A forbidden group only matters if all its pairs are candidates in that bit. To test whether a budget of fewer than k deletions suffices, choose one surviving group and branch on deleting each possible member; remove every group hit by it and reduce k by one. The function **impossible** returns true exactly when no such deletion set exists, including the k≤0 boundary. This handles overlap without charging twice. If the minimum deletion count is c₀<score, every realizable population must satisfy

    max(s′,19−a−j−i−u) ≤ s ≤ s₀+score−c₀−1−(r−i−u).             (5)

This is (4) before the relaxations of s and i+u. Restore all such populations by enumerating i,u with i+u≤r (u=0 in the first order), then distributing s−s′ among the positions coded 2 in every way.

The exact counts are:

| H | codes | positive before conflicts | after L | after M | after H |
|---|---:|---:|---:|---:|---:|
| PQWAUVB | 5,205,060 | 130,563 | 4 | 0 | 130 |
| PQWACUVB | 22,786,353 | 447,828 | 0 | 0 | 1,027 |

All four range-L codes have r=0 and a selected seam, so i=u=0 and m<w. The path and edge have no siblings that are both leaves. [2106, Theorem 1](../minimum-distance-rarity-supported-forests-2106/theorem.md) with D<5/4 and full unit support implies μ(m)≤n. All range-H survivors have r≤3 and a selected seam, so m<w and i≤3. We next use their actual populations in (5).

## 6. A minimum-distance obstruction in range H

Write b=|E|=j+s. In this section use the **original active set**, including all u restored vertices. We have

    δ/m > 1,       D−m > d.                                       (6)

The first follows from λ>1/√3 and p>√3m. For the second, w<2σ/√3 by comparing w²+√3w with p, while 1−d>δ/2>p/(2√3)>σ/√3.

**No neighboring supports at diameter distance.** The following short proof is the local cap calculation from [2230, mixed §2](../n19-h9-connected-nine-active-strict-2230/mixed.md) with a witness from the other component; we do not use its nonagon theorem. For diameter endpoints R,T and a common point J of their unit circles,

    JZ≥σ     for every Z in conv(E∪I).                             (7)

Take a diameter of the other component. Its endpoints are within one of R,T,Z. Contract them about J by factor 1/(1+JZ); they remain within one of R,T and now also J. By the [three-disk cap](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md) their new separation is ≤1, proving (7).

If X,Y in E have XY=m and respective supports R,T with RT=D, put R,T=(∓D/2,0), X=(x,y₁), Y=(−x′,y₂). The disk inequalities give x,x′≥0 and x+x′≤m; both heights have absolute value >.6 by (1), hence the same sign, taken positive. They cannot both be on the vertical axis. For the height y₀ of XY on this axis and h₀=√(1−D²/4), the weighted square identity gives

    h₀²−y₀² = 2Dxx′/(x+x′) + xx′m²/(x+x′)²
              ≤ Dm/2+m²/4 < .72σ < σ(2h₀−σ).

We used m<2σ/√3. Thus (0,y₀) is closer than σ to (0,h₀), contrary to (7).

**Attachment and active edges.** Count active-to-E minimum pairs by F. Any inactive minimum neighbor X of an active vertex T must be unit to every mate U of T by (6). In particular no I site is possible. Conversely if RX=1 and R is not a mate, then TR≤1. The angle UXT is >150° by

    cos ∠UXT=(m²−p)/(2m)<−√3/2,

but ∠RXT<90°, so UR>1 and hence UR=D. This contradicts (7) with J=Z=X. Thus the support set of X is **exactly** the mate set of T. Each active vertex has at most one inactive minimum neighbor by [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md), independently of close siblings: rays to such neighbors are within 30° of a fixed mate ray. Each X attaches at most once since two such active sites share a mate and their rays at X would be less than 60° apart by the preceding cosine. The subgraph counted by F is a matching.

Let ε count active minimum pairs. The active-separation argument in 2106 §1 shows all such pairs are between leaves with a common mate, since all other active separations exceed w. In the fork the only candidates join consecutive leaves of the star on its short arc. Thus ε≤1+u in the fork and ε=0 for an edge star.

**Inactive edges.** The E sites lie in strict convex order. A minimum pair within E must be consecutive in that order, and an I site has at most three minimum neighbors in E, with sites attaining three independent in the minimum graph on I. These are the two local boundary arguments of [2249 §2](../n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md): outward unit normals from supports strictly expose against all isolates and, for sites at mutual distance ≤3m, fit a common open 120° arc since D+3m<√3 by (1). The arguments use gaps of at least 60° on a minimum circle and the angular cells of those normals; no length-count or cut hypothesis enters them. With i≤3, at least max(0,eᵢ−1) members of I lose a contact if there are eᵢ internal minimum edges, because the nonsaturated sites cover all edges (for three edges the graph is a triangle). For i≤2 one can use eᵢ itself. Thus pairs touching I cost at most 3i+[i=3].

At any minimum edge XY in E the support sets must be nested by inclusion. Otherwise take R supporting X only and T supporting Y only. Subtracting squared distances gives

    2δ ≤ XR²−YR² + YT²−XT² ≤ 2m·RT.

This forces RT>1 by (6), excluded by (7) and its one-step consequence. Let k count successive pairs in the full cyclic list of E which cannot be minimum; at first count just the incomparable support pairs. There are at most b−k minimum edges within E. With α=a+u−F, the inequality μ(m)>n now requires

    α+k ≤ ε+2i+[i=3]−1.                                        (8)

**First minimum screen.** Use the full list with each support's actual singles followed by its selected junction with the next support, if any, including the wrap. Bound F as follows:

* P,W can attach only to singles at U,V respectively. For the edge star, A,B similarly need singles at B,A. For the fork, the number of attached leaves is at most the smaller of 2+u and the number of singles at B.
* The three path pivots use only their own selected seams. The fork pivot B can attach only if u=0 and AC is selected.
* In the fork with u=0, AC selected and some path seam selected, use zero in place of the upper bound one for ε **when using all these pivot allowances**. Indeed if ε=1 then AC=m, hence m≤f(m) by the selected AC seam. Every path seam is longer than w>m by the active-separation test, so its selected displacement is >f(m)≥m. At least one allowed attachment is then lost, paying for ε.

After this test all remaining populations satisfy u=0, i=2 or 3, both switches unit and all three path seams selected.

**Second minimum screen.** The two unit switches give PQ=QW by the strictly monotone hinge identity in §4. Also min(PQ,UV)<1/2: otherwise the hinge decrement at PV is at least its value at chord lengths 1/2,1/2, namely (1−1/(8D²))/2>p, contradicting PV=1. Since both seams are selected,

    m ≤ f(min(PQ,UV)) < f(1/2).

Every seam junction attached at m therefore has span <1/2. No minimum edge in E can touch this junction. Indeed nesting permits only a neighboring single with one of its supports, say T from the seam TR. For that single Y and the junction X,

    δ ≤ XR²−YR² ≤ 2m·TR

by XT=YT=1, contradicting (6). Thus also count every consecutive pair touching an attached seam as lost in k, taking the union without repetition.

Enumerate which selected seams attach: the two outer path pivots U,V do so together or not at all, by equality of their displacements; the central pivot and an available fork pivot are separate choices. Use these attachments instead of all pivot allowances in (8). If the fork seam is selected and any path pivot is attached then ε=0 by the preceding argument. The screen requires just one feasible choice. Its counts are:

| H | expanded in (5) | after first minimum screen | after second |
|---|---:|---:|---:|
| PQWAUVB | 128 | 18 | 4 |
| PQWACUVB | 2,126 | 19 | 4 |

## 7. Eight terminal profiles

All have e=6, i=3, u=0. The strings give the numbers of singles in the indicated cyclic order; all junctions **except** the listed pair are selected.

    order       absent sides    singles     n
    PQWAUVB       AU,VB         0001111    19
    PQWAUVB       AU,WA         0001111    19
    PQWAUVB       BP,VB         0001111    19
    PQWAUVB       BP,WA         0001111    19
    PQWACUVB      BP,WA         00000111   20
    PQWACUVB      BP,WA         00000112   21
    PQWACUVB      CU,WA         00000111   20
    PQWACUVB      CU,WA         00000112   21

**The edge star.** This is the only place using the failure assumption beyond the three rich lengths. At n=19 there are exactly nine lengths by [1016](../../notes/Fathom-proof-batch-2026-12-11-1016utc.md); the seven lengths below one have successive ratios through one less than two by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md). Apply the **local claim** of [1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md), not its nine-hull conclusion. Use any selected ordinary side and its reading:

    selected    six letters in the order of 1838    forbidden mark
       VB                  U V B P Q A                    VP
       BP                  Q P B V U A                    PV
       AU                  V U A W Q B                    UW
       WA                  Q W A U V B                    WU

In each cyclic reading (either orientation), entries 1–4, 2–5 and 3–6 are diameters; other diameters are allowed. The three low pairs 1–2, 4–5 and 2–3 are exact support pairs of three distinct selected junctions. Together with any seven other isolates these are ten mutually low sites within one of every letter. Also D<6/5. The indicated mark joins entries 2 and 4, forbidden by the claim. But both switches are unit.

**The fork.** In all four fork profiles, the following three equalities would have to hold simultaneously:

    WJ(AC)=UJ(AC)=BQ=d.                                          (9)

For clarity, the checker verifies all three are present as candidates and repeats the deletion test after adding their triple as a forbidden group. The remaining budget uses the actual s,i,u, subtracting (s−s₀)+(r−i−u) from (4); no code still has positive excess. We prove that this additional conflict is valid.

The three active vertices B,U,W are a unit equilateral triangle. Put

    B=(0,0),     U=(1/2,H₀),     W=(−1/2,H₀),     H₀=√3/2.

By (9) the selected junction J(AC) is on the vertical axis. So is B, another point equidistant from A,C. Thus A,C are mirror images, with C to the right: otherwise the sides WA, CU would cross (collinearity is also excluded). Reflection swaps U,W and C,A. It therefore swaps P,V since

    CP=AV=1,      UP=WV=D,

and P,V lie on the respective sides of the lines CU, AW containing B, by strict convexity. This chooses only one of the two possible circle intersections on each line's prescribed side. As PV=1, P,V have horizontal coordinates −1/2,+1/2 in that order: the opposite assignment would prevent the two diameters PU,WV from crossing. Hence

    P=(−1/2,H₀−√p),      V=(1/2,H₀−√p),
    Q=(1/2−√(1+3p/4), H₀−√p/2).

The alternative heights for P,V would make BP>1; the other intersection for Q at distance D from U,V gives BQ>1. In particular BP²=1+p−√(3p). Since C has positive first coordinate, |C|=D and Q−P has negative first coordinate and second coordinate √p/2,

    CQ²−BQ² = D²−2C·Q = 1−BP²−2C·(Q−P)
             > √p(√3−√p−D) ≥ 0

using CP=1 and (1). But CQ is neither a diameter nor a possible unit by §1, so CQ≤d=BQ. This contradiction validates the conflict, closes the last profiles and proves the theorem.

## Reproduction and scope

Run with Python 3.10 or later and assertions enabled:

    python3 -IB verify.py | diff -u replay.txt -

The enumeration uses only integers, sets and bit operations, with no coordinate search or floating-point pruning. There are 27,991,413 base codes before range tests, not that many geometric configurations. Neither the intermediate codes nor their terminal profiles are asserted realizable. The proof imports the indicated earlier local results and the nineteen-point length-count reduction. It establishes existence of a second rare distance, not a bound on a prescribed third rank.
