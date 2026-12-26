# Kernel-checked finite mathematical component

Five principal standard-only axiom reports. The actual multivariate-polynomial determinant has the exact Leibniz and Boolean expansion, diagonal coefficient one, strict lex dominance of every other monomial, and index gap. The apolar incidence geometry, degree comparison and full Gröbner ideal theorem remain prose.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. The exact proof has harmless linter/deprecation warnings, no sorry or additional axioms. The script checks the nine pinned dependency commits and builds in a fresh object directory from installed dependencies. This is not a fresh dependency bootstrap or public CI receipt.

- [Lean source](FradecoLex.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `FRADECO_LEX_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
