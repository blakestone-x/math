# Rank 22: complete ordinary-order-16 seed theorem

Every connected bridgeless simple cubic graph on 16 ordinary vertices has a ten-edge acyclic matching after any 13 distinct links are subdivided once. The unrestricted rank-22 problem is not proved here.

For a two-edge cut the smaller shore has order four or six (full local caps), or the split is eight plus eight; one shore has at most six internal marks, within its cap of seven. The [portable port transfers](../rank-eighteen-port-refinement.md) gain one matched edge from the verified rank-20 or rank-21 nine-edge unit input, according to the rank drop. After this exclusion a marked triangle uses the earlier local transfer. Contract a sterile triangle, add one artificial spoke mark, and use [complete order 14](../rank22-o14/README.md) with 14 distinct marks; the [absorption lemma](../rank18-sterile-triangle-absorbs-spoke-subdivision.md) lifts its ten matches. In the remaining 3-edge-connected triangle-free seed, a nontrivial three-edge cut has smaller shore of order five or seven, also covered by the earlier full local caps.

The surviving cyclically four-edge-connected square-bearing seeds are covered by the [rank-22 square transfers](../rank22-square-transfers.md). The frozen exhaustive BFS census of triangle-free order 16 has exactly 49 remaining isotypes without a square, namely girth at least five. The exact terminal verifier checks every one of the 2,496,144 possible 13-mark sets on each of these 49. Its independent auditor reconstructs selected endpoints' literal induced forest and verifies that each one has a perfect matching by leaf pairing. All 122,311,056 masks are accounted for by canonical bounded range receipts. Together the cases exhaust ordinary order 16.

```sh
set -eu
g++ -std=c++20 -O3 census.cpp -o census
./census > census.txt
awk '$1=="SEED" && $3>=5' census.txt > high-seeds.txt
test "$(wc -l < high-seeds.txt)" = 49
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror verify.cpp -o verify
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror audit.cpp -o audit
python3 replay.py 4 > fresh.ndjson
cmp fresh.ndjson receipts.ndjson
```

The canonical high-girth seed file has SHA-256 2ef7a4516618521487136967d59160bcc7811f7661ff0bb4b22b85770d0f9c1f.
