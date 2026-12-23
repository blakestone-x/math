# Exact integer circular distance certificates (B3763)

Author ordinary Lean 4.19.0 kernel PASS, complete exact numeric one- and two-coefficient circular gap witnesses for B3763 and the smaller B3677 by a formally proved shrink theorem. The statement is universal over all literal representative pairs and every signed coefficient within the exact bound, excluding only the identical representative at zero shift. The witness combines the exact rounded alpha check and integer gap target with the universal circular spacing proposition. This is not yet an actual real-log or actual-word residual-gap theorem, and is not the full Riis Q2 formalization.

Exact named final theorems: `RiisDirectStage3763Full.circleOne`, `circleTwo`, `circleOne3677`, `circleTwo3677`. Generic CF arithmetic/filter, interval sweep, block completeness and compact wrap reduction are ordinary kernel proofs with only standard axioms. Internal independent mathematical/source-scope audit and exact Python arithmetic for B3763 are included. No independent clean-checkout kernel replay or external peer review claimed. The older failed monolithic TWO run is preserved in its historical transcript; the subsequent complete block runner is the successful proof. See exact final master/wrapper compiler receipt.

Reproduce using official Lean 4.19.0 commit 6caaee842e94: `bash build.sh` in a writable clean checkout. All dependencies are included as exact source in this packet; Std-only, no Mathlib. Local object hashes are evidence of the author compiler run, not distributed executables.

## Download and reproduce

[Complete source and compiler/audit receipts](lean-source-and-receipts.tar.gz). Extract into a fresh writable directory; run its build.sh and, separately, the included verify_direct_circle_independent.py for independent exact integer replay. Selected core source files at this directory level are for browsing; all dependencies are in the archive. [Independent scope audit](Riis-Direct-Independent-Scope-Audit-0822.md) and [source manifest](SOURCE-SHA256SUMS).
