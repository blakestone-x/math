# Rank 20: four-mark ten-vertex side of a two-edge cut

**Claim.** Let a connected bridgeless simple cubic seed on 20 ordinary vertices have nine distinct links each subdivided once, yielding the simple unit graph U. If the seed has a two-edge cut with shores of order 10 and 10, then U has an acyclic matching of size at least nine. This is a theorem for this cut family, not a claim about all ordinary-order-20 seeds or unrestricted rank 20.

The newly checked local theorem is the following. Suppose a ten-ordinary-vertex shore of a two-edge cut in a connected bridgeless simple cubic seed has exactly four subdivided internal links (each once). Append to the shore its two exterior ports (two distinct vertices), including the two incident shore-to-port edges. For each boundary profile realized by a path with seven interior degree-two vertices, this local graph realizes a profile at least one matching edge larger, with the same externally matched ports, a subset of the locally matched ports, and no extra selected connectivity between the ports.

## Input coverage

In a connected bridgeless graph, deleting a two-edge cut gives exactly two connected shores (three components would make one deleted edge a bridge). In a simple cubic graph the two inside cut endpoints on any shore are distinct: if both cut edges had the same inside endpoint, its third incident edge would be the only link between the rest of the shore and the graph, hence a bridge. Here each shore has more than one vertex. Complete the designated shore by adding an edge between its distinct inside endpoints. The completion is connected and cubic. It is bridgeless: a bridge in the old shore must separate the two inside endpoints, else it was already a bridge in the seed, and the added edge closes a cycle across every such bridge. The added edge itself lies on a cycle since the shore is connected. If its endpoints were already adjacent it creates a double pair, and deleting the specified occurrence leaves a simple graph.

