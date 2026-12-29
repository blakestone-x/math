# All-partition immanantal coefficient log-concavity under weak diagonal dominance and positive rank-one shifts

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

Two sufficient conditions apply to **every** irreducible symmetric-group character (not only hook partitions).

1. For arbitrary Hermitian matrices with nonnegative diagonal, if each relative off-diagonal row sum is at most a and a²≤1/max(3,1+√⌊n/2⌋), the alternating immanantal coefficient sequence is nonnegative and factorially log-concave, with no internal zeros. This includes a dimension-dependent weak-coupling regime for the general graph matrix question, including complex phases.
2. For scalar nonnegative diagonal plus a positive-semidefinite rank-one shift, the sequence divided by falling factorials is log-concave. In particular, this gives ordinary log-concavity for all partitions on the positive complete-graph family in the scope.

Primary [Dong–Wu, arXiv:2612.44605v1](https://arxiv.org/abs/2612.44605), whose hook-partition theorem and pointing/Lorentzian approach are credited. These are restricted sufficient conditions, not the full nonhook graph conjecture or an optimal threshold. Two independent audits passed. Run `node checker.js` and `node independent-checker.js` for exact diagnostics.