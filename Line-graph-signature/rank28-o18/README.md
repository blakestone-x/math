# Rank 28: complete ordinary order 18

For each of the five exhaustive [higher-girth seeds](../rank24-o18-final/README.md), the exact certificate covers all $\binom{27}{18}=4,686,825$ ways to subdivide eighteen distinct seed edges. Each witness cube fixes sufficient marked and unmarked literals for thirteen specified edges to be an acyclic matching, and a separate auditor verifies the literal superforest on the 26 selected endpoints and the full distinct union in reversed coordinates. The single seed pilot and disjoint four-seed continuation cover all 23,434,125 configurations with 406,623 independently audited cubes. Eleven first-pass greedy misses were resolved by exact search, not skipped.

```sh
set -eu
# Name a volume with room for the transient full witness archives.
mkdir -p "$PWD/replay-archives"
python3 -B pilot/run_rank28_o18_high_pilot.py "$PWD/high-seeds.txt" "$PWD/fresh-pilot" "$PWD/replay-archives/pilot"
cmp pilot/aggregate.txt fresh-pilot/aggregate.txt
python3 -B continuation/run_rank28_o18_high_other.py "$PWD/high-seeds.txt" "$PWD/fresh-pilot/aggregate.txt" "$PWD/fresh-continuation" "$PWD/replay-archives/continuation"
cmp continuation/aggregate.txt fresh-continuation/aggregate.txt
```

Pilot SHA-256 `88fc0cccfc24ba5e4d537bdcf3cbb012f0f9f00d95ef9edb90e0047d20f67fb2`; continuation `994dcda859dde973b8935fca6ecd298cbde7940bd4bfe8c1804827699d021444`. The portable switches and sterile contraction to complete ordinary order 16 dispose of the other order-18 seeds.
