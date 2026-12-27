# Bicircular Stanley–Yan equality: full conditional complexity conjecture

Candidate resolution of [Chan–Pak Conjecture 14.1, version 2](https://arxiv.org/pdf/2407.19608v2) (formerly 15.1). For every fixed k≥1, if the specified equality decision problem for graph-presented bicircular matroids is in the polynomial hierarchy, then the hierarchy collapses to a finite level. This is a conditional complexity conclusion, not an unconditional collapse or separation.

The new ratio construction gives polynomial-size connected looped-path witnesses for admissible rational ratios of basis counts, implementing the exact approach suggested in the source. Uses prior Larcher continued-fraction and Toda complexity theorems, explicitly credited. [Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md), two independent internal mathematical/source audits passed; priority provisional. Related [bicircular conciseness](../../Combinatorics/Chan-Pak-Bicircular-Bases-Concise-Conjecture6-1-20261227/README.md). 

[Actual finite graph equality/ratio Lean core](Formal/README.md): 52 new and 87 dependency checks independently replayed. The Larcher bound and conditional complexity argument remain in prose.
