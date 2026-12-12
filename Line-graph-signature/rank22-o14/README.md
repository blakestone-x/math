# Rank 22, ordinary order 14: exact ten-edge seed theorem

Every connected bridgeless simple cubic graph on 14 ordinary vertices has a ten-edge acyclic matching after any 14 distinct links are subdivided once. The exact BFS catalogue contains 509 connected simple types, 480 of them bridgeless. Each of the 480 has 116,280 masks, all of which were checked.

The generator's 43 disjoint index ranges cover every graph from the exact catalogue. They generate 55,814,400 matched endpoint sets. A separate auditor traverses the literal subdivision on every mask in order and verifies that the 20 selected endpoints induce a forest and have a perfect matching by leaf pairing. All agree; no exact-search fallback was needed. Each canonical receipt hashes both the literal seed rows and the regenerated witness stream.

```sh
set -eu
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror verify.cpp -o verify
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror audit.cpp -o audit
python3 replay.py 4 > fresh.ndjson
cmp fresh.ndjson receipts.ndjson
```

The replay retains only small receipts after each bounded independent verification block. No unrestricted rank-22 claim is made.
