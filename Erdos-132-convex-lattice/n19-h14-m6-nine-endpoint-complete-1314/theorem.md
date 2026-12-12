# Fourteen hull vertices and six diameter pairs: nine active endpoints excluded

**Computer-assisted theorem.** A nineteen-point counterexample to Erdős–Pach #132 with exactly fourteen strict convex-hull vertices and exactly six diameter pairs cannot have exactly nine distinct diameter endpoints. This theorem does not address other endpoint counts or the full nineteen-point problem.

Use the geometric necessities of [1186](../n19-h14-m6-six-endpoint-complete-1186/theorem.md), [1205](../n19-h14-m6-seven-active-1205/theorem.md) and the exact chamber engines of [1248](../n19-h14-m6-eight-and-twelve-endpoint-1248/theorem.md). From the 9,409 canonical six-diameter types select all types with nine distinct endpoints, with no additional degree or adjacency restriction. Independent Python and JavaScript dihedral keys agree on all 3,446 types. Every per-type JavaScript raw count is checked by the Python proof driver. These masks encode necessary second-distance assignments, not presumed geometric realizations.

There are 24,078,362 raw masks. Applying the simultaneous spoke caps removes 4,855,961, leaving 19,222,401 masks. The grouped rank search makes 19,913,060 visits and returns 2,853,655 residual rows. Deduplication within each type gives 1,476,583 terminal masks. Of these, 805 have an explicit disjoint nine-cycle certificate (cross-checked by independent cycle searches). The other 1,475,778 are input to the exact solver across ten rank chambers. It makes 167,068,689 first-pass visits. Of its inputs, 191 need a retry, with 763,885 further visits. None remains unresolved at final budget. All types are therefore excluded.

**Audit and replay.** Six nonoverlapping ID lists cover exactly the canonical nine-endpoint set: 574, 574, 574, 575, 574 and 575 types respectively. partition.txt gives independent raw sums. The ordered parser checks every raw/cap count, every terminal/C9 split, every retry summary and each same-execution fresh checkpoint (4,704 cumulatively ordered chunk endpoints in total); it requires one complete block per expected ID and a final success summary and empty stderr on every shard. Each original shard ends with the digest of its actual nine-cycle witness ledger. The independent fresh sample covers types 7495 and 8684, including one retry and eight explicit nine-cycle certificates; the complete six-shard search was not repeated for the audit.

From the packet, with Python 3.10+, assertions enabled, and Node:
```sh
python3 -B replay.py
python3 -B replay.py --extract unpacked
python3 -B replay.py --census
python3 -B replay.py --shard 0
```
The default expands the text-armored XZ payload, verifies every original file digest, regenerates the Python diameter census, audits the complete logs, and reruns the sample from an empty cache. --extract additionally preserves the data and per-type coverage in a new directory. --census independently regenerates the full JavaScript mask counts. --shard K re-solves that entire shard instead of the sample and compares its full output, including the witness-ledger digest. Use K=0 through 5 for full reproduction. The --base PATH option points at the published 1248 twelve-endpoint source directory on a nonstandard checkout. All dependency bytes are pinned; only the endpoint selector, expected number of types and group label change.
