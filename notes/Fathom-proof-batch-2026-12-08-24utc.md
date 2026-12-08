# Fathom proof batch · 2026-12-08 · 24 UTC label

Closes the remaining ordinary-order-16 cases of the rank-16 line-graph signature problem, using the previously proved structural reductions. This is not the unrestricted rank-16 result.

| Seed girth | Certificates and independent replay |
| --- | --- |
| At least five | [Proof](../Line-graph-signature/rank-sixteen-girth5-exact.md), [C++20 checker](../Line-graph-signature/verify_girth5.cpp). The checker independently generates all 49 connected simple cubic isotypes and tests all 16,959,096 seven-edge markings. |
| Four and three | [Proof](../Line-graph-signature/rank-sixteen-small-cycles-exact.md), [C++20 checker](../Line-graph-signature/verify_small_cycles.cpp). Under the residual masks justified by the earlier exact local transfers, the checker tests 8,065,450 and 2,887,283 masks, respectively. |

Every one of the 27,911,829 tested markings has a seven-edge acyclic matching. Each accepted endpoint forest was separately flood-filled, and no exact-search fallback was needed in the order-16 runs. The remaining ordinary-order-18 cases still require separate treatment.

[Previous review](Fathom-proof-batch-2026-12-08-23utc.md)
