# Lean-verified modulo-27 Schur isotropy and exact valuation deduction

Seven actual Lean theorems, 14 standard-only axiom reports from two fresh proof/importer checks. No admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

The actual literal 9×9 F3 block inverse is kernel-checked for all nonzero b and all c. Symbolic quadratic_zero and grouped_zero prove that the five cross-Gram linear relations force local and arbitrary finite sums of isotropic Schur correction terms to vanish. Exact integer valuation_one and valuation_two handle unit factors and Schur congruences. exact_classification proves the required valuation classification for every n≥2 under the normal-index, Schur-congruence and scalar/cross-correction premises.

These premises are derived by the main paper's deterministic CF/Gram and concrete independently executable all-word certificate. The concrete weighted representations, finite matrix data, and growing Gram decomposition are not formalized. This is not end-to-end Lean verification of the conjecture.

Build with prepared pinned packages and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Build script pins dependencies and independently checks the importer. Local pinned replay, not public CI or downloads from clean repository.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
SHA256 Full source `7bbd997b7f3549bff57869d7493760bd0f4183baf15b77adf91ce5e804255f85`. See also [generic weighted reachability](../reachability/README.md).

