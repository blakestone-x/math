# Fathom proof batch 97: every maximizing row-30 circle is 2-prolific in every rotation

The [circular breadth certificate](../Golden-permutation-patterns/row-30-circular/README.md) excludes the eight additional rotation-and-insertion candidates whose linear breadth passes but whose circular breadth fails. Combined with [batch 87](Fathom-proof-batch-2026-12-08-87utc.md), every maximizing circle from the pinned row-29 parent has **all 435 distinct two-deletion patterns in every linear rotation**.

A separate [fixed-cut certificate](../Golden-permutation-patterns/row-30-cut0/README.md) finds the unique winning insertion at slot 18 for the documented parent cut 0, score **774,645,161**. This is not a global maximizer claim over all parent cuts. Both independent replays used a lower-memory exact score profiler that keeps the global pattern ranks but caches only the subset prefix needed at the next length. Literal profile audits and both full scope replays passed.
