# Fifteen hull vertices force exactly seven diameter pairs

**Theorem (computer-assisted).** A 19-point counterexample to [Erdos–Pach #132](https://www.erdosproblems.com/132) with fifteen strict convex-hull vertices has a diameter graph that is a forest with exactly seven edges.

[Batch 1191](../n19-h15-m9-complete-1191/theorem.md) restricts this branch to seven or eight diameter pairs in a forest. For eight diameter pairs, [1140](../../notes/Fathom-proof-batch-2026-12-12-1140utc.md), [1144](../../notes/Fathom-proof-batch-2026-12-12-1144utc.md), [1145](../../notes/Fathom-proof-batch-2026-12-12-1145utc.md) and [1148](../../notes/Fathom-proof-batch-2026-12-12-1148utc.md) handle at most nine endpoints. This packet covers every remaining type with ten or more endpoints: 8,731 on ten, 10,400 on eleven, 4,663 on twelve, 834 on thirteen, 52 on fourteen and one on fifteen, for 24,681 in total.

There are 12,716,165 raw masks in 24,537 nonzero types. Simultaneous spoke caps remove 554,812. Exact grouped propagation uses 3,535,232 visits, leaving 223,571 rows and 161,213 terminal masks within types. Of those, 982 admit a disjoint-nine-cycle certificate; all 160,231 others close by the ten-chamber terminal solver, in 8,726,340 visits, with no retries or unresolved cutoffs. The completion records from seven disjoint shards are reconciled to the full independently enumerated mask census; no counts from incomplete attempts are included.

Reproduce the census via `python3 audit.py . --recount`, the spoke accounting via `python3 filter-receipt.py analytic.txt` and the exact proof replay via `python3 verify-filtered.py` (optionally partition with `--indices`). Compressed masks and ledgers check the SHA-256 of uncompressed data. The analytic reductions and exact terminal method are the same as in batch 1191, with the eight-edge forest census substituted.

The seven-edge branch and the unrestricted 19-point case remain open.
