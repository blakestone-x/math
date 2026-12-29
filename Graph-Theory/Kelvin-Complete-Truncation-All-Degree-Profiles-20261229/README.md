# Recovery of all neighbour-degree profiles from weighted complete-truncation spectra

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For every finite simple graph without isolated vertices, the spectrum of its complete truncation under every positive symmetric degree-pair weighting determines the entire histogram of neighbour-degree multisets at every degree. Consequently it determines counts of every degree-labelled noninduced star, of arbitrary size.

This answers [Meng–Bian–Lin's explicit degree-four question in Section 8, arXiv:2612.41696v1](https://arxiv.org/abs/2612.41696), in all degrees. The proof is an exact determinant specialization and unique factorization, with two independent alternative derivations.

Not a graph reconstruction theorem, arbitrary tree/cycle theorem, or ordinary single-spectrum result. Prior source degree≤3 profiles and joint-degree/star results credited. Two independent audits passed; pass status is internal, not external peer acceptance.

Reproduce the three independent diagnostics: `node checker.js`, `node independent-checker.js`, and `node cold-checker.js`.