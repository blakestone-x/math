# Reproduction and proof scope

The six source modules formalize the explicit finite group and the nonsquarefree upper construction in the accompanying paper. The general metabelian exclusion remains a mathematical proof outside this package.

Pinned toolchain:
- Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a
- Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
- The corresponding Lake manifest dependency versions

Prepare the pinned Mathlib cache, building Mathlib.Algebra.MvPolynomial.Coeff if necessary. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` from this packet. If the pinned dependency checkouts are siblings of mathlib, set MATHLIB_DEPS to their parent. An optional MATHLIB_EXTRA_LIB may select the pinned-source coefficient build overlay. The script checks the revisions and tracked source integrity and builds all six named source modules in a new temporary directory, then runs six independent import-only axiom checkers. It checks every named declaration and rejects warnings, errors and nonstandard axioms. The expected totals are 275 source declarations and 550 matching source/import reports.

Full integrated replay result is in portable-replay-final.log.
