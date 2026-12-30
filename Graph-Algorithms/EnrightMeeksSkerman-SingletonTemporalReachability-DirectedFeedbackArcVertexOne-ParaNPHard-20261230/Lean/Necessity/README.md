# Formal necessity of the directed feedback-arc reduction

The literal padded directed graph from the [temporal reachability proof](../../README.md) is represented with finite index types, variable and clause vertices, and dependent finite private sink sets. Its non-feedback arcs strictly increase a layer number, and an explicit directed three-cycle certifies that feedback is necessary. The graph is loopless and has no opposite pair.

The main Lean theorem establishes that any injective time assignment with at most K reachable vertices (even considering only paths of length at most two) gives a vertex cover of size at most h of the original instance. All target degrees, saturation counts, timing-forcing steps and cover extraction are checked.

This is the necessity direction of the reduction, not yet the canonical-order sufficiency direction or an encoding of NP-completeness.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` using Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
