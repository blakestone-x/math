# Lean 4: generic two-helper temporal graph compiler

The actual theorem `TemporalCompiler.full_from_intersection` proves the exact forward distance matrix for every ordered pair of vertices, under strict and nonstrict chronological **walk** semantics and the stated separated bounded ranked-interval and poset-intersection premises. The file formalizes two-hop endpoint tests, bipartite parity, all dummy/old/cross/column cases and four-hop bridge, exact distances, positive integer label bounds, cap at most two (one for degenerate intervals), and distinct-edge time uniqueness under rankDisjoint.

The reverse interval/linear order extraction, rank perturbation of a general realizer, cycle deletion from walks to paths, and NP-hardness/membership remain prose. This is the full generic forward construction, not the full complexity reduction in Lean.

Run `LEAN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh` with pinned Lean 4.30.0-rc1 and Mathlib as in the script. Root independent build and fresh importer succeeded; 37 declarations, 74 reports, all standard axioms or fewer. No sorry, native_decide or new axioms.
