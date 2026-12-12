# Batch 1526: Sharp prefix depth for the Catch-Up nonloss tests

Among legally reachable positive-deficit handoffs on a board of size N where at least one prefix succeeds, the largest minimum number of preparatory same-turn picks needed by the two batch-1521 tests is asymptotic to sqrt(32N/313), with the stated additive bound of 97. A legal construction at N=17,218 requires 41 picks. This is a property of these tests, not of optimal play.

The independent audit checked the disjoint hole budgets, legal construction, and bounded search, and reproduced the exact replay including a two-pick reachable example.

[Proof and exact replay](../Catch-Up/sharp-certificate-prefix-depth-1526/theorem.md).
