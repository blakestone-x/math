# Complete Schur-positivity classification of rooted brooms

Source: A. Lillo and M. Rosas, [Record partitions determine rooted forests: a Hopf-algebraic approach](https://arxiv.org/abs/2612.18870), §8(c). Prior effective general criterion: Z. He, [Schur positivity of record functions on rooted forests](https://worldresearchstate.com/research/papers/WRS-P010541/v/1/), Dec. 20, 2026.

Let a rooted broom have `a` unary vertices above a center with `b` leaf children. Its commutative record symmetric function is Schur-positive **exactly** for endpoint-rooted paths (`b≤1`), centered stars (`a=0`), and the exceptional one-stem family (`a=1`, even `b≥8`). Every other rooted broom has an explicit negative coefficient. The proof uses a Schur width-boundary identity and two character obstructions, together with a branching recurrence for the exceptional positive family. The star coefficients are also the traces of the classical top-to-random shuffle in symmetric-group irreducibles.

This is a closed classification on all rooted brooms, not a solution for all rooted trees or forests and not a first general effective test. The source's path positivity, He's general algorithm, and the classical shuffle spectrum are credited. Substantial AI assistance; no external peer-review or Lean claim.

- `manuscript.pdf`: six-page standalone manuscript.
- `manuscript.tex`: source; compile twice with `pdflatex manuscript.tex`.
- `verify.py`: exact partition branching recurrence, checking initial rows and signs through order 24.
- `verify-characters.py`: independently computes cycle characters by beta-number rim-hook removal and hook dimensions, through order 24.
- `verify-general.py`: exact general spine recurrence on small parameters using horizontal-strip coefficients.

Run each checker using Python 3; they use only the standard library. The finite checks support the manuscript arithmetic; the all-order result follows by the mathematical proof.


[Lean 4 all-stem negative boundary arithmetic](lean/README.md) independently kernel-verified; the symmetric-function and positive-family arguments remain prose.
