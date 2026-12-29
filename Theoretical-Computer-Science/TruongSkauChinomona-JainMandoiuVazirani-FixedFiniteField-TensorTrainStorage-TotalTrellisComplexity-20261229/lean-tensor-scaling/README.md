# Lean supplement: exact tensor rank scaling

Ten declarations compiled and independently imported with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; 20 axiom reports standard or fewer. No admissions or added axioms.

For an arbitrary field, coordinate outer vectors have exactly the full coordinatewise span when the inner vectors span the inner space; full block rank equals inner dimension times original span rank. The single nonzero outer map is injective, zero columns contribute zero, and the half-block rank loss is at most one under a codimension-one inner spanning assumption. Literal finite unions of groups give the full scaling identity for every original subset. This formalizes the scaling premise used by the independently checked [half-block interleaving and rank-loss core](../lean/README.md).

The finite-field trace code construction, tensor storage/trellis identities and full complexity reductions remain audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled Mathlib and libraries at the commits specified by the script.
