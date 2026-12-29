# Lean: bounded finite unipotent transport

10 actual declarations. For finite square complex unipotent matrices a,b with an explicit inverse of b, uniform entry bounds for a^n X b^(−n) force every transport matrix to equal X and ax=xb. The proof uses commuting left and right nilpotent operators and bounded finite differences, an exact alternative to the matrix-polynomial argument. Toeplitz block reduction, |b| equality, unitary and conjugation classifications and Takagi polar argument remain audited prose.

Fresh pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a / Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Proof and importer exit0, 20 standard-or-fewer reports, no warnings/new axioms/admissions. Not a public clean CI or full operator-theorem formalization. [Source](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Replay log](replay.log). Set LEAN_DEPS and LEAN_BIN to exact pinned directories, run bash build.sh.
