# Rank 18: ordinary order fourteen

The rank-18 reductions leave connected, bridgeless, simple cubic seeds with short chains. At ordinary order fourteen the seed has 21 links, of which exactly ten are once-subdivided. This addendum closes the entire order-fourteen case, including low-girth seeds, using the separate verified rank-18 port refinements.

First remove seeds with a two-edge cut: at order fourteen one side necessarily has order four or six. Both such sides transfer for every possible number of internal marks by the two-port checks for side orders four and six. Thus a remaining seed is 3-edge-connected. Every triangle must be entirely undecorated, meaning no marked internal or exterior link, by the previous six-link triangle comparison. Distinct triangles do not overlap: in a simple cubic seed an overlap would give a diamond with a two-edge cut. Every square has four distinct exterior neighbors and connected outside after the earlier cut exclusions. In detail, its diagonal would make a 2-edge cut, while a repeated exterior vertex would make a 5-vertex side of a 3-edge cut covered by the 5-side comparison. Each outside component must meet at least three of the four spokes, so there is only one outside component. The new full 256-mask square profile check includes the all-eight-marked mask, which was outside the older rank-16 cap. As a result every residual square has no internal mark and no marked pair of opposite spokes. These conditions bound all residual decorations; marks are not restricted elsewhere.

The independent exact eight-match checker `verify_rank18_o14.cpp` uses the order-16/order-18 rank-16 BFS generation, exact canonical equivalence, triangle-root specialization and square-mask recursion. It raises the target to eight and the number of marks to ten. For clarity, the three generation modes cover: every connected girth-at-least-five cubic isotype; every connected triangle-free isotype containing a square; and every connected triangle-containing isotype whose triangles are vertex-disjoint. The first two modes forbid closing an existing path of length at most three or at most two respectively when adding a new edge in a BFS row. In the last mode fix a root triangle and forbid creating any triangle overlapping an earlier one. Every desired graph has a BFS labeling with these choices, and enumerating all admissible BFS relabelings deduplicates by exact adjacency keys. Under one seed labeling, every allowed fixed-size set of marked links is obtained once by choosing edge indices in increasing order, discarding only forbidden local markings or possible conflicts with earlier marks. Every checked prefix is admissible, and every desired mask has exactly one such prefix chain.

At each complete graph the matching routine maintains the exact connected components of the forest of its selected endpoints, permitting at most one link from a new selected edge to each existing component. Every successful greedy witness is also independently checked by endpoint component flood-fill. The fallback exhaustive matching recursion was not needed.

| Seed class | Generated isotypes in mode | Active isotypes yielding a permitted marking | Raw marks checked | Eight-edge witnesses |
|---|---:|---:|---:|---:|
| Girth at least five | 9 | 9 | 3,174,444 | 3,174,444 |
| Exactly girth four | 110 (101 contain a square) | 28 | 103,305 | 103,305 |
| Exactly girth three, disjoint triangles | 276 | 14 | 19,031 | 19,031 |
| Total | — | — | 3,296,780 | 3,296,780 |

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_rank18_o14.cpp -o verify_rank18_o14
for g in 5 4 3; do ./verify_rank18_o14 "$g"; done
```

The three runs took about eight CPU seconds in total. Combined with the rank-18 reductions and exact orders ten and twelve, only ordinary seed orders \(16,18,20,22\) remain, with \(9,8,7,6\) marked links respectively. This is not a rank-18 unrestricted upper bound.
