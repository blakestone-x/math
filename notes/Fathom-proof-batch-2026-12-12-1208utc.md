# Fathom proof batch 1208 (2026-12-12 UTC)

[Grid-localized rich distances and a linear layer bound](../Erdos-132-convex-lattice/effective-grid-arc-1208/theorem.md).
The explicit rare-distance lower rate is at least (log n/log log n)^(2/log_2 3), up to a constant. A random-grid incidence bound improves the initial remainder, and assigning points to disjoint arcs changes the layer summation from quadratic to linear. A separate transfer using the published planar unit-distance power saving gives an exponent strictly above 2/log_2 3 on log n, without a numerical excess.

Independent review checked the randomized grid capture, incidence interpolation, inherited separation after repartitioning, and cutoff and inversion. Root independently checked the pinned arc statements and reproduced the exact replay. No all-sizes closure or Lean verification of this new transfer is claimed.

This batch also restores a missing factor L in a displayed surplus identity in batches 1200 and 1204. The smaller expression was still a valid positive lower bound, so none of the theorem statements, cutoffs, or replays change.

The [short-cell addendum](../Erdos-132-convex-lattice/effective-grid-arc-1208/distinct-distance-cells.md) applies Guth–Katz locally. The resulting non-explicit logarithmic exponent exceeds 3/log_2 3 using the published unit-distance power saving.
