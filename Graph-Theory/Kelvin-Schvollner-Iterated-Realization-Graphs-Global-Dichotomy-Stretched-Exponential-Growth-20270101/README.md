# Iterated realization graphs: extinction or growth

Answers Schvöllner's [Section 6 question](https://arxiv.org/pdf/2612.50819v1) on iterating the labeled realization graph operation. After entering the class of realization graphs, every orbit either reaches a single vertex in at most two operations (complete graphs, (C_4), or (K_1\vee C_4)) or strictly increases forever. For every noncomplete realization graph of order (n), the next order is at least (2^{\sqrt{n-1}/88}). Thus every divergent orbit eventually satisfies (n_{j+1}\ge 2^{n_j^{1/3}}).

The proof uses the diagonal graph of induced squares and disjoint pair-support switches; the local distance-two and complete-graph classification theorems are prior. This is a separate question from the [perfectness theorem](https://github.com/blakestone-x/math/commit/52c690109828ac3f92f9f329920d3fefba4489a9). Exact proof for fixed vertexwise degrees, not a simulation or a relabeling orbit.
