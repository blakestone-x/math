# Actual complete INAR proper-limit attainability iff DSD in Lean 4

Five modules build actual normalized probability masses, binomial convolution recursion, canonical compound-Poisson masses and residuals, PGF convergence and coefficient/total variation, and now both directions of the general attainable-law theorem. On a given schedule tending to one with divergent deficit, a proper probability mass is an attainable marginal limit for suitable independent immigration laws if and only if it is discrete self-decomposable (literal thinning residual decomposition). The necessity proof formalizes tail-product crossing, exact convolution extraction, coefficient compactness and no escape of mass. Sufficiency uses actual DSD residual masses and total-variation convergence.

- [PGF](INARPGF.lean) · [Lévy residual](INARLevy.lean) · [Compound law](INARCompound.lean) · [Total variation](INARLimit.lean) · [Full equivalence](INARConverse.lean)
- [Importer](Check.lean) · [Pinned build](build.sh) · [Root build](root-build.txt) · [Independent fresh replay](independent-audit.md)

The classical DSD-to-canonical Lévy necessity, exact source moment subclass and path-space theorem are still prose. Root and independent five-module replays each passed with 74 standard-only axiom reports. No full paper formalization or external review claimed. Public clean-checkout CI not yet independently replayed.
