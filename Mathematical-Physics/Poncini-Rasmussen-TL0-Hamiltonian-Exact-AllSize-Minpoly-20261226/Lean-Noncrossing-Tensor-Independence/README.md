# Kernel-checked finite mathematical component

Eleven principal standard-only axiom reports. Actual finite noncrossing matching opening-word injectivity, lexicographic compatible-word bound, nonzero leading tensor coordinate, finite linear independence and 2×2 cup snake/zero-loop identities. Diagram bending, planar stacking representation and exterior Jordan minpoly theorem remain prose.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Harmless linter/tactic suggestion messages are preserved; no sorry or additional axioms. The script checks the nine pinned dependency commits and builds in a fresh object directory from installed dependencies. This is not a fresh dependency bootstrap or public CI receipt.

- [Lean source](DyckFaithfulness.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `DYCK_FAITHFULNESS_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
