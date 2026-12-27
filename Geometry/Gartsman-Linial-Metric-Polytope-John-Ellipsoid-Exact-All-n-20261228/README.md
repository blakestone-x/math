# Exact John ellipsoid inflation of the metric polytope in every dimension

Resolves Gartsman–Linial's exact own-center inflation question for their diameter-bounded metric polytope: every n≥3, unique scalar root for the ellipsoid parameters, exact factor and complete classification of farthest semimetrics as balanced cuts. The previously known balanced-cut lower bound is exactly sharp. Two independent internal mathematical/source audits passed; priority provisional. The distinct cut-polytope inner ellipsoid/insphere conjecture is not resolved.

[Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md)

## Lean verification of the finite optimization and scalar root

[Lean package](Formal-ReducedGauge/README.md): actual all-n reduced-gauge optimum, equality iff balanced cut, attainment, unique original scalar root and exact integration. Two isolated proof modules and importer passed 138 standard-only axiom reports, no sorry/new axioms. John ellipsoid identification and KKT bridge remain prose, not end-to-end formalized.
