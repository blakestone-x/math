# Rank 18: sharper cut reductions in the simple short seeds

This supplements the rank-18 reduction to simple short seeds at ordinary orders \(14,16,18,20,22\). The reductions are conditional on rank-16 and rank-17 seven-edge acyclic-matching bounds for unit graphs. The finite local checks are independent statements about graph modules. They use the unchanged profile comparison of the previous rank-16 [two-port](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-simple-three-edge-reduction.md) and [three-port](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-three-port-reduction.md) proofs, but with increased local mark caps. The port profiles certify one more matching edge independent of the ambient rank; their old output labels `rank14` and `rank15` mean drop in fictitious rank of two and one, respectively. At starting rank 18 those drops give ranks 16 and 17.

## Two-edge cuts

A two-edge cut of a simple bridgeless cubic seed has connected sides of even order at least four and distinct vertices at each pair of endpoints. Completing one side by adding a link between the two inner endpoints gives a bridgeless cubic multigraph; the existing exhaustive catalogs include it. Treat the cut links and their units as outside the module, placing the ports at the first vertices across the cut. Replace the side with an exterior path through \(k/2+s-2\) units, where \(k\) is its ordinary order and \(s\) is the number of marked *internal* links; this drops fictitious rank by two. One more new unit instead drops the rank by one. The shorter replacement requires at least one new unit to avoid copying any preexisting outside adjacency. Either replacement stays simple and bridgeless. The profile checker determines whether restoring the module increases an acyclic matching by at least one, with all outside matching and selected components accommodated as in the rank-16 proof.

These are the exact caps, for cut sides of the indicated ordinary order:

| \(k\) | Verified internal-mark cap \(s\) | Rooted seed/link choices | Profiles | Drop by two | Drop by one | Failed |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 7 (all possible) | 6 | 192 | 186 | 6 | 0 |
| 6 | 8 (all possible) | 20 | 5,120 | 5,120 | 0 | 0 |
| 8 | 7 | 68 | 123,488 | 123,488 | 0 | 0 |
| 10 | 3 | 306 | 143,820 | 143,820 | 0 | 0 |

The first row was already recorded; the last three are new cap replays. In all completed graphs, each completion-link candidate is considered unless deletion leaves a parallel pair inside the original simple side. Therefore trying each rooted seed/link and every internal mark mask up to the stated cap exhausts the relevant sides, not merely a sample of full seeds.

These tests cover every two-edge cut in the remaining orders \(14,16,18,20\). In any split with a side of order four or six that side always works. For \(8+8\) at order 16 some side has at most four internal marks. For \(8+10\) at order 18, if the 8-side has more than seven then the 10-side has zero. For \(8+12\) at order 20 the 8-side automatically has at most seven. For \(10+10\) at order 20 one side has at most three. At order 22, the only two-edge split not fully covered is \(10+12\), when the 10-side has at least four internal marks; \(8+14\) is automatically covered because there are only six marks. The presence of any covered cut suffices for the whole graph.

```sh
g++ -O3 -std=c++17 verify_two_port_rank18.cpp -o verify_two_port_rank18
./verify_two_port_rank18 4 7 seed4.txt
./verify_two_port_rank18 6 8 seed6.txt
./verify_two_port_rank18 8 7 seed8.txt
./verify_two_port_rank18 10 3 seed10.txt
```

Generate the four seed lists as documented in the preceding pinned rank-16 two-port note. The source asserts these fixture totals. The three extended runs took roughly 0.6, 91 and 100 CPU seconds respectively.

## Other inherited local exclusions

In a 3-edge-connected seed, every triangle with any of its six internal or exterior links marked is excluded by the exact rank-16 triangle-port comparison, now using the rank-16 seven-edge witness after substitution. Every three-edge cut with a 5-ordinary-vertex side is excluded using the previous cap six. The new cap-nine run on a 7-ordinary-vertex side passes all 20,480 profiles, so every such cut is excluded too. The new cap-four run on a 9-ordinary-vertex side passes all 142,920 profiles. Both extensions transfer by dropping fictitious rank by two. Therefore, within the 3-edge-connected seeds these cuts are all covered at orders 14, 16 and 18 except possible cuts isolating undecorated triangles. At order 20 a 9+11 split with at least five marks inside the 9-side remains outside these profiles, and order 22 has the analogous 9+13 split and also 11+11. Two adjacent undecorated triangles are still excluded by the previous simultaneous contraction argument, now using the rank-16 seven-edge witness.

The [rank-16 square comparison](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-square-ports.md) also transports to rank 18. In a 3-edge-connected seed surviving the 5-side test, any square is chordless and has distinct outside endpoints: a chord gives a two-edge cut, and a repeated endpoint makes a five-vertex side of a cut of size at most three. Its exterior is connected since each component must meet at least three of the four spokes. Thus every surviving square has no internal mark and at most two marked spokes, with the two adjacent when present. The four-port certificate is for arbitrary outside states. One extra local mask is possible at rank 18: all eight square links are marked. This mask also transfers, so the replay passes 247 of 256 masks and leaves exactly the nine earlier residual profiles.

```sh
g++ -O3 -std=c++17 verify_three_port_rank18.cpp -o verify_three_port_rank18
./verify_three_port_rank18 8 9 seed8.txt
./verify_three_port_rank18 10 4 seed10.txt
node verify_rank18_square_ports.js
```
The three commands took about 19, 164 and 4 CPU seconds. No residual mask in any of the local tests is a counterexample to the rank-18 signature bound.
