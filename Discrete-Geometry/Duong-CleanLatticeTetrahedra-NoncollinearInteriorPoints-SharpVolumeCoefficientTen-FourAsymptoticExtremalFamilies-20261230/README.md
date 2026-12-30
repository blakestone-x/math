# Clean tetrahedra with noncollinear interior points: sharp volume coefficient

When the interior lattice points of a clean lattice tetrahedron are noncollinear, the sharp asymptotic normalized volume per interior point is **10**, compared with 12 for the entire clean class.

For every such tetrahedron, normalized volume N and interior count k satisfy N ≤ 10k + 1900. Every asymptotically extremal sequence eventually belongs to one of four explicit barycentric residue families described in the paper. Each family attains the coefficient 10 asymptotically.

This answers the noncollinear-geometry split raised in the [2017 Oberwolfach discussion](https://publications.mfo.de/handle/mfo/3608). The additive constant is not claimed sharp.

- [Manuscript](manuscript.pdf) and [LaTeX](manuscript.tex)
- [Exact rational certificate](noncol_certificate.py) and [output](noncol_certificate.log)
- [Verification](VERIFICATION.md)
- [Parent full Duong conjecture theorem](https://github.com/blakestone-x/math/tree/a95f1d87d669bbcd2424709431d3266b284ae1e1/Discrete-Geometry/Duong-CleanLatticeTetrahedra-Conjectures1and2-SharpVolumeUniqueExtremizer-ExactDedekindCertificate-20261230)

Run with `python3 noncol_certificate.py`.

