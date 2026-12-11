# Sharp sixteen-point bound for two regular pentagon cosets

**Theorem.** A finite planar set determining at most nine positive distances and containing two distinct regular pentagon cosets on a common circle has at most sixteen points. The bound is attained by a regular 15-gon together with its center.

The proof consists of the open-phase symbolic classification below and the separately replayed endpoint regular-decagon lemma. No hypothesis about rare-distance multiplicities, strict hull size, n=18, or n=19 is used. In particular this excludes the two-pentagon sector of a nineteen-point counterexample, not the other circle-ten sectors. This is an exact computational classical proof, not a Lean formalization.

Normalize the common circle to unit radius. Rotating one pentagon, swapping the two, and reflecting, their angular sets can be written

    {2πj/5:0≤j<5} and {α+2πj/5:0≤j<5}, 0<α≤π/5.

For 0<α<π/5, the core has exactly seven squared lengths: two internal pentagon chords and five distinct cross chords. Cross-chord coincidences occur only when α is a multiple of π/5; cross/internal coincidences require α a multiple of 2π/5. Thus the open phase has exactly seven old values. At α=π/5 the core is a regular decagon, dealt with separately.

An extra noncentral Q in a set with at most nine total distances has an equal-distance pair among its ten core distances. Therefore its radial line is a perpendicular bisector of a core pair. For same-pentagon pairs, these lines have angles jπ/5 or α+jπ/5 modulo π; cross-pair bisectors have angles α/2+jπ/5. All fifteen are distinct in the open phase. Simultaneous rotation by 2π/5 is a core isometry and is transitive on each five-line family. Reflection about α/2 swaps the two pentagons and swaps the two same-pentagon line families. It preserves the cross family. Consequently there are only TWO axis orbits, represented by angle 0 and angle α/2. This reduction changes Q by an actual isometry of the fixed core; it does not change α or the old palette.

Only two new lengths are allowed. Each has at most two incidences from a noncentral Q to the common circle. Hence at least six of Q's ten anchor incidences are old. A fixed projection onto a radial axis is attained by at most two distinct circle sites. Thus among these old anchors there are two with distinct projections. On a fixed radial axis, subtracting their two old squared-distance equations determines the radial parameter uniquely. Enumerating every core-anchor pair and every pair of seven old values therefore covers Q. Pairs whose projection difference vanishes at a special phase are omitted only for that branch; at least another pair always has nonzero difference. No division by a projection difference is asserted globally nonzero.

## Rational parameterization over Q(√5)

Use coordinates (x,y) with physical metric x²+s y², where

    c=(√5−1)/4, s=(5+√5)/8, E=1+s t².

Rotation through 72 degrees is (x,y)↦(cx−sy,x+cy). Work with the scaled core consisting of the five rotations of (E,0) and of (1−s t²,2t). Its circle has squared radius E². The open phase is

    0<t<(3√5−5)/5,

and the two representative radial directions are (1,0) and (1,t). Both have strictly positive norm for every real t. The second is the sum direction of one vertex from each pentagon: their sum is (2,2t), which never vanishes.

For an axis vector v, anchors A,B, and old squared values L,M, write

    denominator = 2⟨B−A,v⟩,
    numerator = L−M,
    Q = (numerator/denominator) v.

The first actual squared equation and the full ten-anchor new-palette constraint are then exact polynomial conditions over Q(√5)[t]. At most two new squared values is equivalent to requiring, for every three anchors i,j,k,

    P_i P_j P_k (d_i−d_j)(d_i−d_k)(d_j−d_k)=0,
    P_i=∏_{L old}(d_i−L).

This is a necessary and sufficient palette condition for the ten anchor distances: three mutually distinct non-old values are exactly its failures. A checker may remove only roots forcing old collisions/zero old lengths, a branch's zero denominator, Q on the original circle, or Q at the center; the latter two are the desired classified possibilities rather than exclusions of actual configurations.

## Four-anchor refinement (independently checked)

On the representative angle-zero axis, the five moving-pentagon projections are distinct: an equality would require 2α a multiple of 2π/5, outside the open phase. For Q other than the center, its five squared distances to that pentagon are therefore distinct. At most two are new, hence at least three are old; any four chosen moving-pentagon anchors retain at least two old values with different projections. Enumerate only the six pairs of moving anchors 5,6,7,8.

