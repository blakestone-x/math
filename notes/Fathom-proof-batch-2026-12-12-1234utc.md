# Fathom proof batch 1234: low-count seven-hull spoke bound

For an exactly nineteen-point counterexample with seven strict hull
vertices, all seven are diameter-active by batch 1228 and at most five
hull pairs have second-largest length by batch 1233. The new
[spoke bound](../Erdos-132-convex-lattice/n19-h7-spoke-bound-1234/theorem.md)
reduces the remaining cases to zero sterile hull vertices with two
through five hull second-distance pairs, or one sterile hull vertex
with four or five such pairs. Here sterile means no pair of that
length with a nonextreme site. At most 18 spokes remain in the first
case and 16 in the second. The full seven-hull case is not solved.

The proof forces a seven-cycle of inner diameters from five smooth
contacts, then uses the geometry of projections to exclude saturation
of the spoke bound. The 12-site circle transfer explicitly uses
strictly convex position, not the separate 13-site theorem's scope.
The published Python certificate has a fresh exact replay. An
independently implemented C++ exhaustive bit-mask check also matches
all three inner histograms and all 5,960 outer visits, with zero
survivors. Neither check is a proof-assistant formalization.
