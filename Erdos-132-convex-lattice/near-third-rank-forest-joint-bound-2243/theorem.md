# A joint bound at ranks two and three for diameter forests

Let S be a finite set of n distinct planar sites with largest three distinct distances D>1>d after scaling, and write μ for unordered multiplicity. Assume

    D+d ≥ 2.

Suppose the diameter graph has h≥2 nontrivial components, all trees, and if h=2 suppose at least one tree is not a star (a single edge counts as a star). Other sites are arbitrary diameter isolates. Neither of the two lower ranks is assumed rich.

Let a be the number of active sites, the endpoints of diameters. Every tree reduces to a path by suppressing the strict inner mates at each pivot, as specified below. Write t for the number of active sites left and b for the number of trees with two or more edges.

**Theorem.** With all distances and multiplicities on the **original** set,

    μ(1)+μ(d) ≤ 2n+t+28h.                                      (1)

More precisely, with notation below,

    μ(1)+μ(d) ≤ 2n+t+b+15h+12q−z−f−(s−12h)₊−2Σ_O (k_O−2)₊ .   (2)

Here x₊=max(x,0). In particular for two trees in the theorem the additive term beyond 2n+t is at most 56. This is a structural estimate, not a claim that one of these two ranks is rare. See [2100](../top-three-path-forest-obstructions-2100/theorem.md) for simultaneous excess on path forests.

## 1. Geometry and notation

Use the [diameter word and cut ledger, 1960](../unit-cut-diameter-component-ledger-1960/theorem.md) and [active strip, 2238](../near-diameter-active-strip-classification-2238/theorem.md). We recall the conventions. In cyclic order of the strict active polygon, list oriented diameters (x,y), x<y<x+a, over all lifts in lexicographic order. The second coordinate never retreats by crossing of disjoint diameters; the steps are X=(1,0), Y=(0,1), B=(1,1). Reversal advances a half-period and interchanges X,Y. A half-period has h simultaneous steps B since the number of diameters is a−h and the total coordinate increment is a. Starting just after a B, the first and second coordinate lists in a half-period are two disjoint successive intervals (from x to y−1 and y to x+a−1 for the initial cell (x,y)). Each B starts a component and each single step adds one new active site.

Each maximal nonempty run of identical single steps is a pivot O with at least two diameter mates, in consecutive order. The strict inner mates, numbering k_O (run length minus one), occur in just one cell apiece and are leaves. Set u=Σ_O k_O=a−t. Shortening each run to one step leaves a path in each tree, including an unchanged one-edge path. Call the retained sites the core. Its polygon has seams MN joining the two extreme mates of a pivot and ordinary sides in h opposite pairs or **jumps**, the two gaps advanced at each B. In particular the open ordinary gaps contain no original active site. Every tree gives one consecutive block on either coordinate list.

Write A for the set of all active sites. Split their complement into

* C, the endpoints of **cuts** (unit pairs of isolates), c=|C|;
* E, the remaining isolates with a unit neighbor, necessarily active;
* I, the isolates with no unit neighbor, i=|I|.

Sites of I have every distance at most d. No point is deleted from the multiplicities and no rank is reassigned. By 1960 §§1–2, each cut joins the gaps of a jump. For an occupied jump its two lists of C sites in forward order give a staircase of unit cut cells advancing by the three types of steps from first-first to last-last. Let q count occupied jumps, ℓ the total simultaneous steps of these staircases. There are c−q−ℓ cuts. The only active-to-C unit pairs are arms: first site of either list to the starting active of the opposite gap, and last site to the terminal active there. Write f for the number missing among the 4q possible arms. With no cuts take q=ℓ=f=c=0.

Here D<6/5. For h≥3 choose diameters in three distinct trees. Some two of their unoriented directions have gap at most π/3; orient the vectors to give that angle. The norm of their sum is at least √3 D and at most 2 by regrouping across the trees. For h=2 take the two end edges of a three-edge diameter path in one tree and a diameter in the other. For the three successive direction gaps g modulo π, 2D cos(g/2) is bounded above by 2 at each gap involving the latter tree and by D+1 at the third. If D≥6/5 their half-gaps sum to more than π/2 since 2 acos(5/6)+acos(11/12)>π/2 (compare 7/18 with √23/12). Thus

    d>4/5,       D²<1+d²,       D/d<3/2<φ=(1+√5)/2.           (3)

