# Exact doubled-Poisson counterexample to the 2007 INAR conjecture in Lean

Six modules now formalize the full proper-limit attainable iff DSD equivalence and the explicit normalized compound-Poisson counterexample: double a Poisson(a>0) random variable. Its actual probability generating function is exp(a(z²−1)) with first coefficient zero and second strictly positive. A nontrivial DSD law has positive first coefficient. The checked theorem excludes this law as an attainable proper marginal limit on every near-critical divergent-deficit schedule.

- [PGF](INARPGF.lean) · [Lévy residual](INARLevy.lean) · [Compound mass](INARCompound.lean) · [TV limit](INARLimit.lean) · [Exact DSD iff](INARConverse.lean) · [Actual counterexample](INARCounterexample.lean)
- [Importer](Check.lean) · [Build](build.sh) · [Root build receipt](root-build.txt) · [Independent fresh replay](independent-audit.md)

Explicit actual source-conjecture counterexample and equivalence; not formalization of classical canonical rate necessity, moment classification, summable-deficit robustness or path-space limit. Both fresh root and independent six-module builds report 82 standard-only axioms checks each. No independent clean public checkout CI yet.
