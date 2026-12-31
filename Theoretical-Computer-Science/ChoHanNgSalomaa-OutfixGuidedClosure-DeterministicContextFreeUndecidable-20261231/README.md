# Deterministic context-free outfix-guided closure is undecidable

A correction and extension of Cho–Han–Ng–Salomaa's published PCP reduction in [Outfix-guided insertion (2017)](https://doi.org/10.1016/j.tcs.2017.03.040).

The final paragraph of Section 6 leaves the deterministic context-free case open. In fact, the two stack checks in their first language are sequential, and both displayed languages have deterministic pushdown automata. Their union is distinguished by its first symbol. The existing reduction therefore proves undecidability; a prefix code also fixes the input alphabet to eight letters.

- [Proof and correction](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Source and proof checks](VERIFICATION.md)
