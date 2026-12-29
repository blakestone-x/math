# Lean verification of exact sharp lower bound and attainment

The actual coordinate d+2-center lower bound and explicit feasible bipyramid attainment are kernel checked in Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Full and separately built importer both exit 0, 17 declarations / 34 standard-only axiom reports (propext, Classical.choice, Quot.sound); no admissions or fresh axioms. The full uniqueness/equality structure and centroid translation remain prose. The d=3 numerical source theorem is prior.

[Proof](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Root replay](root.log). Build against the pinned packages supplied in build.sh via BIPYRAMID_DEPS and LEAN_BIN; requires Mathlib dependency cache. Proof SHA-256 a7afec5ec811927321cb8a3db3a9754497d0afed029ca4a49c5403b6dd097fa8.
