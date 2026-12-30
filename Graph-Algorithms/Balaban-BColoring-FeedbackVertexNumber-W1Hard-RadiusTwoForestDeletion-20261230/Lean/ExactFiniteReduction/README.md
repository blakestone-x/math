# Formal proof of the radius-two forest b-coloring reduction

The actual finite graph used in the [feedback-vertex hardness paper](../../README.md) has eleven literal vertex categories, a named clique of size 2p+1, and a radius-two forest after that clique is deleted.

The full equivalence between exact unary bin packing and a proper b-coloring of this graph is proved in Lean, both for exactly K colors and at least K colors. The graph's connectedness, modulator cardinality, residual acyclicity, and radius-two component bound are also proved.

Main declarations:
- `BalabanForest.exact_packing_sound`
- `BalabanComplete.exact_packing_iff`
- `BalabanDegree.at_least_packing_iff`
- `BalabanTopology.no_residual_cycle_set`, `root_distance_two`, `actual_connected`

The external W[1]-hardness theorem for unary bin packing and polynomial-time reduction-size analysis remain prose.

## Reproduce

Use Lean 4.30.0-rc1 with the standard Mathlib checkout at `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Set MATHLIB_ROOT and optionally LEAN_BIN, then run `bash build.sh`. The fresh source/import replay covers 86 declarations and 172 matching reports. [Verification](VERIFICATION.md).
