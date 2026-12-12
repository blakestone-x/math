# The exact row-30 winner at the fixed old seam

**Finite statement about one of the 29 parent cuts.** Keep the beginning
of the pinned row-29 parent fixed at value 9. Among its 30 insertion
slots for the new maximum, the unique maximizing slot is **18**
(zero based, between 18 and 10). Its exact score is **774,645,161**.

The row-30 global greedy rule allows all 29 rotations of the previous
row's circle. Therefore this is a strong exact challenger and a
one-cut maximum, **not** a global row-30 winner claim.

The exact single-word scorer inherited from the frozen linear proof
gives the complete [length profile](challenger-0-18.txt). The new
simultaneous scorer counts initial extension layers and uses
one-swap/downward-translation shadows for the unvisited tail,
as in the companion circular-breadth supplement.
This yields strict bounds for every other slot after counting at
most 16 selected older values. The largest such upper bound is
**774,038,793** at slot 2, leaving a margin of **606,368**.
The single unsubtracted bound above the target at slot 18 is not
the exact challenger score; its exact score comes from the separate
single-word computation.

In the simultaneous scorer, condition on a core pattern of the
selected older subset. When it has only one embedding in the old
word, every gap realizes exactly one key for this core. The old
keys that already exist are represented by ranks whose corresponding
gaps form intervals delimited by that embedding's chosen positions.
Difference counts subtract these intervals from the singleton
total without storing a separate mask for each core/rank pair.
Repeated cores still require unions of gap masks, which are stored
only for the repeated IDs. The bound certificate therefore uses
no assumption that pattern embeddings are mostly unique, even
though the singleton optimization is helpful at these sizes.

Put this directory beside row-30-two-deletion and run:

    python3 -B replay.py

The command compiles the frozen direct scorer and this supplement's
[optimized simultaneous scorer](split.cpp), checks the full challenger
profile, reproduces [the 30-row certificate](cut-0-bounds.txt),
and checks strict exclusion of all 29 alternative slots.
An alternative byte-batched implementation, retained in the circular
supplement, independently produced byte-identical bounds for this
fixed-seam calculation.
