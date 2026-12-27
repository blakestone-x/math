# Lean-verified actual simple-pattern marked-fringe surgery

Equations (3) and (4) of the parent proof are verified in their exact unweighted canonical-tree count/finite uniform-average form. Explicit indexed antichains, decorated trees, distinct leaf positions, fixed-size canonical-tree finiteness and ordered subtree insertion give the one-mark and ordered multi-mark formulas. The parent Eq. (2) inflation selector is included unchanged. A fresh independent root replay compiled both modules and standalone importer: 69 distinct checked theorem reports (21 SimpleInflation, 48 FringeSurgery) with only standard Lean axioms or fewer. No admissions, custom axioms or warnings. This does not formalize the heavy-tail probabilistic limit, Boltzmann weights or asymptotic estimates.

[Source](FringeSurgery.lean) · [Importer](Check.lean) · [Build](build.sh) · [Author checks](Author-Receipt.md) · [Independent replay](Root-Replay.md)

## Reproduction

Use Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a), Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 and exact prebuilt dependency revisions listed in `build.sh`. Set `LEAN_BIN` to this compiler and `FRINGE_SURGERY_DEPS` to the `.lake/packages` directory containing these pinned packages (including Mathlib). Run `bash build.sh`. The wrapper verifies all pins and compiles in a new temporary directory; it does not claim public CI yet.
