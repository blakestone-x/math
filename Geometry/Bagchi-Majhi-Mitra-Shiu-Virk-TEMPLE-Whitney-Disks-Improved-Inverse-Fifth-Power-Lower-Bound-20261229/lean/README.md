# Lean-verified near-ellipse transversality

12 actual Lean declarations, 24 standard-only axiom reports after fresh proof and importer replays. No admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

The actual Euclidean inverse norm inequality, exact ellipse determinant identity and derivative-speed estimate establish |G'|>d under the stated near-pair geometry/sublevel hypotheses, deriving the determinant, norm and projection bounds. The bad-level budget proves the epsilon margins and total near/far bound <H/8, with a looser intermediate estimate than the paper's .012H. Ellipse differentiability, geometric bounds assumed in the lemma, sublevel measure and signed-jump integrations giving the n^-5 lower bound remain prose.

This is a finite real algebra component of the improvement over He's prior n^-7 polynomial bound; no first existence, sharp n^-2 or complete theorem formalization claim.

Build with prepared pinned packages and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Build script verifies dependency pins and fresh objects, then independent importer. Local replay not public CI.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full SHA256 `0a9b4f95fc4fffe5a71e39c54a40a05e44a8e67721f5ad0fea06835d1aaa3318`.
