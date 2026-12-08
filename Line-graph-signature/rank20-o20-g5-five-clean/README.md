# Rank-20 short seeds: cyclically-four-connected order 20 with five clean pentagons

**Theorem.** Every simple cyclically-four-edge-connected cubic graph on 20 vertices of exact girth five with at least five clean pentagons, with any nine marked edges subdivided once, has an acyclic matching of size at least nine. This is a sufficient scoped reduction toward the rank-20 line-graph signature, not an upper bound for all rank-20 graphs.

A pentagon is clean here if its five other neighbors are distinct and its deletion leaves a connected exterior. Use the clean-pentagon transfer from the [exact-girth-five pilot](../rank20-o20-pilots/g5/README.md): if the marked edges violate a pentagonal conflict, the local replacement drops rank two to the rank-18 result and gains one matching edge. For each seed, the admissible nine-masks are the independent 9-subsets of the edge conflict graph. Every other marking already lifts from rank 18.

The canonical census and exact conflict count give **3,250** types with at least five clean pentagons. **1,423** have no admissible masks. Six prior pilot types account for **5,138** of the **1,450,051** admissible masks. The remaining **1,444,913** masks occur on **1,821** types. In this packet the main verifier visits every such mask and certifies nine matching edges; the independent endpoint auditor reconstructs the subdivided graph and verifies that the 18 selected endpoints form a forest with a perfect matching, by repeated leaf pairing. All eight blocks passed with no fallback. Strict order, exact block row, and independent admissible counts rule out missing or repeated masks.

Replay (from this directory):
```sh
set -eu
cd ../rank20-o20-pilots/g5
g++ -std=c++20 -O3 census.cpp -o census
./census > census.txt
python3 gates_count.py
cd ../../rank20-o20-g5-five-clean
python3 freeze.py ../rank20-o20-pilots/g5 > plan-fresh.json
cmp plan.json plan-fresh.json
g++ -std=c++20 -O3 ../rank20-o20-pilots/g5/verify.cpp -o verify
g++ -std=c++20 -O3 ../rank20-o20-pilots/g5/audit.cpp -o audit
python3 replay.py > receipts-fresh.ndjson
cmp receipts.ndjson receipts-fresh.ndjson
```

Each block independently authenticates its scope and checks the exact witness-stream length and digest. The receipts also pin the grading output of both binaries. The other exact-girth-five types and other ranks and orders are outside this result.
