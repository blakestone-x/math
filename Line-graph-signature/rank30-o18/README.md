# Rank 30: complete ordinary order 18

Subdivide any twenty distinct links on a cubic order-18 seed of ordinary girth at least six. Across all $\binom{27}{20}=888,030$ markings on each of the five [canonical higher-girth seeds](../rank24-o18-final/README.md), this packet verifies a fourteen-edge acyclic matching. Each cube fixes sufficient marked and unmarked literals for fourteen explicit matching edges, and a separate auditor verifies the literal endpoint superforest and independently checks all incremental and final coverage counts in reversed coordinates. Both the pilot and continuation aggregates reproduced byte-for-byte on a fresh replay.

| Distinct seeds | Exact marked configurations | Independently audited matching cubes |
|---:|---:|---:|
| 5 | 4,440,150 | 170,102 |

```sh
set -eu
mkdir -p "$PWD/replay-archives"
python3 -B pilot/run_rank30_o18_high_pilot.py "$PWD/high-seeds.txt" "$PWD/fresh-pilot" "$PWD/replay-archives/pilot"
cmp pilot/aggregate.txt fresh-pilot/aggregate.txt
python3 -B continuation/run_rank30_o18_high_other.py "$PWD/high-seeds.txt" "$PWD/fresh-pilot/aggregate.txt" "$PWD/fresh-continuation" "$PWD/replay-archives/continuation"
cmp continuation/aggregate.txt fresh-continuation/aggregate.txt
```

Pilot aggregate `6b79fbb157cc136a1491465350cea1a63c5d8cf98ea67062b7533eb911a3276f`; continuation `838631e06a91f239903d228145c086770bb0019d5198ec1065fedc646de0d633`. Lower ordinary girths are covered by the [portable rank-30 transfers](../rank30-reduction/README.md), with sterile triangles contracting to complete order 16.
