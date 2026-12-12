# Seven active hull vertices and three hull second-distance pairs

**Theorem (necessary conditions).** Consider a nineteen-point exactly-nine-distance counterexample to Erdős–Pach #132 with seven strict hull vertices H, all diameter-active, and exactly three pairs in H at the second-largest distance d. Let I be the other twelve sites, R their diameter, and D the global diameter. A spoke is a d-pair joining H to I. Write

* n for the number of spokes, t for the number of sites in I with no spoke,
* m for the number of nonvertices in I relative to conv(I),
* s for the number of smooth contacts (single contacts with occupied flanks on both sides on their own closed arc),
* a for the number of sites of I incident to an R-pair.

Then **at most one site is unsupported, at least eight are R-active**, and the only remaining strata under the filters below are:

| n | m | s | t | a | labeled rows |
|---|---|---|---|---|---|
| 18 | 0 | 4 | 0 | 8 | 324 |
| 17 | 1 | 3 | 1 | 8 | 324 |
| 17 | 0 | 4 | 0 | 8 | 5,431 |
| 17 | 0 | 4 | 1 | 8 | 928 |
| 17 | 0 | 3 | 0 | 8 | 61,341 |
| 17 | 0 | 3 | 0 | 9 | 20,097 |
| 17 | 0 | 3 | 1 | 8 | 23,142 |
| 17 | 0 | 3 | 1 | 9 | 4,284 |

These are combinatorial rows with the labeling conventions below, not realized shapes, counts up to isometry, or a closure of the three-pair sector. The first two rows use the same discrete list. Smooth positions along arcs and lower distance labels are not enumerated.

## Inputs and reductions

Use the [seven-center spoke bound](../n19-h7-spoke-bound-1234/theorem.md) and the [two-pair analysis](../n19-h7-two-pair-alignments-1237/theorem.md), including the cited nine-site classification, circle transfer and ten-circle cap. Every hull center has a spoke, 17≤n≤18, and each supported site is strict in I. With j occupied junctions of the seven positive arcs,

    n=12−t+j,    j≤7,    m≤t≤2,    s≥n−14.

Neither nonvertices nor smooth sites are R-active. The set I determines all seven lower lengths: otherwise any nine of its at least ten strict sites would be cocircular by Lemma A of the [nine-site analysis](../n19-h6-four-hull-cycle-1216/theorem.md), since in the six-length case all other sites in I have zero exceptions. Varying the nine while fixing three gives at least ten cocircular sites. Hence all distances from H to I are d or at most R.

In particular the good-center obstruction of batch 1237 applies. If a center contacts two sites with a common R-neighbor C, then it has **no** hull d-neighbor and every one of its D-partners must contact C. There cannot be five such centers: two remaining hull vertices cannot support three d-pairs. If s≥5, the five-smooth argument of batch 1234 gives exactly five smooth sites with the other seven forming the cyclic step-three R-cycle. Each center contacts at most two of this cycle, and two give a good center by the short-arc cap argument there. At least n−5≥12 cycle contacts would force at least five good centers. Thus s≤4.

## A nine-site test allowing two inner nonvertices

Suppose W consists of nine sites of I, including **all** its nonvertices and at least seven specified strict sites. Suppose W omits R and, if W has six distances, at least two of the three outside sites have at most two R-neighbors in W. We claim this is impossible.

In the six-distance case these extensions qualify: all distances outside the palette are R, larger than the old maximum. Each outside site is strict in I and preserves strict convexity with the specified strict sites. Thus even when W has just seven strict vertices the extra requirement of Lemma A holds. That lemma gives at least eight strict vertices of W, all cocircular.

With nine strict vertices this contradicts observation 1 of batch 1237: the three sites outside W are all strict in I. With eight, write K for the eight circular vertices. At least seven of K remain strict in I. We strengthen observation 2 of batch 1237 to show that each of two qualifying extensions Y must lie on K's circle, even when only **seven of K together with Y** need remain in strictly convex position. If W has fewer than six lengths qualification is unnecessary. The resulting ten circular sites are impossible.

### Exact replay for the relaxed support test

