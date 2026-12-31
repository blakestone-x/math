# Cubic unit flows of binary balance rank at most four
For finite loopless cubic multigraphs and arbitrary real norms, binary balance rank at most four forces proper three-edge-colorability. The elementary support lemma either extends a rainbow basis by binary linearity or produces a seven-label Fano core. Its signed real unit balances admit a scalar cyclic-four lift, even when the unsigned label family has no rainbow coloring. The proof is independent of computation; exact original and independently written certificates supplement it.

- [Primary Fu–Luo–Tian–Ye source](https://arxiv.org/abs/2612.47485v1), Definition 3.1 and Theorem 1.4.
- [Previous rank-three classification](https://github.com/blakestone-x/math/tree/d65cec32a64c507244f5adfef561bb228a58d491/Graph-Theory/Kelvin-Fu-Luo-Tian-Ye-Exact-Cubic-Unit-Flow-Low-Binary-Balance-Rank-20261231).
- Classical unsigned Fano colorings are credited; signed real geometry is essential.
- Internal independent mathematical reviews passed. Priority provisional, no external referee/Lean claim. No arbitrary-degree or rank-five sharpness claim in this manuscript.


- [Paper PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md).
- Supplementary complete exact checks: `node certificate.js`, `python3 independent-orbit-checker.py`, `node independent-conflict-checker.js`. Corresponding exact terminal outputs included. The theorem's proof is now elementary and does not depend on these computational checks.
