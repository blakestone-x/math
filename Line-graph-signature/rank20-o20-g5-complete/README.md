# Rank-20 ordinary order 20: exact girth five complete

**Theorem.** Every simple connected bridgeless cubic graph on 20 vertices with exact girth five, after subdividing any nine distinct edges once, has an acyclic matching of size at least nine. This is not the unrestricted rank-20 line-graph signature theorem.

The [canonical census](../rank20-o20-pilots/g5/README.md) gives 5,751 connected simple cubic types. One two-edge-cut type and seven nontrivial three-edge-cut types follow from the [general order-20 cut theorem](../rank20-o20-cut-triangle-complete/README.md). The other 5,743 are cyclically-four-edge-connected. The clean-pentagon lift covers markings violating a local conflict; all other markings are the exact independent 9-sets of the edge conflict graph.

| Clean pentagons | Types | Retained masks | Verification |
|:---|---:|---:|:---|
| At least five | 3,250 | 1,450,051 | [Five-plus tier](../rank20-o20-g5-five-clean/README.md) |
| Exactly four | 1,293 | 18,462,894 | [Four tier](../rank20-o20-g5-four-clean/README.md) |
| Exactly three | 737 | 84,114,408 | [Three tier](../rank20-o20-g5-three-clean/README.md) |
| At most two | 463 | 590,611,537 | This packet |
| **Total** | **5,743** | **694,638,890** | Every retained mask has an independently audited witness |

The nine original pilot types occur exactly once in the first three tiers. For the final 463, add each seed to one or more of 872 disjoint blocks of at most 890,000 masks. If a seed is too large for one block, split its independent sets by greatest marked edge: force that edge, delete all edges with greater index and its conflict neighbors, and repeat until bounded. The exact counts at each split add up to the original independent-set count. Each block authenticates its exact scope, enumerates every matching mask in strict order, and supplies nine matched edges. A second executable rebuilds every literal subdivided graph and checks each endpoint set as a forest with a perfect matching by leaf pairing. It agreed on all 590,611,537 final masks, and no selector failed.

Replay the [pilot census and conflict counts](../rank20-o20-pilots/g5/README.md), then from this directory:
```sh
set -eu
python3 freeze.py ../rank20-o20-pilots/g5 > plan.json
echo '9a49d31d2a7c3544d1b67501e8cbdd4eed2111b4231304dcdf4cf10500e6ef94  plan.json' | sha256sum -c
g++ -std=c++20 -O3 verify.cpp -o verify
g++ -std=c++20 -O3 audit.cpp -o audit
python3 replay.py > replay.ndjson
# Optional parallel replay in a clean directory: python3 resume-parallel.py 6 > replay.ndjson
cat receipts-part-?.ndjson > expected.ndjson
cmp replay.ndjson expected.ndjson
```

Both replay methods reproduce the canonical witness stream hashes while saving only one large stream per active process.