The checker `verify.py` uses the same [Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3) classification, [pinned tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances), flexible-pattern exclusions, root isolation, and exact predicates as batch 1237. It rechecks all 814 rigid labels; among 811 with positive lengths, exactly 64 have eight strict vertices all on one circle (five with five ranks, 59 with six).

All eight circular sites remain available as **distance anchors** even if one will not be strict in I. If W has five lengths, Y is not the circle center: the eight sites cannot lie on a closed semicircle, since the first would have seven different distances to the others. The center is in their hull and cannot be an outside strict site of I. Each of at most two new radii occurs at most twice on K by intersection of distinct circles. Thus three of the first seven anchors have old radii. In the six-length case qualification gives three old radii among the first five.

As in batch 1237 test every such triple with all old squared-length assignments by the twice-dot-product equations, outward integer intervals and the polynomial circle determinant. No assumption is made that a discarded anchor is unavailable to the equations. Before the convexity filter there are seven potentially noncircular assignment visits, all at six ranks. For **each** visit delete each of the eight possible members of K in turn from the planar support test and retain Y. All 56 tests reject by certified collinearity or absence of a supporting line, giving the claimed relaxation. These are assignment visits, not a count of distinct points.

## Independent sets and the saturated strata

If n=18 select four smooth sites; if n=17 and m≥1 select three. Write S for those sites and let B be the remaining strict sites of I. Then b=|B| is seven or eight. Enumerate inner R-graphs on B in cyclic order by adding edges in increasing order and retaining only later edges meeting or crossing every chosen edge. This is exhaustive because disjoint diameters cross.

If the graph has an independent (b−3)-set T, the checker finds **some** such T for which at least two of the three outside vertices have at most two neighbors in T. Use W consisting of S, T and all m nonvertices. This contradicts the nine-site test. In particular for n=17,m=2 it is the seven guaranteed strict vertices S and T, not eight, that suffice. The graph counts with and without the independent set are 2,255 and 1 on seven vertices, 8,119 and 89 on eight. The unique seven-vertex alternative is the step-three cycle. If the eight-vertex graph has an isolate, removing it leaves the same cycle by the independent-set test on seven vertices.

Both cycle alternatives are excluded. The seven cycle vertices receive at least twelve spokes: in either eight-vertex case n−|S|=14, with at most two used by the isolate, and in the seven-vertex cases all fourteen go to the cycle. Again at least five centers would be good. This excludes both n=18,m=1 and n=17,m=2, and leaves eight active vertices in the other two cases. No further smooth site is possible.

Each of seven centers now has exactly two B-contacts. As in batch 1237 they are consecutive in B, and the same pair cannot occur twice: only one of the two circle centers for a chord lies on the required side. Thus all eight are supported, since deleting one vertex of the eight-cycle of consecutive pairs leaves only six possible pairs. This gives t=m and j=6. Fix the omitted pair as 70 and label the centers by their contact pairs 01 through 67. The 81 isolate-free eight-site masks and 595 outer masks give 324 alignments after the tests below. Of these 255 have cyclic inner representative 04 15 26 37, and 69 have 03 04 15 26 37. These counts apply separately to each saturated stratum.

## Seventeen spokes and all twelve sites strict

Here delete **all** s smooth sites, leaving b=12−s cyclically labeled sites B. The same nine-site test removes any graph with a suitable independent (b−3)-set. On eight labels this leaves the 89 graphs already described. On nine labels there are 27,856 graphs with a qualifying choice, 1,252 with no independent six-set, and **108** with independent six-sets but no qualifying choice. The last 108 are retained until the geometric incidence filter; none survives it.

Each center's contacts form a list on its arc. After smooth sites are removed its first and last remain, or just the single site if the list had length one. A junction is an endpoint, not a smooth site. The remaining total 17−s is 14 for b=9, giving seven two-site lists; for b=8 it is 13, giving six two-site lists and one singleton. The arc order is the cyclic center order by the [cyclic normal argument](../n19-nine-h6-cyclic-spokes-1031/README.md). The supported sites occur in this order also on conv(I): they are on the boundary of the convex disk intersection, and their cyclic order is inherited by their convex hull and by any strictly convex enlargement containing them as vertices. Reversal of all labels is harmless.

