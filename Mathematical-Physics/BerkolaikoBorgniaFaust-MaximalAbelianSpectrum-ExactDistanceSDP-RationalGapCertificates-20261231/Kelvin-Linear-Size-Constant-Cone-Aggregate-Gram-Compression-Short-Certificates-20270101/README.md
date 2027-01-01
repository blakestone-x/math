# Linear-size constant-cone spectral-distance certificates

This companion compresses the **previously established** exact local Gram SDP for the squared distance to a maximal abelian graph-cover spectrum. Instead of vertex blocks of order degree plus one, it uses only 2×2 and 3×3 blocks and 12|E|−3|V| scalar coordinates. The result follows from an exact sequential Gram representation for any fixed set of anchor vectors and weighted aggregate sums. It allows loops, parallel edges and arbitrary real potentials with positive conductances.

The paper gives explicit strict primal and dual witnesses, and proves polynomial encoded size for strictly feasible rational interval-exclusion certificates when a positive rational squared-distance separation margin is supplied. This is a formulation-size theorem, not an empirical runtime benchmark, strongly polynomial algorithm or unpromised exact boundary-membership result.

- [Earlier exact spectral-distance manuscript (immutable)](https://github.com/blakestone-x/math/blob/d873fd6bea16007a301750cb253be620d3cd8cb2/Mathematical-Physics/BerkolaikoBorgniaFaust-MaximalAbelianSpectrum-ExactDistanceSDP-RationalGapCertificates-20261231/manuscript.tex)
- [Current paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Arithmetic diagnostic](checker.py), [expected output](checker-output.txt)
- [Verification and scope](VERIFICATION.md)

Replay with `python3 checker.py`.
