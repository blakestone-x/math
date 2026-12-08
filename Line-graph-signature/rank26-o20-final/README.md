# Rank 26: complete ordinary order 20

This certifies twelve-edge acyclic matchings for every connected simple cubic order-20 seed of ordinary girth at least six after any fifteen distinct links are subdivided once. The earlier [order-20 census](../rank22-o20-complete/README.md) yields precisely 32 types. The same exhaustive BFS process is reproduced in the checker: fix a root and its two initial BFS layers, then extend every consecutive-discovery cubic edge list without a cycle shorter than six. All BFS relabelings from all roots of each new graph are generated to deduplicate by exact adjacency encoding. The result is 32 canonical types, and it does not omit any 2-edge-connected high-girth graph.

The primary checker initializes all $\binom{30}{15}=155,117,520$ marking sets for each type. For an uncovered marking it constructs a twelve-edge matching and emits a cube of enough positive and negative literals to guarantee that matching remains legal. Every selected midpoint forces a positive mark on its symbolic seed link; every ordinary-to-ordinary matched link forces a negative mark. The induced supergraph permits all possible direct ordinary adjacencies except those forbidden by a positive mark, and every actual adjacency to a selected midpoint. Its forest property implies forest endpoints in each completion. A bounded complete fallback only supplies witnesses when the greedy pass does not; certificate checking does not assume its heuristic.

The independent auditor reconstructs every universal endpoint forest and checks the twelve explicit matching edges. It also initializes a separate complete weight-fifteen bitmap in reversed link order and verifies every exact incremental union count. The first mask of each cube must still be uncovered, and all bits must be gone at the end. The certificate is therefore for the full distinct union, not just a tally of cube sizes.

| Canonical types | Distinct seed-mark instances | Independently audited matching cubes |
|---:|---:|---:|
| 32 | 4,963,760,640 | 15,847,791 |

All seed transcripts are reproduced by the archived deterministic checker; the ledger records each full cube archive hash, the primary result and the separate reversed coverage audit. Ledger SHA-256: `f18018402b40b527b210194550717e5a50d9e699eb7ed9620a054d8113e8e16c`.

Use fresh paths on a volume with room for the two active certificate streams. The runner uses at most two active seed workers, asserts the resource and coverage caps, retains compact receipts, and deletes an individual generated cube archive only after verification and hashing.

```sh
set -eu
g++ -O3 -std=c++20 cubes.cpp -o cubes
g++ -O3 -std=c++20 audit-reverse.cpp -o audit-reverse
python3 run_full.py 0 32 fresh-result > fresh.ndjson
cmp full.ndjson fresh.ndjson
```

The [rank-26 portable transfers](../rank26-reduction/README.md) give the lower ordinary girths. A sterile triangle contracts to the complete [order-18 theorem](../rank26-o18-final/README.md), so that case also lifts.
