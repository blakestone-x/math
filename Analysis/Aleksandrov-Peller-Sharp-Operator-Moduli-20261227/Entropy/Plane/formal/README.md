# Lean verification of energy and polar inequalities

**28 December 2026** · [Recorded run](receipt.txt) · [Replay](check.sh) · [Manuscript](../paper.pdf)

These fifteen declarations check parts of the proof. The Euclidean packing theorem, the matrix construction and the main operator estimates including the class separation remain written mathematics.

* [OperatorEnergy.lean](OperatorEnergy.lean) takes a linear contraction between real inner product spaces and a linear map satisfying its adjoint identity. It proves the stronger pointwise input estimate, inequality (B), the pointwise increment estimate used for (C), and the two estimates with the transition indicator allowed to be zero or one. Complex inputs in the manuscript use the underlying real inner product.
* [Accumulation.lean](Accumulation.lean) proves the scalar quadratic implication in the binary invariant. It also sums the scalar energy inequalities on a finite leaf set, first on successful transitions and then for comparison functions over all leaves. The step bound, zero sums of cross terms, success mass comparison and pointwise error estimate are explicit hypotheses where used. The counting sums here differ from expectations by a common cardinality. The code does not construct the filtration or derive those hypotheses for the operators.
* [PolarLoss.lean](PolarLoss.lean) verifies the scalar Young inequality for real $1\le p\le2$, the complex overlap calculation and its finite weighted sum in (15). The residual sum is $\epsilon/p$, yielding the normalized squared bound $4\epsilon$. The normalization of overlap rows and columns and the trace identity enter as hypotheses. The operator construction, singular bases and Schatten Hölder step are outside the formalization.

With a built Mathlib at revision `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf` and Lean 4.37.1 on the path, run from this directory

```bash
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
```

The replay checks the revision, prints the Lean version and all three source hashes, compiles each file with warnings as errors in a temporary directory and prints the axioms of all fifteen theorems. The reports list only `propext`, `Classical.choice` and `Quot.sound`. Imports are the Mathlib inner product spaces, complex numbers, finite sums, weighted AM--GM and tactics for linear arithmetic, polynomial identities and numeric normalization. See the [separate interval proof](../../../formal/README.md) for the fully quantified finite real lower bound on the line.
