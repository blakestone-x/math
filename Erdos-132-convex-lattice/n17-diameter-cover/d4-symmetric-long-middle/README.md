# Long-middle symmetric short arc: scarce-novelty exclusion and finite phase reduction

This treats only Erdős–Pach #132's seventeen-point ordinary regime with at most eight distances and diameter vertex-cover number at least four, in which a degree-four center has successive unit-neighbor angular gaps (a,b,a), 0<a<b, and δ=2a+b<π/3. It neither solves the two-contact one-novel case nor claims a full exclusion of this angular regime. The starting structure is the immutable 5230ba7a7ee6a10327b65ed1ae344f1d33e9ceab n17-diameter-cover degree-four structure and at-most-four-neighbor-chords packets. In particular, a true crossing PQ is forced by a three-edge matching after removing the center. True crossings have endpoints on opposite sides of the arc's extreme rays, with strictly increasing incidence labels from their respective near anchors. The only possible extreme contacts are at far slots.

## Theorem

In this chamber every true crossing endpoint reveals at least one novel length in its four incidences to the anchors. If the two endpoint lists together reveal just one distinct novel length, then **both extreme contacts must be present**. In particular, that crossing lies on the diameter 5-cycle O–A0–Q–P–A3–O. The assertion about the number revealed is local; two unused global palette slots must not be constrained by this result.

If both endpoints reveal all three distinct novel lengths, the crossing endpoints are reflected images in the central arc bisector. There can be at most one such crossing in the entire set, since two such diameter segments would be disjoint parallel segments, whereas disjoint diameter edges cross properly.

## 1. Analytic constraints in the exact label ledger

For angleified tags, write ell_t=2 sin(t/2), S_t=ell_t². In near-to-far order the offset arrays for both endpoints are (0,a,a+b,δ). The four old nonunit tags are A=a, B=b, C=a+b, D=δ in that order; unit is U=π/3. At most three other tags can occur.

For a fixed endpoint radius r<1 and its unsigned angular deviation ψ from an anchor, its angleified distance λ has positive derivative whose square is
    (dλ/dψ)² = 1 − 2E/(1+cos λ) − E²/sin² λ,  E=(1−r²)/2.
This follows by differentiating 2−2cos λ=1+r²−2r cos ψ. Thus λ contracts every angular gap strictly, and at a fixed label the inverse derivative is strictly decreasing in r. Consequently, for every two shared ordered labels, the span in the larger-radius list is strictly smaller, and the spans coincide at equal radii. Integration is over the actual continuous incidence curve between the shared endpoints; no assertion about unshared labels is needed.

An entirely old noncontact list is all four old labels and fails its last gap (D−C=a). In a contacting old-only list its last nonunit label must exceed U−a>δ−a=C, hence is D. Its preceding label must exceed D−b=2a. If this predecessor is C, its change from any preceding old label is at least a, illegal; if it is B>2a, the preceding tag is A and that change again exceeds a. Thus every endpoint needs novelty. The label enumerator in the companion verifier excludes no valid list by requiring it.

A contact offers two rotor inequalities. If Q contacts A0, put O=0, A0=1, A3=e^(iδ) and use complex coordinates. Since |Q−A0|=1, |Q|<1 and Im Q>0, write 1−Q=e^(−iβ) with 0<β<π/3. Let n be the angleified near label PA0. The edge QP=1 forces P−Q to be the clockwise rotation by n of A0−Q: the other choice gives Im P=Im Q(1−cos n)+(1−Re Q)sin n>0, impossible. Thus P−A0=−i ell_n e^(−i(n/2+β)).
* At any positive anchor offset s, if n+s≤δ then PA(s)>ell_s. Indeed, in the two-vector expansion from the rotor, the mixed term before factoring ell_n ell_s is Re(e^(−ih)(1−Q)), h=(n+s)/2. This is positive because arg Q>δ>=2h and <π/2, while |Q|<1; the old chord vector itself has length ell_s. Hence each slot t satisfies the strict disjunction t>s or n+s>δ, including novel t.
* At the far anchor there is a stronger unconditional conclusion: PA3>ell_δ. Here the mixed term is ell_n ell_δ cos(β+(n+δ)/2). Its cosine is strictly greater than −sin(n/2) because the positive angle is strictly less than π/2+n/2, itself <π. Thus PA3²−S_δ>(1−ell_δ)S_n>0. The reflected conclusions hold if P contacts A3.

## 2. Exact scarce-novelty reduction

Divide every label and offset by δ and write x=a/δ in (0,1/3). The old tags are x,1−2x,1−x,1, the offsets 0,x,1−x,1, and the unit label w>1. Introduce m=1,2,3 strictly ordered novel tags 0<n1<...<nm<w for the tags revealed in the union of the two lists. Permute distinct tags into four slots, placing unit only at the last slot of a contacting list. Each list contains at least one novel tag, and the union includes all m. Exchange the lists under reflection by a fixed lexicographic rule. Novelty's nonequality with an old tag not simultaneously present in its list can be relaxed: retaining such solutions only enlarges the necessary profiles. Test the two strict and the equal radius cases separately.

The verifier uses exact signed affine constraints and Fourier–Motzkin elimination over the reals. With all constraints oriented as positive or nonnegative, an upper/lower pair combines by positive multipliers and is strict if at least one member was strict. A variable with bounds on just one side can be dropped. A nonzero positive gcd normalizes each row; identical rows retain the stronger sense. This is exact existential projection, including lower-dimensional equality phases. The known-tag rotor is an initial filter; the full disjunction is tested by an exact finite branch at every slot. The cross-anchor triangle inequality also gives p_i+q_(3−i)>(24/25)w. In fact if the unnormalized angles sum to at most (24/25)(π/3), their two chord lengths sum to at most 4 sin(2π/25)<1 by concavity. For the strict numerical bound use π<22/7 and sin t≤t−t³/7 for 0≤t≤1, so sin(2π/25)<44/175−(44/175)^3/7<1/4.

