# Minimum Sum Vertex Cover on trees: the exact diameter threshold is six

[Full paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Verification and prior art](VERIFICATION.md)

This resolves the longstanding unweighted tree complexity question: Minimum Sum Vertex Cover is NP-complete on trees of diameter six, and polynomial-time solvable on every tree of diameter at most five.

The hardness holds even when the unique minimum ordinary vertex cover is supplied and is promised to be the first-cover vertex set of some optimal minimum-sum ordering.

The proof uses star-of-stars gadgets with exactly two sufficient extreme endpoint-assignment choices. Their integer threshold-histogram shifts encode Exact Cover by 3-Sets through orthogonal vectors. No edge weights are used.

Source: Biniaz–De Carufel–Maheshwari–Odak–Smid, ISAAC 2026, [arXiv:2609.27117](https://arxiv.org/abs/2609.27117), Section 1.

[Lean proof of the reduction core and literal graph gadgets (101 declarations)](Lean/MSVC/README.md), including the endpoint-assignment objective, exact-cover budget equivalence, literal star-of-stars and hub graph gadgets, and private-pair unique cover criterion. The full graph-complexity reduction remains the separate paper above.
