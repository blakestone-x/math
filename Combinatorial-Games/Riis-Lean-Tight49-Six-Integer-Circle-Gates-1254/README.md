# Riis small tight integer lattice gates

Lean 4.19.0 (official commit 6caaee842e94), Std-only. The 43-source closure is in source.tar.gz. New exact source objects for T11, T18, T19 representative catalogs and both direct circle witnesses were compiled in the recovery environment, with standard axioms only. Four previously replayed generic numeric modules were reused by the author; the full 43-source closure was then independently rebuilt from an unpacked immutable archive on 2026-12-23. Run `bash build.sh` with exact pinned `lean` on PATH. The independent clean archive build exited 0; all 43 modules passed, and both final theorem objects matched the author’s bytes. This is not yet an independent public Git checkout verification.

The independent exact arithmetic can be replayed without Lean: run `mkdir -p unpack; tar -xzf source.tar.gz -C unpack; (cd unpack && sha256sum -c source-sha256.txt); python3 independent-exact-check.py`.

## Exact result scope
For B85, M=23, the three integer witness theorems are
- RiisTight49Direct85.circleHom: DirectCircleWitness M 5 gHom AF [0] [0].
- RiisTight49Direct85.circleOne: DirectCircleWitness M 13 gOne AF A [0].
- RiisTight49Direct85.circleTwo: DirectCircleWitness M 22 gTwo AF A Bv.

For B50, M=14, the exponents are 5, 12, 22 and the same three witness names under RiisTight49Direct50. The source files state every guard, rounded alpha representative and exact integer threshold. T11, T18 and T19 catalogs contain respectively 107,342,386 positive representatives, with zero added separately. Exact integer-power tags and valid intervals are established by the actual catalog submodules, not assumed from generator output.

These are integer circle inequalities in a proposed sharper residual-gap bootstrap. They do NOT yet prove real logarithmic residual gaps, H49 or H85, or the full original Riis Q2. The proof of real conversion, global finite root coverage and effective lattice tail is ongoing. The untrusted proposer is included as provenance; its output is checked by Lean, not trusted as an oracle.

Author actual source and object hashes and kernel reports are recorded; no custom axioms, sorry, or admit in the newly checked final theorems. Independent source-scope audit, exact rational/catalog and direct full-product integer replay, and complete clean archive compiler receipt are included.
