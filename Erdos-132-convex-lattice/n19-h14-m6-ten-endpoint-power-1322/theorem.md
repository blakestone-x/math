# Ten diameter endpoints at hull fourteen: the 4,001–8,000-mask band

**Computer-assisted theorem.** In a nineteen-point counterexample to Erdős–Pach #132 with fourteen strict convex-hull vertices, six diameter pairs and ten diameter endpoints, no diameter type with 4,001–8,000 raw second-distance masks inclusive in the [batch 1280 census](../n19-h14-m6-ten-endpoint-light-1280/coverage.tsv) can occur.

Select exactly those 230 types from the 1,246-type census. For each type the Python generator checks its own second-distance mask count against the independent JavaScript census. Apply the simultaneous spoke caps, grouped rank propagation, within-type deduplication and exact ten-chamber terminal checks of [batch 1248](../n19-h14-m6-eight-and-twelve-endpoint-1248/theorem.md). Of 1,306,895 raw masks, the spoke caps remove 211,324. The 1,095,571 retained masks yield 861,100 grouped visits, 134,074 residual rows and 77,249 terminal inputs. No nine-cycle shortcut was used. The solver made 8,170,385 first-pass visits, with one cutoff (type 9376); its retry closed in 3,748 visits. No final cutoff remains.

Together with the four previous bands up to 4,000 masks, 871 diameter types covering 2,485,587 raw masks are excluded. The remaining 375 types with 7,005,058 raw masks are outside these five results.

**Reproduction.** With Python 3.10+, assertions enabled and Node, run:
```sh
python3 -B replay.py
python3 -B replay.py --indices 5122,9376
python3 -B replay.py --full
```
The default independently reconciles the exact type set in the receipt and all 265 ordered, fresh cumulative checkpoint endpoints, then re-solves the two indicated types from an empty cache. These include a cap reduction, a multi-chunk case and the sole terminal retry. --indices accepts other selections within this band; --full re-solves all 230. Each per-type block is compared against the original. coverage.txt records the totals by type. Pass --base PATH and --ten PATH when using the batch 1248 twelve-endpoint source and batch 1280 census from nonstandard locations; their hashes are pinned. No upstream solver or census is duplicated.
