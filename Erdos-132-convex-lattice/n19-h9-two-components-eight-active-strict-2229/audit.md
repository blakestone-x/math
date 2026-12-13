# Internal audit: strict nonagon, eight active sites, two components (2229)

**PASS on the exact three files below.** I audited the earlier nine-active argument 2222 and did not author this extension. This is an internal mathematical and computational audit, not external peer review, formal verification, or a claim of originality.

## Analytic transfer and orbit coverage

I checked the public 2221 theorem, its separate mixed theorem, 2222 §2 and 1319. There are six diameter pairs, so every other length is rich in the hypothesized counterexample. The factor-two jumps, minimum lower bound and strict p lower bound hold. In the eight-active case the deletion count is at most one, so at most two original sibling adjacencies can charge active minima. The mixed bound pays at most three edges per unsupported vertex into the other layers, with the stated vertex-cover loss. For i≤3 this forces q≥1, including i=3, k=1, ε=2. Neither that deduction nor the common-minimum conclusion is imposed on the free i=4 charts.

All active disks retained by the pruning have positive arcs: at the auxiliary point toward the other retained mate, the squared distance to Z is 1+lRZ² and every other nonexceptional disk is strict by D(D−1)<1. Moving toward a strict midpoint enters the missing disk before reaching the midpoint. Ordered normals, unique gap contacts and the intermediate-mark exclusion therefore hold with T inactive. The seam junction is strictly inside the supporting triangle, so cannot be T.

I regenerated the diameter orbits from six-edge subsets on an octagon, initially fixing the inactive ninth strict vertex and then taking the nine-letter dihedral representative. This gives 82 orbits and 53 after retention. Rebuilding mark, center and nonvertex-double sets gives 195,570 masks and 264,552 with i. The 44 four-unsupported rows include 32 with six doubles and 12 with seven. Forty use a single actual seam and no minimum identification. In the other four, the displayed seven-transition frame and four disjoint diameters apply. If m<σ, there are at most two supported minimum paths. The pivot exclusions force 23,35,56 onto one and 01,07 onto the other. In cyclic order the route from 23 to 56 avoiding the other path takes exactly two steps via 35. Supports 2 and 6 form a diameter, contradicting the mixed theorem in case (a), which does not require m≥σ. Thus the common shift is justified in these four rows.

## Support words and breaks

A single at T's support is charged **in addition** to any nonvertex single needed there. When T is a double its gap is removed before selecting nonvertex doubles, and it is inserted once into the ordered list. Omitting unused retained letters cannot remove a selected transition because its two supports were already consecutive. A noncenter getting additional singles is a relaxation. The cap on each run uses distinct available mates; the assignment stage then enforces injectivity globally. Matched singles and occupied seam doubles obey the mixed support test, and ordinary doubles may remain unmatched. The break distances count unbroken steps, including across index zero. Against matched supports, marks and diameters the strict chain bounds give the thresholds L−1, L−2 and L−1, respectively. The two-step opposite-support test is applied only within its scale. The hinge test needs an actual doubly occupied marked hinge; no single occupied hinge is used for this implication.

I independently encoded all nonempty sets of cyclic breaks as bit positions, excluding short paths in either direction by bit intersection rather than iterating distance matrices. The separate matcher and active-minimum loop yielded the same 42,153 compact records, 313,258 words and 546,340 entries before the marked-hinge test. Canonicalizing active seeds separately reproduced **all 195 chart keys and each multiplicity**, totaling 143,926 records.

## Charts and arithmetic

* For the extra leg, with x the squared minimum, I recovered 2D sin t′=√x z from (p−x)²=x(4−z²). Adding or subtracting the unit-circle step gives exactly the two signs for PY². The projection of U relative to the midpoint of PY has squared length p²/(4 PY²), while V projects to the midpoint. Opposite heights would give UV²>1; the same-side difference is correctly rationalized. The two signs are covered without supposing the underlying chart realizable.
* In each four-point formula the signed projection difference uses x−y−u+v. The radicals add precisely for the crossing pair of chords in strict cyclic order. The radicand is symmetric in x,y, allowing the local swap. In the seam projection the z²/4 terms cancel between the midpoint distance and the squared height. All inserted low lengths have actual witnesses. The incomplete charts use only known edges; the six such charts with 18 or 22 known pairs account for 16 records.
* The interval floors and ceilings include both signs of numerator; positive denominators select the far endpoint for a nonnegative lower quotient and the near endpoint for a nonpositive lower quotient, with reversed choices for the upper bound. Squaring straddling intervals uses zero. Integer square root plus one unit is safe on top. I checked the endpoint slack in the initial p bounds, exact linear z scaling, intersection of duplicate seeds and retention of both closed halves in both dimensions. The free charts use only the universal minimum floor and the shift as a realized low length.
* The palette invariant uses the **largest** rank already witnessed. Before each forced increment, the new lower endpoint forces that largest rank above the current count. The fourfold envelope then persists. Clamping by the next upper endpoint is valid since all earlier upper endpoints are no larger. The implementation's skip when the next lower endpoint is already met is equivalent to that clamp. Unobserved intermediate labels are permitted.

The exact supplied verifier reproduced all 10,170 bytes of its replay. I also used an independent outward interval evaluator with 43 fractional bits, upper parameter bounds rounded up, a different completion cost and up to sixteen additional consistency checks, and rank increments computed by integer bit length. It closed all 195 charts, including both signs on 56 charts, in 251,159 box calls, maximum depth eleven, with no open box. This is a cross-check; the author's 241,587-call count belongs to the original 36-bit evaluator.

For the separate diagnostics, with assertions enabled:

    python3 -IB referee-census.py < replay.txt
    python3 -IB referee-charts.py < replay.txt

Their concatenated output is in referee.txt. Scope is exactly nineteen sites, nine strict hull vertices, nine distances, eight diameter endpoints, a forest with two nontrivial components and strict gap m<w. No connected case, other order or full conjecture is certified here.

SHA-256, UTF-8 including final LF:

- theorem.md: 5f16b8be8100b3f39161fe3f365085d0a1f9ea46e81575be86fc360294e93eb7
- verify.py: 03f85937ec0a061d766b6f9a02191e0fe353396487ad8580b1dd6503f062ebba
- replay.txt: ede1981f222d02054ed41c0feebef4b2d7264c5701a2ec142e432b1eac3de0c9
- Alphabetical concatenation: c45d900313030f6d58dee6230b0a71aa96846a5bbf402426c6f967e50ed43fa6
