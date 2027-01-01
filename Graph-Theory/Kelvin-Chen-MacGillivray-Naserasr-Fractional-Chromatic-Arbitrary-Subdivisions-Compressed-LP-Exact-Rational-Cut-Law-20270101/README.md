# Exact fractional chromatic laws for arbitrary graph subdivisions

This paper turns edge-path Kneser walk feasibility into an exact spin-distribution linear program on the original graph. It handles arbitrary positive integer subdivision lengths and supports a compressed exact algorithm using a supplied bounded-width tree decomposition.

For odd common stretches of fixed edge lengths, the fractional chromatic number has an exact eventual reciprocal-affine law. Its leading constant is a weighted signed fractional frustration parameter, specializing to the classical fractional cut-covering number for all-odd unit lengths. Complete graphs have explicit formulas for every odd uniform stretch.

The exact earlier walk criterion, fractional cut-covering invariant and prior odd-subdivision upper bounds are credited. This is a quantitative and algorithmic extension of the subdivision mechanism in Chen–MacGillivray–Naserasr–Nasserasr arXiv:2612.50640v1, not a solution of the source's full extremal or planar homomorphism conjectures.

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Exact diagnostic](checker.js), [output](checker-output.txt)
- [Verification](VERIFICATION.md)

Run the diagnostic with `node checker.js`.
