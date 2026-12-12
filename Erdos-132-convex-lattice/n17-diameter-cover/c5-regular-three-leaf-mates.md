# Regular pentagon trunks: the three-leaf mate signatures

**Proposition.** No seventeen-point Erdős–Pach counterexample of maximum diameter degree at most three has a regular pentagon diameter trunk. Specifically, whenever the trunk has at most one axial leaf, its three-leaf witness configurations extend to at most ten points under an eight-distance palette. This packet combines with the [axial packet](c5-regular-axial-leaves.md) to cover the other cases.

By the cover bound a regular \(C_5\) trunk needs at least three leaves. Each is at a distinct anchor by subcubicity. At most one can be axial by the axial packet. Every off-axis pair is a dihedral mate by [the nonmate exclusion](c5-regular-nonmate-leaves.md). Thus choose any three leaves and use a common parameter \(t\) for their off-axis positions, taking \(0<t<\tan(\pi/20)<4/25\); their signs record the two possible directions of the common contact-circle angle. At site \(i\), the possible selected positions are the rotation of \(P(t)\) or its conjugate by \(2\pi i/5\), or, for at most one site, the fixed axial leaf \(-(\sqrt D-1)A_i\). Identify the twenty-two resulting signed three-site signatures under cyclic shifts and reflection (reflection reverses indices and flips the off-axis signs).

## Symbolic label palettes and finite phases

Work over \(\mathbb Q(\sin(\pi/5))[t]\). The coordinates of all eight references have denominator \(d=1+t^2\). All squared reference distances therefore have denominator \(d^2\), so compare numerators exactly. Across the 22 signatures, two have eight distinct polynomial labels (the all-same-sign signatures), six have nine, four have ten, and ten have eleven.

For a signature with at least nine formal labels, an actual at-most-eight-distance phase must make a pair from any nine chosen distinct expressions equal. Compute the rational norms of all their differences and isolate all real phase rows in \(0<t<4/25\). For each eight-label symbolic signature also add every pairwise coincidence of those eight expressions. This covers any phase there where the complete palette might collapse and no label slot should be presumed filled.

## Generic extension of the two eight-label signatures

Away from those coincidences, each of the two same-sign signatures has a complete palette of eight known squared labels. An extra point has three chosen labels at the first three pentagon anchors. These are noncollinear, so subtraction determines its coordinates uniquely as polynomial numerators over \(d^2\). Enumerate \(8^3\) assignments. Discard trajectories identically coinciding with a reference. Test its first squared norm exactly, together with a fourth-anchor known hit, by subtracting the fourth and first squared equations. For every proposed fourth label, the gcd of these two univariate equations locates the candidate finite phases, unless both equations vanish identically.

For an identity assignment, test all eight reference squared distances as rational functions. If one is not identically a palette label, it must equal one of the eight only at a root of the corresponding difference polynomial; add those phase candidates too. If all are identically admitted, record the distinct coordinate trajectory. There are only two such additional trajectories for each same-sign signature, so the generic phase with no pending candidate equation has at most two extra points. This test does not need to prove that both trajectories are physically realized together.

## Root bounds and fixed-phase caps

For every signature combine its spectrum-coincidence roots with any finite extension roots. Rational isolation of the field norms gives 177 phase rows across all 22 signatures. Precisely 22 are the exact radius-one boundary of the originating leaf; the checker certifies it by a rational polynomial gcd with the norm of the radius boundary polynomial, which has exactly the two signed roots \(\pm\tan(\pi/20)\) in \((-4/25,4/25)\). Outward integer intervals certify 100 further palette failures. All remaining phase rows have eight separated known support labels. Thus the whitelist of eight groups is complete even at the admissible finite phases; no incomplete palette was ignored.

For each of those 55 supports, solve all three-anchor assignments from its eight interval labels and require all eight reference distances to lie in the palette. Cluster overlapping reconstructed boxes; the interval checker certifies squared cluster diameter strictly less than the smallest positive squared-label lower bound, so each cluster represents at most one distinct extra point. Thirteen supports allow no extra point and forty-two allow at most two. Hence every signature admits at most ten points total, at generic or finite phases alike.

Together with the old-hit and axial reductions, this proves the proposition. In combination with the odd-trunk two-deficit classification, every five-cycle diameter trunk in a seventeen-point counterexample of maximum diameter degree at most three must have at least three turn deficits. The pentagon proof does not exclude nonregular five-cycle trunks.

**Replay.** `python c5-regular-three-leaf-mates.py | diff -u c5-regular-three-leaf-mates-replay.txt -`, Python 3 with SymPy 1.14. This exact replay uses positive isolating intervals and outward arithmetic; it takes several minutes.
