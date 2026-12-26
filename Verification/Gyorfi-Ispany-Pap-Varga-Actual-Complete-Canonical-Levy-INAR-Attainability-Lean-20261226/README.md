# Complete actual canonical INAR limit classification in Lean

Seven exact modules establish normalized compound-Poisson masses; actual finite binomial INAR convolution recursion; residual positivity; PGF, coefficient and TV convergence; proper attainable iff DSD; doubled-Poisson explicit counterexample; and now the complete DSD-to-canonical Lévy necessity by real PGF derivative, scaled residual generator, compactness, tail summation and log integration. The main theorem gives attainability under every fixed near-critical divergent-thinning schedule iff equality to a normalized compound mass with nonnegative summable descending canonical rates. The vanishing probability of a nonzero chosen residual innovation is also checked.

- [PGF](INARPGF.lean) · [Lévy residual](INARLevy.lean) · [Compound mass](INARCompound.lean) · [TV limit](INARLimit.lean) · [DSD iff](INARConverse.lean) · [Doubled Poisson](INARCounterexample.lean) · [Complete canonical representation](INARCanonical.lean)
- [Importer](Check.lean) · [Pinned build](build.sh) · [Root build](root-build.txt) · [Independent exact fresh build](independent-audit.md).

Theorem A main classification and divergent-regime counterexample, not formalization of the original moment subclass, summable-deficit robustness or functional limit. Actual finite probability law recursion, not sample-space construction. Both fresh exact root and independent builds produced 108 standard-only axiom reports. No independently verified clean public checkout CI yet.
