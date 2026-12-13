# The sharp onset for two-copy counts in the tenth greedy gap

**13 December 2026 · AI-assisted and computer-assisted proof proposal**

[Eight-page proof](proof.pdf) · [LaTeX](proof.tex) · [Calculator](calculator.py) · [Last discrepancies in all 30 classes](report.txt)

At order $h$, greedily adjoin the least larger integer preserving uniqueness of sums of $h$ members up to order, starting at zero and allowing repetition. A skip is an integer strictly between the ninth and tenth positive terms. Its cost is the minimum number of copies of that integer left after cancelling common summands in a collision. Write $N_2(h)$ for the number of skips of cost exactly two.

## The first permanent order is 53,324

The [eventual count](../README.md) of least quasipolynomial period 298,378,080,000 is exact from **53,324**. The previous sufficient bound was $10^{30}$. At 53,323 the two values differ by **1,077**.

| Count at order 53,323 | Value |
|---|---:|
| Eventual polynomial for this residue | 477,194,836,193,535,035,389 |
| Actual cost-two population | 477,194,836,193,535,036,466 |

Any two eventual formulas agree as polynomial tables after refinement to a common period, so this obstruction applies to every period.

From the [tenth-term formula's onset](../../../tail/README.md) at 23,324, the [complete correction table](corrections.txt) has 2,989 rows. Add both signed columns to the eventual count. Of the totals, 2,871 are positive and 118 negative. Missing orders in this range have zero correction. Page 1 of the proof gives the last failure in each class modulo 30, including the five eventually zero classes via the [maximum-cost result](../../README.md).

## Why the geometric cutoff is later

The finite count is the sum of a nine-dimensional bulk and an eight-dimensional truncated layer. A uniform real cover forces every one-copy escape into the thirteen required inequalities. Nonnegative combinations of the inequalities bound the coordinates even when the limiting vertices have become infeasible. An exhaustive shift check and the top-digit comparison give the reverse inclusion and uniqueness.

A symbolic outward perturbation preserves integer points and removes all ties at vertices. For each of 30,000 progressions of step 36,000, exact affine signs certify all future bases from the second order of the progression onward. At the first order, Brion's formula adds the new vertex cones and subtracts the missing ones. The resulting corrections can vanish. At 56,323 the layer still gains four cones and loses five, yet their contributions cancel exactly. At 53,323 the bulk change vanishes while the layer contributes 1,077.

## Reproduction

From this directory in a full checkout, with Python 3.10 or later and GNU C++17, run

~~~sh
python3 -B replay.py
python3 -B calculator.py 23324 53323 53324 56323
tectonic proof.tex
~~~

The calculator accepts every $h\ge23,324$. Full replay uses a temporary directory and checks every generated report against the stored bytes.

| Part | Verification |
|---|---|
| [Affine inputs and dual bounds](bridge.py) · [cover](cover.cpp) | [9,480,359 boxes](coverage.txt), 4,116 trial shifts and a final exhaustive list of 14 possible one-copy shifts on the candidate region |
| [Bases and exact cone sums](chambers.py) · [generator](generate.py) | [1,667 bulk and 2,436 layer bases](report.txt) with 468 and 825 primitive sign tests, respectively |
| [Point and cone checks](stress.py) | [Five earlier witnesses and 30 complete cone sums](stress.txt) using reverse perturbation order and character base 73 |
| [Negative controls](damage.py) | [Eleven rejected mutations](damage.txt) and counterexamples to earlier cutoffs |

## Sources, limits and next problem

The signed criterion is [O'Bryant, Lemma 3.1](https://arxiv.org/pdf/2312.10910v3#page=5). The lattice count uses [Brion's formula](https://franksottile.github.io/research/pdf/brion.pdf). We use the project's earlier weights and accepted tenth digits, the earlier maximum-cost classification for the five zero classes, and the prior eventual period and cone arithmetic. The new proof reestablishes the population formula over the finite transition and its infinite continuation. Earlier minimality proofs remain dependencies. External specialist review, formal verification and priority confirmation are pending.

Separate coordinate extrema left uncovered boxes even at 29,500. Tracking sums over signs fixed at a corner kept the errors from the same order together. Counting only positive corrections would miss the last discrepancies in classes 8, 23 and 26, each equal to $-1$.

**Next problem.** Determine the complete count below 23,324, including the two orders at which a skip has cost three.
