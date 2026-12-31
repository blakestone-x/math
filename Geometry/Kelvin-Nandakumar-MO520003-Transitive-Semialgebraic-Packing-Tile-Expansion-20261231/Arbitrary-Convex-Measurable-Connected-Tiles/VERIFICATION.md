# Verification and scope

**Status:** two independent analytical reconstructions passed. The result is not formally verified in Lean and has not been externally refereed. No computational certificate is needed or claimed.

The checks independently covered:
- Full-dimensional convexity, transitive symmetry, periodicity, locally finite candidate sites and Borel lexicographic award sets.
- Continuous unique convex projections, first variation of the squared distance by envelope inequalities and the sign of the shrinking comparison.
- Distinct-projection ties: nonzero gradient of squared-distance difference.
- Common-projection ties: intersection lies in a separating affine hyperplane with strict centroid separation; projection invariant along normal lines; at most one second tie per line and Fubini nullity.
- Addition of original sites without positive-volume overlap.
- Propagation of the lexicographic winner along the projection segment, including equality in the triangle inequality and scaling of the derivative differences.
- Exact periodic volume identity and the lower bound for any bounded measurable tile, even if competing boundaries overlap on positive-volume sets.

Prior scope: the original question is MO520003 dated Dec26 2026. Hales–Kusner arXiv1602.07220v2 proved the optimum regular pentagon packing density, using the earlier double-lattice construction. The [parent manuscript](../README.md) proves compact regular-closed attainment in the semialgebraic case. Ordinary convex projection, separation and Fubini methods are classical. The new companion removes definability for the weaker measurable convention. Existing source searches found no exact earlier lexicographic arbitrary-body formulation, but external priority is provisional; the original question's latest answer status was not conclusively verified.

The theorem does not treat necessarily closed tiles for arbitrary convex input: taking closures can create uncontrolled overlaps, and no such step appears in the proof. It does not address the trimming question, a convex-only requirement, a perimeter minimum, arbitrary nontransitive input or unbounded tiles.
