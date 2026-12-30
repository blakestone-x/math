# Reproduction and proof scope

Eight source modules formalize both directions of the exact minimum-derived-length result for all positive nonsquarefree exponents. The lower gap theorem applies to positive power words; more general word and virtually metabelian statements are outside this package.

Pinned toolchain:
- Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a
- Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
- Corresponding Lake manifest dependency versions

Prepare the pinned Mathlib cache, building Mathlib.Algebra.MvPolynomial.Coeff if necessary. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` from this packet. If the pinned dependency checkouts are siblings of mathlib, set MATHLIB_DEPS to their parent. Optional MATHLIB_EXTRA_LIB can select a pinned-source coefficient build overlay.

The script checks revisions and tracked source integrity; builds all eight named source modules in a new temporary directory; then runs eight independent import-only axiom checkers. It checks the exact declaration names and counts, and rejects warnings, errors and nonstandard axioms. Expected totals: 307 source declarations and 614 matching source/import reports.

The integrated replay result is in portable-replay-complete.log. The previous upper-only replay is retained for historical reproducibility.
