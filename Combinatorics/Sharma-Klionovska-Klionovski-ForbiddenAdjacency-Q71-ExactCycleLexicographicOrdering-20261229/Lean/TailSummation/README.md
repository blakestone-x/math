# Lean formalization of a specified component

Actual finite exact summation by parts, nonnegative monotone factorial-binomial offset weights, and strict weighted positivity from positive signed coefficient tails. The Lucas transfer, analytic uniform tail and 1466/129 finite checks are prose or independent Python/BigInt computations, not Lean.

**Actual verification:** 10 declarations; 20 standard-only axiom reports from the proof module and independent importer. Both compiled successfully using Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a) and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. No admissions, additional axioms or warnings. This is a fresh pinned replay, not proof of a clean public CI checkout; no whole-paper formalization or external review claimed.

[Source](Full.lean) · [Independent importer](Check.lean) · [Build with checked package pins](build.sh) · [Replay log](replay.log). Provide the pinned Mathlib package directory via LEAN_DEPS and the pinned Lean executable via LEAN_BIN; run bash build.sh. Package checkout revisions are verified by the script.
