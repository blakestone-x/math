# Rank 22: complete ordinary-order-18 short seeds

Every connected bridgeless simple cubic graph on 18 ordinary vertices has a ten-edge acyclic matching after any 12 distinct links are subdivided once. This is not the unrestricted rank-22 upper bound.

For a two-edge cut, smaller shores of order four, six or eight are handled by the known caps, except that a large marked eight-side can exceed its cap of seven. In the latter $8+10$ split, at least eight internal marks on the eight-side leave at most four internal marks on the ten-side, covered by the existing ten-side cap. Every [portable lower-rank transfer](../rank20-o18-complete/README.md) gains one edge from the rank-20 or rank-21 nine-edge unit theorem, according to its verified rank drop of two or one.

In a 3-edge-connected seed, a marked triangle has the known direct port transfer; a sterile one contracts to a simple 3-edge-connected seed at [complete ordinary order 16](../rank22-o16-complete/README.md) with 13 marks, the extra one on a spoke of the contracted center. Spoke absorption preserves its ten matched edges. For any nontrivial three-edge cut of the remaining triangle-free seed, use the full five- and seven-side caps, or the complete [nine-side transfer](../rank20-o18-complete/README.md), which exhausts all applicable local masks after the earlier gates.

This leaves cyclically four-edge-connected seeds. [The square theorem](../rank22-square-transfers.md) handles girth four. [Portable theta comparisons](../rank22-girth-five-theta-frontier/README.md) exclude every exact-girth-five seed here: the structural residue would need a pentagon, five distinct ports and ten distinct arms, at least 20 vertices. Their local masks are checked without an imposed total mark limit.

The independently reproduced exhaustive BFS census of the remaining girth-at-least-six scope gives exactly five isotypes. All 17,383,860 twelve-mark choices on each are explicitly checked, for 86,919,300 assignments, and a separate auditor verifies the literal induced forest and perfect matchability of each endpoint set. The five bounded receipts cover every seed and mark mask.

```sh
set -eu
g++ -std=c++20 -O3 census.cpp -o census
./census > census.txt
awk '$1=="SEED" && $3>=6' census.txt > high-seeds.txt
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror verify.cpp -o verify
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror audit.cpp -o audit
python3 replay.py 2 > fresh.ndjson
cmp fresh.ndjson receipts.ndjson
```

The high-girth seed catalogue SHA-256 is 3992909842a771309c3c43a35357a6f05eeb684cc4f8cedfa199ede688826ea0.
