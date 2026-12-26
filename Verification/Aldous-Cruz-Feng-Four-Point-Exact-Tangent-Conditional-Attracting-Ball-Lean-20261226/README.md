# Actual four-point tangent and attracting-ball proof in Lean

**Status:** Fresh pinned Lean 4.30.0-rc1 module/importer passed; independent statement scope PASS, standard axioms only. Explicit conditional premise; not full Conj5 formalization.

Actual finite rank metric, polynomial F66 derivative, exact rational comparisons and stationary-curve tangent contraction, normalized positive invariant ball and geometric convergence conditional on actual locally stationary Fréchet differentiable map. Stationary analytic existence and sample-model identification remain external prose; no full Conj5 Lean claim.

[Lean proof](AldousFourPoint.lean) · [Build](build.sh) · [Build receipt](build-receipt.txt) · [Scope audit](scope-audit.md) · [Source](https://arxiv.org/abs/2403.18153)

## Superseding full finite formalization

[Complete finite iid/Markov/stationary and uniform-simplex counterexample](../Aldous-Cruz-Feng-Conj5-Full-Finite-Metric-Disproof-Lean-20261226/README.md) discharges the conditional local stationary-map and Fréchet assumptions in this earlier package and proves the source almost-everywhere failure. The current files remain a correct earlier conditional stage.
