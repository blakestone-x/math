# Ten diameter endpoints at hull fourteen: the 2,001–4,000-mask band

**Computer-assisted theorem.** No nineteen-point counterexample to Erdős–Pach #132 with fourteen strict hull vertices, six diameter pairs and ten distinct diameter endpoints has a diameter type with between 2,001 and 4,000 raw second-distance masks inclusive in the [batch 1280 census](../n19-h14-m6-ten-endpoint-light-1280/coverage.tsv).

The census contains 265 such types. For each, independently generate the raw masks with the Python engine and match the count against the JavaScript orbit using its dihedral canonical key. As in [batch 1248](../n19-h14-m6-eight-and-twelve-endpoint-1248/theorem.md), remove masks whose hull count plus the simultaneous spoke bound cannot reach twenty pairs at the second-largest distance. Apply the grouped rank-chamber test to the rest, deduplicate its surviving masks within each type, and solve every residual terminal across all ten chambers.

Of 794,169 raw masks, the spoke cap removes 231,377. The remaining 562,792 give 329,608 grouped visits, 51,006 residual rows and 29,572 distinct terminal inputs. None was eliminated by a nine-cycle shortcut. First-pass solvers made 2,738,263 visits; eight inputs reached a first-pass cutoff and were retried, requiring 48,519 more visits. These retries occurred on types 7182 (1), 7196 (2), 7208 (2), 7219 (1), 7257 (1) and 7333 (1). No final cutoff or unresolved case remains.

Together with the three disjoint bands up to 2,000 raw masks, 641 of 1,246 ten-endpoint types are excluded, covering 1,178,692 raw masks. The 605 types with 8,311,953 raw masks above 4,000 lie outside these four proofs; no full-sector result follows.

**Replay.** Use Python 3.10+ with assertions enabled and Node:
```sh
python3 -B replay.py
python3 -B replay.py --indices 4293,7257
python3 -B replay.py --full
```
The default checks the complete receipt against the pinned 1280 census. audit.py requires precisely the selected IDs, one contiguous block per ID, every cumulative fresh checkpoint for that block (180 altogether), mask and terminal accounting, and no final cutoffs. coverage.txt gives all per-type counts. The default then re-solves 4293 and 7257 from an empty cache, exercising cap reduction and an actual retry; --indices selects any subset of this band and --full repeats all 265 closures. Each regenerated block is compared to the original. Pass --base PATH and --ten PATH to supply the published batch 1248 twelve-endpoint engines and the batch 1280 census from nonstandard locations. Their hashes are pinned; neither prior census nor solver engines are duplicated.
