# Lean core: complete finite Lehmer certificate

This module formalizes the exact **finite numerical certificate** in the [Lehmer multiplicity paper](../../README.md): all 75 separating witnesses are kernel-checked, the directed rounding and rational arithmetic bounds are proved sound, and every infinite ternary digit stream beginning with constant coefficient 1 has a witness prefix of length at most 24 (depth 23).

The key theorem is `LehmerCert.every_stream_exact_negative`. The reciprocal root bracket signs and fourth-power rational bound are also checked. The embedded witness list was compared element by element with the published certificate JSON: exact equality of all 75 rows.

The analytic Euler-moment implication, Taylor theorem, infinite-series estimate and continuous-coefficient construction remain in the mathematical paper and separate exact checkers. This is not a formalization of those calculus statements or of Lehmer irreducibility.

Run using Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a):

```sh
LEAN_BIN=/path/to/lean bash build.sh
```

No Mathlib dependency. Independently compiled source and importer gave 31 declarations, 62 matching axiom reports, no admissions, and axiom-free `all_fast_checks`. [Root build log](root-build.log).