At equal radii a tag common at the same offset forces the entire two angleified functions to coincide: invert the strictly increasing incidence function at that common value to obtain identical initial deviations. Thus unequal lists with such a tag cannot have equal radii. Identical lists force reflection about the arc bisector by the same argument (their shared spans first force equal radii). For any such reflected crossing center the diameter coordinates at P=0,Q=1. The axis is X=1/2 and the complementary horizontal differences are the old chord lengths, so
    S_(p3)−S_(p0)=ell_δ,     S_(p2)−S_(p1)=ell_b.
If p3 is old nonunit, or p2 is old ≤b, respectively, the proposed difference is at most S_δ<ell_δ or S_b<ell_b. The checker removes these identical rows.

After all the necessary filters the counts by contact number, counting radius cases separately, are:

| Distinct novel tags revealed | 0 contacts | 1 contact | 2 contacts |
|---:|---:|---:|---:|
| 1 | 1 | 0 | 6 |
| 2 | 32 | 24 | 26 |
| 3 | 671 | 513 | 126 |

The unique one-novel zero-contact row has both lists (a,b,a+b,n1), equal radii. The middle identity would require
    (S_(a+b)−S_b)/ell_b = 2 sin((δ−b)/4) sin((3b+δ)/4)/sin(b/2) = 1.
At fixed δ the displayed positive ratio strictly decreases for b>=δ/3: its logarithmic derivative is
    −cot((δ−b)/4)/4 − cot(b/2)/2 + 3 cot((3b+δ)/4)/4
    < [cot(b/2)−cot((δ−b)/4)]/4 ≤ 0.
The ratio at b=δ/3 is 2 sin(δ/2)<1. This eliminates that row and proves the scarce-novelty theorem. The six two-contact rows are not excluded here.

## 3. Both ends see all three: exact symmetry

If both lists show all three novel tags, each has one known tag, at slots i,j. If i<j, subtract the shared near-to-far offsets in the second list from the first for the three ordered novel tags. Up to that orientation, for pairs (0,1),(0,2),(0,3),(1,2),(1,3),(2,3), the three differences are respectively
    (a,0,0), (a,b,0), (a,b,a), (0,b,0), (0,b,a), (0,0,a).
No triple is constant or strictly monotone for b>a. But these are the only forms allowed by the common-span test (at an unequal radius every difference between successive offsets must have the same strict sign). Thus i=j. Now the common spans are equal, so radii agree; a common label at the same offset forces reflection as above. Every pair of reflected mates lies on a line perpendicular to the same reflection axis. Two disjoint diameter edges of this kind cannot cross, so at most one exists. The exact ledger independently leaves eleven all-three-at-both symmetric rows.

## 4. Complete two-phase crossing reconstruction; finite extension formulation

For each remaining label/radius row the support can be reconstructed by two angular phase variables a,b, with at most four explicit algebraic candidates. No novel angle is needed as an additional crossing phase.

* If an endpoint has >=2 known incidences (old or unit), choose any two distinct corresponding anchors in O-centered coordinates. Intersect their two prescribed circles, retaining both branches and the tangent case. There are at most two candidates because the centers differ. If the other endpoint also has two known incidences, do the same there. If it has only one, intersect its one known anchor circle with the unit circle centered at the first candidate endpoint. Their centers must differ in a true crossing; either explicitly exclude a coincident center or multiply the usual formulas by the nonzero length. This again gives at most two candidates. Every tentative candidate is tested for side, ranges, radii, unit edge, all old incidences, actual contact flags, and every repeated novel tag equality. Labels from distinct known tags and distinct novel tags must remain distinct.
* If neither endpoint has two known incidences, each necessarily has all three novel tags, so section 3 gives reflection. In diameter coordinates P=(0,0), Q=(1,0), the anchor at offset s has X_s=1/2+sin(s−δ/2), Y_s=Y_O+cos(s−δ/2), and O=(1/2,Y_O). The unique candidate height is determined by any known tag t at P's anchor s: Y_O=sqrt(S_t−X_s²)−cos(s−δ/2). The root is the positive-height branch because all anchors strictly lie on the opposite side of PQ from O. Then test the entire profile as above.
* For a fully revealed palette, each extra point has at most 8³ possible assignments of squared distances to P,Q,O. These references are noncollinear by the strict separating line; subtract the three squared equations to reconstruct at most one point per assignment, and then verify all seven reference incidences. A valid seventeen-point completion requires a 10-clique of compatible extra points in this finite candidate graph, with the diameter-cover condition checked on the completed set. If m<3, retain up to 3−m unrevealed squared palette levels as free positive scalar parameters distinct from the supported palette, rather than assuming they are absent or already visible. The same finite completion test applies for each such parameter value.

With tangent half-angle phases u=tan(a/2), v=tan(b/2) all of this geometry is algebraic. For instance 0<u<v, 3v²<1, and cos(2a+b)>1/2 (computed rationally from u,v) is exactly the angular domain: a,b are both in (0,π/3), hence 2a+b<π and the cosine threshold is unambiguous. Circle intersections use positive square roots and both signs where indicated. This is a rigorous universal finite phase/label reduction in the chamber, not a directional interval closure of all these profiles.

## Replay

Use the standalone BigInt JavaScript verifier and its exact receipt. It accepts optionally a single m in {1,2,3} on the command line. Both files are self-contained. The verifier asserts the unique unclosed zero-contact m=1 row before the analytic elimination, no one-contact m=1 row, and symmetry of all-three-at-both rows. Its checks require no ambient point-set search.
