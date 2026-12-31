# Finite monotone extension and compact-model maximal graph

Twenty-eight Lean declarations formalize finite constraint feasibility for arbitrary real Hilbert vectors by the weighted covariance identity and finite-span separation, compact-model intersection of constraints, Zorn maximal bounded graph, full domain and unrestricted maximal monotonicity. The finite feasibility theorem is unconditional; the general infinite-dimensional extension uses explicit compact-ball/evaluation-continuity hypotheses, while the proper Hilbert case is unconditional. Construction of the contraction semigroup and warped-manifold arguments remain mathematical prose.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set LEAN_PATH to built Mathlib libraries, then run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/MonotoneExtension.olean" MonotoneExtension.lean
lean -j1 CheckMonotoneExtension.lean
```

Independent source/import reports agree; all 28 use standard axioms only.