The preceding [rank-16 catalogue and two-port proof](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-simple-three-edge-reduction.md#replay) gives the pinned bridgeless cubic completion catalogue in its catalogue-only mode. Use its ten-vertex list with SHA-256 `a43812ada341c256dab0faa049da23798317ef6285d5c778ed17a754124269cd`. Its 66 completion isotypes yield 306 ordered deletion occurrences leaving a simple shore. Enumerate occurrences from the original catalogue seed order and original link list order even at a doubled completion edge; keep the deleted link's endpoint order in the source. Other numberings and simultaneous interchange of both boundary labels are immaterial, since all external states are checked. Four distinct internal subdivisions choose one of binom(14,4)=1,001 masks per root. The eight old pilot IDs 0, 38, 76, 114, 153, 191, 229, 267 were verified separately, and are physically absent from all new worker inputs. The freezer pins the supplied pilot archive and original exact receipt, and verifies all eight IDs, row bytes, and availability of their exact q7 passes, not any new computations on them. New row IDs are partitioned into 32 contiguous intervals [floor(298j/32),floor(298(j+1)/32)) in the retained ID order. The two counts are disjoint and exhaustive for exactly four internal marks.

## Matching comparison and fixed profiles

At each fixed exterior-port mask X of vertices matched by an edge wholly in the exterior, a local matching records (Y,C), where Y is the subset of ports matched by local edges and C is 1 precisely when the two selected ports lie in the same component of the induced local selected forest. Require X and Y disjoint. The vertices selected in the local graph are all local matching endpoints together with X. The cell records the largest size of a local matching inducing a forest with this state, or -1 if none. Given a feasible (X,Y,C) on the replacement path, the checker finds the largest original local value over (X,Y',C') with Y' contained in Y and C' at most C. It requires a difference of at least one.

To see that the comparison lifts, keep the exterior matching unchanged. The original local matching cannot conflict with it at a port because their matched masks are disjoint. The selected exterior vertex set can only lose ports formerly matched locally: Y' is a subset of Y while X stays fixed. Thus the exterior induced selected graph remains a subforest of the previous exterior forest. The new local induced selected graph is a forest by its cell definition. Their vertex sets intersect only in the selected ports, and no local edge is an exterior edge. A cycle using both edge sets would require both pieces to have a path joining the two distinct ports. This is impossible: the exterior only loses edges and C' does not add a port connection absent in the old local piece. The gain therefore gives an actual acyclic matching, not only an ordinary matching or an inertia bound.

The path's four external rows, with columns ordered by 2Y+C and masks in 0..3, are:

```
X=0   3 -1  4 -1  4 -1  4 -1
X=1   3 -1 -1 -1  3  4 -1 -1
X=2   3 -1  3  4 -1 -1 -1 -1
X=3   3 -1 -1 -1 -1 -1 -1 -1
```

The main checker enumerates every local matching by taking the first free vertex and branching on leaving it unmatched or matching it to each free neighbor. It deduplicates only by endpoint set (which determines selected adjacencies and size), tests the literal induced forest by flood-fill and edge counts, and adds occupancy of exterior-matched ports using their degree-one local adjacency. A second full check takes the opposite free-vertex order, independently enumerates endpoint sets and examines every exterior row by DSU on literal edges. Presence of either externally matched port is added before DSU. Per root the first, middle and last masks in increasing integer order also use a different catalogue of endpoint subsets via the exact perfect-matching recurrence, followed by DSU. All 32 cells from every full pair are compared, not just the final pass verdict; both gain comparison programs must agree. The q7 path is itself evaluated by all three methods in every worker. No q8 computation occurs in a continuation worker.

## Application to rank 20

The unit rank is r(U)=|V(U)|-c(U)+2 where c is ordinary cycle rank. The original rank is 20 (20 ordinary vertices, nine units). Assign any cut-link unit to the exterior; a port is the first actual vertex across the cut edge, whether ordinary or a subdivision vertex. Both cut ports stay distinct and in the connected exterior. The chosen side has 14, not 16, interior vertices after marking, with 18 interior edges and ordinary rank five. Replace those interior vertices by a path through seven units and keep its two exterior port vertices. Graph simplicity follows from distinct ports and fresh interior vertices. Each new path edge lies on a cycle via the connected exterior. For every exterior edge, take an old cycle using that edge; if the cycle crossed the cut it used both cut edges and can now use the new path instead. Thus every edge is still nonbridging. The order falls by seven and ordinary rank by five, so fictitious rank drops two. The constructive bridge-free unit theorem at rank 18 in the [exact rank-18 proof](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-exact-max.md), not just its scalar signature conclusion, supplies eight matching edges. The local theorem increases this to nine.

The [previous ten-side cap-three certificate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md#two-edge-cuts), whose [actual checker](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/verify_two_port_rank18.cpp) certifies all 143,820 lower-mark profiles via rank drop two, already covers the case where either shore has at most three internal marks. Otherwise the nine-mark budget leaves only (4,5,0), (5,4,0), (4,4,1) for (left internal, right internal, cut links). Select a four-mark side and use the new theorem. In particular the result handles a marked cut link without altering any local mark count.

## Result and replay

All 32 blocks completed. The 298 newly covered roots give **298,298 q7 passes**, 298,298 full DSU cross-checks and 894 independently enumerated endpoint checks. The minimum certified gain was one (279 roots had minimum one and 19 roots had minimum two). The continuation fold is `df1394bedaf432f4`. The disjoint old eight roots add 8,008 q7 passes and full DSU cross-checks, and 24 endpoint checks, so the complete exact-four theorem has **306,306** profile comparisons/full DSU checks and **918** separate endpoint checks across all 306 rooted occurrences. The run took about seven minutes sequentially. The compact aggregate receipt is `aggregate.txt`, SHA-256 `2e40cb49cad4988d230206a130e182292b061e35d30ac9489482295dcc9775fb`. An additional read-only pass rehashed all 32 raw block outputs and corresponding inputs and rechecked the exact 298-ID complement; no new profile work ran.

Replay from this directory, using fresh results directories. The previous pilot inputs are included here or in the adjacent pilot packet.

```bash
python3 -B freeze_cap4_full.py \
  ../rank20-o20-pilots/cap4/seed10.txt \
  pilot-roots.txt \
  ../rank20-o20-pilots/cap4/pilot-final.txt fresh-inputs
python3 -B run_cap4_full.py verify_cap4_full.cpp fresh-inputs fresh-out
cmp fresh-out/aggregate.txt aggregate.txt
cat fresh-out/block-??.txt > fresh-block-receipts.txt
cmp fresh-block-receipts.txt block-receipts.txt
```

Each block runs in its own sequential verifier process, with at most ten rooted occurrences / 10,010 masks, 180 MiB address space, 40 CPU seconds and 50 wall seconds (in addition to a 38-second internal deadline checked every 32 masks). Every output is first saved by atomic replace, then parsed and checked against exact expected original row membership, counts, path cells and root-fold reduction. A timeout, failed comparison, invalid parser receipt or nonzero exit retains a failure transcript for that block and stops; a local domination failure preserves the root, mark mask, literal edges and full profile. A valid prefix after an unrelated shell interruption may be continued using `--resume`; the runner refuses a directory with any recorded failure. The aggregate supplies every raw receipt SHA and filtered input-row SHA. The source preserves the old pilot receipt as a separate read-only pin; no synthetic q7-only fold is claimed for those eight pilot roots.

- freezer `0c8fda9472bd2b74bbccc84427ed7ea8cd94cad4347d7c6ae3e85bec9696814d`
- C++ verifier `cb0bb196b97a52aa114865e85a23765c544d26dcbaa1100054de7b0f07a4fa98`
- runner `7cbc461f0123a040930005ad757aadeee26e53a7c224666ca752613bff73af17`
- exact ownership plan `2019cc434c2623af5aa6c1b2acf0e399a3bf92800672fc9ff977290a69d15212`
- retained row stream `aa26799b916f8b753ed6a8183417248a2846c7f652a95c39ac359b5e1b9f8c8d`
- prior pilot row stream `d099b10f47b6398d22150bb2840e219087b68333fd2f70e8a8a523649cedfabc`
- prior full pilot receipt `62e032768f802b3845ec86879547eb39e4e5796a02dc89f31eace425d7eb5917`
