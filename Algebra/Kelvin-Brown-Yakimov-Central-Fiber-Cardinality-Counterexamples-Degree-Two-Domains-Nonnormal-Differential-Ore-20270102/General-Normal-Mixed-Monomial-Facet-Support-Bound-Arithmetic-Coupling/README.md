# General normal mixed monomial facet-support bound

This companion extends the normal common-simplex result to mixed normal monomial ideals with different slopes and any number of compact Newton facets. For every coordinate support, use the finite normal fans of all nonempty products of ideal-label subsets. The maximum over coordinate supports of the minimum coordinatewise largest primitive facet weight bounds the **full** nilradical ideal power in every characteristic.

The example J=(x^a, y^(a−1), x²y, z²), a even and at least six, with I=integral closure of J², is normal. Its actual special fiber has **multiplicity 24 and exact nilradical index 2**, while the new independent-weight upper bound equals a−2 and diverges. The reason is a coupled arithmetic congruence between primitive facet excesses. This demonstrates the limitation of independent facet estimates.

**Scope:** the general multiplicity upper bound for arbitrary normal mixed monomial ideals remains unresolved. This is not a counterexample to that bound and not a proof of it. The full index calculation in the earlier common-simplex family remains exact.

- `paper.tex`, `paper.pdf`: complete standalone proof.
- `check.js`, `check.json`: integer diagnostic; run `node check.js`.
- `VERIFICATION.md`: internal audits, prior scope, exact checks.
- `MANIFEST.sha256`: artifact hashes.

External expert review and absolute priority remain provisional.
