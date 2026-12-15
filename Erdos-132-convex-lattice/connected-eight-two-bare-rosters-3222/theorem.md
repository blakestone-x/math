# Two bare common-minimum eight-path rosters with two selectors

Let an original planar set of n=25 or 26 distinct sites have largest and second-largest distinct distances D>1 and one. Call a distance rare if it occurs on at most n unordered pairs. Suppose the original diameter graph is a single bare eight-vertex path P₀,…,P₇ apart from isolates. A selector is an original diameter-isolate unit from the two diameter mates of a retained internal pivot. Suppose there are exactly two actual selected pivots, and an actual selector's displacement from its pivot equals the original minimum distance m.

**Theorem.** The set has two distinct rare distances in either case:

1. All five literal three-step chords P_j P_(j+3), j=0,…,4, are unit.
2. Four of those five chords are unit, and the missing unit chord is one of the two terminal three-step chords (P₀P₃ or P₄P₇).

Interior missing switches, suppressed leaves, and other retained-eight cases are not asserted here.

## 1. Original scope, active slots, and the actual ordinary sites

Suppose one of these two configurations is a failure. The public [3218, §§0–1][3218] transfer supplies exactly twelve original distances, all selecting displacements equal to m, and the common selected span. It also gives 1/m<10.8. The literal local [3217][3217] cover closes the entire interval [10,10.8] for these same twelve-rank original selected eight-paths. Thus m>1/10. The geometric estimate [3103, §1][3103] gives m<2/13 and D<1.143. The public [3220][3220] theorem gives no cut and exactly one pin (a diameter-isolate without a unit partner).

By [2265, §§1–2][2265], before its separate minimum-gap premise, the bare active polygon order is (P₀,P₂,P₄,P₆,P₁,P₃,P₅,P₇), up to reflection. In the lifted half-period the first oriented diameter is P₀→P₁ and the last P₆→P₇. The next copy reverses the first to P₁→P₀. Thus the two ordinary *gaps* join P₆ to P₁ and P₇ to P₀, while the corresponding exchanged *active unit legs*, the wraps, join P₆ to P₀ and P₇ to P₁. The unit-disk boundary arcs in 2265 §2 are positive, in active center order, and have no triple support. The only possible ordinary two-support sites therefore have support pairs {P₆,P₁} and {P₇,P₀}, distinct from the internal selected junctions.

Let e count active unit edges and J count original isolates having two active unit supports. The original no-cut count of [2946, §1][2946] is μ(1)=e+(n−9)+J. Since the unit is rich in a failure, e+J≥10, with e≤7 and J≤4. If e=7, all five literal switches and both wraps are unit. The even rotating-row calculation of [2265, §3][2265] then gives a regular 9-gon with one vertex removed as the active set; the theorem of [2224][2224] rules out failure with arbitrary original additional isolates. Consequently e=6 and J=4. Both ordinary junctions are actual original sites, and the marked active roster is either five switches plus one wrap, or four switches plus both wraps.

## 2. Equal turns, rotating rows, and opposite phase

Write E_j=(−1)^j(P_(j+1)−P_j). The positive turns between successive alternating diameter directions have total less than π since a positive ordinary wrap separates the last from the reversed first. Each turn is less than π/3. On adjacent turns α,β the squared three-step chord is

    D²−8D² sin(α/2) sin(β/2) cos((α+β)/2).

The subtracted term increases strictly in either argument on this range (for instance, the derivative in α has the positive factor cos(α+β/2)), as in 2265 §3. Thus a consecutive sequence of unit switches makes its internal turns alternate. If two successive turns in the alternating word are α,β, put x=(α+β)/2. Consecutive eligible path displacements two places apart differ by rotation through 2x. The direct rotation mapping the first row point to the one two places later therefore advances all path indices by two where defined. The even and odd local rows have positive constant radii, and one may put the initial local row point on the positive real ray. Equidistance of the second local point from the first and third puts it on the bisector line in direction x, with either sign.

In both rosters below x<π/3. The positive sign is impossible: the first and third local diameter edges would lie in sectors [0,x] and [2x,3x]. Those sectors meet only at the origin, and neither chord contains the origin since its positive-radius endpoint rays are less than π apart. But original disjoint diameter edges must cross properly. Hence the row phases have opposite signs. This uses two actual disjoint diameter edges of the given path or core, not an added regularity assumption.

## 3. All five switches and one unit wrap

There are six alternating full turns, so 6x<π. After reversing the path if needed, the larger radius R belongs to the odd row, and the smaller r to the even row (the wrap lengths 2r sin(3x), 2R sin(3x) are unequal). Put h=cos x, s=sin x, g=sin3x, a=cos3x and y=r/R. The points are

    P_j=r e^(ijx) for j even;    P_j=−R e^(ijx) for j odd.

The sole unit wrap is on the larger row; it gives R=1/(2g). The unit three-step chord gives y²+2ay+1=4g², so (y+a)²=3g². Since 0<3x<π/2, the root y=√3·g−a is forced. On this interval √3 sin(3x)−cos(3x) increases strictly, equaling zero at 3x=π/6 and one at 3x=π/3. Thus 0<y<1 gives π/18<x<π/9.