The core and C form a strict polygon H by their diameter and cut witnesses. All its sides are ≤d. For the seams this is [2156 §1](../short-sibling-pruning-credit-2156/theorem.md): two mates are on one side of a diameter in another component and in both its unit disks, so are strictly closer than one. An ordinary side still present cannot be unit: for h≥3 exchange it with a diameter in a third component, while at h=2 use a diameter of the nonstar disjoint from the side (the tree has two disjoint edges). The two diagonals would have to be diameters by strict diagonal sum, impossible across the components. Sides touching C are subunit by the cut and arm inventory.

The intersection K of the unit disks about the core is unchanged on adding the inner mates as constraints: the short diameter arc between the extremes has its interior strictly inside any unit disk containing those extremes. Thus no isolate has an inner mate as a unit neighbor. At each seam MN put

    M,N=(∓x/2,0),   O=(0,H₁),  J_O=(0,H₀),
    x=MN, H₁=√(D²−x²/4), H₀=√(1−x²/4).

We use the local proof of [2234 §2](../two-caterpillars-low-third-rank-structure-2234/theorem.md), which needs neither h=2 nor a third-length threshold. In detail J_O is a strict contact except at M,N. Every Z in the unit lens of M,N has height ≤H₀ and so ZJ_O<ZO. This suffices for all isolates and core sites with ZO≤1 in that lens, and OJ_O<1. For additional diameter mates Z of either support use the crossing comparison [2219, fan §1 (4)](../connected-four-edge-backbone-with-leaves-2219/fan.md): the other support has distance ≤1 from Z by acyclicity, so ZJ_O<ZO<1. Inner mates lie strictly inside by the arc observation. The other unit intersection misses O's disk. At any core vertex on no seam all mates are leaves; a radial unit step toward one is strict at every other site (convexity along that diameter, and squared distance at any other mate bounded by (D−1)²+1/D<1). This also gives witnesses for those vertices.

Consequently every H vertex is visible at unit scale: an enclosing unit disk, not necessarily centered at a site, touches it. Use a cut mate for C. Each core circle has a positive boundary arc on K, by transverse seam contacts or the strict radial steps. The arcs are connected by short-arc clipping. Three tight circles are impossible: their normals lie in an open semicircle by an interior point and a middle normal would preclude a positive arc. The arcs follow core order, by the rotating inward normals strictly exposing their centers among the core sites as in 2234 §2. Thus the sites of E are s singles and j doubles, one or two unit supports respectively. Each double belongs uniquely to a core side and there is at most one per side. Define z as the number of core vertices without **any actual** unit neighbor in E or C. Writing e for active unit pairs, we have

    n=t+u+c+s+j+i,       μ(1)=e+c+3q−ℓ−f+s+2j.              (4)

## 2. Mixed support payments

We price all unit and third-rank active pairs jointly with a portion of the mixed third-rank pairs. Hereafter all references to targets, contacts and charged pairs are at d unless another length is given. Let L₁ count the pivots with k_O=1, L₂ the pivots with k_O≥2 (not the run notation of 2238).

By [2238 §§1–3](../near-diameter-active-strip-classification-2238/theorem.md), applied on the **original** polygon, active pairs at one or d lie in the arrays of the turns and jumps. This uses strict diagonal exchange, so includes D+d=2. The first cells use at most t−b positions (a−b−u there), with at most 2b further cells at jumps. Indeed there are b nonempty blocks of singles per half-period, one for each tree with at least two edges; the two orientations together give at most one extra at either end of such a block. At turns there are at most two extra positions per loaded pivot, one at each end of its run. Keep the **actual** number r of such extras from pivots counted in L₁. Thus

    e + #(A,A) ≤ t+b+r+2L₂,                                 (5)

where #(F,G) counts unordered d-pairs between the indicated classes, once also when the classes agree.

