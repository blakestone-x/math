# Verification

Two independent analytical reconstructions passed the theorem and its corollaries, including the full integral-versus-rational boundary classification, cut-component orientation signs, character separation over infinite fields, dimension and reduced labeled component count, and the explicit RP² example. The original homological character criterion, orientable all-deletions theorem, and prior orientable dimension are credited.

## Exact supplementary diagnostic

The standalone JavaScript checker was executed in V8. It compares dual-cut orientation classification to independent exact fraction-free BigInt rational ranks and binary ranks for every deletion subset in five triangulations.

- Tetrahedron: 16 subsets; 4 zero, 0 torsion, 28 nontorsion missing classes.
- Triangular bipyramid: 64 subsets; 21 zero, 0 torsion, 427 nontorsion.
- Octahedron: 256 subsets; 8 zero, 0 torsion, 4,088 nontorsion.
- Six-vertex RP²: 1,024 subsets; 0 zero, 10 torsion, 15,350 nontorsion.
- RP² with one subdivided face: 4,096 subsets; 512 zero, 10 torsion, 118,262 nontorsion.

Total: 5,456 deletion subsets and 138,720 missing-triple incidences, with 545 zero, 20 torsion, 138,155 nontorsion classes, and zero disagreements.

The finite diagnostic supplements the universal proof; it is not formalization or external expert acceptance. No absolute priority claim is made.

Independent actual Node replay PASS, identical counts, no disagreements. Raw checker SHA-256: `641f522f70d45eaceb866504d8188c2a67719904223a3957a4229152114ce0e7`.
