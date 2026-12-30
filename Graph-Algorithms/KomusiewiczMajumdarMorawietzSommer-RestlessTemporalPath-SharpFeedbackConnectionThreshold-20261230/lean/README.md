# Lean verification: Restless Temporal Path sharp threshold, lower construction core

This package verifies finite mathematical components of the accompanying NP-hardness proof at feedback connection number at most two, following Komusiewicz–Majumdar–Morawietz–Sommer arXiv:2612.39701v1. The full temporal footprint construction, complexity of the reduction, retrieval of the minimum feedback set, and NP-completeness inference remain prose. The exact checked scope is:

## Boolean rectangular grid CSP

The grid consists of literal indices i : Fin n and j : Fin m. Each cell's state is the Boolean triple (a,p,q), with q=p OR hit(i,j,a), top p=0 and bottom q=1. Horizontal adjacency enforces equality of a; vertical adjacency enforces the earlier q equals the later p. The arbitrary Boolean hit function models whether the variable choice satisfies at least one of its literals in that clause.

- `domain_card_le_four` proves that each actual cell domain finset has cardinality ≤4 by injection into its two freely chosen Boolean entries.
- `adjacent_row_constant` derives full row agreement from adjacent equality; it is not assumed as an extra constraint.
- `grid_csp_iff_sat` proves full equivalence between existence of valid grid entries and existence of a satisfying Boolean assignment. It reconstructs the OR-prefix invariant in every column, derives the original satisfying assignment, and constructs the reverse direction via the actual finite prefix satisfaction predicate. No SAT hardness theorem is encoded.

## Actual diagonal phases and shared collision keys

Cells are natural-coordinate pairs, and a lower-neighbor edge increments exactly one coordinate. Level is the coordinate sum and phase is level mod 3. The theorem derives consecutive levels/phases and proves that a switch in cyclic forward phase order along an unordered grid edge necessarily raises actual level by exactly one.

A collision token has two adjacent cells and one value for each. It is valid precisely when that pair is forbidden. `collision_compatibility_iff` proves that every chosen pair is compatible iff no valid collision is simultaneously used by its two associated phase choices, with the actual used predicate and token incidence.

The exact source lexicographic key comparison (lower level, lower row, upper row, lower value, upper value) is encoded. Strict asymmetry and transitivity are proved, and `lower_cell_key_order` and `upper_cell_key_order` prove the noncrossing key-order property on both sides of adjacent diagonal layers. The latter uses the actual neighbor-row inequalities; it is not an assumed ordering. Given within-branch sorted sublists, `lower_phase_collision_order` and `upper_phase_collision_order` prove that concatenating the actual chronologically ordered cell blocks preserves the strict common key ordering. The actual opposite traversal of two shared endpoints in two such lists is ruled out by `pair_order_no_return`.

## Actual phase-tagged macro-walk obstruction

A macro-arc has a phase p : Fin 3, source vertex and destination vertex. The literal Walk predicate requires endpoint alignment and actual adjacency in the appropriate phase. The proof derives the decomposition of any nondecreasing-phase list of macro-arcs into its three filtered phase blocks, verifies exact walk concatenation and derives nonempty directed reachability in each nonempty block.

`chronological_macrocycle_excluded` proves that no nonempty phase-chronological closed walk exists under explicit local certificates:
- each within-phase arc strictly increases that phase's rank;
- each within-phase arc is nondecreasing in that phase's actual level;
- any shared incident vertex at a cyclic forward switch has target level equal to source level plus one;
- both phases use the same pair key and any nonempty directed path between shared collision endpoints strictly increases it.

The theorem derives path monotonicity, endpoint incidence and all one-, two- and three-phase cases on the actual graph relation. The two-phase contradiction is strict opposite key inequalities. The three-phase contradiction is the three +1 switch increments plus nonnegative within-phase changes. The source construction supplies these graph-level certificates by its branch structure and collision ordering (the grid arithmetic and flattened key ordering above are checked). The physical construction of all macro-arcs from the full grid is not encoded as a graph constructor in this module.

The proof additionally checks the reverse-macro-arc chronological-seam obstruction: a strictly decreasing time list of length at least three cannot be divided into two nondecreasing portions. It also checks the strict collision-window guard which forbids crossing phase boundaries at shared collision vertices with Delta=1.

These are substantive finite mathematical cores of the hardness construction. The private micro-vertex realization, degree and edge count of that expanded footprint, all possible temporal traversals of the expanded graph, the NP-hardness reduction and the full sharp complexity dichotomy are prose. No claim that the entire temporal path problem is Lean-formalized.

## Reproduce

Pinned Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and exact dependency manifest. After standard pinned dependency/cache preparation:

```bash
MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

This compiles Full.lean into a fresh build directory and independently imports it through Check.lean. Exact 38 source/importer reports are compared, with no warnings/errors and no nonstandard axioms permitted. The exact standalone source compilation passed cleanly; independent module/importer replay is performed before release.
