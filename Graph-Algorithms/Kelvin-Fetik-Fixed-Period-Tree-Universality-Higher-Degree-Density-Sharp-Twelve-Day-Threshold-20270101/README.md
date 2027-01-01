# Fixed-period universality of matching schedules on trees

For decision polyamorous scheduling on trees, this manuscript gives an exact finite antichain algorithm for deciding universal feasibility at a specified repeating period, maximum degree and rational density threshold (inclusive or strict). Failure supplies a finite tree with no schedule repeating at that period. The generic finite-tree-automata antichain method is prior and explicitly credited.

The new higher-degree density guarantees are:
- maximum degree four, density ≤3/4: period 12;
- maximum degree four, density ≤4/5: period 24;
- maximum degree five, density ≤3/4: period 18.

An explicit twelve-edge tree family at density 3/4+2/M (integer M≥12) has no period-12 schedule, proving the universal period-12 threshold for degree four is exactly 3/4, inclusive. This obstruction is fixed-period only, not perpetual infeasibility.

The literal mask verifier in checker.py uses only the Python standard library. Run python3 checker.py; expected exact output is in checker-output.txt.

Source [Fetik, arXiv:2612.51152v1](https://arxiv.org/abs/2612.51152v1) concerns local finite-window feasibility. The prior sharp subcubic density theorem (dIHlHIb, December 2026, Lean) is explicitly credited and not reproduced. The unrestricted true tree density threshold is not claimed. Independent mathematic reviews are not external peer review.

[Read manuscript PDF](paper.pdf).
