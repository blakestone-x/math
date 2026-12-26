# Kernel-checked finite mathematical component

Eight principal standard-only axiom reports. Actual finite weak-normalized min update and radius shift, exact minimum over all finite backward paths, terminal spacing and single-layer sensitivity, concavity and monotone n-Lipschitz bound. Stochastic LLN, shape variational result, and endpoint asymptotics remain prose.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Harmless linter/tactic suggestion messages are preserved; no sorry or additional axioms. The script checks the nine pinned dependency commits and builds in a fresh object directory from installed dependencies. This is not a fresh dependency bootstrap or public CI receipt.

- [Lean source](BlankTraffic.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `BLANK_TRAFFIC_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
