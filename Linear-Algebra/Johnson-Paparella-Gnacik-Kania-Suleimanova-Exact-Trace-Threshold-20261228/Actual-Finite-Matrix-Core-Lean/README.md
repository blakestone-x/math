# Lean-checked finite matrix core of the Suleĭmanova threshold theorem

52 independently replayed declarations prove the complete near-mean majorization lemma, actual trigonometric paired Fourier diagonal bound, centered PSD-to-doubly-stochastic map, actual even orthogonal block PSD/characteristic polynomial and eigenvector identities, odd rank-one lifting and eigenvectors, odd rank-one diagonal obstruction and explicit sharp boundary realization. Uses actual Mathlib matrices and finite sums (not an abstract numerical certificate). The even block theorem is conditional on the input blocks; the existence of the required Fourier orthonormal basis and real Schur–Horn completion, and the automatic spectral rank-one representation, remain classical written arguments. The complete threshold theorem is therefore internally audited in written proof, **not yet completely formalized**.

[Source](Suleimanova.lean) · [Importer](Check.lean) · [Build](build.sh) · [Root replay](Root-Replay.md)

Use the pinned Lean 4.30.0-rc1 compiler and prebuilt exact revisions specified in `build.sh`; set `LEAN_BIN` and `SULEIMANOVA_DEPS` and execute `bash build.sh`. The build verifies pins and creates fresh objects, not public CI.
