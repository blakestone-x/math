# Cyclic carry normalization and coefficient arithmetic

The Lean development checks finite radix carrying on cyclic exponent arrays, preservation of the residue modulo q^d−1, termination and uniqueness of the terminal digits, the exhaustive one- and two-carry classifications, the degree-three exclusion, root-sum arithmetic and the final nonzero characteristic contradiction for the enumerated coefficients.

The finite field blocking reduction, extraction of coefficients from the trace-product polynomial, and complete covering-space conclusions of the paper remain prose.

## Reproduction

Use Lean 4.30.0-rc1 and matching built Mathlib. Set LEAN_PATH to Mathlib and its package build-library paths, then run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/CyclicCarry.olean" CyclicCarry.lean
lean -j1 CheckCyclicCarry.lean
```

Both source and imported declarations report 37 axiom checks. The output is included in source.log and import.log.
