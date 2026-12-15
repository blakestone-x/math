# Proof batch 3147: two pressure anchors for greedy permutations

[Theorem and proof](../OEIS/A371823-two-pressure-anchors-3147/theorem.md) · [Source pins](../OEIS/A371823-two-pressure-anchors-3147/sources.md) · [Diagnostics](../OEIS/A371823-two-pressure-anchors-3147/replay.txt)

For the maximizing greedy insertion model, the exceptional-row bound improves from a quadratic to a three-halves power of the breadth threshold. Any prescribed deletion window of size `o((log n)^(2/3))` has all deletion patterns distinct on a density-one set of rows. This is not an eventual guarantee or an all-row resolution.

An independent proof review checked the four frozen members and six immutable source pins. An independent JavaScript implementation reproduced the entire diagnostic transcript. The frozen Python script was not separately executed by the reviewer because the executor was unavailable.
