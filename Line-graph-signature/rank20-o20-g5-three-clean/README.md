# Rank-20 order 20: exactly three clean pentagons

Every simple cyclically-four-edge-connected cubic graph on ordinary order 20 of exact girth five with exactly three clean pentagons, with any nine distinct edges subdivided once, has an acyclic matching of at least nine edges. A clean pentagon has distinct external neighbors and a connected exterior. As in the [first full pentagon tier](../rank20-o20-g5-five-clean/README.md), the clean-pentagon conflict violations are eliminated by a rank-drop-two matching lift, leaving exactly the independent sets of size nine in each seed's conflict graph.

The authenticated census gives 737 seed types and 84,114,408 admissible masks. Seed 645 and its 773,487 masks were already covered by the [nine-type pilot](../rank20-o20-pilots/g5/README.md). The remaining 736 types and **83,340,921** masks pass the literal matching verifier and independent endpoint audit. The 107 disjoint bounded blocks authenticate the canonical seed IDs, exact mask counts, and the ordered witness streams. Combined with the earlier tiers, this covers all **5,280** types having at least three clean pentagons. Another 463 cyclically-four-connected exact-girth-five types are outside this packet.

Replay: first reproduce the `census.txt` and `gate-rows.ndjson` in the adjacent [pilot](../rank20-o20-pilots/g5/README.md); then run:
```sh
set -eu
python3 freeze.py ../rank20-o20-pilots/g5 > plan-fresh.json
cmp plan.json plan-fresh.json
g++ -std=c++20 -O3 ../rank20-o20-pilots/g5/verify.cpp -o verify
g++ -std=c++20 -O3 ../rank20-o20-pilots/g5/audit.cpp -o audit
python3 replay.py > receipts-fresh.ndjson
cmp receipts.ndjson receipts-fresh.ndjson
```
