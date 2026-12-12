# Eight of two rotated regular pentagons

**Theorem (computer-assisted).** Take two distinct regular pentagons on a circle whose union is not a regular decagon. If a set of at most eight distinct positive distances contains any eight of their ten vertices, every additional point lies on that circle or at its center. In particular this type of eight-point core cannot occur in a 17-point counterexample to Erdős–Pach #132. The regular-decagon case is separately covered by the regular single-coset branch.

## Core and old-distance palette

Normalize the circle to unit radius. Write w=exp(2πi/5), z=exp(iθ/2), 0<θ<π/5, and full vertices w^j,z²w^j, j=0,…,4. The endpoints represent the identical pair or the regular decagon. At least one pentagon has at least four anchors, so both its internal chords occur; each cross squared length is witnessed on five disjoint pairs in the whole ten-point union, so deleting any two vertices cannot remove a cross color. Throughout the open θ interval the seven squared colors (two internal and five cross) are distinct. A cross coincidence would require θ a multiple of π/5, and an internal-cross coincidence θ a multiple of 2π/5. Thus only one new squared length is allowed.

Use polynomial arithmetic over ℚ(w), scaling all old squares and projections by Z=z². The scaled old values are (2−w^j−w^(−j))Z for j=1,2, and 2Z−w^jz⁴−w^(−j) for j=0,…,4.

## On a pair bisector

Every pair bisector of the ten potential anchors has, up to rotations by powers of w, reversal of signed directions, and the reflection p↦z²·conjugate(p) that swaps the pentagons, direction 1 (within one pentagon) or z (cross pair). The full core has eight distinct projection levels on a within axis and five doubled levels on a cross axis. These counts hold throughout the open angle interval: equality of the corresponding cosines either comes from a symmetry within a pentagon or reflection exchanging the pentagons, or forces θ to be an endpoint. The scaling gives projections w^j z^(2+2a−k)+w^(−j)z^(2−2a+k), with a=0,1 and k=0,1.

For a nonzero signed radius r, different projection levels give different squared radii. Removing two vertices may lose at most two levels within and at most one cross (the cross levels are doubled); only one other level may bear a new value. Thus the full level list has at most three misses from the old palette within, or two cross. Among its first (misses+2) levels choose any two old squared assignments c₀↦d₀,c₁↦d₁. They give r=P/Q where P=d₀−d₁, Q=c₁−c₀. Either r²=1 and the point is on the circle, or enforce the first full squared radius equation, then require all but the permitted number of remaining levels to match:

    Z(Q²+P²)−PQc−dQ² = 0.

Take the root set of the first residual and impose each remaining old value by intersecting with the union of its seven residual root sets. This uses gcd and least common multiple of field polynomials. For k allowed misses, the new root set is the union of the k-miss old set intersected with matches at this level and the previous (k−1)-miss old set. If there is not yet an equation, the zero polynomial represents all parameters. The exact residual scan has no identically surviving nonunit case and, after removing powers of z and discarding factors on which r²=1, no remaining factors.

## Off all pair bisectors

All eight squared radii would be distinct, so at least seven would be old. At least one pentagon has four old matched anchors, among which three are consecutive cyclically. Move those three by the same symmetries to 1,w,w². Their known squared radii solve linearly for complex coordinate p=P/Q and its conjugate p̄=R/Q, by subtracting the first radius equation from the other two. If d_i are the scaled squared labels of the three vertices, the coefficients of p,p̄ in the two difference equations are A_i=Z(w^(−i)−1), B_i=Z(w^i−1), with right-hand sides d₀−d_i, for i=1,2. Their determinant is nonzero because three distinct circle points are noncollinear. Enforce the first radius equation:

    Z(Q²+PR−(P+R)Q)−d₀Q² = 0.

At each of the other seven original polygon positions, apply the exact old-color residual equations, allowing at most three misses (there must be at least four other old hits). For a position with scaled coordinate and conjugate w^j z^(2+2a), w^(−j)z^(2−2a), the scaled numerator after multiplication by Q² is Z(Q²+PR)−Q(Pw^(−j)z^(2−2a)+Rw^jz^(2+2a)). No nonunit identity or irreducible factor survives. Hence every noncentral attachment has unit norm.

Consequently, a set of size at least 17 would contain at least 16 concyclic points; the nine-concyclic theorem would make it the regular 17-gon. It cannot contain two vertices of one regular pentagon on the same circle because their angular difference has order five, not dividing 17.

**Replay:** `python verify_eight_two_pentagons.py` with SymPy 1.14. It tests both axis types and all 210 off-axis old triples using exact field-polynomial arithmetic, and reports that no nonunit factors survived. No norm or finite-fiber second phase is needed.
