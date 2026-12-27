# Actual real Fourier orthonormality and conditional even spectral realization in Lean

Fresh independent combined replay: 112 distinct checked declarations (52 base, 60 additional) verify all-size normalized real Fourier basis, both Gram identities, exact centered PSD block characteristic polynomial, kernel, trace and diagonal, complement majorization, and conditional even-order symmetric doubly stochastic realization with the exact characteristic polynomial and interior positivity. The final theorem explicitly takes the classical real Schur–Horn contract and the assigned paired-weight gap hypotheses. Those existence/assignment steps, and full odd spectral realization, remain written proof; not a fully unconditional Lean theorem. The earlier actual 52-declaration core is preserved unchanged.

[Base](Suleimanova.lean) · [Fourier extension](SuleimanovaFourier.lean) · [Importer](Check.lean) · [Build](build.sh) · [Author receipt](Author-Receipt.md) · [Root replay](Root-Replay.md)

Set `LEAN_BIN` and `SULEIMANOVA_DEPS` for the exact pinned Lean 4.30.0-rc1 prebuilt Mathlib package directory; run `bash build.sh` (checks dependency pins and builds fresh objects).