On the representative α/2 axis, the five fixed-pentagon projections are distinct: an equality would require α a multiple of 2π/5. Apply the same argument, using fixed anchors 0,1,2,3. Thus only twelve pairs and 12·7²=588 assignments are required. Equal old-value assignments simply yield the center.

## Terminal cardinality bound

The checker below proves that every extra site in the open phase is on the original circle or at O. Consequently every such nine-distance extension has at most sixteen total sites. If there were at least sixteen circle sites, choose sixteen including the entire original ten-site core. Their angular set S has |S−S|≤19. Kneser's inequality forces their difference stabilizer H to have order at least13, and more than one H-coset would imply |S−S|≥3|H|≥39. Hence they lie in one regular N-grid with 16≤N≤19. Such a grid cannot contain a complete regular pentagon, because that would require 5|N. Therefore there are at most fifteen circle sites, plus at most O. The bound sixteen is attained by R15 together with its center: choose two of its three complete pentagon cosets as the ten-site core. R15 has seven chord lengths and its radius adds at most one further length.


## Exact symbolic certificate

`verify.py` works in Q(√5)[t]. It generates both five-point orbits and all seven old squared lengths directly, verifying the radius and the distinct polynomial palette. It enumerates the six indicated anchor pairs for each axis and all 49 ordered old assignments. No search budget or geometric floating-point test occurs.

For each assignment it reduces the rational radial coordinate to n(t)/d(t). Let Q=(X/d,Y/d), with X=n v_x and Y=n v_y. The initial polynomial is the exact first-anchor squared equation. The second follows from the defining difference equation. A branch is already classified if its radius is identically zero or identically the original circle radius. Otherwise the routine removes from its initial polynomial all factors shared with:

* E, zero old lengths, and differences between different old lengths;
* the raw pair-projection denominator and the reduced coordinate denominator;
* the squared radius of Q (center) or that squared radius minus E² (original circle), each cleared of denominators.

The first two categories are impossible in the proved open phase; the last categories are the desired classified alternatives. Removal of repeated gcd factors preserves every as-yet-unclassified root.

To impose the full palette constraint, the routine uses the three-anchor product equations displayed above. It treats them as products of their individual old-distance factors and three pairwise-difference factors, avoiding high-degree expression growth. If the initial polynomial is nonzero, each product is reduced modulo the current gcd before the next gcd is taken. If the initial polynomial is identically zero, take the first nonidentically-zero product constraint: its zero set is the union of its nonconstant factor zero sets. Each factor is treated as a separate branch and subjected to all product constraints. Constraints with an identically zero factor are tautologies and are skipped. A branch with all constraints tautological would be explicitly reported as an unresolved generic extra; none occurs. Subsequent gcds cannot introduce roots from the previously removed exceptional factors.

The only cache removes identical rational Q, identical initial polynomial up to nonzero scalar, and identical raw denominator up to nonzero scalar. Those duplicates have precisely the same root conditions and covered factors. There are 27 such duplicates among 588 assignments.

The complete asserted counts are:

    2 axis representatives; 12 anchor pairs; 588 assignments;
    561 distinct equation branches;
    70 circle/center identities;
    53 branches excluded by the initial equation;
    438 branches processed by the full compatibility equations;
    0 unclassified off-circle residuals.

Thus every open-phase extra lies on the original circle or at its center, without needing an approximation to any real phase root. The endpoint α=π/5 is exactly R10 and is covered by the separate `n19-regular10` four-file packet, which bounds every nine-distance extension by fifteen points. That packet includes both split and nonsplit quadratic roots in finite-extension fields and does not assume injectivity for unfamiliar residues.

## Reproduction and dependencies

Files for the open phase: `theorem.md`, `verify.py`, `replay.txt`.

    python verify.py

SymPy is required. Optional `python-flint` substantially accelerates exact arithmetic; it does not change any tests. Replay was run with SymPy's flint ground arithmetic. All inputs are generated in the script. The completed result uses the classical Kneser sumset inequality only in the short terminal circle argument; it does not depend on an earlier n=19 circle classification or a rank-search frontier.

Endpoint dependency: `../n19-nine-regular10-1020/{theorem.md,verify.py,replay1021.txt,replay2081.txt}`. Both primes 1021 and 2081 independently give the same endpoint bound. The geometric two-axis/four-anchor reduction and endpoint proof were independently audited by a second worker; two independent fresh replays of the final open-phase checker also passed.