An unselected internal pivot with turn at least the common selected turn has no mixed minimum, by the cone argument of [3220, §1][3220]. If the selected turn is the smaller alternating value then all three pivots of larger turn are blocked; if the two turn values agree then all four unselected pivots are blocked. In either event there are at most five mixed minima by [2809][2809], and no active-active minimum by [2787 A][2787] (the only two bare true leaves have different mates). The supported hull has n−9 vertices. The minimum supported-supported chords are hull sides and the pin has at most three supported minimum neighbors by [2249, §2][2249], using D+2m<√3. The minimum count would then be at most (n−9)+3+5=n−1. A failure therefore selects the larger turn.

The larger mate spans are between odd-row sites, so the selected pivot pair is chosen from P₂,P₄,P₆. Their common span is ℓ=2R sin x. At each even selected j the two mate centers lie at −R e^(i(j±1)x), so the near unit-circle intersection is Y_j=z e^(ijx) with z=√(1−R²s²)−Rh. In fact r+Rh=√(D²−ℓ²/4), and the near-intersection equation gives m=r−z. The far sign is too far from the pivot to be an isolate ([2265, §2][2265]).

The [one-wrap checker](verify-one-wrap.py) uses the resulting one parameter h, with g=(4h²−1)s and a=h(4h²−3). Its domain [939/1000,985/1000] contains the real h: the increasing cubic T₃(h)=4h³−3h at these endpoints has values 494744076/10⁹<1/2 and 867686500/10⁹>√3/2 (the latter follows by squaring positive quantities). It covers the three actual selector-pair possibilities and both signs of each ordinary unit intersection.

## 4. Terminal missing switch and two unit wraps

Reverse the path to take P₀P₃ as the missing unit switch. The seven-site core Q₀,…,Q₆=P₁,…,P₇ has all four literal unit switches. Its five internal turns alternate, and the first four cost 4x<π, so 0<x<π/4. Orient the core with the first-row radius R on Q₀,Q₂,Q₄,Q₆ and with the opposite row of radius r. By §2 the coordinates are Q_j=R e^(ijx) for j even and Q_j=−r e^(ijx) for j odd. The known unit wrap P₁P₇ gives R=1/(2g), where g=sin3x>0. The unit three-step chord gives the same quadratic (y+a)²=3g² for y=r/R. Here the negative root −a−√3g remains impossible for 0<3x<3π/4. If a≥0 this is immediate; otherwise g>|a|. Thus y=√3g−a>0, which forces x>π/18. There is no upper bound y<1 used in this case. The checker domain [707/1000,985/1000] for h covers the real h, as cos(π/4)>707/1000 and cos(π/18)<985/1000 by the preceding cubic comparison.

The actual D is the core edge length P₁P₂. The actual P₀ is one of the two intersections of a radius-D circle at P₁ and a unit circle at P₆, the other marked wrap. For v=P₆−P₁ and A=||v||²>0, the two candidates are P₁+t v±k Jv (Jv is a right angle rotation of v), with t=(D²−1+A)/(2A) and k=√(D²/A−t²). Both possibilities are retained until an interval test rules them out.

For a selected pivot U with two actual mates L,R, put T=(L+R)/2 and d=||L−R||²/4. The near selector is T+(U−T)√(1−d)/√(D²−d), with displacement √(D²−d)−√(1−d). The far point fails the unit bound from U. The two actual selecting displacements are both m, so the [terminal checker](verify-terminal.py) intersects their outward intervals. It enumerates all fifteen unordered pairs of distinct pivots in positions 1,…,6, both P₀ signs, and both signs at each actual ordinary support pair {P₀,P₇}, {P₆,P₁}. It uses only nondiameter upper bounds at P₀'s nonneighbor positions; in particular it need not test the missing switch's strict inequality.

## 5. Exact interval exclusion and replay

In both cases the measured sites are twelve actual distinct original sites: eight path vertices, two selected isolates and both ordinary isolates. The arithmetic grid has spacing 2^−44; multiplication and division take outward interval endpoints, square roots use integer floors with an added upper unit, and zero denominator lower bounds postpone rather than certify a rejection. Starting parameter boxes and both children are closed, with the split point covered on both sides. If an actual geometry lies in a box, each measured squared-distance interval contains its actual value. Every such distance is at least m and at most D, the four added isolates are at most unit from all other sites, and no original pair can have length strictly between one and D. A board can also be rejected when at least thirteen of its measured squared-distance intervals are strictly disjoint, certifying at least thirteen realized lengths, contrary to §1. All signs examined are a conservative superset; a surviving sign would not imply feasibility.

Both exact scans report no open board. The one-wrap checker visits 121 boxes to depth 8; its per-board geometry and rank rejection diagnostics are 48 and 102. The terminal checker visits 373 boxes to depth 13; its three per-board diagnostics (displacement/scale, geometry, rank) are 1935, 1341, and 1121. Early box or sign rejections outside these diagnostic counters are also rigorous interval tests; these aggregate counters are not a substitute for following every branch.

Run:

```sh
{ python3 -IB verify-one-wrap.py; python3 -IB verify-terminal.py; } | cmp - replay.txt
```

Exact public input pins are in [antecedents.tsv](antecedents.tsv). This replay does not rerun a public high-band chart.

[2224]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3220]: https://github.com/blakestone-x/math/blob/9f5776ae28e5958ea1cfb1b77ecad9bb90661a41/Erdos-132-convex-lattice/connected-eight-common-minimum-one-pin-two-selectors-3220/theorem.md
