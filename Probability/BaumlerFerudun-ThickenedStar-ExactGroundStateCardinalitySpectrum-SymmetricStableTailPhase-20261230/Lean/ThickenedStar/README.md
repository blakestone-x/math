# Finite thickened-star end-pattern model

The Lean development proves the finite combinatorial part: end-sign and hub-state bijection, complement energy identity, absence of simultaneous orientation ties, power-of-two cardinality when unattained weights vanish and attained ties are excluded, every positive even count by explicit binary weights, and robustness under perturbation at the specified tolerance.

The infinite-graph path reduction, recurrence, probability law and local-limit arguments of the parent manuscript are not formalized here.

## Reproduction

With Lean 4.30.0-rc1 and matching Mathlib built locally, set LEAN_PATH to the Mathlib library and package library paths. Then run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/ThickenedStar.olean" ThickenedStar.lean
lean -j1 CheckThickenedStar.lean
```

The source and independent import each report 31 declarations, all depending on standard Lean axioms only. The exact output is recorded in source.log and import.log.
