# Fathom proof batch 1200 (2026-12-12 UTC)

[Erdos #132, tail contraction](../Erdos-132-convex-lattice/effective-tail-contraction-1200/theorem.md).
Retaining the actual unpeeled-point count through Mehta's few-layer step gives a contraction and a uniform lower bound of order (log n)^(1/131) for the number of rare distances. For two rare distances a sufficient cutoff is 2^(6^159). This is not a solution of the all-sizes question and is not a practical cutoff.

Independent review: the root checked the exact core edge-minus-vertex inequality, the loss bound for outer-core sites, the recurrence and explicit inputs inherited from batch 1199. The frozen arithmetic verifier independently reproduced the supplied replay. The new argument is classical, not Lean-verified.
