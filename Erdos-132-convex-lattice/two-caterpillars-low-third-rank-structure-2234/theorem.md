# Two diameter trees with a low third length: a unit-path budget

Take distinct sites in the plane with three largest distinct lengths normalized to

    D > 1 > d,                   d ≤ 2−D.

Suppose the diameter graph has exactly two nontrivial components, both trees. There is no restriction on isolated sites or tree sizes. Call each diameter endpoint active, and call two sites mates when joined by a diameter. A pivot is a vertex with at least two mates; diameter leaves are counted also at both ends of a one-edge tree. Write μ for unordered multiplicity. We will assume μ(1)>n for the structural conclusions, not for the ledger identity.

We show that the high unit positions have a deficit of at most **two ends** even for arbitrarily long backbones and arbitrary pendant fans. This is a necessary structure theorem, not an exclusion of all the resulting configurations. There is **no** assumption comparing 1−d² with D²−1.

## 1. Definitions and conclusions

The two trees are caterpillars. At each pivot keep its first and last mates in hull order from the pivot and set aside the intervening leaves, leaving a reduced active polygon. This defines the polygon only; all counts and all unit neighbors in the theorem are on the **original** sites. Each pivot O gives one seam between its extreme mates M,N. The other four sides are called ordinary, paired into two jumps: each pair AB,RS in cyclic order A,B,R,S has AR=BS=D. The order facts are justified below.

The inactive sites are partitioned into C, E, I:

* C consists of endpoints of cuts, the unit pairs of inactive sites;
* E consists of the other sites with unit neighbors;
* I consists of the rest, i=|I|.

Each cut joins the two gaps of one jump. A jump is occupied if some such cut occurs; let q be the number occupied. Put ℓ=number of components of the cut graph on C minus q (zero when C is empty). There are four possible active-to-cut arms per occupied jump; let f be the number of missing arms out of 4q (§2).

Each member of E has one or two active unit neighbors. A side of the reduced polygon is **selected** if some member of E has its two ends as unit neighbors. Write m₀ for the number of unselected ordinary sides of **vacant** jumps.

Let T consist of all active sites except pivots whose seam is selected. Let b(Y), at an active Y, be its number of unit neighbors in the active sites **together with C**, not E. Put G equal to the active unit graph restricted to T, counting isolated vertices as one-vertex paths.

**Budget.** All active unit edges and all arms use only T as active endpoints, b(Y)≤2, and m₀≥2−q. We have the exact identity

    μ(1)−n = 2 − [ i+ℓ+f/2 + (m₀−(2−q)) + ½ Σ_{Y∈T}(2−b(Y)) ].        (1)

In particular under μ(1)>n, the bracket of nonnegative terms is ≤1, including when d=2−D. The number P of path components of G satisfies

    P + i+ℓ+f + (m₀−(2−q)) ≤ 2q+1.                                    (2)

* **Occupied branch (q≥1).** G has no cycles. T, including every diameter leaf, lies on at most 2q+1 disjoint unit paths. Counting two ends at a singleton, all but at most two ends have arms.
* **No cuts (q=0).** At most one path occurs. If there is no unit cycle, all of T is a single path, i=0, and exactly one ordinary side per jump is selected. Otherwise §4 gives a necessary description of each unit cycle, not a proof that the cycle configurations are impossible.

## 2. Polygon, boundary and arms

Use the diameter word of [1867, The jump word](../second-distance-occupancy-defect-1867/theorem.md) and the cut ledger of [1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md). Here is the needed order reasoning, also for q=0. All active sites are strictly exposed by their mate disks, and any two disjoint diameters cross by strict diagonal sums. In active order of period a (the total number of active sites), list oriented diameters (i,j) with i<j<i+a lexicographically. The second index cannot decrease since this would nest disjoint diameters. Every index occurs in both coordinates. Thus steps are (1,0),(0,1),(1,1), and mate blocks are consecutive. The order-preserving map (i,j)↦(j,i+a) advances a half-period since its square translates by (a,a). In a half-period there are a−2 diameters and a total coordinate increment a, giving two simultaneous steps. Starting just after such a step, the two coordinate lists occupy successive disjoint hull intervals: up to the next half-period they run respectively from i to j−1 and j to i+a−1 for initial cell (i,j). Each simultaneous step starts a tree, each single step adds one leaf to the tree under construction.

