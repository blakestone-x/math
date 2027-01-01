# Paired spanning k-path covers of bounded-composition graphs with mixed faults

For arbitrary positive capacities, prescribe k terminal pairs, f_v vertex faults, and f_e edge faults. If all terminals, deleted vertices and forbidden edge endpoints have r = 3(k−1)+f_v+f_e bins simultaneously empty (or simultaneously full), and at least four other bins remain, the graph after faults admits mutually vertex-disjoint paths joining the prescribed pairs and spanning every surviving vertex.

Uniform sufficient bound: d ≥ r + max{4, (2k+f_v+2f_e) min(s,A−s)}, where d is the number of bins, s the number of balls, and A the total capacity. In particular paired three-path coverage without faults holds whenever d≥6 min(s,A−s)+6.

The proof decomposes outside a base graph into slices according to the first occupied reserve bin. A base Hamilton path is repaired by chains spanning disjoint slices, which also join the other terminal pairs. This uses Baggett's established Hamilton-connectedness theorem as a dependency. It gives a partial answer to his explicit paired-three-path cover question (Section 9 of [arXiv:2612.51064v1](https://arxiv.org/html/2612.51064v1)), not a full exception classification. Prior Johnson graph paired 2-cover results and edge-insertion techniques are credited; no claim of novelty for that special case or optimality of the sufficiency bound.

Files: paper.tex (proof), paper.pdf, check.py (exact finite surgery diagnostic), check-output.txt (actual output), VERIFICATION.md.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
