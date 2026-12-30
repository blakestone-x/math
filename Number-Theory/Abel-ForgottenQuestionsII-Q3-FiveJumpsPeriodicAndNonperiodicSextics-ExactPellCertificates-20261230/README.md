# Five degree-two jumps in Abel's continued fraction

Question 3 of [Forgotten Open Questions II](https://hexagonmath.org/pdf/2612.08091v1#page=8) explicitly asks whether a periodic monic squarefree sextic can have five or more degree-two jumps. This packet answers yes: the sextic

R = (x³ − 4x² − 8x + 32)² + 1024x

has minimal quasi-period 21, five jumps and a degree-29 polynomial Pell solution.

A second monic rational sextic has five jumps in a nonperiodic expansion. Its nonperiodicity follows from exact finite-field Pell certificates of degrees 83 modulo 7 and 187 modulo 11, rather than a continued-fraction cutoff. The paper also rules out runs of three consecutive jumps except at the unique center of a minimal periodic block, and rules out four consecutive jumps.

- [Manuscript (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact rational and finite-field checker](check_abel.py) and [output](check_output.txt)
- [Verification and scope](VERIFICATION.md)

The exact sharp maxima and full realizable-word classification remain open. The modern question is formulated by the editors of Forgotten Open Questions II, inspired by Abel.

## Sharp periodic threshold and classification

[Minimum fundamental Pell degree 27 and all three words](../Abel-ForgottenQuestionsII-Q3-SharpMinimumPellDegree27-FiveJumps-UniqueCurveAndAllThreeWords-20261230/README.md).
