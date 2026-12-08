# Rank 18: compact exact key and second theta-free girth-five census tier

**Scope.** This is a second, separately bounded census. It emits the first 8,192 theta-free exact-girth-five cubic isotypes in the same deterministic order as the previous 1,024-seed tier. It is not a whole theta-free catalogue or a matching-witness closure.

## Exact 115-bit key

Every BFS code generated here has the same ten preinstalled edges: the root's three edges to labels \(1,2,3\), their two outward edges each to the six distinct labels \(4,\ldots,9\), and the edge \(4\!-\!6\) that completes the rooted pentagon. That condition holds both for the directly generated labels and for each alternate BFS labeling used in exact deduplication.

Write the upper-neighbor labels of the remaining 23 edges as 23 consecutive five-bit fields, processing source vertices in increasing label order and increasing their destination labels within each row. This is injective without any stored row boundaries. A decoder preinstalls the ten fixed edges. When it reaches a row, its current degree is already determined by the fixed edges and all prior rows. Keep reading destinations until that degree reaches three, then advance to the next row. Thus it recovers the full labeled graph. The 115 field bits fit in two exact 64-bit words. The open-address table compares both complete words, so collision in the indexing hash cannot discard another graph.

The source checks 94,208 byte-field values (23 fields across 4,096 deterministic tests), including the crossing of the 64-bit boundary and both all-zero and all-one trials. It checks full adjacency reconstruction on every emitted seed and on distributed relabelings. Before the second tier, the compact implementation performed 1,100 graph-key round trips and reproduced all 1,024 earlier representative lines and their exact per-seed mask counts byte-for-byte; it also reproduced all exact census counters, including the 554,643 distinct BFS codes.

## Second-tier counters and limits

Hard generation budgets are 8,192 seeds, 16,000,000 recursive nodes, 7,000,000 stored keys, a 256 MiB fixed key table, and a 45-second generation deadline checked periodically. The audit runs used an external 60-second process timeout and virtual-memory limit of 500,000 KiB. The second tier reached the seed cap first and took about 22 CPU seconds, including all mark counting.

| Quantity | Exact count |
| --- | ---: |
| Recursive nodes | 6,980,726 |
| Proposed edges passing degree and girth checks | 3,904,056 |
| Early theta rejections | 248,111 |
| Full independent proposal audits (positive among them) | 492 (27) |
| BFS relabelings evaluated | 4,633,832 |
| Stored distinct exact keys | 4,434,928 |
| Key round trips | 8,758 |
| Seed isotypes, all surviving prior cuts | 8,192 |
| Six-mark masks after pentagons | 559,483,691 |
| Clean hexagon occurrences | 54,481 |
| Six-mark masks after clean-hexagon rules | 41,568,553 |
| Seeds fully filtered | 0 |

The generator uses exactly the previous proved partial theta exclusion and marks use only the previous pentagon and clean-hexagon transfers. All above counts are asserted for the normal seed-cap outcome, and an optional `--dump` reports the representative edge lists, pentagon mark counts, and residual mark counts for independent bounded witness work.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_theta_g5_compact.cpp -o census_theta_g5_compact
ulimit -v 500000
timeout 60 ./census_theta_g5_compact hexagon-local-rules.txt
```

The optional `--prefix-check` reproduces the original 1,024-seed prefix under its old budgets. To verify identity against the old exact-code generator, run each with its respective prefix arguments and `--dump`, extract lines beginning with `seed `, and compare them byte-for-byte. Use the frozen 171-rule clean table in both commands.
