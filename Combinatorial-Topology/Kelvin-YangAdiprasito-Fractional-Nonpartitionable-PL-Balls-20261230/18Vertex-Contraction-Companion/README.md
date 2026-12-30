# An 18-vertex fractionally nonpartitionable PL ball

Seven boundary-edge contractions of Yang's 25-vertex PL 3-ball give an explicit PL 3-ball with 18 vertices and 49 tetrahedra. A signed ±1 weight certificate on 47 faces proves it has no fractional partitioning. This reduces the size of the earlier fractional counterexample in this Yang-source project. It does not assert minimality or settle sphere partitionability.

- [manuscript.tex](manuscript.tex): standalone statement, PL-topology proof and full signed table.
- [checker.py](checker.py): standard-library exact simplicial-image, link, face and interval checks.
- [independent-checker.js](independent-checker.js): independent Boolean-bitmask reconstruction and certificate replay.
- [VERIFICATION.md](VERIFICATION.md): audit and execution details.

Run `python3 checker.py` and `node independent-checker.js`. Neither uses an optimizer or floating-point tolerance.

Source: Yirong Yang, [arXiv:2612.45827v1](https://arxiv.org/abs/2612.45827), original PL ball and ordinary nonpartitionability; Eran Nevo, [arXiv:math/0602531v3](https://arxiv.org/abs/math/0602531), closed PL-manifold contraction theorem. The relevant fractional question is Karim Adiprasito's [MathOverflow 454551](https://mathoverflow.net/questions/454551).
