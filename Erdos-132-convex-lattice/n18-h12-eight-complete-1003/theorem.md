# Eighteen points, eight distances, and twelve strict hull vertices are impossible

**Theorem.** An eighteen-point Erdős–Pach #132 counterexample with exactly eight distances cannot have twelve strict hull vertices. No seventeen-point diameter-forest or cocircularity premise is used.

The [eighteen-point cover theorem](../n18-diameter-cover/eight-distances-cover4-994/theorem.md) forces at least five diameter edges, and Hopf–Pannwitz bounds their number by twelve because all diameter endpoints are strict hull vertices. The seven smaller lengths each occur at least nineteen times. On the twelve-vertex hull use the same size-generic cap, incidence/crossing, ear/wedge, ordered-product, trapezoid and SSS rules as in the [independently replayed fifteen-hull proof](../n18-h15-eight-complete-996/theorem.md), now with 66 chord variables. For each diameter graph the conservative ear/wedge bound C applies to each of the six nonextremes, so at least 19−6C second-distance edges lie on the hull; no nonextreme–nonextreme pair has that length. All forests and cyclic diagrams satisfying the necessary conditions are considered. Circle pruning remains switched off.

The independent Python census checks each orbit of diameter types against the JavaScript generator. The exact ledger is **2,014 admissible diameter types, 629,852 full markings, and 2,293,422 grouped visits**. All 273 residual rows exhaust their ten rank chambers without a cutoff in 132,054 retry visits. There are 486 fully assigned words counted distinctly within each row. The word checker merges circles of isosceles trapezoids whenever they share three hull sites. This proves full cocircularity for 473 words; the other 13 use a nine-cycle of diameter edges and are treated separately below. No circle assumption was used to discard any search branch.

## Fully cocircular words

Normalize the circle to unit radius and let S be the twelve angles modulo one turn. Then |S−S|≤17. For the stabilizer H of S−S, [Kneser's addition theorem](https://doi.org/10.1007/BF01174162) gives |S−S|≥2|S+H|−|H|≥24−|H|, so |H|≥7. If S touches at least two H-cosets, the stronger inequality gives |S−S|≥3|H|≥21, a contradiction. Hence S lies in one coset and S−S=H, which represents a regular polygon of order 12 to 17.

The modular saturation checker covers all 296 dihedral omission patterns (1, 1, 7, 19, 72 and 196 respectively). Every selected twelve-site subset realizes all polygon chord lengths; this is also checked directly. With b=8−floor(N/2) new lengths allowed in polygon order N, take 2(b+1)+1 fixed anchors. Either at least three distances from an additional point to the anchors are old, or at least three share one new value. The latter point is the circle center. The former gives three equations with old squared distances; subtracting the first from the other two gives a square linear system.

As in the [thirteen-hull check](../n18-h13-eight-complete-999/theorem.md), reduce the circular coordinates (w^j,w^(−j)) using a primitive root of the same order in the displayed prime field. Check the nonzero anchor determinant, distinct old squared values, and the separation of zero from those values. The reduction therefore retains every old-distance solution. If a candidate reduces to an existing or omitted vertex, the old triple identifies that same actual vertex by injectivity of the old-distance reductions and uniqueness of the linear solution. The center is either attained by the equal-new test or distinguished as above if its radius is already old (as for N=12). The only extensions are omitted vertices, with the center allowed when b>0. Even including all of these, there are fewer than 18 sites.

## Thirteen exceptional nine-cycle words

All 13 words have the same diameter cycle on the convex-order sites (0,1,2,4,5,6,8,9,10); its edges join sites four steps apart in this list. In each word all pair ranks are invariant under the permutations R(i)=i+4 and σ(i)=2−i modulo twelve. These permutations of a realizable full distance matrix would be actual isometries (three noncollinear hull sites determine one), with R an orientation-preserving rotation of order three and σ a reflection.

**Four nonagon words.** In three of the words (retry row 75 for nine diameters) and one other (retry row 77), all nine diameter vertices lie on one circle. On a circle the two possible steps for an equal chord are opposite. A directed simple cycle cannot reverse its step because it would immediately revisit the preceding vertex. Therefore the nine sites form a regular nonagon. Normalize its radius to one. Site 3 lies on the perpendicular bisector of consecutive nonagon sites 2 and 4 and outside their chord, since it lies strictly between them in cyclic hull order. Its radius is thus s>cos(π/9), on the ray halfway between their angular positions. Nonagon site 9 is opposite that ray. In the three row-75 words the distance |3−9| has the same rank as the nonagon three-step chord |0−4|=√3, but |3−9|=1+s>√3. In row 77, the distance |3−1| equals the smallest nonagon chord |0−1|=2 sin(π/9). The angle between the radial directions of sites 3 and 1 is 60 degrees, so |3−1|≥√3/2, whereas 2 sin(π/9)<2π/9<√3/2. This rules out all four.

**Nine even-circle words.** In the remaining words (row 76), sites 0,2,4,6,8,10 lie on a circle. Its center is fixed by R and σ. It lies in the interior of the full hull because it lies strictly inside a triangle formed by a three-site rotation orbit. Normalize the even-circle radius to one, choose the positive horizontal axis through site 1, and write sites 0 and 2 as (c,−t) and (c,t), where c=cos a,t=sin a and 0<a<π/3. The two sites bound the reflection wedge containing site 1; site 3 is between sites 2 and 4, on the reflected axis of angle π/3. R advances by 2π/3 in cyclic order. Put r=|1|, s=|3|, z=√3, so that
site 1 is (r,0), site 7 is (−s,0), site 5 is (−r/2,zr/2), and site 9 is (−r/2,−zr/2). The convex exterior-side conditions on the chords 0–2 and 2–4 give r>cos a and s>cos(π/3−a). All nine words have |1−7|=|0−4|=z, so r+s=z.

For seven of the nine, all the adjacent even-circle chords are equal, so the six sites form a regular hexagon. This forces a=π/6 and r+s>2 cos(π/6)=z, impossible. The two remaining words have alternating adjacent ranks. Their equalities |1−3|=|0−2|, |0−7|=|1−5| and |0−9|=|3−7| give the final three polynomials below:
 
    z²−3 = 0
    c²+t²−1 = 0
    r+s−z = 0
    r²+s²−rs−4t² = 0
    1+s²+2sc−3r² = 0
    1+r²+rc−zrt−3s² = 0

The standalone rational checker derives the constant 1 in their ideal in 19 S-polynomial steps, with 20 stored basis rows. Each intermediate is an explicit linear combination of monomial multiples of preceding polynomials, so this is a contradiction independently of any completeness claim for the reduction algorithm. No numerical reconstruction or floating-point geometric decision is used.

## Replay

Run `python3 verify.py` for the full pure search, exhaustive retries, independent input crosswalk and geometric terminal checks. Use `--accelerated` to build and run the C++17 hot loops. The terminal checks can be reproduced directly from the frozen receipts with `python3 word-proof.py`, `python3 saturation.py`, and `python3 exceptional-ideal.py`. This closes the twelve-hull eight-distance case, not smaller hulls or the full eighteen-point theorem.
