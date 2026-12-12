# Ten diameter endpoints at hull fourteen: the 1,001–2,000-mask band

**Computer-assisted theorem.** No nineteen-point counterexample to Erdős–Pach #132 with fourteen strict hull vertices, exactly six diameter pairs and exactly ten diameter endpoints has a diameter type with 1,001–2,000 raw second-distance masks in the [batch 1280 census](../n19-h14-m6-ten-endpoint-light-1280/coverage.tsv). This excludes 181 types, not the full ten-endpoint sector.

Select exactly that inclusive range from the 1,246-type dihedral census. For each type the proof driver independently regenerates its raw masks, matches their count to the JS census, applies the simultaneous spoke cap, and runs the grouped and terminal rank-chamber tests of [batch 1248](../n19-h14-m6-eight-and-twelve-endpoint-1248/theorem.md). Every filter is a necessary condition, not a test of realizability. Of 274,428 raw masks, 116,781 fail the spoke cap. The remaining 157,647 masks require 92,760 grouped visits and yield 17,343 residual rows. Within-type deduplication gives 9,034 terminal inputs; no disjoint-nine-cycle shortcut is used. All ten rank chambers close on every input on the first pass, in 993,200 solver visits. No terminal needed a retry or ended unresolved.

Together with the earlier 195 types at or below 1,000 masks (batches 1280 and 1295), these nonoverlapping results cover 376 types and 384,523 raw masks. The other 870 types and 9,106,122 raw masks are outside these three proofs.

**Reproduction.** Run with Python 3.10+ (assertions enabled) and Node:
```sh
python3 -B replay.py
python3 -B replay.py --indices 5341,6790
python3 -B replay.py --full
```
The default audits the complete single-run receipt against the pinned 1280 census: exactly one contiguous block per required type and all 104 expected fresh cumulative checkpoint endpoints, in order, with complete cap, chamber and terminal accounting. It then re-solves types 5341 and 6790 from an empty cache (2,358 raw masks and 33 terminal inputs). The second command illustrates the optional selection of any nonempty subset. The third re-solves all 181 types. Every fresh per-type block is compared to the original; inter-type order is immaterial. coverage.txt gives all counts by type. Pass --base PATH and --ten PATH for copies of the twelve-endpoint batch 1248 source directory and batch 1280 census directory outside their normal repository locations. The census and engine hashes are pinned, so this packet does not duplicate them.
