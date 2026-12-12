# Rank-20 order 20: exact girth four with at least three clean pentagons

**Theorem.** Let a simple cyclically-four-edge-connected cubic graph of order 20 have exact girth four and at least three clean pentagons, each with distinct exterior neighbors and a connected exterior. Subdividing any nine distinct edges once leaves a graph with at least a nine-edge acyclic matching.

The previous [rank-18 order-20 exact girth-four census method](../rank-eighteen-exact-max.md) generates all 91,763 simple connected cubic order-20 exact-girth-four types by exhaustive BFS completion anchored at a square and exact isomorphism deduplication. This packet reproduces that census and retains exactly **73,049** cyclically-four-connected types, dropping all 1-, 2-, and nontrivial 3-edge-cut types. Those bridgeless cut families have been settled separately in the [rank-20 order-20 cut theorem](../rank20-o20-cut-triangle-complete/README.md).

The proven [square conflict transfers](../rank-eighteen-port-refinement.md) eliminate square-edge marks and opposite square-spoke pairs; the [clean pentagon transfers](../rank20-o20-pilots/g5/README.md) eliminate conflicting pentagon pairs. In this cyclically four-edge-connected seed, a square is chordless and has distinct external neighbors. A repeated external neighbor would give a cut of size at most three around the square and that neighbor. Four or five spokes cannot meet two exterior components, since each component must meet at least four spokes here (a singleton component would use exactly three but would itself force repeated exterior neighbors for a clean cycle). Thus certified transfers apply with a connected exterior. The independent-set count after those transfers totals 704,233,332 masks on all remaining exact-girth-four types; this is only a census outside the present scope.

The restricted tier has **43,929** types, of which 26,154 have no admissible marking and 17,775 leave **26,587,541** masks. The exact independent-set count authenticates the scope of each disjoint block. The verifier generates all admissible nine-masks in strict order and records a nine-edge matching endpoint set for each. An independent executable reconstructs the selected graph for every entry and validates both forest and perfect matching, by leaf pairing. The 39 blocks cover exactly the remaining masks, and none of the other 29,120 cyclically-four-connected girth-four types is claimed here.

From this directory:
```sh
set -eu
g++ -std=c++20 -O3 -Wall -Wextra -pedantic census.cpp -o census
(ulimit -Sv 2500000 -t 165; timeout -k 1 180 ./census > census.txt)
python3 freeze.py . high > plan-fresh.json
cmp plan.json plan-fresh.json
g++ -std=c++20 -O3 verify.cpp -o verify
g++ -std=c++20 -O3 audit.cpp -o audit
python3 replay.py > receipts-fresh.ndjson
cmp receipts.ndjson receipts-fresh.ndjson
```

The exact census bytes are authenticated before extracting the restricted rows. Large witness files are deleted after independent verification and hashing, and are reproduced byte-for-byte by the replay.
