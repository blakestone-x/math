# Degree-three linear and unitary character row positivity

These Lean theorems establish the finite arithmetic core conditional on the explicit torus sum identities and bounds: the eight linear and eight unitary row expansions, all nonnegativity inequalities, Weil polynomial and divisor-ratio estimates, and the exceptional q=2,3,4 branches. The representation-theoretic ordinary character tables, torus class parametrizations, determinant quotient bounds and Clifford argument remain mathematical prose.

## Reproduction

Use Lean 4.30.0-rc1 and matching built Mathlib. Set LEAN_PATH to Mathlib and its package build-library paths, then run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/SchroederRows.olean" SchroederRows.lean
lean -j1 CheckSchroederRows.lean
```

Each call reports 53 declarations using standard axioms only or fewer. The complete outputs are included.
