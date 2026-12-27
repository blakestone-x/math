# Formal reciprocal harmonic field and finite termination

Independent replay on a fresh build directory with Lean 4.30.0-rc1 and all dependency pins checked by build.sh: module and standalone importer exit 0, 37 distinct axiom reports, standard axioms only. Actual harmonic interpolation, energy invariance, phase < π, finite minimum unresolved propagation, exact endpoint chord, and finite update termination under the explicit geometric hypotheses. The CAT(0) embedding/geodesic/girth and source tightness bridge remain mathematical prose in [the full paper](../arbitrary-angles.md). This is not an end-to-end Lean formalization of the original CAT(0) conjecture.

Reproduce with `LEAN_BIN` and `RECIPROCAL_ENERGY_DEPS` set to pinned Lean and an already built Mathlib dependency tree, as documented in build.sh. `bash build.sh`. Public clean-checkout CI not yet run.
