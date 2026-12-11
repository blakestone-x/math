# Ordered-length identity and diameter-side split (necessary reductions only)

## Scope and dependencies

Assume the nineteen-point, exactly-nine-distance counterexample branch with six strict hull vertices and exactly one hull-hull pair at the second-largest distance d. Write D>d for the largest two distances. Use the n19 union-cover bound, the local nonextreme d-degree-two theorem (batch1030), and the [six-positive-contact-arcs lemma](../n19-nine-h6-cyclic-spokes-1031/README.md) from batch 1031, commit d7021f4474c8997f2935514f8189eebb13d95035. In particular all six hull sites are diameter-active, all six junctions of K=intersection of their closed radius-d disks are actual nonextreme sites, and each of the six arcs is positive and shorter than pi. These conclusions are dependencies, not new claims proved here. We also use the standard planar diameter fact that disjoint diameter segments cross in their relative interiors.

Index hull vertices u_0,...,u_5 cyclically, and let p_i be the junction between the arcs centered at u_i and u_{i+1}; indices are modulo six. All p_i are distinct. Set

    a_i=|p_{i-1}-p_i|,    l_i=|u_i-u_{i+1}|.

All a_i belong to the seven lower distance ranks and satisfy 0<a_i<d. This is because both endpoints are nonextreme, so their distance is neither D nor d. The l_i are hull-side lengths.

## Exact ordered-length identity

With arcsin taking values in [-pi/2,pi/2],

    sum_i arcsin(a_i/(2d)) + sum_i arcsin(l_i/(2d)) = pi.

Proof. Let theta_i be the positive angle traversed along the circular arc centered at u_i. Its angle is less than pi by the contact-arc lemma, so the chord formula gives theta_i=2 arcsin(a_i/(2d)). At p_i the two outward unit normals are (p_i-u_i)/d and (p_i-u_{i+1})/d. Their difference has length l_i/d. Consequently the boundary's corner turn is delta_i=2 arcsin(l_i/(2d)). The interior of K is nonempty, hence l_i<2d and the corner turn is strictly between zero and pi. Total turning of the positively oriented convex boundary is sum theta_i+sum delta_i=2pi. Divide by two.

Thus a hypothetical realization must satisfy an exact twelve-term relation drawn from its nine-length palette. At most one l_i equals d, since there is exactly one d-pair in the entire hull. At most two l_i equal D, and if there are two their sides are adjacent: disjoint hull sides cannot cross, whereas disjoint diameter segments must cross. Three pairwise incident edges cannot occur in a six-cycle, proving the bound two.

## Diameter-side structural split

If a hull side AB has length D, every diameter edge meets A or B. Otherwise that diameter segment is disjoint from AB and would have to cross the hull side, impossible for a segment joining hull vertices. Since every one of the six hull vertices is diameter-active, each of the other four vertices is joined by a diameter to A or B (possibly both).

At most one of these four vertices is joined to both. Indeed, the two circles of radius D about A and B have their two intersections in opposite open half-planes of line AB; the other four strict hull vertices all lie in the same open half-plane. There are no other diameter edges. Hence m_D is exactly five or six. With five edges the diameter graph is a spanning double-star with central edge AB (allowing one side of the double-star to have no leaves). With six edges it is the triangle on A,B and their unique common diameter neighbor, with each of the remaining three vertices attached to exactly one of A,B.

If two hull sides AB and BC both have length D, every diameter edge must meet both sides. Any diameter edge not incident to B must therefore be AC. Each of the other three hull vertices must be joined to B, because it is diameter-active. The graph is consequently K_{1,5}, centered at B, optionally with the extra edge AC. This is a necessary structural split, not a claim that either graph is realizable with the required distance multiplicities.

## What remains open

Neither the exact identity nor the diameter-side split eliminates the e_h=1 sector. The strict-convex thirteen-point seven-distance core remains unclassified here. No n17 degree-five exclusion or n18 diameter-forest hypothesis is imported, and no finite search is claimed complete. These are analytic necessary reductions, not a solution of the h=6 branch or of the full problem.
