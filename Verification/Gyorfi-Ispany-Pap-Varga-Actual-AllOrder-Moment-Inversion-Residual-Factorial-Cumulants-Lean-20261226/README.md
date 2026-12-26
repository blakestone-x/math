# Actual all-order INAR moment-series and residual factorial cumulants in Lean

Eight exact modules extend the complete canonical attainable-law classification with actual all-shift signed summability implying absolute summability, nonnegative Tonelli factorial moment identity, exact signed inversion, equivalence of all-order factorial and source alternating-series assumptions with all polynomial-weighted exponential Lévy moments, and actual binomial-thinning/residual Lévy factorial cumulant formulas.

- [PGF](INARPGF.lean) · [Lévy residual](INARLevy.lean) · [Compound mass](INARCompound.lean) · [TV limit](INARLimit.lean) · [DSD iff](INARConverse.lean) · [Counterexample](INARCounterexample.lean) · [Canonical theorem](INARCanonical.lean) · [Moment algebra](INARMoments.lean)
- [Importer](Check.lean) · [Pinned build](build.sh) · [Root build](root-build.txt) · [Independent fresh replay](independent-audit.md)

This provides a substantial bridge toward the original Theorem B moment classification. It does not formalize arbitrary source-array λ=M identification, actual compound law differentiation and normalized immigration moment limits, or the entire moment theorem. Root and independent fresh eight-module replay each passed with 128 standard-only axiom reports. No path-space or public clean checkout CI claim.
