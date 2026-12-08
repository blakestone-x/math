# Rank-20 order 20, exact girth four: exactly two clean pentagons

Every simple cyclically-four-edge-connected cubic seed of order 20 and exact girth four with exactly two clean pentagons has a nine-edge acyclic matching after any nine distinct links are subdivided once. Clean means the cycle has distinct other neighbors and connected exterior. This is the next tier of the [certified girth-four reduction](../rank20-o20-girth-four-high/README.md), using the same proven square and pentagon conflicts.

The independent component-polynomial audit recomputes the independent-set count of size nine for **every one of the 73,049** cyclically-four-connected exact-girth-four seeds: disconnected conflict components are multiplied, and a connected component uses the include/exclude identity on a fixed vertex. It checks all exact count rows independently of the census program's degree-based scalar recursion. The present exact-two tier contains **16,658** seeds, of which 6,317 are already empty after the conflicts and 10,341 leave exactly **116,817,787** matching masks. The 140 disjoint finite checks verified every retained mask and validated its matched endpoint forest with a separate executable.

With the previous tier, all 60,587 types with at least two clean pentagons are covered. The 12,462 exact-girth-four types with at most one clean pentagon are not claimed here.

Replay the census in the [previous directory](../rank20-o20-girth-four-high/README.md), then from this directory use:
```sh
set -eu
census=../rank20-o20-girth-four-high
g++ -O3 -std=c++20 -Wall -Wextra -pedantic audit_census.cpp -o audit_census
./audit_census "$census/census.txt" > audit-fresh.txt
cmp audit-fresh.txt audit_census.txt
python3 freeze.py "$census" two > plan-fresh.json
cmp plan-fresh.json plan.json
g++ -std=c++20 -O3 "$census/verify.cpp" -o verify
g++ -std=c++20 -O3 "$census/audit.cpp" -o audit
python3 replay.py > receipts-fresh.ndjson
cat receipts-1.ndjson receipts-2.ndjson > receipts.ndjson
cmp receipts-fresh.ndjson receipts.ndjson
```
