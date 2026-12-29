# Lean-verified normalized scalar SAT gap and finite cycle

11 actual Lean declarations, 22 standard-or-fewer axiom reports (fresh Full and standalone Check); no admissions/new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Actual arbitrary linearly ordered field (real/rational included), arbitrary variable/clause types, Finset signed literals, explicit scalar feasibility constraints from the normalized graph proof. Strict lower, Boolean assignment extraction, UNSAT bound, concrete SAT and universal upper families, strong chain cap, exact scalar IsGLB infima and nonattainment, L=2/R=5 decision equivalence, ratio≥L/2. The finite cyclic implication lemma forces equal values in arbitrary cyclic copies, supporting the bicriteria reduction.

The graph realization, all-pairs weak tie preservation, linear incidence transformation, NP certificate and complexity asymptotic argument remain independently audited prose. This does not claim end-to-end graph theorem formalization.

Build with pinned Lean/Mathlib package tree and already compiled libs: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script checks all dependency pins, fresh module and importer; local replay, not clean-fetch public CI.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full SHA256 `53ecf6b2db1d2a1909e42fbdddf9aa3d79371f2d14557b270f19deb9980f69e7`.
