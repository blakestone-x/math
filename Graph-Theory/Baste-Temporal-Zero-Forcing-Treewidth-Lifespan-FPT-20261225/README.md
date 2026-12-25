# Temporal zero forcing: Conjecture 7.1

An explicit finite-state dynamic program computes an optimal weighted/unweighted temporal zero forcing set in time 2^{O((w+1)(T+1))} poly(input) for footprint treewidth w and lifespan T, resolving the stated FPT question for the one-simultaneous-round source process. A separate MSO formulation gives FPT for the unlimited full-closure variant within each snapshot. Known static repeated-snapshot and bounded-degree temporal-tree results credited.

- [Manuscript](manuscript.md) and [PDF](paper.pdf)
- [Director audit](audit-director.md) and [independent skeptical audit](audit-worker.md)
- [Regression checker](check.py), independent verification against exhaustive seed sets

No single-exponential claim for full closure or arbitrary unbounded finite round budgets. Two internal audits passed, priority provisional, no external acceptance or Lean. Exact source SHA256 ded520b9e2595035e626b5738a012eebb1083cc004a20f6811df6850693f5d21.
