# A polynomial rate for parity mixing in the Game of Cycles on unlabelled trees

A quantitative companion to the [main exact half-limit proof](https://github.com/blakestone-x/math/blob/ba3a72850002ce8203b36ff653eb2f08a26c4229/Combinatorics/Xu-GameOfCycles-UnlabelledTrees-Q115-ExactHalfParityCounterexamples-OrbitSwitching-20261229/manuscript.pdf), answering Xu's Question 11.5.

This addendum proves absolute parity bias at most `h^(-1/20)` for the uniform automorphism-orbit coloring measure on any decorated rooted tree with `h≥1` marked leaves. The weighted Pólya fringe equation from the main paper gives exponentially high probability of at least a positive linear number of fixed pendant patterns. Together these yield `O(n^(-1/20))` convergence of the parity-violation fraction to `1/2`, and the same total variation order for each fixed finite projection of the joint Grundy value and markable-edge parity onto the attainable group.

- [Manuscript PDF](manuscript.pdf) and [LaTeX source](manuscript.tex).
- Source: https://arxiv.org/abs/2610.15145v1, Question 11.5. Classical Pólya/Otter enumeration and Xu's fixed witness and gluing are credited. The rate proof is analytical and depends on the immutable main manuscript; its inequalities use exact integer constants.

No optimal-exponent claim, no uniform-in-projection-size claim, and no resolution of unbounded Grundy values. Independently internally audited; external priority provisional; substantial AI assistance disclosed. No external peer review or formal Lean claim.
