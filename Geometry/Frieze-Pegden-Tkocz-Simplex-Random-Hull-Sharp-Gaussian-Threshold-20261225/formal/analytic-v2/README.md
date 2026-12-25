# Frieze–Pegden–Tkocz: actual exponential moment and convolution formalization package

**Status:** exact frozen source theorem modules compiled by the author and in a fresh independent source/object directory, using an existing pinned third-party Mathlib analytic cache. 39 embedded axiom reports contain only propext, Classical.choice and Quot.sound. This is 18 additional printed declarations across five new actual probability/analysis modules, plus 21 earlier barrier and moment-ball declarations included to make this package reproducible. No external peer review, no clean public checkout/CI run, and **not a complete Lean proof of the sharp simplex threshold**.

Actual proved components: Mathlib exponential raw and centered moments; actual finite independent-sum kurtosis; actual tilted exponential-sum moment law; one-sided exponential smoothing preservation of interval-quasiconcavity; actual measure convolution with exponential density. Earlier barrier and generic anti-concentration lemmas included with their exact prior source. The central density interval radius 1/(32K) is not the older conditional Laplace width s/9; smaller-width integration bridge, signed coefficient reflection/scaling and finite-family construction, product tilt, final depth, capture and Gaussian limit remain separate. Do not infer them from these modules.

## Reproduce
- Toolchain: Lean 4.19.0, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b.
- Save all files in this folder, run `lake update`, then `lake exe cache get`. If required Mathlib objects are missing, build them using the pinned project. Run `bash build.sh`. This script reproduces the independent build order but has not itself been tested in a fresh public checkout.
- [Independent replay receipt](independent-replay.md) records exact source hashes, regenerated olean hashes, build and all proposition scopes.
- Individual author receipts: [exponential moments](exp-moments-author.md), [independent sum](independent-moments-author.md), [quasiconcavity](unimodality-author.md), [tilted sum](tilted-moment-author.md), [measure convolution](convolution-density-author.md).
