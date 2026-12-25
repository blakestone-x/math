# Actual Lean theorem, full Bellman recurrence concavity

The all-n concavity theorem is formally checked for **every** real sequence satisfying the exact Bellman mean recursion. Lean proves the positive-gain invariant and its tie and strict branches, then derives v(n+2)−v(n+1)≤v(n+1)−v(n). The probabilistic reduction of the optimal permutation model to the classical recurrence is not formally checked, nor the CLT.

Use pinned Lean4.19.0 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. See [reproducibility receipt](LEAN-RECEIPT.md) and [source](BellmanConcavity.lean). The actual main theorem is PengSteele.bellman_div_concavity. Standard axioms only.
