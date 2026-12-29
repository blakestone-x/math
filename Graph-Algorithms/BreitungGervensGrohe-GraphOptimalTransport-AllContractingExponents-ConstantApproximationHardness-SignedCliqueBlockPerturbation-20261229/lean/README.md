# Lean 4 signed clique-block and degree-tag finite matrix core

The actual finite array proofs define the signed clique-minus-matching matrix and block average P, establish normalized D=P+epsilon B and exact PB cancellation and derivative pairing. They verify the signed graph edge quadratic identity used for MaxCut. The doubly stochastic matrix inequalities formalize column mass supply, leaf row deficit, common-neighbor deficit for split base rows, wrong-tag pulled adjacency mass, aligned base entry error (at most 2 alpha), dominant-base selection and injectivity. 

The analytic Taylor and moment stability estimates, operator-norm Holder bounds and lift, full graph construction and PCP/complexity arguments remain prose. This is a checked structural and alignment algebra core, not end-to-end formalization of constant approximation hardness.

Rebuild with `LEAN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`; pinned Lean 4.30.0-rc1 and Mathlib revisions specified. Root independently compiled/reimported all 27 theorems, 54 standard-or-fewer axiom reports, no warnings/no admissions/no native_decide.
