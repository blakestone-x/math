# Lean-verified multivariate prime-power Cartier polynomial core

18 actual declarations; 36 standard-only axiom reports across a fresh pinned module and standalone importer. No admissions or new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

Actual arbitrary-variable polynomial identities, any prime p and k≥0: integer lift and finite-field Frobenius prove Q^(p^(k+1))=expand(Q)^(p^k) over ZMod(p^(k+1)); expand substitutes X_i↦X_i^p. Polynomial Cartier extraction at residue e, coefficient and exact per-variable degree shrink, bounded numerator, and Cartier(U*expand(V))=Cartier(U)*V over any commutative semiring. The explicit prime-power product identity is also kernel-checked. The standard Mathlib power-lift proof is locally reproduced because the cached original module is unavailable; no claim of novel Frobenius or Cartier identities.

This formalizes the finite polynomial algebra used in the rational coefficient array proof. The formal infinite power-series rational denominator identity, DFAO construction and automaticity theorem itself remain prose. See also [bounded-minor theorem](../README.md).

Build with previously prepared pinned dependencies and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script checks dependency commits and independently imports the proof in a fresh object directory. Local pinned replay, not public CI or clean dependency-fetch claim.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full source SHA-256 `214f8b9f42fea1b7f8207a416fe04518c4d880b20449e97b78898b8ece6f0382`.
