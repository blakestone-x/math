# Actual canonical INAR sufficiency and total variation convergence in Lean 4

Four modules prove the genuine normalized compound-Poisson mass construction from summable canonical rates, thinning residual nonnegativity, actual finite INAR convolution recursion, telescoping PGF identity, pointwise PGF convergence and coefficient/total-variation convergence to the canonical target for every divergent thinning-deficit schedule. Canonical rates are nonnegative, summable and have decreasing j times rate.

- [PGF and thinning](INARPGF.lean)
- [Infinite Levy residual](INARLevy.lean)
- [Actual compound-Poisson mass and INAR](INARCompound.lean)
- [Coefficient extraction and total variation](INARLimit.lean)
- [Importer](Check.lean), [pinned build](build.sh), [root build receipt](root-build.txt)
- [Independent three-module replay](three-module-audit.md) and [independent four-module replay](independent-audit.md)

This is the sufficiency direction for the canonical discrete self-decomposable (DSD) class. Full proper-limit necessity, classical converse DSD representation, moment classification, and path-space theorem are not claimed here. Root and independent fresh exact-source replays each produced 54 standard-only axiom reports; public clean-checkout CI not yet independently verified.
