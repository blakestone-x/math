# Simplex Hilbert midpoint phase

The Lean development uses finite log-barycentric vectors and the oscillation pseudometric (the Hilbert metric is half this distance on the quotient by constants). It proves the exact straight-midpoint log formula's identities, diagonal translation, constant-coordinate invariance, equal halves, the all-centers arbitrary-positive-radius interior witness of strict increase of an oscillation support, inclusion of the central ball and a disjoint open patch in the midpoint image, and same-center ball equality up to additive constants.

The Hausdorff-volume comparison and projective extension to general polytopes and nearby domains of the parent manuscript remain mathematical prose.

## Reproduction

Use Lean 4.30.0-rc1 and matching built Mathlib. Set LEAN_PATH to Mathlib and its package build-library paths, then run:

```sh
B=$(mktemp -d)
export LEAN_PATH="$B:$LEAN_PATH"
lean -j1 -o "$B/SimplexHilbert.olean" SimplexHilbert.lean
lean -j1 CheckSimplexHilbert.lean
```

Each call reports 50 declarations with standard axioms only, with complete output in source.log and import.log.
