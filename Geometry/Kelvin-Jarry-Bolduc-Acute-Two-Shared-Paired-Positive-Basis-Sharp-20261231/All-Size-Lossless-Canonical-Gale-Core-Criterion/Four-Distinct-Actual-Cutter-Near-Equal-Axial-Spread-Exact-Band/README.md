# A uniform near-equal axial-minimum exclusion for four shared directions

A restricted but dimension-independent improvement toward Gabriel Jarry–Bolduc's positive-basis cosine-measure conjecture ([arXiv:2612.30920v1, Conjecture 2.6](https://arxiv.org/abs/2612.30920)).

In the normalized extreme-simplex Gale class with four independent shared directions, suppose four distinct groups attain the four axial minima \(A_j\), and a further group actually cuts their selected central polytope. For arbitrary positive integer residual dimensions \(d_i\), the proof establishes

\[
\max_j A_j-\min_j A_j\le10^{-6}
\quad\Rightarrow\quad
R(D)^2-\sum_i d_i^2\ge12+\eta
\]

for some absolute \(\eta>0\), with \(R(D)=1/\operatorname{cm}(D)\). No numerical value of \(\eta\) is claimed. This excludes the whole fixed closed near-equal band, including the exact equal-minima case, from attaining the balanced radius bound \(k+3t\) when \(k\ge t=n-k\ge4\).

## What is new

- A two-parameter compact necessary model for the equal case and its weaker explicit positive-spread version.
- Rationally certified LP witness inequalities, with a finite symmetry reduction and exhaustive feasible-law/violating-row recursion (including new rows).
- Full proof-tree transport to spread \(10^{-6}\), allowing arbitrary mixed-angle Gram geometry and residual multiplicities.
- A separate finite-certificate compactness argument establishing a uniform positive surplus gap without assuming a bounded number of original groups.

The underlying canonical Gale reduction, earlier weighted witness arguments, and related coincidence/uncut branches are prior work in this research program. This is **not** a resolution of unrestricted deficit four or of the full conjecture; arbitrary axial spread remains open.

## Reproduction

Use Python with NumPy and SciPy (the verified runs used SciPy 1.17.0). Run each supplied checker, with one BLAS thread:

```sh
OPENBLAS_NUM_THREADS=1 python equal_axial_checker.py
OPENBLAS_NUM_THREADS=1 python spread_band_checker.py
```

Each checker accepts optional categories `0`, `4`, `5`; default is all three. Numerical LPs propose cuts and dual vectors only; every accepted terminal lower bound is checked with exact `Fraction` arithmetic. Numerical solver success alone cannot certify a leaf.

The unchanged equal checker and band transport were independently replayed. Both completed all 193 tree nodes and 98 leaves (59 ordinary, 13 geometric, 26 enhanced). The positive-spread program rechecked 452 committed LP disjunct certificates, with \(10^{-6}\) and \(10^{-7}\) surviving all terminals. Larger tested bands were merely inconclusive for this certificate method, not counterexamples. Counts overlap, not additive evidence for different problems.

Read the [paper](paper.pdf), [LaTeX source](paper.tex) and [verification](VERIFICATION.md) for exact mathematics, audit receipts and limitations. Internal audit is not external peer review or absolute priority certification.