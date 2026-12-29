# Lean: exact literal 54-vertex ApproxCert counterexample

Actual finite graph, simple/connected/no-support/minimum-degree-two conditions, permitted maximum-pow greedy choices, exact no-prune initialization, one-pass swap fold and final dominating but non-certified output. Both y,z have exactly one outside neighbor. The literal counterexample existence theorem is checked by ordinary kernel decide, not native_decide or a custom oracle.

17 declarations checked by the formalization worker and independently replayed in fresh object directory plus standalone importer, 34 axiom reports: 32 with no axioms at all and 2 with propext only. The actual counterexample theorem itself has no axioms. No admissions or warnings. The interpretation of published local update/prune pseudocode equivalence remains prose; no assertion about authors' uninspected implementation or general tie independence.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Provide pinned APPROX_DEPS and LEAN_BIN, run bash build.sh. Full.lean SHA-256 0d7e88ee271b90b4d19b6634b8b540820152d5a33f739b71528a6600d414772b.
