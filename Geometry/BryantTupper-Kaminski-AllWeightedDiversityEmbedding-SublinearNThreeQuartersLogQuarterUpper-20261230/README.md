# A sublinear upper bound for arbitrary finite diversity embeddings

Every diversity on n points embeds into L1 with distortion O(n^(3/4) log^(1/4)(n+1)), improving the previously recorded O(n) bound.

The unweighted-to-weighted transfer uses a cap operation on L1 cut mixtures and multiscale cheap-edge contraction. For unweighted upper bound D0(n), the resulting general upper is O(sqrt(n D0(n))).

The exact unrestricted worst-case order remains open: the companion affine-plane result gives Ω(sqrt(n)). The upper bound uses the full diversity or weighted hypergraph, not only its induced metric.

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Companion paper](https://github.com/blakestone-x/math/tree/b38e7689741d51be577381b3803edd7510a15dd5/Geometry/BryantTupper-Kaminski-DiversityEmbedding-SquareRootLower-UnweightedNearMatchingUpper-MetricOnlyLinearObstruction-20261230) · [Original open problem](https://arxiv.org/abs/1712.01960)

[Integrated Lean proof (147 declarations; classical graph-Steiner embedding as the sole external input)](Lean/DiversityCap/README.md)
