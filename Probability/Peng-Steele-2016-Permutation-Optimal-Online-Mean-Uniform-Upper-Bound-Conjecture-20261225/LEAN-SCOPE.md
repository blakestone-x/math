# Full Bellman strict upper theorem in Lean

For any real-valued sequence with v(0)=0 satisfying the exact Bellman recursion, Lean proves v(n)<sqrt(2n)+log(n)/6 for every positive integer n. Entire real-variable inequality, finite exact bases and strong induction are mechanically checked. The proof uses a slightly weaker sufficient forward logarithm inequality than the paper. The classical probabilistic model-to-recurrence reduction is not mechanically checked. See actual [source](StrictUpperBound.lean), [receipt](LEAN-RECEIPT.md), and pinned Mathlib project.
