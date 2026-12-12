# Ten diameter endpoints at hull fourteen: the next 178 types

**Computer-assisted theorem.** In a nineteen-point counterexample to Erdős–Pach #132 with exactly fourteen strict convex-hull vertices, six diameter pairs and ten distinct diameter endpoints, no diameter type having 201–1,000 raw second-distance masks in the [batch 1280 census](../n19-h14-m6-ten-endpoint-light-1280/coverage.tsv) is possible. This does not exclude all ten-endpoint configurations.

The earlier census enumerates 1,246 necessary dihedral types and gives the number of candidate second-distance masks for each; these candidates are not claimed realizable. We take exactly the 178 types in the indicated inclusive range. For each, the [batch 1248](../n19-h14-m6-eight-and-twelve-endpoint-1248/theorem.md) generator checks its raw mask count against the independent JavaScript census. The simultaneous spoke cap excludes masks whose on-hull second-distance count plus permitted spokes cannot reach 20. The remaining masks go through the grouped ten-chamber rank test and the terminal solver of batch 1248, unchanged.

Of 107,967 raw masks, 59,725 fail the spoke cap. The 48,242 retained masks yield 49,834 grouped visits and 10,136 residual rows. After within-type deduplication there are 5,359 terminal masks. None receives a separate nine-cycle certificate. All ten chambers close on the first pass for each terminal, at 451,372 solver visits overall; no retries or final cutoffs. This excludes all 178 types. Together with the 17 smaller types in batch 1280, the two disjoint results exclude 195 types covering 110,095 raw masks; 1,051 types with 9,380,550 raw masks lie outside these two results.

**Reproduction.** The single-execution receipt.txt is reconciled to the published census by audit.py, requiring a unique uninterrupted block for each required type and every cumulative fresh checkpoint, in order, including partial final chunks. There are 88 such checkpoints. coverage.txt contains all per-type totals. From this packet use Python 3.10+ with assertions enabled and Node:
```sh
python3 -B replay.py
python3 -B replay.py --indices 6473,7060
python3 -B replay.py --full
```
The default audits the complete receipt then re-solves the indicated two sample cases (461 raw masks, 32 terminal inputs). Any nonempty subset of the band is selectable; --full re-solves all 178 and compares every per-type block against the original, without relying on output ordering between types. All new searches use an empty temporary directory. To use copies of the dependencies elsewhere pass --base PATH (the twelve-endpoint source directory from batch 1248) and --ten PATH (batch 1280 census directory). The input digests are pinned, so neither the complete old census nor previously published solver files are duplicated.
