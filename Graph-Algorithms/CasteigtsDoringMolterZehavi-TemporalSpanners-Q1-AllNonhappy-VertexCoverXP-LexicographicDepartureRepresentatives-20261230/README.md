# Minimum Temporal Spanners on Arbitrary Temporal Graphs are in XP by Vertex Cover

[Four-page paper (PDF)](manuscript.pdf) · [TeX](manuscript.tex)

We answer Question 1 in Casteigts–Döring–Molter–Zehavi (arXiv:2604.24227v2, §5). Minimum Temporal Spanner admits an exact deterministic XP algorithm parameterized by the vertex cover of the underlying graph, with no simplicity or properness restriction and for both strict and nonstrict paths.

- General case: N^{2^{O(d log(d+2))}} time.
- All nonstrict inputs and proper strict inputs: N^{O((d+1)²)} time.
- Both edge and label minimization, including nonnegative rational costs; exact optimal witness.

The general proof handles strict ties through lexicographically maximal departure-time representatives and inward/outward tree certificates. The faster proof uses an anchored rerooting construction extending the source's happy-graph framework.

[Verification and exact diagnostics](VERIFICATION.md).
