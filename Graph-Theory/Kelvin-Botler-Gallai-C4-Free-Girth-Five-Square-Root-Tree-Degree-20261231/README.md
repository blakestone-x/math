# Edge partitions into few low-degree trees in graphs without four-cycles

For every connected simple n-vertex graph, set N=2⌈n/2⌉. We establish:

- **No triangle or four-cycle:** an edge partition into at most ⌈n/2⌉ trees of maximum degree at most 1+⌈√(N−1)/2⌉.
- **No four-cycle, triangles allowed:** an edge partition into at most ⌈n/2⌉ trees of maximum degree at most 2+⌈(1+√(4N−3))/4⌉.

Both bounds are O(√n) with leading coefficient 1/2, without a perfect-matching hypothesis. This is a restricted contribution to Botler–Hoffmann–de Paula–dos Santos–de Souza [arXiv:2612.45471v1](https://arxiv.org/abs/2612.45471), Problem 3 and Section 4. Their source Theorem 4 proves a sublinear degree bound for triangle-free graphs having a perfect matching. Their paired-endpoint skeleton (Lemma 5) and the classical density and Hall orientation estimates are credited. The proof here assigns oriented edges to the tree indexed by the skeleton pair of the tail, and repairs unique triangle conflicts by transfers that attach fresh leaves.

No claim of optimality, no theorem for all triangle-free graphs containing four-cycles, and no full Gallai path-decomposition result is made.

## Files

- manuscript.tex: full analytical proof
- manuscript.pdf: rendered manuscript
- checker.js: deterministic finite diagnostic of the four-cycle-free construction
- VERIFICATION.md: review and reproducibility record

Run the diagnostic with a modern JavaScript runtime, for example `node checker.js`. The actual original execution passed all 5,111 connected labeled C4-free graphs on 2–6 vertices and 1,600 seeded random connected examples on 7–22 vertices. The diagnostic is not part of the mathematical proof.

Both theorem scopes passed two independent nonauthor proof reviews. No external peer review or formal proof verification is claimed.

[Proof manuscript (PDF)](manuscript.pdf) · [Verification](VERIFICATION.md)
