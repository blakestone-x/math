# Lean verification: finite positive block and spectral-pole algebra

Ten actual declarations compiled and independently imported with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 20 axiom reports contain standard axioms only; no admissions or added axioms.

The finite real atomic weighted block quadratic form and positivity are verified, as is the scalar Schur equation from block-resolvent equations. The real bias threshold, cubic pole factorization and classification, both candidate isolated pole branches above the edge, and exact residue formula and strict mass bounds are checked.

Infinite-dimensional spectral measure construction, complex boundary parametrization and inversion, Raney/renewal identities and strict Hankel minors remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled Mathlib and libraries at the pinned commits.
