# Actual original root windows 0 through 11

The original mathematical root-window checker is `RiisRootWindowActual.windowCheck`. Every one of its actual propositions `windowCheck j = true` for j=0,...,11 was compiled through the previously published general exact source-level transfer `RiisRootStdBridge.actual_window_of_std_tagged`. The author also compiled the unified dispatcher:

`RiisRootStdActualWindow.windowCheck_le11 (j : Nat) (hj : j ≤ 11) : RiisRootWindowActual.windowCheck j = true`.

All 13 final actual declarations depend only on [propext, Classical.choice, Quot.sound]. The numeric Std certificate alone is not treated as an original source proof. Each lower witness explicitly establishes coverage of every required descriptor row, exact tag coverage, sortedness, row caps, and complete essential swept-pair checker; the historical bridge transfers to the actual Mathlib checker. The 245-module numeric recovery compiled from regenerated exact source, the 188-module historical generic recovery compiled, and the final 13 wrappers compiled with identical shared import object hashes. Author receipts and exact source/object hashes supplied. Independent source-scope and exact hash/dependency audit PASS is included (independent-scope-audit.md); no independent clean public checkout replay or external peer review claimed.

## Reproduction and source lock
Official Lean 4.19.0 commit 6caaee842e94; exact Mathlib pin c44e0c8ee63ca166450922a373c7409c5d26b00b. The 429-module transitive closure has 190 exact source modules from the sibling published root12–13 packet and 239 exact new delta sources. The sibling base archive is verified by immutable SHA256 dbf97e8fee19ce5e6d4835b04647ebf55952bf371988daf3f3c1a6e949e5bdd2; all 429 individual source hashes are checked after extraction and overlay. The provenance TSV identifies each source origin. Run `bash build.sh` from the public checkout with the sibling base packet available (or set BASE_DIR to its exact location). This compiles only the locked dependency order. No local prebuilt research objects are distributed or required.

The selected actual wrappers and dispatcher are plain source files for review. The source delta archive contains the same files plus all required new numeric source. The untrusted generator is provenance only: the exact checked source, not regeneration, is used to reproduce the theorem.

This closes only original root windows 0–11; the sibling published packet separately covers 12–13. It does not certify all root windows, a real adaptive residual bound, a global Diophantine effective-log theorem, a full original Riis Q2 race theorem, or novelty. Remaining original source proof and full coverage are ongoing.
