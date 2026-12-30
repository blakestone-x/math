# Orponen splitting dimension: exact finite adaptive subtree and fractional-cover inequality

Pinned Lean 4.30.0-rc1 and Mathlib. This checks the actual finite branching-tree core of the homogeneous digit restriction splitting-dimension formula and the finite fractional-cover argument, not the continuum dimension theorem or full feasible region.

## Actual finite tree definitions
An indexed Tree bs has a common finite list bs of branching counts per depth, each node at first degree b has exactly Fin b child slots, recursively, and each terminal leaf has an arbitrary Boolean occupancy flag. This models arbitrary subsets of terminal cylinders, with no homogeneous/adaptive selection restriction; only the ambient tree is homogeneous by level. It includes degree zero as an empty path case. `active bs` counts levels with more than one permitted ambient child. `chosen` filters precisely occupied child subtrees; `splits` is the maximum child split count plus one only when there are at least two occupied child subtrees. `mass` is recursively the average of child masses, with occupied leaf mass one, unoccupied zero.

`split_tree_bound` proves
  mass(t) * 2^(active bs) ≤ 2^(splits t)
for all finite branch lists and all adaptive subtrees. The three cases are no ambient split, an ambient split with at most one chosen child, and an ambient split with multiple chosen children. Empty subtrees have mass and split count zero; the proof actually filters their zero mass. The estimate follows from exact finite sum counts and induction, with no stochastic or asymptotic assumptions.

The dependent type Path bs gives all full root-to-leaf paths as a product of Fin branch counts. A selection can be any Boolean predicate, or any Finset of full paths; Lean proves exact membership, existence of an occupied path iff occupied flag, the upper bound of every path's split count by splits(t), and actual attainment on an occupied path whenever the tree is occupied. Thus max splitting is not merely a proxy. Exact countLeaves equals the selected leaf count; |Path bs|=product of branch counts; mass equals selected count / full path count. `subset_mass_bound` is the actual mass inequality for every arbitrary subset of full paths, matching the finite prefix-cylinder measure estimate in the paper.

## Fractional covers at arbitrary finite depths
`pathAppendEquiv` gives the actual dependent equivalence between Path(bs++cs) and Path bs × Path cs, and cylinder maps a selected prefix set times the full suffix into full paths. `cylinder_ratio` and `cylinderAt_ratio` prove exact uniform cylinder proportions under arbitrary prefix/suffix decomposition and positive suffix path count.

`fractional_mass_bound` proves for an arbitrary finite probability space and finite family of nonnegative weighted cover indicators, summing to at least one at each point, that the total C-weighted cost is at least one whenever each set's mass is at most C times its cost. This is an actual finite-sum rearrangement. 
`finite_varying_depth_cover` proves the concrete mixed-depth result for arbitrary finite prefix cylinder families on one common full branching list, with each prefix/suffix decomposition and exact cover condition, arbitrary nonnegative coefficients a_i and positive scale factors s_i satisfying s_i≤C*2^(active prefix_i):
   1 ≤ C ∑_i a_i * (2^(splits of selected prefix subtree_i) / s_i).
The source application takes s_i=2^(s*n_i) and uses the uniform deficit bound b_T(n)≥s*n−C₀. The finite theorem proves the complete discrete cover inequality before passage to infinite path space; the countable integration/Borel enlargement and infinite liminf characterization remain prose.

## Exact full-tree digit count
`full_tree_splits` proves the full occupied tree's maximal split count equals active bs whenever all branch counts are positive. For arbitrary list of nonnegative grouped digit counts c_j and dimension d>0, `digit_full_splits` proves the literal branch sizes B_j=2^(d*c_j) give maximum split count equal to the number of positive c_j. The formula holds for every finite list and includes inactive groups. This is the exact finite origin of the occupied-group b_T(n) in the source proof.

## Scope
Infinite binary expansions/canonical dyadic cylinders, compactness, measure extension, countable fractional covers, fixed-T asymptotic threshold, the classical dimension formulae and full feasible-region digit construction are not formalized in this module. No claim of complete Lean verification of the continuum theorem. The finite adaptive subtree cannot be replaced by a homogeneous-subtree assumption; it is verified here directly.

## Reproduce
Set MATHLIB_ROOT, LEAN_BIN and optionally MATHLIB_DEPS to the exact pinned checkouts and executable. Run ./build.sh for fresh compiled module and separate importer. Exactly 31 source and 31 importer axiom reports are standard propext, Classical.choice, Quot.sound or fewer. No admissions, native_decide, or new axioms. Exact source local stdin compile clean EXIT 0; root independent replay required before release.
