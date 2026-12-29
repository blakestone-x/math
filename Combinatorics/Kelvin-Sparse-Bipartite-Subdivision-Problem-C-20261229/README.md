# Sparse bipartite subdivision obstructions — Problem C

**Result:** a complete negative answer to Problem C of Kim–Liu–Tang–Wang–Yang–Yang, [arXiv:2401.15403v2](https://arxiv.org/html/2401.15403v2), published JCTB 177 (2026), 67–104. This is an internally audited analytic proof, not an externally reviewed or formalized theorem.

For any integer D→∞, D=o(k), there exist connected simple bipartite targets H of order 2k with average degree at least 31D/32 and maximum degree at most D+2, and bipartite hosts G with average degree at least e(H)/512 containing no ordinary H-subdivision. Choosing D=floor(sqrt(log k)) refutes the exact quantifiers with one absolute epsilon=1/512. This shows that even growing, genuinely sublogarithmic degree and exact bipartiteness do not, by themselves, force a sublinear-in-edge-count subdivision threshold.

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification and literature record](VERIFICATION.md)

The classical reduced-entropy quotient blowup mechanism is credited to Graham–Rödl–Ruciński (2000), and the subdivision missing-edge count to the source Proposition 1.2. The combination gives this new scope; no absolute priority is certified. Rebuild via two runs of pdflatex manuscript.tex.
