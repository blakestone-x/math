# Steinberg class-dominance arithmetic

Thirty-two Lean theorems formalize the weighted primary-orbit exponent bound, exact majority gap, maximum multiplicity gap, finite sum tail estimates, rational inequalities, and positive row bound given class cardinalities and absolute-value hypotheses. Representation-theoretic class formulas and the identification of actual classes remain prose.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set LEAN_PATH to the built Mathlib library paths and run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/SteinbergBound.olean" SteinbergBound.lean
lean -j1 CheckSteinbergBound.lean
```

The independent source and import reports agree; all 32 have standard axioms only.
