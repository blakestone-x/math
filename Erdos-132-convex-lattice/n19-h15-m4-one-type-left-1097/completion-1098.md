# At fifteen hull vertices at least five diameter pairs are necessary

**Theorem.** Any nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) with fifteen strict extreme vertices must have at least five diameter pairs. This is a restriction on a counterexample, not a claim closing the nineteen-point case.

The cases of one, two, and three diameter pairs were excluded in the earlier sequence culminating in [batch 1092](../../notes/Fathom-proof-batch-2026-12-11-1092utc.md). For exactly four diameter pairs, the combined proofs now exhaust the entire 631-type census:
 
| Number of diameter-active endpoints | Types | Exclusion |
|---:|---:|---|
| 5 | 33 | [1093](../n19-h15-m4-five-endpoints-1093/theorem.md) |
| 6 | 213 | [1095](../n19-h15-m4-six-endpoints-complete-1095/theorem.md) |
| 7 | 285 | 4 separated in [1050](../n19-nine-h15-m4-separated-1050/theorem.md), 281 others in [1097](theorem.md) |
| 8 | 100 | 99 in [1097](theorem.md), one here |

The final graph, U630, has edges (0,7), (1,9), (3,11), (5,13) up to dihedral symmetry. The matching off-hull bound is five, so the second-largest distance needs at least fifteen hull occurrences. The prior independent count and the current literal Python enumeration agree on 502,345 complete masks. The grouped engine runs in bounded chunks, with 218,020 group visits giving 877 residual rows and 574 distinct terminal masks. Of these, 71 have an explicit exact C9 away from the diameter cover; the remaining 503 masks close all 5,030 rank chambers in 28,844 visits, with no final cutoffs or retries. The witness ledger hash and exact counts are in the [final receipt](match/final-u630.txt).

Run `python3 scope.py match` from this directory to verify all 100 matching types are now covered exactly once. The [full scope replay receipt](scope-match-complete-1098.txt) uses the same checker and earlier receipts, with the one newly accepted row for U630. For the standalone final search run `python3 match/verify.py --indices 630`; this regenerates the independent JavaScript census before the exact grouped and terminal searches. The classical computational proof does not rely on a sampled geometric configuration or on an open terminal being treated as excluded.
