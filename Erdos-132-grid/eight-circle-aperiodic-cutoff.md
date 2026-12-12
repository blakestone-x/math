# Eight-circle cores: only the aperiodic 17-difference case remains

**Theorem (computer-assisted, combining the cited earlier classifications).** If a 17-point counterexample to Erdős–Pach #132 contains eight points on a circle, that eight-point angular set A has |A−A|=17 with trivial stabilizer. In particular the eight points determine all eight distances, any nonzero angular translation changes their angular difference set, and no two of the eight are antipodal. It remains open whether the surviving aperiodic 17-difference case has any 17-point extensions.

The [prior eight-circle cutoff](eight-three-triangles.md) already handles every case in which the eight circle anchors have at most seven squared chord values. We exclude all remaining periodic difference sets and the 16-difference aperiodic branch as follows.

## 1. Aperiodic plus-one branch: three antipodal pairs with singleton endpoints

In the aperiodic 16-difference case the [critical-plus-one structure theorem and its finite checks](eight-angular-plus-one-structure.md) leave one continuous family: the quotient by the half-turn is a five-term angular progression with the three middle cosets full and each endpoint a singleton. This gives circle anchors

    A = {1} ∪ { ±t, ±t², ±t³ } ∪ {ε t⁴},    ε∈{−1,1},

where t=z² and the quotient step has order ord(z⁴)≥9. Multiplying t by −1 leaves the set unchanged, and conjugation is an isometry, so take arg z in (0,π/4). The endpoints of that angle interval are nonphysical for the assumed quotient order. The distinct eight old squared values are 4, the six values 2±(t^j+t^(−j)) for j=1,2,3, and 2−ε(t⁴+t^(−4)). These are distinct because the nine quotient difference classes are distinct and the ± endpoint differences are the only partial difference cosets. No new length may be used.

For an off-axis point, all eight radii to the anchors are distinct and old. In each full antipodal pair the sum of its two squared radii is 2(1+|q|²). The three pairs must therefore correspond to six distinct old labels grouped into equal-sum pairs. Enumerate all pairings of six of the eight labels, and take the gcds of pair-sum differences over ℚ(i)[z], with squared values scaled by Z=z⁸. Identically equal sums are possible only at sum 4 before scaling, which forces a point on the anchor circle. That same unit-norm sum removes its corresponding finite factors. Two remaining irreducible off-axis guard factors occur for each sign ε.

For an axial point the candidate directions are i^l z^k, l=0,1 with signed radius, where k is a sum of two quotient progression indices. The reversal p↦ε t⁴·conjugate(p) leaves the core invariant and reduces k to 0,…,4. The distinct scaled projection values are

    b·(i^(−l) z^(8+2a−k) + i^l z^(8−2a+k)),

where b∈{−1,1} is the sign of the specified anchor and a its progression index. There can be no further physical equality between distinct symbolic levels: it would force t^e=±1 with nonzero |e|≤8, contradicting the step order in the quotient. Therefore any two fixed distinct levels with old squared radii determine r=P/Q using their old-square and projection differences. Enforce the first full intercept equation and all further matches, using the exact norm/radius expressions and polynomial gcd/root-set unions from the earlier circular checks. All identity profiles were either discarded as unit norm or absent. Remove factors forcing r²=1 and powers of z (z≠0). Six and four nonconstant axial field factors remain for ε=−1 and ε=1, respectively.

Take rational norms by resultants with X²+1. The combined axis and off-axis families have five and four irreducible rational norm factors for the respective signs. A nonreal unit root must lie on an even-degree reciprocal factor (conjugation gives the same root's reciprocal). After rewriting such a factor as a polynomial in s=z+z⁻¹, exact Sturm counts in [7/5,2], containing the physical trace interval, rule out eligible roots, also discarding cyclotomic factors with quotient step order below nine. Thus there are zero eligible nonunit fibers for either sign. Any set containing the core and exactly eight on the original circle has no additional point other than the possible center.

## 2. Period-two plus-one branch: a square and two antipodal pairs

The [central-symmetry proof](central-symmetry-exclusion.md) treated the last periodic case inside its bounding disk. In fact its compact square-pin check works even allowing the diameter square to a point outside the anchor disk. Normalize the core as

    {1,i,−1,−i} ∪ {±z} ∪ {±η/z},     η∈{1,i},

with 0<arg z<π/4 and ord(z⁴)≥5. It already determines eight distances. Repeat the same two-antipodal-square-pair assignments and endpoint checks as in the central-symmetry proof, but include the scaled diameter Z·4 in the old palette, alongside the other seven values. For this full palette there are 36 unordered pairs with repetition and 1,296 pair-of-pairs choices per endpoint phase. The exact squared coordinate equations are unchanged; removing unit norm or excluded quotient-order factors and testing the other four radii yields zero remaining irreducible factors for either phase. Thus the center is again the only possible point off the anchor circle. This rules out ≥17 points in this branch even if the original S is not centrally symmetric.

## 3. Final angular classification for a counterexample

Let H stabilize D=A−A. If a counterexample admits eight circle anchors, we may assume that no ninth point of S lies on their circle by the [nine-concyclic theorem](nine-concyclic.md). Write d=|H| and c=|A+H|/d. Kneser gives cd≥8 and (2c−1)d≤|D|≤17. Apart from the [single-coset case](eight-periodic-single-coset.md) c=1, already handled, a nontrivial period leaves only (c,d)=(2,4),(2,5),(3,3),(4,2). The first three are respectively two squares, two pentagons with two omitted vertices, and three triangle cosets with one omitted vertex. Their angular color counts are at most seven, so they are covered by the prior cutoff. For (4,2) the four H-cosets are full. The quotient difference set is aperiodic, and has size seven or eight. Seven is already handled by the prior cutoff. For eight, the [critical-plus-one angular classification](eight-angular-plus-one-structure.md) of the four-point quotient gives the finite regular20/24 palettes (already excluded) or the square-plus-two-pairs branch of §2. Thus no nontrivial stabilizer is possible.

For trivial H, Kneser forces |D|≥15. Size 15 falls under the previous seven-old-distance cutoff; size 16 is precisely the aperiodic plus-one classification in §1 and its previously covered finite regular18/20 palettes. This leaves |D|=17 only. In a circle an odd symmetric difference set contains zero but does not contain the half-turn, since these are the only two fixed elements of negation. Hence any two anchors cannot be antipodal, and the sixteen nonzero differences form eight distinct sign pairs, corresponding to eight old squared chord values.

**Replay:** Run `python verify_eight_three_pairs_endpoints.py` and `python verify_eight_square_two_pairs_full.py` with SymPy 1.14. The first checks field-polynomial projection and absence of eligible nonunit roots; the second checks both full-palette square-pin cases. No floating-point tests or external inputs are used.
