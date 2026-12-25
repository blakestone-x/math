# Lean finite joint-law components for the all-dimensional order-gap theorem

**Status:** Author fresh-object builds and standalone importers passed, standard axioms only. Independent fresh public-source replay PASS: both wrappers and separate importers EXIT0 with 27 and 34 standard axiom reports; author object hashes reproduced. Independent mathematical review of the stronger perturbation inequality passed. These are the actual finite stochastic joint-law optimizations under explicit Born table assumptions, not the full quantum-to-Born derivation or a formalized quantum theory.

- [Exact sharp joint TV optimization](AaronsonCap.lean) · [Standalone checker](Check.lean) · [Build](build.sh) · [Author receipt](author-check.md)
- [Perturbation theorem](AaronsonPerturbation.lean) · [Importer](CheckPerturbation.lean) · [Two-module build](build-perturbation.sh) · [Author receipt](perturbation-author-check.md) · [Independent mathematical delta audit](perturbation-independent-audit.md)

The dependent component proves TV ≥ D_q−2d+d², d=e(q−1)/q, improving the prose loss 2d. In particular for fixed 0<e<1, the asymptotic positive gap is at least (1−e)². The cap follows from the weighted final marginal; no continuity axiom is needed. No optimal finite-e claim.

- [Independent public-source replay](independent-public-replay.md)
- [Pinned toolchain](lean-toolchain) · [Dependency manifest](lake-manifest.json) · [Checksums](SHA256SUMS)
