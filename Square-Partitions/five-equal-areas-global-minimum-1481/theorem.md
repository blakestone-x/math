# Five equal areas in a square: the disconnected case

**Theorem (computer-assisted).** Among partitions of the open unit square Q into five measurable sets Eᵢ of area 1/5, modulo null sets, the minimum internal length counted once is

    M = 2 + 2√((1−√3+π/3)/5) = 2.502112930427… ,
    L = ½∑ᵢ P(Eᵢ;Q).

Equivalently, the minimum sum of the five planar perimeters is 4+2M. No connectivity, prescribed interfaces, regularity or symmetry of the competitors is assumed. This is a minimum-value claim, not a uniqueness or priority claim.

The configuration and exact constant are prior work; see [OEIS A307237](https://github.com/oeis/oeisdata/blob/main/seq/A307/A307237.seq) and [the interior-face theorem, §1](../five-equal-areas-interior-face-wheel-bound-1474/theorem.md) for the earlier calculations and the attaining four-spoke wheel. The earlier [five-tip certificate](../five-equal-areas-connected-faces-wheel-minimum-1479/theorem.md) handled connected finite faces. Here we control the cost of connecting the pieces of a general finite partition and certify the resulting **unequal** areas.

## 1. The weighted cost of a face

Work initially with the same finite networks as in the [interior-face theorem](../five-equal-areas-interior-face-wheel-bound-1474/theorem.md): embedded piecewise smooth arcs, trivalent interior junctions, bends allowed, distinct degree-one tips on open sides and no other wall contacts. Closed curves are allowed. The connected open faces have five labels, distinct across every edge, with each label's areas summing to .2. Assume for contradiction L<M. Every face disjoint from the walls has area below .1 by that theorem. All decimal cutoffs in inequalities are exact rationals.

For a face of area a let P denote its relative perimeter, W the length of its wall trace and F=P+W/2. Thus

    ∑ F = 2L+2 < 7.0044,

using M<2.5022. Set

    c = 2√(5π/12 + √3/4 + 1/4),       w = 2√(2π/3 + √3/4).

We will prove that, in the sum of the F's, all but at most four faces can be charged w√a and the rest c√a, with c<w. This is an aggregate inequality, not a separate w√a bound on every face so charged.

### One wall or an adjacent pair

In the appropriate half-plane or quadrant the cost P+W/2 is at least w√a or c√a respectively. For this statement P excludes the designated wall or walls, and W counts the boundary on them. The estimate also holds for bounded filled sets used below. To see it, orient the free axes so the domain is x≥0, or x,y≥0. Intersect the unit disk centered at v=(1/2,0) or v=(1/2,1/2), respectively, with that domain to obtain K. Its area is w²/4 or c²/4. Indeed the half-plane area is π/2+arcsin(1/2)+√3/4. For the quadrant, relative to the disk center take the positive quarter disk, two strips of area ∫₀^{1/2}√(1−s²) ds each and a square of area 1/4.

Use the [anisotropic isoperimetric inequality, Figalli–Maggi–Pratelli (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf) on the set extended by zero to the plane. The integral of the support function h_K on outer unit normals is at least 2√(|K|a). Translation of K changes the integrand by a linear function of the normal, integrating to zero by flux; thus one may put the origin in the interior for the theorem. In the displayed placement, h_K vanishes on the wall normals and is bounded by 1+v·n on every other unit normal n. Flux gives ∫ v·n ds=W/2 on the nonwall boundary. The upper bound for the integral is therefore F, as required. An off-wall face costs at least 2√(πa)>w√a by ordinary planar isoperimetry.

### Opposite walls

If a face touches opposite walls, P≥1. Indeed for left and right contacts, by connectivity every vertical slice in the open square meets the face. Unless the slices full up to null sets have positive measure, almost every vertical slice crosses the internal boundary, giving ∫|n₂| ds≥1 on that boundary. If full slices have positive measure then almost every horizontal slice also meets the face. The full slices in each direction occupy measure at most a≤.2, so both internal integrals of |nᵢ| are ≥.8. Their vector has norm ≤P and ≥.8√2>1. In the plane the zero extension costs P+W≥2, since almost every vertical slice contains a nonempty bounded open portion and has at least two jumps, including possible wall jumps. Hence F≥1.5>w√.2. This handles contacts with three or four walls too.

### Nested contacts and the four discounts

The remaining faces contact exactly two adjacent walls. Classify by that pair; a face occurs in only one class. In a class choose in each face a simple crosscut between interior points of wall intervals on the two rays, with interior in the open face. These cuts are disjoint. Order by increasing distance from the corner on one ray; the endpoint order on the other ray agrees by Jordan separation. For each successive pair, write G for the inner face and H for the outer one. The bounded corner region of H's cut contains G by connectivity, even if the traces have additional intervals. As in [the nesting lemma, §2](../five-equal-areas-interior-face-wheel-bound-1474/theorem.md), take the bounded component J of the open quadrant minus the relative closure of H containing G. All of its interior boundary arcs border H. Filling it gives

    P(H) = P(H∪J)+P(J),          W(H) = W(H∪J)−W(J),

in the quadrant. No opposite wall is involved. The first equality removes exactly the interfaces along J and the second adds the disjoint wall traces up to endpoints. By flux of (1,1) on J, W(J)≤√2 P(J). By two reflections and planar isoperimetry P(J)≥√(π|J|). Thus

    F(H) = F(H∪J) + P(J) − W(J)/2
         ≥ c√|H| + (1−√2/2)√(π|G|)
         ≥ c√|H| + (w−c)√|G|.

Apply this only to the immediate predecessor of each H. The innermost face has its own c√a bound. Each other face pays once for its own lower bound and once for the increment on its predecessor, all within its single inequality. Thus all but the outermost face in each class receive the upgraded coefficient w from the next face. This proves the aggregate bound. In particular, since each a≤.2,

    2L+2 ≥ w ∑_{faces} √a − 4(w−c)√.2.                       (1)

## 2. Total area outside the five largest pieces

Keep one largest face per label as a core. Call the other faces satellites, write δᵢ for their total area in label i and δ=∑δᵢ. Let

    h(x)=√(.2−x)+√x−√.2,        0≤x≤.1.

The square-root sum of a label exceeds or equals √.2+h(min(δᵢ,.1)). For δᵢ≤.1 combine its satellites; otherwise all its pieces have area ≤.1, and √a≥a/√.1. If δ≥.055 then ∑min(δᵢ,.1)≥.055. Reduce those entries to total .055 and use that h is increasing and concave with h(0)=0. By (1),

    2L+2 ≥ (4c+w)√.2 + w h(.055) > 7.0059,

a contradiction. Hence **δ<.055**. In particular each core has area greater than .145, so each touches the wall by the interior-face theorem.

## 3. A repair with a quarter saving

For **each individual satellite** sharing edges with cores, give it the label of a core with which it shares greatest total length. It has at most four core neighbors, because it cannot share an edge with its own original core. Therefore at least a quarter of all interfaces between satellites and cores vanish. Next assign remaining satellites successively along edge adjacencies to already assigned pieces. This terminates by connectedness of the face adjacency graph (a path across the square can avoid all vertices). Every final chamber is connected to its own core through shared edges, and still meets the wall. The first assignments never change. Delete edges between equal labels and suppress degree-two bends; zero, two or three interfaces survive at any former triple vertex.

Let L' and Aᵢ be the new length and areas. The satellite-to-core interfaces are the relative perimeter of the satellite union. By [relative isoperimetry in the square](https://www.numdam.org/item/CRMATH_2021__359_9_1191_0/),

    L ≥ L' + S(δ),       S(x)=√(πx)/4.                       (2)

Writing εᵢ=Aᵢ−.2 we have

    ∑ εᵢ=0,          ∑ max(−εᵢ,0)=∑ max(εᵢ,0)≤δ,             (3)

because the deficit for each label is at most its original satellite area. In particular any union of b repaired chambers has area at least b/5−δ. No sharp estimate on interfaces between satellites is needed.

## 4. Removing all forests with more than one tree

There are now five connected chambers, each meeting the wall. An internal cycle would enclose an off-wall face, so the network is a forest. A tree of k tips considered alone partitions the square into k faces, each a union of repaired chambers, and ∑(k−1)=4 by planar Euler with the square boundary. Put

    r(x)=√(πx),       p=r(.2),       q=q(δ)=r(.2−δ).

Each single chamber costs at least q in relative perimeter. A group with at least two chambers on each side of its interface costs at least 1 since .4−δ>1/π. Complements have the same relative perimeter. The sum of perimeter losses on any disjoint list of singleton groups relative to the lower benchmark p is at most p−q: use (3) and convexity of x↦p−r(.2−x) for x∈[0,.055], ignoring any gains.

* A two-tip cut costs ≥q. A three-tip tree has group sizes (1,1,3) or (1,2,2), so it costs at least (1+p+q)/2 by summing relative perimeters and dividing by two. Four trees therefore cost ≥4q and three trees ≥3q+1/2, both exceeding 2.503 even at δ=.055.
* Two three-tip trees give L≥1+p+q+S(δ)>2.503.
* With one two-tip and one four-tip tree, the latter has three singleton groups and one double. If all four wall intervals contain corners, each contains one, and the [four-tip cap estimate](../four-equal-areas-minimum-perimeter-1453/connected.md) with both lower area parameters .145 gives L'≥q+√2+2√(1−√3+π/3)√.145>2.503. Every group and complement has at least that area.
* If exactly one of the four intervals has no corner, its face costs ≥√2 times its r(area) by reflection in one wall. A two-corner interval costs ≥1 by opposite-side endpoints. If at least two intervals have no corner, mark two of them for reflection instead. For all groups use r(.2) as baseline before losses, with factor √2 on marked cornerless groups; the double group can always afford this baseline (when marked use reflection, otherwise use 1). In the one-cornerless case use 1 instead of the baseline on the two-corner interval. Total losses are at most √2(p−q) by (3). The four-face perimeter sum is thus ≥2p+1+√2q in the first case, and ≥(2+√2)p+√2q in the second, which is stronger. Hence
  L≥q+(2p+1+√2q)/2+S(δ)>2.503.

The lower bounds involving q and S are concave, so checking 0 and .055 suffices. These checks and the earlier scalar guards use rational enclosures in [check.py](check.py).

## 5. Excluding the perturbed five-tip tree

We use the [five-tip certificate, §§1–6](../five-equal-areas-connected-faces-wheel-minimum-1479/theorem.md), with the following modifications implemented in [verify.cpp](verify.cpp). No statement for exact fifths alone is being extended by continuity.

Cover [0,.055] by the six **closed** consecutive intervals [l,u] with endpoints

    0, .005, .015, .025, .035, .045, .055.

For δ in such a band, the hypothetical tree has, by (2),

    L' < 2.503 − √(πl)/4 ≤ T/R,
    T = ⌈2.503R⌉ − ⌊R √(3.14159 l)/4⌋,      R=8388608.

All three changes below are conservative for the entire band.

1. **Path bounds.** A path between tips separates a union of b chambers on the chosen side. By (3) its area is at least b/5−u. If that side's wall arc contains a=0 or 1 corners, the reflected perimeter floor becomes √((2−a)π(b/5−u)), rounded down with 3.14159 in place of π. For two corners the opposite-side floor is still 1. Use these in the face sum, edge-disjoint mask bounds and individual upper length bounds Uₖ exactly as in §4 of the five-tip certificate. The comparator in all tests is T/R.
2. **Area residual.** Keep the same orientation matrix B and signed chord baselines. In the order of the five wall intervals let ε be the area error vector (3). For the first four faces write r₀ for the vector of .2 minus the signed baseline areas, and a for the seven signed edge errors. The exact identity is now Ba=r₀+ε_{first four}. Given multipliers λ on these four rows append a fifth value zero, and let span(λ) be the largest minus smallest of the five values. The omitted term in the scalar product is at worst −u span(λ) by (3): subtract the minimum multiplier from all five, then charge only deficits. This holds after any relabeling.
3. **Dual test.** With D the affine sum of wall distances and supported internal chords, g=Bᵀλ using the four original rows, and mₖ equal to 3 at walls and 12 on internal edges, the signed-area inequality gives

       L' ≥ D + λ·r₀ − ∑ₖ gₖ² Uₖ³/(2mₖ) − u span(λ).           (4)

   The per-edge estimate applies to every rectifiable arm with backtracking allowed, as proved in §2 of the five-tip certificate. With U, λ and supports fixed on a box the expression remains multiaffine in the six vertex coordinates. Test all 64 vertices. Strict excess at each rules out that box; otherwise split into both closed halves, aborting if unresolved at the grid limit.

The checker uses the same Q=4096 coordinate denominator, D₀=2048 support denominator, H=128 multiplier denominator and R=QD₀ as the exact-area checker. The residual is still in units of 1/(10Q²). In the integer score of that checker's §6, replace the budget numerator and additionally subtract

    ⌈120 H R³ · span(Hλ) · L1 / 10000⌉,           L1=10000u.

This rounds the last penalty of (4) **up** after scaling the excess by 120 H² R³. Support norms are checked, and the subset shifts in the multiplier suggestion merely find useful trial values; neither their optimality nor a sign assumption on multipliers is used. The multipliers are bounded by 8 in absolute value. The new penalty numerator is below 2¹⁰⁵ (span(Hλ)≤2048, L1≤550), and the other signed 128-bit score terms have the same bounds as in the original checker. Suggestion matrix entries are below 2²⁴ in absolute value, the right-hand sides below 2²⁷; sums of at most 16 entries times multipliers bounded by 1024, and products with shifts bounded by 2048, fit signed 64 bits. Every square root used for exclusion is rounded down with both adjacent squares checked.

The base-five sum-four enumeration tests all 70 side profiles per band, including reflected partners. [Replay](replay.txt) visits 5,517,272 boxes, with 336,841 path leaves and 2,422,005 dual leaves, maximum depth 46. No unresolved box is accepted. This excludes the last type of repaired network.

## 6. Passing to measurable partitions

The preceding contradiction holds in the finite class with no restriction on the number of components of any label. The [exact-volume density argument](../four-equal-areas-minimum-perimeter-1453/density.md) applies to the five positive targets 1/5 without a change of principle: finite-label polyhedral approximation, volume repair, resolution of non-generic junctions and the final spanning-tree volume corrections. A strict improvement among finite-perimeter partitions would therefore give a strict finite improvement. Infinite total perimeter is irrelevant. No connectivity or off-wall condition needs to survive approximation. The original wheel attains M, and boundary traces add 4 to twice the internal length for the sum of planar perimeters.

### Replay

```sh
python3 check.py > actual-guards.txt && diff -u guards.txt actual-guards.txt
g++ -O3 -std=c++17 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
```