Number centers 0 through 6 in this order, starting at the singleton center if present, and label the first site of center 0 by 0. The following enumeration permits unsupported **strict** vertices anywhere consistent with the tests:

1. Choose the 5+t shared boundaries among the seven consecutive center boundaries, 0≤t≤2. At each shared boundary the preceding end is the following start. A singleton cannot be shared on both sides because no site has three spokes.
2. All other successive endpoint events are distinct, with cyclic increments at least one. There are b−t such increments, including the wrap. Distribute t additional units among these increments by combinations with repetition. This inserts every possible sequence of t unsupported strict vertices, including multiple skips at one increment. It gives 25 patterns on eight labels and 105 on nine.
3. Within a two-site list the skipped sites must be R-inactive. Indeed the chord of the two contacts separates their short circle arc from the rest of the disk-intersection boundary. The short arc belongs to that boundary since both contacts are on the same closed contact arc. Other supported sites off it are on the center side of the chord. By strict convexity the intermediate vertices on this part of the cyclic order are in the opposite cap. That cap, apart from its endpoints, is strictly within R of every site of I by the flank and chord argument of batch 1237. Across distinct unshared center lists no such rejection is made.

Thus the labeling includes unsupported sites even when they are genuine strict vertices. At b=9 no cyclic quotient is taken on the choice of initial center; at b=8 the singleton fixes the starting center. The rows are not asserted to be inequivalent.

## Geometric incidence filter

For each outer mask take four through seven pairwise meeting-or-crossing D-edges with every degree one or two, by activity and the fan theorem with no sterile centers. Add **three** distinct d-edges. Require both diagonals D for noncrossing disjoint D,d sides, at least one D diagonal for d,d sides, and each d-entry first or last in its center's D,d fan. These are the same necessary diagonal and fan tests as in batch 1237. There are 595 labeled outer masks.

For every two-site center list apply the good-center obstruction above, requiring the common R-neighbor at each D-partner's list if one exists. Such a neighbor cannot be smooth. Also transfer an inner R-edge XY to the D-edge between the centers whose lists both **start** at X,Y, and likewise between centers whose lists both **end** at X,Y. Only use two-site lists, and skip the rule if either list contains the opposite endpoint of XY.

For this transfer the other contact Q at X need not be R-active or immediately next among all vertices. It suffices that Y lies on the center side of XQ, which follows from the open-cap exclusion for active sites, and that the two outgoing Q's lie on opposite sides of XY, by cyclic order. In coordinates X=0, Y=(R,0), Q=(u,v) with v>0 after reflection, the center is Q/2+w(v,−u) with w>0. Since |Q|²≤2Ru and d>R, we have w>v/(2u). The center lies on the opposite side of XY from Q. Hence the two spokes do not cross, impossible for disjoint diameters of the four endpoints if the centers were at distance ≤d. Incoming lists follow by reversal. This proves the transfer in the required generality.

The full filters leave exactly the rows in the theorem. For n=17,m=0 the b=8 rows have five active-graph representatives after compressing away isolates and taking dihedral representatives; the b=9 rows have eleven. See the replay for individual counts. In particular none of the 108 failed-qualification graphs, no t=2 pattern, and no graph with fewer than eight active sites survives.

## Reproduction

Use Python 3.10+ and SymPy 1.14 with assertions enabled. Place the same two tables as in batch 1237 beside the scripts:
```sh
base=https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/g7-v3/seven-distances
curl -fsS "$base/certificates/L9.json" -o L9.json
curl -fsS "$base/fifteen/solutions9.json" -o solutions9.json
python3 verify.py
python3 incidence.py
python3 strict.py
```
Compare the first two outputs to `receipt.txt` and the third to `strict-receipt.txt`. The last script imports the incidence check and repeats its output. Use `incidence.py --rows` and `strict.py --strict-rows` for the corresponding full labeled lists. External classification completeness and the earlier finite circle transfers are inherited, not independently reconstructed here.
