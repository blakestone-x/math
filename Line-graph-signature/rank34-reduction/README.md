# Rank 34: an attained lower bound of 17 and structural reduction

The unrestricted line-graph signature maximum for cyclomatic number 34 is **at least 17**. The exact upper bound is not claimed here.

Apply the previous [even-order cubic reduction](../rank28-reduction/README.md) with the completed [rank-32 constructive bound](../rank-thirty-two-exact-max.md). An expansion bridge with even-rank sides gives smaller established upper bounds summing to seventeen. If all bridge sides are odd and a bridge is not a loop leaf, complete each block with artificial loop leaves at its ports. Its completed rank is even and at most 32 (at least one attached branch has rank ≥3, all others ≥1). The earlier even-rank gluing argument gives sixteen acyclic matching edges across the blocks, excluding artificial loops: the completed ranks sum to 34+2(b−1) over b blocks. A union across bridges stays acyclic.

In the loop-only compressed unit case O+2R=66. At O=0 take sixteen pairs along thirty-two consecutive vertices of the 33-cycle. If O≥58 there are O+33≥91 edges, so [Fürst–Rautenbach](https://arxiv.org/abs/1710.10076) gives at least sixteen acyclic matches. Long chains and doubled bundles take the cited rank-drop-two transfers with the rank-32 fifteen-edge constructive witness, lifting one extra match.

It remains to find sixteen acyclic matches in the simple bridgeless cubic short seeds: ordinary even order 18≤O≤56 and R=33−O/2 distinct marks. Below 18 there are too few cubic seed links. The previous square, pentagon and bare-hexagon transfers use the rank-32 witness and gain one edge. The previous marked-triangle, repeated-port, or sterile contraction/spoke-absorption arguments transport the remaining triangle cases at this quota, starting from the smallest order.

## First two ordinary orders

- [Order 18](ordinary-order-18.md) has three unmarked links. Two rooted marked trees give sixteen matches. When those unmarked links are disjoint, two disjoint marked paths let the one surviving unmarked edge join different rooted trees.
- At order 20 there are seven unmarked links. The [earlier exact hexagon incidence count on the same 32 ordinary types](../rank32-o20/README.md) gives that the top **nine** incidence counts sum to strictly less than three times the number of hexagons. The sum of the top seven is no larger. Thus a hexagon has at least four marked ring links. Its distinct ports and connected exterior were verified in that earlier proof. The [pure marked-hexagon transfer](../rank32-o20/README.md#the-known-local-transfer-applies-at-rank-32) has the same local interface here. It lowers represented rank to 32, where fifteen matches exist, and gains one on restoration. This closes order 20 at ordinary girth at least six, independent of its decorated girth.

## Exact lower witness

Attach a square by a single bridge to the sixteen-module rank-33 amplifier. Its 153 vertices and 186 edges give cyclomatic number 34. Exact rational congruence and independent characteristic-polynomial counts both give inertia (101,1,84) for its line graph, hence signature 17.

```sh
python3 verify_rank34_witness.py
python3 verify_rank34_witness_charpoly.py
```

The [rational](rational.txt) and [polynomial](polynomial.txt) receipts agree. The coefficient stream of the polynomial after removing its zero factor has SHA-256 `0dbfc99178b0d4015178f44fca386b67306cff134fbb1a6c1aa5e40fc3159828`.
