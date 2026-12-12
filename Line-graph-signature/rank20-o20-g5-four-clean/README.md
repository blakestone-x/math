# Rank-20 short seeds: exactly four clean pentagons at ordinary order 20

For simple cyclically-four-edge-connected cubic graphs of order 20 and exact girth five, the rank-20 nine-edge acyclic-matching witness now holds for the full class with **exactly four** clean pentagons. Clean means the external neighbors of the pentagon are distinct and its exterior is connected. As in the [five-pentagon theorem](../rank20-o20-g5-five-clean/README.md), markings violating a clean-pentagon conflict lift from the rank-18 theorem. Independent-set counts give the exact remaining markings.

There are **1,293** types, with **18,462,894** admissible nine-masks. Two types (635 and 1764) are excluded from replay because they were handled by the [nine-type pilot](../rank20-o20-pilots/g5/README.md). The current packet directly checks **18,362,895** remaining masks, on **1,291** types. Each nine-edge matching was independently checked by reconstructing the subdivided graph, verifying the endpoint forest, and finding a perfect matching by leaf pairing. All 22 blocks passed.

Reproduce `census.txt` and `gate-rows.ndjson` in `../rank20-o20-pilots/g5` as in its README. Then run from this directory:
```sh
set -eu
python3 freeze.py ../rank20-o20-pilots/g5 > plan-fresh.json
cmp plan.json plan-fresh.json
g++ -std=c++20 -O3 ../rank20-o20-pilots/g5/verify.cpp -o verify
g++ -std=c++20 -O3 ../rank20-o20-pilots/g5/audit.cpp -o audit
python3 replay.py > receipts-fresh.ndjson
cmp receipts.ndjson receipts-fresh.ndjson
```
