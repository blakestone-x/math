# A ten-of-twelve regular grid has a sharp seventeen-site bound

**Theorem.** Any finite planar set with at most nine distinct positive distances containing ten vertices of a regular dodecagon has at most seventeen sites. There is a seventeen-site example. This handles the regular endpoint omitted from the open-phase ten-of-two-hexagons proof.

Normalize the dodecagon to unit radius. Rotate and reflect so the two omitted grid indices are 0 and m with 1≤m≤6. The ten anchors determine all six positive grid chords: any translate of the ten indices in the cyclic group of order twelve meets the ten-index set. Call these six squared lengths old. At most three new lengths are allowed.

Every additional point Q other than the center is on a pair-bisector radial axis, by the pigeonhole principle applied to the ten anchor incidences. It has at least four old incidences, since each new length occurs at most twice from a noncentral point to the circle. A fixed axis projection occurs at most twice among distinct grid sites. Thus two old anchors have different projections. With signed radius r on axis j and doubled anchor projections u_i,u_k, their assigned lengths a,b give r=(a−b)/(u_k−u_i); require also the first squared-distance equation 1+r²−r u_i=a. All coordinates obtained this way belong to Q(√2,√3). The center also enters this enumeration: its radius-one squared length is old to every anchor, and the equations give r=0. No circle membership or general position is required of other added sites.

## Modular filter with exact lifts

The checker enumerates all twelve axes, old-length assignments and distinct-projection anchor pairs for each of the six masks. It first specializes the cyclotomic coordinate formulas to F₁₀₀₉ using a primitive 24th root. Distinct doubled projections stay distinct, since equal sums of a root of unity with its inverse imply the root agrees up to inversion, and the order stays 24. Consequently all enumerated denominators are units, and zero and each of the six old values stay distinct. The modular first equation and palette filter are necessary: a true additional point has at least four old incidences, and its specialized list can contain at most three distinct values outside the six specialized old ones.

For every modular-passing assignment, the checker **reconstructs the original rational-algebraic coordinates**, checks their specialization agrees, and tests the exact first distance equation in Q(√2,√3). It groups these actual coordinate candidates by specialized Cartesian point and asserts that each group has size one. Even assignments reducing to marked vertices are considered; any such reconstructed point is verified to equal that vertex, not discarded by a residue assumption. Thus distinct genuine additional sites cannot collapse to the same residue. Actual new distance values need not themselves reduce injectively.

## Compatibility bound and sharpness

Make a graph on the surviving nonanchor residues, of size 39 or 41 depending on the mask. Connect two if their two anchor palettes together with their mutual squared distance use at most three distinct specialized nonold values. Every set of genuine additional sites induces a clique, because its global allowance is at most three new lengths. A standard exact recursive clique enumeration gives maximum clique size seven for each mask; supplying the whole new palette in the recursion also gives seven. Therefore at most seven points can be added.

For the omission mask {0,1}, the verifier finds seven actual points whose complete pairwise squared palette together with the ten anchors has size at most nine. It checks distinctness and all distances in Q(√2,√3), not modulo the prime. The exact coordinates are in replay.txt. That makes seventeen sharp.

Run 'python3 verify.py' with SymPy and compare replay.txt. The upper bound is an exact finite certificate; no floating-point distances, radius approximations, or probabilistic claims are used.
