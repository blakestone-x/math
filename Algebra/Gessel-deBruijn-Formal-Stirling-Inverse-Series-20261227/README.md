# Purely formal de Bruijn inverse-series Stirling identity

**Status:** Two independent internal mathematical/source audits passed. Not peer reviewed or historically priority settled. No new claim to the identity itself.

This [proof](paper.md) answers Gessel's exact methodological question in item (1) of his [ECA 2022 interview](https://ecajournal.haifa.ac.il/Volume2022/ECA2022_S3I8.pdf): can de Bruijn's inverse-series Stirling identity be proved by purely formal power-series algebra? The answer uses an algebraic Gaussian functional, exact formal change of variables and Ward identity, and a Bernoulli-operator recurrence; it also proves the whole formal Bernoulli-polynomial shifted family. There are no analytic integrals, limits or asymptotic expansions in the proof.

De Bruijn's established identity and analytic proof, earlier formal Gaussian calculus and shifted coefficients are explicitly prior. [Audit A](audit-a.md), [Audit B](audit-b.md) include independent modular and rational coefficient diagnostics in addition to mathematical reconstruction. This is a distinct formal proof method, not a new identity or first-priority claim. Current exact formal-method searches did not identify an identical proof, but coverage remains incomplete.

## Subsequent formal algebra component

The [actual Gaussian Ward and Bernoulli formal functional equation Lean proof](Formal-Bernoulli/README.md) passed independent fresh pinned replay of 25 named declarations. The homotopy derivation remains prose.
