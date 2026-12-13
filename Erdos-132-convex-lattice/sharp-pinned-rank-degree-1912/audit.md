# Independent review of the sharp pinned degree theorem

**PASS.** This review concerns only the count of distance-$d$ targets incident with some longer distance; it gives neither a full distance-rank multiplicity theorem nor a resolution of Erdős #132. This is an internal mathematical review, not external peer review or formal verification.

Exact source SHA-256:

* theorem.md 56774db1f5f8819e273083c2c0f78b3a0f5870483ec5a9472a6e637e91d29c27
* verify.py 665136ad3f9c8752704ed85c90dc5e6681c8f67045c3e647036888a4aeb663ea
* replay.txt 3a2aa051d6fadd49b630e1abc26fdb1fcf6369751847df6b092cbfe234b79ea2

The supplied verifier was run cold under isolated Python without bytecode caches. Output matched exactly: 100,000 examples, 100,000 odd grids, 131,050 subsets and four equality cases.

## Angular bounds

No witness can coincide with the pin. If a witness at a median target is within radius one of any listed target, its radial direction is strictly less than $90^\circ$ from that target's direction, including angle zero. Hence its antipode is strictly absent from the entire $90^\circ$ window, including both endpoints. The distance on at least one side of the median strictly increases; that side contains at least half the list including the median, even for an even list. When no such nearby target exists, the two-circle intersection argument applies to all listed targets instead. Thus the short-window estimate is valid even with arbitrary external witnesses. The closed semicircle argument then splits at $60^\circ$ with the threshold point on the short side and includes the antipode on the long side.

Rotations with boundary targets form a null set. For $m\ge3g+1$ the average forces a generic pair of windows with at least $2g+1$ retained. An empty one forces either a semicircle cover or two gap witnesses bounding both closed halves of the other window separately by $g$; overlap at the midpoint only strengthens the contradiction. The differences between the two nonempty windows are ordinary real numbers strictly between $60^\circ$ and $300^\circ$. Any increasing path in the rectangular array gives at least the retained count minus one such values. Each long distance yields at most two; thus $m\le3g+1$.

## Equality and the absence of extra sites

If $m=3g+1$, all inequalities at the chosen rotation are equalities. The differences exhaust both possible orientations of all long lengths; no diameter chord of the circle occurs. They are symmetric about $180^\circ$. If neither list is a singleton, comparison of paths around every elementary square forces the same consecutive increment in both lists. A singleton, or two spans at most $60^\circ$ (unequal because the retained count is odd), forces the total difference span below $120^\circ$. All long minor angles would exceed $120^\circ$. Two targets separated by more than that amount have disjoint closed $60^\circ$ caps covering the whole target list: three mutually larger angles cannot fit around a circle. Any cross-cap pair has separation greater than $60^\circ$ by applying the forbidden intermediate-angle condition first to the opposite cap center and then the triangle inequality. Cutting between caps and applying the real difference bound now yields $m-1=3g>2g$, impossible.

A window progression of span above $60^\circ$ therefore gives the first long positive multiple of the common step. Its presence in the centered even-length progression of all directed long angles makes $180^\circ$ a half-integral multiple of this step. The nearest directed angle below $180^\circ$ exceeds $120^\circ$, so the corresponding retained pair sees every other target at a long distance from at least one member. This puts the full target list in a common grid. That grid has odd order $M$; by contiguity of the directed progression the count is $(M-1)/2-\lfloor M/6\rfloor$. Of the three odd residues modulo six, only $M=6q+1$ admits $M\ge3g+1$, and then $g=2q$ and all vertices occur.

No further sites are possible in this even equality case. A nonzero extra radius $r$ supplies at least $3q>2q$ long vertex distances counted with repetition from the opposite open semicircle. A repeat places the point on a reflection axis through the pin. The farthest-distance comparison excludes $r>1$, and equality at $r=1$ forces the original ray through a vertex because the polygon is odd. For $0<r<1$, write $\theta=\pi/M$. The two nearest distinct offsets of vertices from the opposite ray are $0,2\theta$ or $\theta,3\theta$, both pairs entirely below $\pi/2$, even at $q=1$. The two corresponding long squared distances have gap $4r\sin^2\theta$ or $4r\sin(2\theta)\sin\theta$. Both gaps are strictly smaller than the minimum allowed $4\sin(2\theta)\sin\theta$: indeed $2\le 2j+1\le M-2$ for all adjacent long steps starting at $q+1\le j<3q$, with equality on the upper right. This certifies exclusion of extra sites, not merely rigidity of the target grid.

The regular examples have exactly the claimed ranks and degree for even and odd $g$, including $g=1$. No uniqueness for odd $g$ was needed.

## Supplement

Run python3 -IB independent.py with Python 3.10+. Unlike the supplied enumeration, this test admits abstract target subsets without requiring their witnesses to be in the subset. It uses the minimum possible $g$ allowed by the two elementary constraints (distinct long chords, maximum $90^\circ$ occupancy), which also tests larger admissible $g$ by monotonicity of the bound. Grid sizes 3 through 18 are checked up to choosing a target at the initial vertex: 262,140 lists, of which 421 may require external witnesses. The 98 boundary lists give 3,738 generic rotation tests and 68 rigid windows. A separate check verifies the signed gap-angle range through $q=2000$. These finite checks support but do not replace the proof.

Independent diagnostic SHA-256: 714b022f93c486e047862ca2801168fb3b29bdbda0e8dada7ecfd4bad14c08bc (source), b9cb4bb1158a042bbbbd7aed52ccf9014ee8ef53b517da6bbae08c93a941c621 (output).

Signed: discovery lane, independent mathematical review, 2026-12-13.
