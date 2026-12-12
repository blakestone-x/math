# The last two fifteen-hull diameter trees without an isolated second chord

**Theorem (scoped).** A 17-point counterexample to the first Erdős–Pach #132 question cannot simultaneously have 15 strict hull vertices, one nontrivial diameter component which is a tree of ten edges, and no second-distance pair between two diameter-isolated points. Together with the [earlier isolated-chord exclusion](../joint-collisions-815/closure.md) this rules out the complete *fifteen-hull, one ten-edge diameter tree* case. It does not settle #132 or every 17-point case.

## Inputs and the final layouts

Normalize D=1; write d for the second largest length, K=1−d², and sigma for the minimum positive pair distance. The [seven-window reduction](../seven-window-827/seven-window-paths.md) leaves 24 relaxed full hull d masks: 16 on tree 0 and 8 on tree 5. verify-final-runs.cjs checks that each contains exactly 14 d pairs on hull vertices, forcing both nonextreme points to be rigid doubles with distinct source centers. It also verifies that one of the pairs (0,10),(3,7) is at d. By a full run we mean a simple unit-edge path with every three-edge endpoint chord equal to d.

The same finite check supplies the following overlapping full runs in **physical** hull coordinates; reversal of the whole unbypassed mask is allowed. The first listed run is the long run, the second the short one:
* Mask 0: (12,5,13,6,14,7,0); (5,12,4,11,3,10). Eight masks use this orientation; eight use the reflection i↦10−i mod15.
* Mask 5: (13,5,12,4,11,3,10); (13,5,14,6,0,7). All eight masks use these.

They cover all eleven active vertices and all ten unit edges. The shared unit edge is traversed oppositely in the first layout and identically in the second.

