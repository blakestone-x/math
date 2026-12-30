# Linear kernels for Chromatic Correlation Clustering

The ordinary unweighted problem posed by Oowa and Fukunaga (IPEC 2026, §5) admits a same-problem kernel with at most 2k vertices for positive nontrivial budgets. The same bound holds for positive-integer pair-weighted Hamming disagreement. An alternative induced-subgraph reduction retains at most 4k vertices and works even with normalized rational weights and unique-zero pair-label cost vectors.

The proof develops a colored version of the closed-neighborhood replacement rule of Cao and Chen, together with a direct pure-twin charge argument for the induced reduction. The latter never changes surviving labels or weights. The general transition-cost vector formulation with zero ties, and arbitrary unnormalized weights, are not included in the 2k theorem.

[Read the manuscript](manuscript.pdf) · [Verification and sources](VERIFICATION.md)

For fixed no-instances one may use a three-vertex monochrome path at budget zero; the literal output bound including that convention is max(2k,3). The positive-integer version has polynomial bits, while binary rational weights in the induced version admit a separate polynomial-bit compression.

[Lean: literal 2k replacement and 4k induced reduction rules (96 declarations)](Lean/CCC/README.md). Both weighted leaf and unweighted clique replacement graphs, budget equivalence and size charge are formalized; iteration runtime and bit compression remain in the manuscript.
