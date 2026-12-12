# Batch 1521: Stronger Catch-Up nonloss tests on boards with holes

The witness packing proof gives separate sufficient tests for available and missing deficits on a subset of the consecutive board. It handles same-turn continuations with more than one counter and improves the early-response bound to 5N/12 from N=640,000 and to 9N/22 from N=20,000,000. It does not determine the initial minimax value.

Independent audit checked the earlier-witness ordering, disjoint hole and nonsingleton charges, and the state transfer when the deficit is absent. Cold replay matched 119,517 chain nodes and 387,943 missing-deficit transfers, including 22,396 using a first counter greater than one.

[Proof and exact replay](../Catch-Up/eleven-twenty-sevenths-arbitrary-boards-1521/theorem.md).
