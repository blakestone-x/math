# Every integer is a concise labeled degree-sequence graph count

Candidate resolution of [Chan–Pak Conjecture 6.3](https://arxiv.org/pdf/2308.10214). Every positive integer k is exactly the number of labeled simple graphs with a given degree sequence on O(log k log log k) vertices; all realizations are connected split graphs for k≥2. Also proves concise binary-margin counts. Near-Ferrers single-defect prefix tiling and Stern–Brocot recurrence, with known Kravitz–Sah/Chan–Pak and split-composition prior credited. No general hardness or ordinary contingency-table claim.

[Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md). Two independent internal mathematics/source audits passed; priority provisional. Related [bicircular bases](../Chan-Pak-Bicircular-Bases-Concise-Conjecture6-1-20261227/README.md), [tree counts](../Chan-Pak-Concise-Tree-Counts-Conjecture6-5-20261227/README.md).

[Actual Lean graph/table formalization](Formal/README.md): 64 Ferrers declarations plus 87 dependency checks independently replayed, including exact labeled graph count and size bound conditional on the prior KS estimate.