We use d>8/9 from the angle-aperture bound and sigma>2^-22. For clarity, the latter follows from the multiscale lemma: for ordered lengths L_1,...,L_8 the upper bounds on L_(k+1)/L_k at k=1,...,6 are 3,5,7,9,12,13. The same component argument at k=7 gives 16: if L_8>16L_7 each component of the graph on distances at most L_7 has at most 16 members (a connected set of 17 has diameter at most 16L_7 and would be a seven-distance set; the planar seven-distance maximum is 16 by [Amit and Claude, Theorem 1](https://hexagonmath.org/2610.00534v3)). Such components accommodate at most binom(16,2)=120 pairs, below 7·18. The product of the seven ratios is 2,358,720<2^22, so L_1≥1/2358720>2^-22. For the first six bounds and their dimension-specific finite-set inputs see the earlier multiscale proof. All squared distance intervals below are in D=1 units.

A rigid double Z belongs to a unit source P and two of its unit neighbors A,B. Its distance from P is δ=K/(h+g), where h²=1−l²/4, g²=d²−l²/4 and l=|AB|≤1. Since 3/2<h+g≤2, it obeys K/2≤δ<2K/3. In particular K>sigma.

## Local spectra and one variable for the long run

On each full run the successive positive hinge angles alternate x,y as proved previously; put p=x+y, z=2cos(p/2). For the long run, the monotone angular span is 3x+2y<π; for the short run it is 2p<π. Thus both p<π/2. With R,S the radii of the even and odd concentric rotating rings define the hinge chords a=2sin(x/2)=2R sin(p/2), b=2sin(y/2)=2S sin(p/2). Four-edge chords occur in both parities, at za and zb; both are <1. The radius bound max(R,S)≥1/(2cos(p/4)) implies sin p<cos(p/4), so p<2π/5 as p<π/2. In particular z>1, z²>2. The long six-edge side chord is E=(z²−1)a, strictly larger than za (since z>2cos(π/5)=(1+sqrt5)/2). Write t for the five-edge endpoint distance, present in either run, with its individual z. The common local identities are
[
 K=zab,qquad t²=1-(z²-1)K,qquad 4-z²=a²+b²+K.
]
The first two follow from the two-ring formulas (alternatively use trigonometric products for 1−d² and 1−t²). The last follows from 1=R²+S²+zRS and a=R sqrt(4−z²), b=S sqrt(4−z²).

Every positive old length in either run exceeds δ. Indeed K=zab≤min(a,b) since za,zb<1, while δ<K. Every other even side is larger than at least one hinge. And t²≥1−3K>1−3(1−64/81)>0.37; this exceeds δ² (δ<0.13). All side lengths (tree paths of lengths 2,4,6) are <d by the earlier checked full hull masks. Also t<d by z²>2. Altogether there are at most **five** distinct labels among all these nonunit sides and t values on both runs: three different lengths δ,d,1 have already been set aside.

The long run alone lists six such values a,b,za,zb,E,t. The even-ring sides a,za,E strictly increase, as do b,zb. Either the radii are equal, or some cross-side equality gives R/S=sin(ip/2)/sin(jp/2), i=1,2 and j=1,2,3 with i≠j, or t equals one of these five sides. These fifteen charts (one equal, four ordered ratios, five possible equalities with two radical sheets) exhaust all possibilities, without requiring equalities to be unique.

Set H=tan(p/4), in (0,1/3), because tan²(π/10)=1−2/sqrt5<1/9. Then z=2(1−H²)/(1+H²), s=sin(p/2)=2H/(1+H²). Write w=R/(R+S). The equal chart has w=1/2; the ordered ratio chart uses w=U_(i−1)/(U_(i−1)+U_(j−1)) in the earlier Chebyshev notation. For t coinciding with the k-th side on a ring let q be the ratio of that ring radius to the other. With C_j=2cos(jp/2), the equality is A q²−B q−1=0, A=1−C_(2k), B=C5. For any finite positive root its ring share q/(1+q) is
[
         2/(2-B\pm\sqrt{B^2+4A}).
]
This follows by solving the quadratic in 1/q, so it remains valid at A=0; a legitimate denominator is ≥2. For the odd ring use the complement of the share to obtain w. Finally 1=(R+S)²[1−(2−z)w(1−w)], so a,b equal 2s times w,1−w divided by the positive square root of this bracket.

## Why the short run has only finitely many choices at fixed long shape

Use c,e for its two hinge chords and μ for its z. The four short labels c,e,μc,μe, and the four long labels a,b,za,zb, form full orbits under the same involution w↦K/w, since K=zab=μce. They belong to the set of at most five labels. Every orbit has size two except the possible singleton sqrt(K). Within a run with unequal hinges, its two hinge orbits are distinct (ab=K would imply z=1, likewise ce=K would imply μ=1). Two unequal runs therefore cannot have disjoint orbit sets, which would require four orbits and at least seven labels. When the long run is equal and the short unequal, disjointness would involve three orbits and so requires the singleton: it must be a short hinge, since the long equal orbit {a,za} is nonsingleton. Therefore when the short run is unequal one of its two hinges belongs to {a,b,za,zb,sqrt(K)}. Both orders are tried. This conclusion does not assume the seven-point long run itself is noncocircular.

For selected c, put v=K/c (respectively zb,za,b,a,sqrt(K) for the five choices). From 4−μ²=c²+e²+K and e=v/μ, the two roots of T²−(4−c²−K)T+v²=0 are μ² and e². Since μ²>2 and e²≤1, take the larger root; then e=v/μ. If the short run is equal instead, K=μc² and 4−μ²=2c²+K, yielding (μ+2)(μ²−2μ+K)=0 and μ=1+d, c=e=sqrt(K/μ). This covers every real positive shape.

## Positions and exact rejection

Align the shared unit edge; the first step of each local run is (1,0). Given hinge chord a, its rotation has cosine 1−a²/2 and sine a sqrt(1−a²/4). Each successive unit step multiplies the preceding one by the negative hinge rotation, alternating the two chords. Reflection allows the long orientation to be fixed; both signs of the short orientation are tried. If the shared edge is reversed in the short run, send its local complex position B to 1−B; otherwise leave B unchanged. This supplies the eleven active sites with their correct names.

All nonunit active distances must be ≤d. At least one named cross leg (0,10) or (3,7) must overlap d. In each successive test, any mandatory squared-distance interval wholly below 2^-44 is impossible, as are nine pairwise disjoint mandatory squared-length intervals. The auxiliary interval [K²/4,4K²/9] contains the squared distance of a required double and may be included even before its source is chosen. For each candidate source P and pair A,B of its unit neighbors we reconstruct
[
 Z=P+rac{K}{h(h+g)}ig((A+B)/2-Pig)
]
by the rigid-double formula. This includes all real choices (even non-extreme neighbor pairs are allowed). Reject an individual candidate only if its necessary distances violate a test. Two distinct sources must survive jointly with both sets of distances to the active sites and their mutual distance. Geometrically duplicate interval descriptions only relax the feasibility tests; exact point deduplication is never used.

All looped parameters are covered by dyadic intervals scaled by 2^80; no width heuristic or real floating-point input is trusted. BigInt computes all endpoint sums, floor/ceiling product and reciprocal bounds, and exact integer square roots of scaled endpoints. Negative discriminant intervals are discarded only when wholly negative; otherwise retain the nonnegative root part. For the h,g roots one may clamp their squares below at 1/2 because h²≥3/4 and g²>64/81−1/4>1/2. The endpoint H=0 and a rational upper enclosure of 1/3 are included as an overcover. Nine disjoint intervals are certified by picking each earliest upper endpoint and skipping intervals whose lower endpoint does not exceed it. The gap-ratio bound is used only for the absolute minimum, not as a heuristic in this count. Start from 86 intervals on the 1/256 grid and bisect whenever any permitted chart, orientation and source pair survive. A depth-40 unresolved guard aborts rather than certifying an open box. The replay for all 30 topology/long-chart rows has zero unresolved, maximum visited depth 29. The final three columns are visited intervals, maximum depth, unresolved intervals.

Run node verify-final-runs.cjs, then node verify-two-run-geometry.cjs. Only configurations satisfying the fixed diameter-tree and hull hypotheses above are excluded; the remaining diameter graphs of the general problem require separate arguments.