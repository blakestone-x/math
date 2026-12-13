# Fathom proof batch 2224

The [proof](../Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md) gives two rare distances for every configuration whose diameter endpoints are a regular odd polygon with one vertex deleted, with arbitrary other sites. At the actual second chord rank, if the second and third are rich, the fourth exists and occurs at most n−1 times. If the actual second distance is larger, the second or minimum is rare. The fourth-rank branch is necessary in examples for every odd H≥7. This does not prove rarity for nonregular paths or the full conjecture.

## Independent audit

# Independent internal mathematical audit: regular diameter paths (2224)

**Verdict: PASS on the exact files below.** This is an internal nonauthor audit by the rank-matching referee; it is not formal verification or external peer review.

```
8589db36becf2553cf59bd8b573c1503b01610ce6de4412774f87a3304f0e9a6  replay.txt
17d6ea726ac6d72c74a175f70abcb6f4a31565c538e832e42ad2e544ac5d7085  theorem.md
b29266dbc484e904edaf613f19062307a65ec7d4d3edde85f50311d77ac7b71b  verify.py
```
SHA-256 of the raw file contents concatenated in this order: 233e077a612cf920b1a9ac92631a63a023454d996b69514972598fcd8fb2e22a.

## Independent reconstruction

* In the higher-second-rank branch the half-period has exactly one simultaneous step. Substituting the defect from 1867 (1)–(2) with e=0 gives first N≤n+j+p+3q−t−A and then N≤n+q−t−u. Richness forces q=1 and j+p=A−2. These are genuine outer doubles: an M-pair with both ends inactive exposes both ends strictly, so neither can occur in the nonvertex j count. Deleting an extra of M-degree zero would keep both top ranks intact and still leave at least two extras, contradicting the same upper bound after deletion. Thus full support in **the sense of 2106** holds; it need not mean an outer support for every extra. Of H−3 or more doubles at most two can avoid a common diameter pivot. The remaining seam, D/M<5/4 and the absence of sibling leaves permit Theorem 1, case 1 of 2106. This yields the minimum, not an additional third/fourth-rank assertion in this branch.
* At M=L, the common-disk diameter bound is valid even for extras outside the outer convex hull: one active radius-L circle alone cannot attain a local farthest endpoint at distance <L from the other endpoint. Doubles therefore control the diameter, and only one can be long-gap. I reconstructed (1)–(2), including the H=7 guard, via f_c(r)=f_K(W)=L², 1−r=8c(1−c²)/(1+r+2c), B²−E²=(1−r)²(1+r), and (K−cos 4a)/(c−C)=2c−1/(2c). The core-radius bound uses derivative >1 on [1,L] with the correct inequality direction.
* For a single aimed along the exceptional gap, the two angular tests cross only at β=a and are strictly monotone in opposite directions (a+β≤3a<π/2). Thus both sides of the crossing are included and, for B<d<G, at most four outer-single pairs survive. The limiting ordinary doubles have opposite directions ±3a, not the direction-zero exception. They and the shared double Y give the short-arc endpoint test: a B-disk intersects a radius-L circle in at most a short arc, since B<L. Applying the test first from each endpoint and then from each arc point handles both arcs simultaneously. Only the radius-r site of direction zero can support the exceptional extra-extra d pairs. The origin exception for circle counts is excluded by d≥B>1.
* When both ranks are rich, d=B and the integer inequality 2k≥H+2−2y gives k>H/2 since H is odd. The farthest-offset cycle then forces E. The stronger gap 2r−W−Q>4rK(1−c)/(W+r+2K)>2r(1−cos(a/2)) excludes core-extra pairs at every possible F in [E,B). The count k+2i+2y≤n−1 follows, without presuming F=E. In the sharpness family deleting one outer site loses two outer L pairs, two outer-middle L pairs and two outer-middle B pairs. The inner exclusions preserve both B partners per selected inner site. The stated range 2≤s≤H−4 and μ(E)=H follow, including H=7.
* I reproduced the supplied checker output (rational guards, polynomial identities and 10,706 offset-count cases). As informal stress checks, separate 80-digit evaluations of the strict length guards and long-arc monotonicity passed on 255 odd H values, including 7 and 10^10+1, with 10,455 angular samples. These finite evaluations are not substitutions for the all-H proof.

The conclusion is for the prescribed regular polygon with one deleted endpoint and arbitrary diameter isolates. Neither arbitrary path geometry nor the unrestricted conjecture is asserted.

