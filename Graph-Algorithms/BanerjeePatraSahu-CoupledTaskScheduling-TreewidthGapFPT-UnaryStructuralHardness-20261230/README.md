# Exact-gap coupled-task scheduling: treewidth + gap FPT, unary structural hardness

Banerjee–Patra–Sahu (FSTTCS 2026, [DOI](https://doi.org/10.4230/LIPIcs.FSTTCS.2026.9)) ask in Section 4 about fixed-parameter algorithms by distance from trees or forests. This paper proves:

* **Exact FPT by treewidth plus maximum idle gap**, with arbitrary binary-encoded positive processing durations. Chordal span-overlap graphs permit globally consistent integer displacements from finite local tests. Exact overlap savings then become a bounded-treewidth counting optimization.
* **W[1]-hardness even for unary lengths**, on complete bipartite compatibility graphs, parameterized by vertex cover, treewidth, feedback vertex set, or vertex distance to a tree. The reduction also transfers the Unary Bin Packing ETH exponent lower bound.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

The result distinguishes the maximum-gap parameter from merely unary representation. No claim is made for feedback edge set alone.
