# Actual parity lattice, thin total unimodularity and duplicate compression in Lean

Five proof modules plus standalone importer, freshly independently replayed against pinned Lean 4.30.0-rc1 and exact Mathlib dependencies. 45 names, 90 axiom reports (44 standard three, 28 propext+Quot.sound, 2 propext, 16 no axioms), no warnings/errors/admissions. Independent log SHA-256 `d8d855d9a38c9cc53e5812c742a6050b674009d09ccd197e89e6216557f1c2dd`.

- Exact arbitrary integer square matrix with doubled inverse of signs ±1, image iff even total coordinate sum and injective reconstruction.
- Literal bordered thin determinants, any selected square minors including all-ones column, genuine Mathlib `Matrix.IsTotallyUnimodular` of [1,D] and unit-row extension under exact thin determinant premise.
- Unique integer parity branch and signed variable reparameterization, both inequality directions with floor and ceiling at negative integers, preserved integer objective.
- Exact signed duplicate classes and surjective reconstruction; if objective inconsistent, same constraint image can exceed every integer objective bound via explicit kernel direction.

The source structural classification (Pisanu Thms5.3/5.5), rational normalization, interval parity DP, LP/Lenstra/Seymour, rational objective denominator clearing, and complete polynomial-time theorem remain prose. The formal matrix results start with their exact thin determinant or doubled sign-inverse hypotheses. No full source complexity formalization or peer-review claim.

Reproduce with `bash build.sh` and `LEAN_BIN`, `CLONECHAIN_DEPS` (exact pinned repos in script). Logs: [author](author-build.log), [root](root-build.log).
