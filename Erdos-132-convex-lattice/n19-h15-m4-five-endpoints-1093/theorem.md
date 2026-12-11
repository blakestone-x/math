# Four diameters at fifteen hull vertices require six active endpoints

**Theorem.** A nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) with fifteen strict extreme vertices and exactly four diameter pairs must have at least six diameter-active vertices. The four-diameter case with six or more active vertices is not excluded here.

The exact check is for nine distinct distances and at least twenty occurrences of the second-largest distance. These conditions hold in any nineteen-point counterexample by Hopf–Pannwitz, the pair budget, and [batch 1016](../../notes/Fathom-proof-batch-2026-12-11-1016utc.md).

## Exact graph scope

All diameter pairs join extreme sites. The inherited cap restrictions and crossing property give 631 necessary four-edge graph types up to rotations and reflections of the fifteen hull vertices. Of these, none has fewer than five active endpoints, and exactly 33 have five. All 33 are connected, so they are trees: 18 five-vertex paths, 14 trees with degree list (1,1,1,2,3), and one four-edge star. Exactly five of the paths have pairwise nonadjacent active sites; [batch 1050](../n19-nine-h15-m4-separated-1050/theorem.md) already excludes them. The star is excluded in [batch 1049](../n19-nine-h15-m4-star-1049/theorem.md). This packet checks the exhaustive complement: the 13 paths with an active adjacency and all 14 degree-three trees. The [literal scope ledger](scope.txt) is independently checked against the forward receipt.

## Off-hull counting and exact rank exhaustion

Use the [signed-ear and triangle-or-cap upper bound](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) for the four diameter edges of each type. Every off-hull second-distance pair has one active hull endpoint and one nonextreme endpoint. Compatible ear and cap signatures bound the number of simultaneous double contacts for each pair of active centers, since two equal circles have at most one intersection on each open side of their center line. An off-hull site of degree r contributes at most 1+binom(r,2) pairs, so the sum of the shared-contact capacities plus four bounds all off-hull pairs. We intersect necessary conditions only and do not assume signatures are realizable.

Python and JavaScript agree on the cyclic scope, off-hull bounds and all **248,906** full hull markings with sufficient second-distance count. Exact grouped propagation takes 111,742 visits, producing 1,330 rows in the ten chambers. Deduplication gives 794 terminal masks. The checker supplies two independent literal searches for an explicit second-distance nine-cycle disjoint from a diameter cover; these exclude 116 masks using the inherited twelve-site cap. All 678 remaining masks close in all 6,780 exact rank chambers, using 49,934 forward visits with no cutoffs or retries.

Run `python3 scope.py` to check the complete graph partition and `python3 verify.py` to reproduce the forward proof with Python 3 and Node. No claim is made for higher active endpoint counts or for the full nineteen-point problem.
