# Lean-verified square completely entangled subspace and decomposable witness

For every local dimension ≥5, the actual four-dimensional complex matrix subspace has no nonzero rank-one member, full left and right local supports and a nonspanning partially conjugated orthogonal product family. The companion constructs the actual PSD rank-four Q with prescribed support, its Hermitian non-PSD partial transpose W, block positivity on all product states and a proper span of its zero-expectation product states. This is the full explicit witness counterexample mechanism, not a witness-optimality claim. The prior rectangular cases and smaller-square results are credited by the parent written proof.

Fresh independent replay: 64 distinct theorem reports, 63 standard Lean axioms and one reduced subset, zero warnings/errors. Pinned compiler and library revisions in `build.sh`. Set `LEAN_BIN` to Lean 4.30.0-rc1 and `SQUARE_CES_DEPS` to the prebuilt pinned package directory; run `bash build.sh`. No public CI assertion.

[Actual subspace](SquareCES.lean) · [Witness](SquareCESWitness.lean) · [Importer](Check.lean) · [Build](build.sh) · [Author receipt](Author-Receipt.md) · [Independent replay](Root-Replay.md)