**Mixed slots.** Every E-to-H contact may be billed to a unit support M of the E site and an H neighbor N of M. On each oriented side M→N this costs at most one. Here and below a double is billed only once per contact, not once per support.

We give the geometric details to cover occupied as well as empty gaps. An isolate on the exterior closed side of an H side MN is strictly closer to both ends than MN, excluding the ends themselves. For a seam or two cut sites sharing a partner, use the common witness (radius D or one): the isolate is in the unit disk about the witness and on the exterior, so is in the disk about the midpoint with radius MN/2 by subtracting squared heights. Otherwise use the local [1963 exterior comparison (1)](../matching-junction-locality-1963/theorem.md): two inner witnesses U,V with MU,NV≥1 and NU,MV,UV≤1 suffice since the isolate is within one of both. Use the opposite mates for an ordinary unoccupied side, and partners on the opposite list for two consecutive cut sites without a common partner. For an end side M X₁ with M an active and X₁ the first cut site, take the opposite starting active R and first cut site Y₁: MR=D, X₁Y₁=1 and the other three comparisons hold. Reverse at list ends.

From an E site, therefore, all support and contact vertices of H occur in polygon order. More precisely at an exterior site use the far visible-in-angle chain (the far intersections of rays sweeping the polygon); the near sides and their limiting tangent ends cannot contribute. On a side omit its two ends and use the inward semicircle; at an interior site use cyclic order. Starting from a unit support toward a contact, the deviation is acute by (3). By the [1899 unit scan](../exposed-targets-pinned-distance-degree-1899/theorem.md), no intervening H vertex may be subunit: it is visible, so subsequent lengths would strictly decrease. Thus the last unit support on the way to a contact is adjacent to it in H. At the support M all E rays lie strictly within the polygon angle by the exterior-side test. Along the unit rays distance to a fixed adjacent N varies strictly monotonically by angle from MN. This proves the slot claim. There are at most 2(t−z) slots since a support must have an actual unit neighbor.

**Excluding slots.** Each of the r extras in (5) comes from a pivot O with mates M,B,N in order, B the unique inner leaf. Choosing the orientation from the appropriate end of its run, the extra is PN=d where

    PM=D,    PB=1,    OP≤1.

Indeed in the turn with cells (w−1,v),(w,v),(w,v+1), for an extra at (w−2,v+1) take O=v, M=w, B=w−1, N=w−2, P=v+1; reflect for the other kind. PB is the required unit first cell. O,P are siblings and the diameters PM,ON cross. No assumption that P is retained is needed.

This excludes the mixed slot N→M: an isolate Z with NZ=1,MZ=d has BZ≤d since B cannot support an isolate. The local missing-junction debit in [2219 fan §2](../connected-four-edge-backbone-with-leaves-2219/fan.md) gives PN<d, impossible. Its hypotheses are precisely the indicated crossing, angle bounds by 2 asin(1/(2D)), PM=D, PB=1, OP,PN≤1 and the isolate inequalities. The slots so excluded are distinct, opposite orientations at one seam or at different seams. Let r₀ count those with N among the z sites. Thus

    #(E,H) ≤ 2(t−z)−r+r₀.                                  (6)

