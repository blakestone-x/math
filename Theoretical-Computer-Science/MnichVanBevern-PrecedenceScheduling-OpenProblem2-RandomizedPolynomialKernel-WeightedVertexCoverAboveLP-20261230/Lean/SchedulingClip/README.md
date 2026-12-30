# Dual-atom clipping and false-twin reduction

The Lean development proves the exact finite weighted-to-unweighted above-LP reduction under nonnegative integer doubled dual atoms and an optimal primal certificate. It includes clipping with preservation of the same primal optimum, exact budget equivalence, cardinality bounds, the actual finite false-twin vertex and edge types, cover lifting and projection (including zero-weight classes), fractional averaging and objective preservation, and the bipartite double-cover fractional identity.

Max-flow extraction of the doubled dual, the randomized kernel theorem and the scheduling Karp reduction remain prose.

## Reproduction

Use Lean 4.30.0-rc1 and matching built Mathlib. Set LEAN_PATH to Mathlib and its package build-library paths and run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/SchedulingClip.olean" SchedulingClip.lean
lean -j1 CheckSchedulingClip.lean
```

Each call reports 46 declarations with standard axioms only or fewer; complete logs included.
