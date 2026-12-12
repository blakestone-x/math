# Fathom proof batch 96: order 22 is closed at girth at least six

The [finite rank-18 theorem](../Line-graph-signature/rank-eighteen-ordinary-twenty-two-girth-six.md) proves that subdividing any six distinct edges of any connected simple 22-vertex cubic graph of girth at least six gives an eight-edge acyclic matching. The [complete replay](../Line-graph-signature/verify_o22_girth6.cpp) independently covered all **426,413,680** masks across 385 exact seed types, using 141,076 audited witness cubes, 13 separate bitmap comparisons, and no fallback. The separate seed census passed independently too.

This follows the [two-edge-cut closure](Fathom-proof-batch-2026-12-08-89utc.md) and [large three-edge-cut splits](Fathom-proof-batch-2026-12-08-91utc.md). It does not assert closure for girths three, four, or five, undecorated triangle cuts, or unrestricted rank 18.
