# Rank-20 O22: ten-side cap five for the 10+12 two-edge cut

**Scope.** A connected simple bridgeless cubic ordinary-order-22 seed with eight distinct once-subdivided links has a nine-edge acyclic matching if its seed has a 10+12 two-edge cut. The new local component is a rank-drop-two, one-edge gain whenever the ten-vertex side has exactly five subdivided internal links. Nothing here addresses other orders, other cuts, or the unrestricted rank-20 signature by itself.

## Reduction

The established cap-four ten-side theorem handles at most four marks (rank drop two) and the [twelve-side cap-two theorem](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) handles at most two marks on the other side (rank drop two). That twelve-side exact proof covers all 1,668 accepted deletion roots and all 256,872 profiles, with no rank-one alternatives. Thus the only unsolved triple of (10-side internal marks, 12-side internal marks, cut-link marks) is (5,3,0). Proving the exact-five local result on the ten-side finishes the 10+12 family. The local theorem itself counts only internal marks and allows any configuration of the exterior and cut-edge subdivisions permitted below.

In a connected bridgeless cubic seed the two shores of the cut are connected, and neither shore's two cut links share an endpoint (the third edge at that endpoint would be a bridge). Complete the chosen ten-vertex side by adding a link between its distinct inside cut endpoints. Every bridge internal to the old shore separated these endpoints, else it was a bridge in the whole seed. The completion edge lies on a cycle and creates a cycle through every such erstwhile bridge, so the completion is a connected bridgeless cubic multigraph. Any duplicate link is the newly added one next to its existing parallel mate. Deleting the specified link recovers the simple shore, giving an occurrence in the [already exact catalogue](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-simple-three-edge-reduction.md#replay).

Choose the first actual exterior vertex beyond each cut edge as its port. If a cut link is subdivided, its unit stays in the exterior and is a port; otherwise the port is the exterior ordinary endpoint. The ports remain distinct and joined by an exterior route. With five internal marks the local module has fifteen internal vertices and nineteen internal links (ordinary cycle rank five). Replace it by a path through eight fresh degree-two units joining these same exterior vertices. The graph stays simple and connected. Each new edge belongs to a cycle via the connected exterior; an old cycle using an exterior edge that had crossed the cut can use this new route. Hence the graph stays bridgeless, with the same exterior degrees. Its order falls by seven and its ordinary cycle rank by five: the fictitious unit rank r=|V|-c+2 falls by two. The [constructive rank-18 unit theorem](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-exact-max.md) gives an acyclic matching of size eight in the new graph.

To prove the local restoration adds one edge, fix the mask X of ports matched by the exterior matching. Write Y for the subset of ports matched locally and C for whether the two selected ports are joined in the local induced selected forest. A cell (X,Y,C) is the maximum count of local matches inducing a forest when all endpoints and X are selected. Every feasible path cell is dominated by an original module cell with the same X, a subset of Y, and a C no larger, and with at least one more local edge, as certified below. Restore that matching but keep the exterior edges of the matching. It cannot create an endpoint conflict because Y and X are disjoint. The exterior selected induced graph can only lose ports, so stays a forest. A cycle using both pieces would need both pieces to have a path between the two distinct ports, but neither piece creates a previously absent connection. Thus the lifted matching is acyclic and has at least nine edges.

## Identity coverage and exact checks

There are 66 pinned order-ten completion isotypes and 306 rooted deletion occurrences leaving a simple shore. The four fixed pilot roots 0, 76, 153 and 229 give 8,008 already audited exactly-five q8 passes and were physically removed from the continuation inputs. The freezer rederives all 306 identities in the original seed/link order, authenticates the four pilot row bytes and prior exact receipt, and partitions the remaining 302 IDs by contiguous intervals [floor(302j/76), floor(302(j+1)/76)) in their filtered order. The checker requires those exact root IDs and no others. Each root checks all binom(14,5)=2,002 internal mark masks, giving 604,604 new profiles and a disjoint union of 612,612.

Primary profile enumeration independently visits all local matchings by first free vertex, deduplicates by endpoint mask, and computes forest components by flood fill and edge incidence. The separate full check visits the opposite free-vertex order and checks literal induced edges using DSU, for each external occupancy mask; all profile cells must agree, as must the independent gain comparisons. Masks 0, 1001 and 2001 in each root's increasing fixed-weight order are additionally enumerated by a separate exact perfect-matching recurrence over endpoint subsets, followed by literal DSU. The q8 profile itself agrees across all three paths in every block.

All 76 blocks cover exactly the 302 previously untested roots, 604,604 exact profiles, and 906 independent endpoint samples, with no failure. Including the four-root pilot, all 306 rooted occurrences and 612,612 exact-five profiles pass and agree with literal DSU. Root independently rehashed every old-side input and corresponding block receipt and checked the ordered root IDs. Aggregate SHA-256: `afdb406f006f1a18a72bcd1f16ebd7e0856d134d63c93eea26995955c3d7e1fa`.

## Reproduce

From the staged source directory, using fresh paths and the SHA-pinned catalogue/pilot files:

```sh
python3 -B freeze_cap5_full.py \
  seed10.txt \
  pilot-roots.txt \
  pilot-aggregate.txt fresh-inputs
python3 -B run_cap5_full.py verify_cap5_full.cpp fresh-inputs fresh-results
cmp fresh-results/aggregate.txt aggregate.txt
```

No assertions are disabled. Every worker contains at most four roots / 8,008 masks, 180 MiB address space, 40 CPU seconds and 50 wall seconds (plus the checker's internal 38-second deadline checked every 32 masks). Successful raw receipts are atomic and validated for exact counts and identities before moving to the next block. Any local negative domination preserves the root, mark and literal target profile and stops; a resource or assertion failure also stops and is not a graph counterexample. An unfinished clean prefix can be resumed by appending `--resume`. The directory lock prevents concurrent runners on the same output. All 76 raw block hashes and matching input hashes occur in a small aggregate.

| Artifact | SHA-256 |
|---|---|
| seed10.txt | `a43812ada341c256dab0faa049da23798317ef6285d5c778ed17a754124269cd` |
| old four-pilot root archive | `d9657bf3642ae89806abded32d6b33f4d6b62ed2baef27dc721497f029376328` |
| old four-pilot aggregate | `e0149ee5a06e1a28d3fe6d3685878a9e35da052f94e187f4ba5c6199f5b919b2` |
| freeze_cap5_full.py | `7ab83bd5a97bb498a6fb34f4e10844e11ba386fd6743f86d30318602bd5e683b` |
| verify_cap5_full.cpp | `3ef5dc6d48ca2ab486bc8c721ba36c7b47158d0ccb0d23af06c74313a0b79d90` |
| run_cap5_full.py | `35a5d85f8c25b3a1d0b92564da4848b3170053f8daf305beb0c58ec6d597ce3f` |
| inputs-frozen/plan.txt | `886f7e03380046f2131817fc84ac46517b89aef3fe29af0d0ad1379fe7cf7672` |
| inputs-frozen/retained-roots.txt | `9c543834a1ed0ea319abff3a49e3c998d1102d40ce20773626dc30b909ac2c87` |
