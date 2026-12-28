# Lean checks for the star-center proof

28 December 2026 · [Paper](../paper.pdf) · [Hashes, environment and axiom reports](receipt.txt)

The five files are independent. The replay uses Lean 4.37.1, Linux x86-64 and [mathlib4 at 58f6e1a](https://github.com/leanprover-community/mathlib4/commit/58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf) with the imports built. From this directory run

    bash check.sh /path/to/mathlib4 | diff -u receipt.txt -

Use Bash with pipefail or check the exit status of each program. The script checks the mathlib revision, records all five source digests, compiles with warnings as errors and compares the axiom reports for all 25 theorems to an explicit list. All use only `propext`, `Classical.choice` and `Quot.sound`.

* [RangeGraph.lean](RangeGraph.lean) works over a ring with star. The forward and inverse graph equations are equivalent to isometry plus matching all the Hermitian parts, without division by two in the statements. The identities for the positive Gram factor and its inverse are hypotheses. The defect identity is an equality of matrices. Positivity, existence of square roots, the geometric graph parametrization and passage from strict to arbitrary contractions are separate written arguments.
* [RangeCounts.lean](RangeCounts.lean) treats arbitrary integer parameters. The input is injectivity's dimension inequality, with the upper size condition written without rounding by multiplying through by the positive real dimension of the field. The outputs include the one-column equality case, the square size of the last system, room to rotate, the complex formula with integer division, and the inequalities for the residual lower example. The dimension count itself is derived in the paper.
* [RangeRotation.lean](RangeRotation.lean) proves the endpoint step in a compact connected Hausdorff parameter space for continuous square real systems in any finite-dimensional normed space. It starts with a solution of norm at most one at one parameter and a noninjective linear part at another. It produces a solution of norm one. The matrix proof constructs such a family by identifying the real codomain of the square system with its domain.

* [RangeTrace.lean](RangeTrace.lean) proves the signed trace identity of [matrix-sharp.tex](../matrix-sharp.tex), assuming the compression and normalization equations, the multiplier sum and its support condition. Specialize $P$ to the projection onto $S$, $E=c^2D$, $O_m=\Omega$, other $O_i=0$. The minus sign on the correction sum yields **positive** $\operatorname{Tr}\Omega$ because $C_m=-I$. The block construction and coercivity estimates are written arguments.
* [RangeDegree.lean](RangeDegree.lean) proves the two inverse identities and preservation of the compression by the rational deformation in [degree.tex](../degree.tex). Invertibility and kernel-basis normalizations are hypotheses. The topological degree argument and existence of the parameter are written proofs.

The five files check supporting statements. The sharp thresholds, the sphere retraction and the asymptotic size theorem have not been formalized end to end.
