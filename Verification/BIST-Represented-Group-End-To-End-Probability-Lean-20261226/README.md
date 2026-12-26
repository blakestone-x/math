# End-to-end probability theorem for represented finite-group reconstruction

**Status:** nine actual Lean 4.30.0-rc1 proof modules freshly built against exact pinned built dependencies, standalone checker and separate independent exact importer; independent scope audit. Standard axioms only in checked declarations.

For finite group order n≥36, explicit heterogeneous finite target family of size L≤2^ℓ of ordinary matrix or projective representations of dimension≤D, m=2560(6nD²+n+ℓ) iid uniform ordered pairs with replacement. The exact fraction of samples failing sufficient Recovered conditions is ≤2^(1−n). Recovery includes exact Hom/Epi counts and actual retained-row subgroup equivalent to universal residual quotient, and full abstract group if family separates every nonidentity element. The actual generic uniform-hit VC proof and IID stopping sampling are linked here, not merely assumed. Representations are explicit assumptions; named GL/PGL quotient and PSL construction, cyclic hybrid and unrestricted group-isomorphism not established. Noncomputable mathematical theorem, no executable runtime claim.

Run `bash build.sh` with Lean 4.30.0-rc1 and nine pinned built package directories (BIST_END_TO_END_DEPS). The wrapper rebuilds all nine local module objects and checks actual signatures/axioms; not a full Mathlib bootstrap.

[End-to-end proof](BISTEndToEnd.lean) · [Generic finite ε-net](BISTVCNet.lean) · [Stop event](BISTSampling.lean) · [Independent scope audit](scope-audit.md) · [Independent importer](independent-importer.md) · [Build](build.sh)
