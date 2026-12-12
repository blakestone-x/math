# Batch 1393: Catch-Up nonloss depends on which counters are missing

[Proof](../Catch-Up/split-hole-nonloss-1393/theorem.md) · [Checker](../Catch-Up/split-hole-nonloss-1393/check.py) · [Replay](../Catch-Up/split-hole-nonloss-1393/replay.txt)

For an available deficit x, holes below and above x need not be charged equally. Across any board S⊆[1,N], 7x≥3N+16l+12g+22−3((N−x) mod 2) guarantees nonloss. A distinct-counter transfer also handles stated missing deficits without ending the turn. Neither this test nor the uniform bound of batch 1387 dominates the other. Independent proof audit and exact replay passed, including 826 bounded minimax checks and a separating infinite family. These are sufficient nonloss regions, not a solution of the initial game.
