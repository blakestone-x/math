# The sharp maximum-degree threshold for color-line recognition

Both ordinary and proper color-line graph recognition are polynomial-time solvable at maximum degree three, but NP-complete at maximum degree four, even for planar bridgeless graphs of minimum degree three.

Additional results:
- An exact triangle/diamond/external-matching formula for the minimum number of colors on every simple subcubic graph, with ordinary and proper minima equal.
- NP-complete variable-color recognition (equivalently, NP-hard minimum-color optimization) even for planar bridgeless cubic graphs.
- Sharp extremal connected bridgeless cubic values at every even order n≥6: minimum ⌈n/3⌉ and maximum n/2. Disconnected minimum ⌈n/4⌉; order four has only K4, with one color.

This gives the sharp degree threshold and answers the related cubic question of [Le and Pfender (2020), §6](https://arxiv.org/abs/1511.01025), complementing the [four-question paper](https://github.com/blakestone-x/math/tree/476c032b9db41e68a16755d8517dbadcc320114e/Graph-Theory/LePfender-ColorLineGraphs-Q1-Q2-Q3-Q4-RecognitionAndObstructionTheory-20261230).

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Diagnostic](verify.py) · [Verification](VERIFICATION.md)

## Formal sharp-degree mechanism

[Lean 4 no-Berge typed-label characterization and cube equality gadget](Lean/SharpDegree/README.md).
