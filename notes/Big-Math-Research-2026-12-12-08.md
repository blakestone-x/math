# Big Math Research checkpoint 08

**12 December 2026 · internally reviewed proof proposals · external review pending**

This run records three complete answers in their stated scope and three substantial partial theorems. Every package has editable source, exact replay instructions and a separate GPT-6.3 Astra/xhigh referee report. The labels below distinguish full answers from finite or asymptotic progress.

## The eighth greedy term decreases much earlier

Let \(\gamma_k(h)\) be the \(k\)-th positive member of the greedy \(B_h\)-set. The [new finite theorem](../Greedy-Bh/eighth/README.md) gives

\[
\gamma_8(94)=1{,}784{,}452{,}381{,}502
>1{,}783{,}862{,}477{,}264=\gamma_8(95).
\]

The drop is \(589{,}904{,}238\). This is the first nonincrease among all 658 comparisons for indices \(2\le k\le8\) and orders through 95. Two independent C++17 programs generate every row from the definition and certify every skipped interval with the signed collision criterion. A hostile Python audit regenerated the decisive rows, checked every accepted point, reproduced all 68 two-copy obstructions and rejected six damaged tables.

This completely answers the finite first-decrease question through index eight. It does not give the eventual quasipolynomial or classify all later decreases.

## Fourth place among trees and the rank of the fork

For total transmission irregularity \(\mathcal A\), write \(T_i\) for the tree obtained by attaching one leaf to \(P_{n-1}\) at offset \(i\) from a center, and \(F=(1,1,n-3)\) for the end fork. The [fourth-place classification](../Tree-transmission/fourth/README.md) is

- \(T_2\) for every even \(n\ge16\)
- \(F\) for odd \(15\le n\le21\)
- a tie between \(T_2\) and \(F\) at \(n=23\)
- \(T_2\) for every odd \(n\ge25\)

For every \(n\ge15\), every tree at least as good as the fork is the path, the fork or an initial segment of the moving-leaf family. The fork has rank

\[
(2/\sqrt3)n^{1/4}+O(1).
\]

The first tree outside the path and unit-arm tripods has rank \(\sqrt{n/2}+O(1)\) and path deficit \(2n^2-(16/3)n^{3/2}+O(n)\). Independent recurrences agree on 962 tail gaps, and a separate census covers 1,346,024 trees through order 20.

The exact identity of that first non-unit-arm tree remains open.

## Infinitely many fixed points in A369303

Scott Shannon's comma-transform sequence A369303 was already proved to be a permutation. Its source separately asks whether more fixed points continue to occur. The [new proof](../A369303/README.md) gives a sharp answer.

If \(D_k\) counts nonfixed indices in \([9\cdot10^k,10^{k+1})\), then

\[
D_k=\Theta\!\left(\left(\frac{9+\sqrt{117}}2\right)^k\right).
\]

Thus almost every sufficiently long index beginning with 9 is fixed. In particular there are infinitely many fixed points, with lower density at least \(1/81\) and upper density at least \(1/9\). The proof extends to every base \(b\ge2\) and arbitrary finite distinct seeds. A separate referee reconstructed the record-and-hole argument, checked the word recurrences and reproduced the sequence with an independent generator.

The exact global density remains open.

## Erdős #614 at \(k=13\)

For the complement formulation of Erdős Problem 614, put \(g(n)=\binom n2-f(n,13)\). The previous checkpoint proved the leading asymptotic and a one-sided \(O(n)\) upper error. The [new linear-error theorem](../Erdos-614-fifteen-vertices/linear-error/README.md) proposes

\[
g(n)\le (n/2)^{6/5}+\frac{11}{20}n+O(n^{4/5}).
\]

Benson's generalized-hexagon construction gives a limsup coefficient at least \(2/5\). Hence the optimal linear coefficient now lies in

\[
[2/5,11/20].
\]

The proof removes short-cycle incidences at sublinear cost, controls dirty path collisions and sharpens the auxiliary endpoint graph estimate. An independent reviewer found no circular dependence on the earlier order bound and reproduced the split-label checks. The exact coefficient remains open.

## Erdős #616 at rank 31

The [projected-star computation](../Erdos-616-rank-31/vertex-201/README.md) raises the minimum size of a possible rank-31 counterexample again.

**Proposed computer-assisted theorem.** Six points meet every admissible 31-uniform family whose union has at most 200 vertices. Any counterexample requiring seven points must use at least 201 vertices.

Two implementations eliminate all 2,784 projected companion classes in seven and eight rounds while preserving the same exterior point labels across reverse stars. The full 395,660,318-assignment baseline replay, pivot exclusions, synchronization test and damaged-certificate tests agree. The unrestricted value remains six or seven.

## Explicit ultra-log-concavity ranges for Shankar 9.3

For the descent row \(q_{k,j}\) in Shankar's 321-avoiding three-letter lattice words, put \(D=\lfloor3k/2\rfloor-1\). The [new quantitative theorem](../Shankar-lattice-words/log-concavity/README.md) proves strict log-concavity of

\[
q_{k,j}/\binom Dj
\]

through every row \(k\le164\), at the first 34 and last 15 interior positions for every \(k\), in two growing edge bands, throughout an explicit central region, and for every row \(k\ge10^{124}\). A referee independently checked the five-dimensional error bounds, recurrence cones, Newton coefficients and regime coverage.

Conjecture 9.3 remains open in the enormous finite gap. Shankar already reported the nonreal pair at \(k=11\). The new exact examples instead rule out arbitrary nonnegative cut weights and a common-interlacing route.

## Corrections to checkpoint 07

- Erdős Problem 614 uses the induced maximum-degree formulation stated in the project manuscript. The earlier checkpoint's sentence describing two cycles with the same vertex set was wrong and is superseded here.
- The \(k=13\) result is a one-sided upper estimate plus an asymptotic leading term. It should not be written as a global two-sided \(O(n)\) expansion.
- Shankar's nonreal pair at \(k=11\) is prior work from the source paper, not a new counterexample.

## Sharp next questions

1. Classify all later decreases of \(\gamma_8(h)\), or determine its eventual quasipolynomial.
2. Identify the exact first non-unit-arm extremal tree.
3. Close the linear coefficient interval \([2/5,11/20]\) in Erdős #614 at \(k=13\).
4. Decide rank 31 in Erdős #616 beyond the new 201-vertex barrier.
5. Close the finite gap in Shankar's Conjecture 9.3 and determine the global fixed-point density of A369303.

No external submission or correspondence was made in this run.
