# Row 33: the best linear seam is narrowed to four

A previous certificate proved that any greedy A371822 row-33
maximizer is on the single edge-0 circle, and a [bounded depth-11
tier](../row-33-seam-prefix/README.md) left 11 linear seams: cut 20 / slot 12 with exact score
**6,617,973,188**, and ten unscored alternatives. This certificate
uses the next depth only on those ten words. It strictly rejects
seven. The only remaining possibilities are:

| Old cut | Insertion slot | Exact score or safe upper bound |
|--:|--:|--:|
| 20 | 12 | **6,617,973,188** (exact incumbent) |
| 21 | 11 | 6,634,759,863 (upper) |
| 19 | 13 | 6,620,205,262 (upper) |
| 22 | 10 | 6,619,052,420 (upper) |

These are four **linear seams of a single circle**, not four
candidate circles. In particular the largest remaining upper
bound is 16,786,675 above the exact incumbent. No new full
score is computed, no possible tie is discarded, and no final
linear winner is claimed.

## Proof scope

The previous tier supplies old-score upper bounds tightened
using the paired shadows for the corresponding row-32
rotations. It also supplies per-cardinality novelty caps
from the intersection of the one-swap, two-swap, and
position/factorial bounds. Select those same cap vectors
at exactly the ten unresolved addresses, now using the
tightened old upper bounds from the start. Count at most
the first twelve old-core layers exactly with the same
dense exact key recurrence. The child upper bound is
old-score upper plus exact novelty through the visited
layer and summed novelty caps thereafter. All ten runs
reached old-core cardinality 12, and all seven exclusions
are by strict inequality below the verified incumbent.

The recurrence is unchanged from the antecedent audit:
an old core ID and the number of selected old labels
before the new maximum uniquely determine the child key.
The set difference of realized child keys and keys already
present in the old rotation gives the novelty increment.
The old-ID tables are in increasing old-label-mask order.
No random hashing or approximation is used.

## Replay

From this directory, with Python 3 (without optimization)
and a C++20 compiler:

    python3 -B replay.py ledger
    (ulimit -v 1720000; timeout 250s python3 -B replay.py bounds)

Use --prior to specify the directory containing the archived
depth-11 comparison. The C++ scorer refuses any other address
list or depth, and the replay imposes a 45-second ceiling
per cut. The original ten-address run took **171.502 seconds**
under 1,720,000 KiB virtual memory. There is no large scratch
disk use. The three unscored addresses above are a possible
scope for later work; no deeper computation has been made
in this certificate.