Every maximal run of like single steps gives exactly the mate list of one pivot. A strict inner mate in this list is a leaf since its coordinate occurs in just that one cell. After setting these inner leaves aside, each pivot still has its extreme mates. The shortened runs alternate within a component, giving a path per component (one edge when there is no run). Each same-row gap within a component of this reduced order is one seam and each pivot yields just one; the four gaps of simultaneous steps are unchanged and give the ordinary sides. This also proves the caterpillar assertion.

The active sites together with C are in strict convex position (use a cut partner's unit disk). A cut crosses every diameter and every disjoint unit edge by the half-lens observation in 1960 §1. With a cut as separator, the diameter cells on its two open hull chains again start and end at their two respective extremes: the cut lies at the simultaneous step at the half-period boundary. As in 1960, on each occupied jump, in the two open gaps written in forward order, the cut cells advance coordinatewise by single or simultaneous steps, covering each cut endpoint in the lists. Thus the number of cuts is |C|−q−ℓ. Each of the two start endpoints can meet only the opposite first cut site at one, and the two end endpoints only the opposite last. These are all possible active neighbors of C by 1960 §2, with no leaf deletion. Hence there are 4q−f actual arms, counting both extremes even on a singleton list. No E site can have the two supports on one occupied side, since its two unit edges would both cross a fixed cut across that jump.

We give details for the other boundary positions. All sides of the quadrilateral of any jump have length at most one, by the component order, so D≤√2 by summing their squares and comparing the two diagonals. Siblings have distance strictly less than one by [2156 §1](../short-sibling-pruning-credit-2156/theorem.md), using the other component.

Consider the intersection K of closed unit disks at the reduced active sites. A unit disk that contains two extreme mates strictly contains the intervening mates: it clips their pivot's D-circle to a short arc, with interior points of that arc strictly inside. Hence inner leaves give no additional constraint and never support an E site.

At each seam put

    M,N=(∓x/2,0),   O=(0,H),   J=(0,H₀),
    H=√(D²−x²/4),    H₀=√(1−x²/4),    w=H−H₀,    x=MN<1.

Then J is strict at every reduced center except its two supports. Indeed any site Z at distances ≤1 from both M and N has height at most H₀ so ZJ<ZO, enough when ZO≤1. The only mates of O in the reduced polygon are M,N. For any additional mate Z of M or N use the local crossing comparison [2219, fan §1 (4)](../connected-four-edge-backbone-with-leaves-2219/fan.md): e.g. for NZ=D, the diameters NZ and OM cross, ZM≤1 by the forest and ZO<1 by sibling separation, so ZJ<ZO. The other two-circle intersection is outside O's disk. At a center not incident to a seam, its row in its component is a singleton, so all its mates are leaves. A unit step toward one is strict at the other disks by convexity along that diameter; for a second mate the squared length is at most (D−1)²+1/D<1.

Consequently K has interior and every defining circle offers a positive arc (a seam contact is transverse). The arcs are connected as intersections of short arcs with a common point. Three tight circles are impossible: their normals would be in an open semicircle by the interior, and a middle one would have no feasible local arc on either side. At each boundary position the inward normals strictly expose the corresponding centers among the centers, by expanding the unit disk inequalities. Normal order thus gives the reduced polygon order on the boundary. This proves that every E site has at most two supports, and that each double belongs to one side, uniquely, with each side contributing at most one double. In particular the selected seam uses exactly J.

## 3. Two strict comparisons and the budget

At any active O, all other active sites and all cut endpoints have witnesses at scale D, namely their diameter or cut partners with disks containing the whole set. The [1899 diameter scan](../exposed-targets-pinned-distance-degree-1899/theorem.md) starting at a mate shows b(O)≤2. In hull order from O, each such unit neighbor is immediately before or immediately after the mates: all rays are acute to a mate ray by the diameter bound; after a first shorter visible site on a side the lengths strictly decrease. This uses **all** active and cut sites.

**Pivots.** If OZ=1 with Z active or in C and O a pivot, Z sees M,N within one. Otherwise Z and O would be siblings. The unit ray OZ lies strictly outside the wedge OM,ON by the preceding scan and strict hull order. Hence its angle with OJ is strictly greater than half the mate spread. Using the seam frame and 2Hw=D²−1+w² gives

    ZJ² > 1−2wH/D+w²
        = 1−(D²−1)/D+(D−1)w²/D > (2−D)²,

since w>D−1 (x>0). This is the external-ray computation in [2219, vacancy §2](../connected-four-edge-backbone-with-leaves-2219/vacancy.md). But ZJ<ZO=1 by the lens comparison. If J were selected, this would be an actual distance in (d,1), which is impossible. Thus b is zero at every omitted pivot.

**Opposite ordinary sides.** Suppose both sides AB,RS of a vacant jump are selected, with respective E sites Z,T. At A the unit ray toward Z is strictly on the opposite side of AR from B. To see this, put x=AB≤1 and let θ=∠BAR. Since RB≤1,

    2Dx cos θ ≥ D²+x²−1 > Dx²,

where D²−1>(D−1)x². Thus θ<acos(x/2). Also ∠ZAR≤acos(D/2)<acos(x/2) by RZ≤1. If Z were on the closed B side of AR, ∠BAZ would be less than acos(x/2), contrary to AZ=BZ=1. Applying the argument at R gives RT strictly opposite S relative to RA. As B,S are on opposite sides of AR, the rays AZ,RT deviate to opposite sides of the line. With α=∠ZAR and β=∠TRA, both positive and <π/3, we obtain

    ZT²−(2−D)²
     = 2D(2−cos α−cos β)−2(1−cos(α−β)) > 0.

Indeed |α−β|≤max(α,β). This contradicts ZT≤d because two members of E cannot be a cut. Thus m₀≥2−q, also when some side of the quadrilateral is unit.

Write j for the number of selected sides and s for the number of E singles. There are a−|T| selected pivot seams, so j=a−|T|+4−2q−m₀. If e is the number of active unit edges, all in G by the pivot comparison, then

    n = a+|C|+s+j+i,
    μ(1) = e+(4q−f)+(|C|−q−ℓ)+s+2j,
    Σ_{Y∈T} b(Y) = 2e+4q−f.

These are (1) by subtraction. Every component of G is a path or a cycle, so P=|T|−e, and substitution proves (2) when μ(1)>n. The number of unattached path ends is exactly Σ(2−b(Y)), as a singleton has two ends. Since leaves are never omitted, T is nonempty. Thus (2) proves the no-cycle conclusion at q=0; in that case P=1 and m₀=2, forcing one selection in each vacant jump.

## 4. Cycles: the two possible shifts

Let a unit cycle in G have m vertices C₀,…,C_{m−1} in the **active hull order**, not the order of traversal. The following restrictions do not assume unit richness. In particular, they show that q must be zero.

In the full active lift denote first and last mates by F(i),L(i). We have L(i)≤F(j) for i<j<i+a: otherwise i<j<F(j)<L(i) gives disjoint nested diameters. At a cycle vertex both unit flanks are used, so its neighbors are F(i)−1 and L(i)+1. The two operations restrict to inverse permutations on the cycle. Indeed if j=F(i)−1, the return at j cannot also be first-minus-one: F(j)=i+a+1 would force crossing to fail for the diameters (i,j+1),(i+1,j). Here j=i+1 would already make F(j)=j+a and j=i+a−1 is impossible. Thus L(j)+1=i+a. This left inverse on a finite set proves the assertion.

The first-minus-one lift is nondecreasing, commutes with period a and is injective modulo a on the cycle. Therefore it is a fixed forward cyclic shift k there: the m strictly positive increments in cycle-index units sum to m. Its inverse is shift m−k. Since the two neighbors bracket the mate block, 1≤k<m−k and each C vertex has

    t=m−2k−1

diameter neighbors on the cycle. The forest gives mt/2≤m−1, hence t=0 or 1. Also gcd(m,k)=1 since these unit edges form one cycle.

If q≥1, a fixed cut separates the cycle vertices into two contiguous blocks, with every cycle edge going between them. This rules out odd m. For even m=2h we have t=1 and k=h−1. One block contains h consecutive vertices, whose first and last are joined by a unit edge, again impossible. This proves the occupied-branch assertion in §1.

For completeness the following classification is necessary at q=0. A gap here is the open interval of **active vertices** between consecutive C vertices in the cycle's hull order; it is not an ordinary side of a jump. To avoid confusion, C with an index denotes a cycle vertex even though the cut set C is empty. Every active site in a gap has exactly the cycle mates obtained from the open intervals between the two unit neighbors of the cycle vertices: these intervals of active indices are precisely their diameter blocks.

**Odd case t=0.** Here m=2k+1. Each C vertex has as its entire mate set the nonempty gap between its two cycle neighbors. This assigns the m gaps bijectively to the m vertices, with each outside active having just one cycle mate. Call that mate its owner. The spoke stars are disjoint trees covering the active set; the remaining m−2 diameters join those stars. Such joins are only between owners consecutive in unit traversal. In fact the contiguous mate block of an outside active contains its owner and no other cycle vertex, so any outside mate lies in one of the two gaps touching that owner. These are exactly the gaps assigned to its two unit neighbors. For either such join the outside mate must be the extreme of that gap nearest the owner: another intervening member of that gap would also be its mate, making a cycle with the two members' common owner. The reverse statement fixes the other endpoint too. Thus contracting the spoke stars gives the traversal cycle with two edges omitted. This does not exclude the odd case.

**Even case t=1.** Here m=2h, k=h−1 and h is even by coprimality. Opposite vertex pairs are diameters. An outside active W in gap i (from C_i to C_{i+1}) has precisely the cycle mates C_{i+h}, C_{i+h+1} (indices modulo m). There is at most one outside active per gap because two would share both mates. Opposite gaps cannot both be filled: together with the two paired cycle diameters this would give a six-cycle in the diameter graph.

There are no diameters between outside actives. For W as above, any such mate W′ must lie in a gap immediately before, between or after those two cycle mates, by contiguity. In gaps i+h−1 or i+h, W′ is a mate of C_i and gives the diameter cycle W,W′,C_i,C_{i+h},W. In gap i+h+1 use W,W′,C_{i+1},C_{i+h+1},W. This proves the assertion. Thus if there are z outside actives, h+2z=2h+z−2 by the forest count, or z=h−2. In particular every outside active has diameter degree two. This does not exclude the even case.

At m=4 the cycle is a unit rhombus with equal diagonals, hence a square, D=√2 and z=0. An inactive point would need at least two unit supports since it cannot see opposite corners both within d≤2−√2<D/2. There are no cuts, so every inactive site is a selected junction. There are at most two such sites by the vacant-jump rule, giving n≤6. This bound is attainable: to the square (0,0),(1,0),(1,1),(0,1) add (1/2,√3/2),(1−√3/2,1/2). Their mutual distance and their four subunit square contacts are all √(2−√3)<2−√2. The two opposite corner pairs are diameters and there are eight unit pairs.

The classifications describe active **unit** cycles, not diameter cycles; the theorem gives no implication that all unoccupied configurations are impossible or that their third length must be rare.
