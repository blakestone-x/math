# Minimum Sum Vertex Cover on trees: the exact diameter threshold is six

[Full paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Verification and prior art](VERIFICATION.md)

This resolves the longstanding unweighted tree complexity question: Minimum Sum Vertex Cover is NP-complete on trees of diameter six, and polynomial-time solvable on every tree of diameter at most five.

The hardness holds even when the unique minimum ordinary vertex cover is supplied and is promised to be the first-cover vertex set of some optimal minimum-sum ordering.

The proof uses star-of-stars gadgets with exactly two sufficient extreme endpoint-assignment choices. Their integer threshold-histogram shifts encode Exact Cover by 3-Sets through orthogonal vectors. No edge weights are used.

Source: Biniaz–De Carufel–Maheshwari–Odak–Smid, ISAAC 2026, [arXiv:2609.27117](https://arxiv.org/abs/2609.27117), Section 1.

[Lean reduction, graph topology, size bounds and unique cover (183 declarations)](Lean/MSVC/README.md): actual finite X3C budget equivalence on the constructed simple connected acyclic graph of diameter at most six, with polynomial size and its unique minimum ordinary vertex cover. The machine-level complexity implication, optimal-ordering support promise, and diameter-five algorithm are in the paper.