All contacts of inner leaves to isolates together cost at most 2(L₁+L₂)−r₀. Indeed, by the diameter arc test of 2219 fan §1, at most the leaf nearest M can meet an M-unit isolate at d, likewise at N, and these are all possibilities. For clarity, strict angular convexity of squared distance to an isolate on the diameter arc implies that at any inner contact one adjacent mate is farther, hence at one and an extreme. For one leaf B and support M there is at most one such isolate: put M=(0,0), B=(x,0), O=(x/2,H') above. The isolate has first coordinate (x²+1−d²)/(2x); nonpositive height would give squared distance to O at least D²+1−x>1. Thus each extreme supplies at most one slot. No contact of this kind goes to I, and each of the r₀ absent supports separately removes its oriented slot here. This is why (6) need not subtract r₀ twice.

Combining with (5) gives, for A₀=A minus the core,

    e + #(A,A) + #(E,H) + #(A₀,C∪E)
        ≤ 3t+b+2L₁+4L₂−2z.                                 (7)

## 3. End positions and the remaining supported pairs

**Cut contacts.** At any H vertex there are at most two H contacts by 1899, using a diameter or cut ray, with (3). At a cut endpoint the H vertices above d are its opposite interval of cut partners and any present arms. They are consecutive, including the possible arm at each end. A contact must immediately flank this block by the same scan. A core contact therefore belongs to an active end of that opposite list or the very next H vertex beyond such an end. Over both lists of one jump there are at most eight candidate core vertices, each meeting at most two C sites at d. Writing A₁ for the core gives

    2#(C,C)+#(C,A₁) ≤ 2c,          #(C,A₁) ≤ 16q,

and consequently

    #(C,C)+#(C,A₁) ≤ c+8q.                                    (8)

**Deep supports.** In each reduced diameter path call a core site Y deep if it is at graph distance at least three from both terminal sites on that path. There are at most 6h other core sites. We claim that an E site supported at a deep Y has **no** contact with another E or I site.

Write X,Z for the two path neighbors of Y. Its unit arc on K has ends J_X,J_Z by §1. For F in E or I, if XF≤d then J_XF<XF by the lens comparison. If XF=1, F is on the unit arc at X, with ends J_Y,J_V for the other path neighbor V of X, also a pivot. Both ends are strictly closer to J_X than 2−D by the adjacent-pivot calculation [2219 vacancy (15)](../connected-four-edge-backbone-with-leaves-2219/vacancy.md). To state why that comparison transfers, at adjacent pivots with spreads α,β the other two extreme mates are distance ≤1, since the diameter graph is a forest. Their crossing gives 8D² sin(α/2) sin(β/2) cos((α+β)/2)≥D²−1. These, the angle upper bounds from sibling separation and D<6/5, are the inputs to (15). The directions of the two offsets lie on the same side of the common diameter by the crossing of the two other extreme spokes. The calculation uses no condition on selection or the number of inner mates. On the unit arc at X distances to J_X are bounded by the larger endpoint distance: all rays in question, including XJ_X, are in the open semicircle toward a diameter mate since the points lie in K. Thus J_XF<d also in this case. Reflect at Z and use the identical endpoint comparison at Y for distances to F. This proves the claim, including d=2−D.

Let E* consist of E sites with some contact to E or I. On any one unit arc only the first or last E site in angular order can belong to E*, since every E or I site is within d of the whole list and an internal distance would be strictly smaller than an end distance. Every support of an E* site is nondeep, so

    |E*| ≤ 12h,              #(E,E) ≤ 12h.                    (9)

The edge estimate follows from the planar diameter bound on E*, since every E-to-E distance is at most d (or there are no such edges).

## 4. The unsupported pins

Fix a pin U in I. Its d-target rays lie in an arc shorter than 120° by (3) and [1908](../golden-ratio-middle-contact-1908/theorem.md). Call targets strictly between the first and last rays middle; if there are at most two there are none. Two facts are important:

1. A middle target has no inactive unit witness (actual isolate at one). Indeed 1908 would force that witness to be at diameter distance from another target. Thus no C or core target with such a witness can be middle.
2. If B is middle at U, no other pin in I can see B at d. Its closed d-disk contains the two outer targets. On the d-circle about U that disk cuts out a short arc, because the centers differ. The intervening B lies strictly inside.

It follows that the number of middle active incidences over all pins is at most z (no hidden leaf meets I by §2). Middle E incidences total at most min(s,12h)+2h: singles here belong to E*, and a seam junction is strict by J_OF<OF≤d for every F in I. This leaves at most one double per ordinary side. Write T for the number of middle incidences to other members of I. Then

    #(I,A∪C∪E)+#(I,I) ≤ 2i+z+min(s,12h)+2h + T−#(I,I).        (10)

We prove

    T−#(I,I) ≤ h+q+ℓ.                                         (11)

A positive contribution on a particular edge UV inside I requires V middle at U and U middle at V. In that case each has degree one in I by fact 2, so the edge is isolated there. At U there are two d-targets **outside** I bracketing V; likewise at V.

Every such edge crosses every diameter, cut and arm, indeed every pair longer than d. For the d-disks at U,V contain the entire set: on one closed side of their common line two further points have separation strictly below d by the half-lens proof in [1960 §1](../unit-cut-diameter-component-ledger-1960/theorem.md), scaled by d. Also each endpoint is strictly exposed by the other disk. As in the diameter-word proof of 1960, taking the two open chains divided by UV as coordinate lists for all diameters shows that U,V lie in paired open active gaps of a jump. This uses the **full** active polygon. Within a vacant jump there is one pair of gaps. At an occupied jump suppose U,V insert after l and r cut sites, respectively, in lists of lengths x,y. Every cut cell must be in the lower part (indices ≤l and ≤r) or the upper part (both larger), by crossing. The first and last cells force (l,r)=(0,0),(x,y) or an interior split of the list of cells; any interior split must be at a simultaneous step and fixes (l,r) uniquely. Hence across all jumps there are at most

    h−q+2q+ℓ

possible pairs of open gaps in the cyclic A∪C order.

**At most one positive edge per such pair.** Suppose UV and U′V′ use the same paired gaps with V,V′ in the same one. They are disjoint by isolation and cross by the strict diagonal sum (all four exchanges are at most d). In the full hull order there is no strictly exposed E site between V and V′ on that gap. Its unit edge to an active support would have to cross both UV and U′V′; since the ends alternate, the support must lie between U and U′ in the opposite gap, which contains no active site. Nor is there any active or C vertex between V and V′ there.

Now take the two non-I bracketing targets at U. They and V are strictly exposed on the d-disk of U, hence in the same cyclic order on the hull as on that disk. Starting at V toward V′ through the gap, the bracketing target on that side cannot be reached before V′ by the preceding paragraph. Write B for that target. The hull arc from V to B through V′ thus faces the short circle arc from V to B (the other bracketing target lies on the complementary side). In particular V′ belongs to the closed circular cap between chord VB and that short arc: it is in the disk at U and on that same side of the chord by strict hull order. The d-disk at U′ contains V,B, hence strictly contains the open short arc by equal-radius clipping and the open chord by strict convexity. It therefore strictly contains the whole cap apart from possibly V,B, contradicting U′V′=d. This proves (11). No assertion of one edge per gap pair was needed for edges not middle at both ends.

## 5. Addition and scale

The d-pairs in (7), (8), (9), (10) are disjoint and exhaustive. Combining with (11) and then adding the non-active-pair unit terms of (4) gives

    μ(1)+μ(d)
       ≤ 3t+b+2L₁+4L₂−z+2c+2i+2j+s+min(s,12h)
         +15h+12q−f.

In particular the +ℓ for the unsupported exceptions cancels exactly with −ℓ in the unit count. Now 2L₁+4L₂=2u−2Σ_O(k_O−2)₊. Subtract 2n from (4) to get (2), and use b≤h and q≤h to get (1).

For the order of the t term, take the [2100 construction](../top-three-path-forest-obstructions-2100/theorem.md) with h=4, all four prescribed path orders at least four, total active order t unbounded and odd, H=t+4. Choose six inner sites in its notation. That theorem gives both lower ranks rich for large H and joint count 2n+H−16=2n+t−12. To check the side of our threshold, in its unscaled notation D>L>B are the three distances and r<1 the middle radius. There (L²−B²)/(D²−L²)=r and D=2cos(π/(2H)). It suffices to show D+B>2L, equivalently r<(3L−D)/(D+L) by squaring (2L−D>0). Put c₀=cos(π/H). The defining radius equation yields

    (1−r)(1+r+2c₀)=D²−L².

Since 2(1+r+2c₀)<8<(D+L)² for H≥21, we have 1−r>2(D−L)/(D+L), as required. Thus for bounded h the coefficient of t in (1) cannot be decreased uniformly. There is no claim of optimality for the h term or of solving the unrestricted rarity question.

The optional [diagnostic](verify.py) checks short staircase splits, a crossing test, single-load local charges and the ledger algebra. Run python3 -IB verify.py and compare with [replay.txt](replay.txt). The proof is independent of these finite checks.
