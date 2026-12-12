# Rank 18: exact census of the ordinary-order-20 girth-four residual

This is a **census**, not a matching search or an unrestricted upper bound. At ordinary order 20 a simple cubic seed has 30 edges and seven once-subdivided marked edges. Starting with seed girth exactly four, the earlier [rank-18 port refinements](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and [pentagon transfers](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) reduce the admitted universe to 463,713,411 masks. No matching witnesses were sought in this census.

## Admissibility filters

The earlier rank-18 reduction has a bridgeless seed. The rank-18 port refinement covers every 2-edge cut at ordinary order 20, so the remaining seeds are 3-edge-connected. It also covers every nontrivial 3-edge cut with a side of order five or seven, and every side of order nine with at most four internal marks. In a cubic seed a side of a 3-edge cut has odd order, and a side of order three would be a triangle. Thus the only other nontrivial 3-edge cut is \(9+11\), for which the smaller side must have at least five marks on its internal links. These conditions are conjunctive across all such sides.

In these seeds each square is chordless and has four distinct exterior endpoints. A chord would be a triangle. An outside vertex common to two spokes gives a five-vertex side of a cut of size at most three, already excluded. Its outside is connected because two distinct exterior components would each need at least three of its four spokes. Therefore the full square profile result applies: no internal square mark and no pair of marked opposite square spokes are allowed.

Every pentagon here is induced because a chord would make a triangle. A pentagon with five distinct exterior neighbors has connected outside, again since each outside component requires at least three of the five spokes. For each such pentagon apply both established conflicts: two internal marks are forbidden, as are an internal mark \(v_iv_{i+1}\) and a marked spoke at one of \(v_i,v_{i+1},v_{i+3}\). Pentagon modules with repeated exterior endpoints are simply skipped. Every truly remaining case is therefore counted.

## Square-root isomorphism census

An ordered square \(r,x,a,y,r\) is assigned discovery labels \(0,1,4,2\). The root's third neighbor is 3, and the remaining neighbor of \(x\) is 5. These six labels are distinct in a simple triangle-free cubic graph. Begin with root links \(01,02,03\) and links \(14,15,24\); continue BFS row completion at vertex 2. For each proposed edge forbid any already present path of length at most two between its endpoints. This preserves triangle-freeness and retains the initial square. The potentially shared neighbors after those first two rows are not preassigned, so squares that intersect other squares are included. Every connected cubic graph of girth four admits such a discovery labeling.

For each retained seed insert the exact adjacency code of every permitted labeling: try all ordered squares as the rooted square, then all possible subsequent BFS orders. Because isomorphisms preserve this rooting convention, exact equality of codes deduplicates exactly. Every mark set of any discarded labeling maps to a mark set on the representative. The generator produces 91,763 isotypes and 21,989,938 exact rooted BFS codes. The number of isotypes agrees with \(97{,}546-5{,}783\) from the independent [House of Graphs census](https://houseofgraphs.org/Cubic).

## Exact counting

The cut routine detects bridges by DFS low links. After ruling out a bridge, repeat the bridge test with one edge removed: a bridge in the new graph gives a 2-edge cut. After ruling those out, remove each unordered edge pair. A bridge in the remaining connected graph gives a 3-edge cut; all 3-edge cuts occur because removing their other two links leaves such a bridge. To avoid duplicates, only identify the largest-index of the three cut edges as the found bridge. Its descendant set or complement gives the smaller side. Record the internal edge masks of all size-nine sides; a size-five or size-seven side excludes the seed outright.

Initialize the allowed-edge mask by removing all internal square links, and put the remaining pair exclusions in a conflict graph on the seed links. Without the nine-side cardinal constraints, the number of seven-mark sets is the number of fixed-size independent sets in the conflict graph. At any nonisolated pivot, recurse on deleting it without selection or selecting it and deleting its conflict neighbors. In an edgeless graph the exact value is a binomial coefficient. For a partly selected mark set satisfying none or some of the additional nine-side lower bounds, compute each deficient quota. If the available links inside a side cannot fill its quota or if the quota exceeds the remaining number of marks, return zero. Otherwise split on a remaining vertex from a deficient side. Once all quotas are met reduce to the independent-set count. When a single quota remains and the conflict graph is edgeless, a direct binomial sum is equivalent. The counters therefore count exactly the surviving masks.

As internal stress tests the checker compares the cut classifier with literal vertex-subset enumeration on representatives of all four cut categories. It also cross-checks the three stages of mask counts by direct enumeration of all fixed-weight masks on a representative seed with a nine-side and one without it. These limited audits are not a global matching scan.

## Replayed counts

Static exclusions in priority order: 254 seeds with a bridge; 2,625 more with a 2-edge cut; 14,010 more with a 5- or 7-side three-edge cut. Among the 74,874 seeds left, 1,825 have a nine-side three-edge cut.

| Stage | Active seeds | Exact masks | Masks on seeds with a nine-side |
|---|---:|---:|---:|
| All exact-girth-four seeds, arbitrary marks | 91,763 | 186,811,115,400 | — |
| Static cut exclusions alone | 74,874 | 152,428,489,200 | — |
| Square filters | 74,484 | 13,534,408,168 | 85,747,283 |
| Square and nine-side quota filters | 73,497 | 13,452,523,269 | 3,862,384 |
| Square, quota and valid pentagon filters | 60,372 | 463,713,411 | 0 |

The final survivor maximum on an individual seed is 574,332 masks. This is a reduction of about 403-fold from the raw marking universe. In particular the exact census leaves no mask at any seed with a nontrivial 3-edge cut, a conclusion also explained by the separate nine-side local theorem. The census makes no claim that all surviving masks have eight-edge matchings.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o20_square_census.cpp -o verify_o20_square_census
./verify_o20_square_census
```

Keep assertions enabled. The full audited run took 62.3 CPU seconds and 66.8 wall seconds. Optional arguments give a half-open seed index interval. Only ordinary order 20 and seed girth exactly four are counted.
