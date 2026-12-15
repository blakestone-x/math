# Five common-minimum selectors, a smaller exceptional turn, and no cut

Let an original planar set of n=25 or 26 distinct sites have greatest and second-greatest distinct distances D>1 and one. A distance is rare if it occurs on at most n unordered pairs. Suppose the diameter graph consists of a single bare eight-vertex path P₀,…,P₇ and isolates. Assume there are no unit pairs of original diameter-isolates. Exactly five internal pivots are actually selected: an actual selector is an original diameter-isolate at unit distance from the two diameter mates of its pivot. Assume some actual selected displacement equals the original minimum m.

**Theorem.** If the unselected pivot has strictly smaller full turn than all five selected pivots, the original set has two different rare distances. This does not treat unit cuts, equality or a larger unselected turn, or retained paths with omitted original leaves.

## 1. One original exception and the active unit marks

Suppose a failure. By [3218][3218] all actual selecting displacements equal m and their actual mate spans agree, so the five selected full turns equal one value θ. Write ε<θ for the unselected full turn. There are exactly twelve original ranks and at least one original pin. By [3217][3217] and the original high-scale transfer of 3218, m>1/10. By the geometric scale of [3103, §1][3103], m<2/13 and D<1.143. The original positive full turns and ordinary wrap satisfy 5θ+ε+2ψ≤π for ψ=acos(1/D). In particular θ<.471: q=m<2(D−1)/√3 yields ρ=√(1−1/D)>.28, and 2ψ≥2√2ρ>2.828·.28.

Let e count original active unit pairs, J double-supported isolates, and i pins. The original no-cut unit ledger of [2946, §1][2946] is μ(1)=e+(n−8−i)+J, with J≤5+2=7. Thus e≥2+i≥3. By [2265, §§1–2][2265], available active unit slots are the five literal three-step switches and the two same-row wraps P₀P₆, P₁P₇. There is at least one marked switch. For two true successive turns a,b let

    F(a,b)²=D²[1−8 sin(a/2) sin(b/2) cos((a+b)/2)]

be their three-step squared length. This is symmetric and strictly decreasing in each turn on the true interval (0,π/3), by [2265, §3][2265]. Hence the switches touching the unselected pivot have length F(θ,ε)>F(θ,θ). They too are actual nondiameters and at most unit, so no switch not touching it is marked. We obtain F(θ,ε)=1 and every switch touching the exception is unit. By reversal we may take the exceptional pivot index j in {1,2,3}. It has one actual affected switch at j=1 and two at j=2,3.

## 2. Wrap comparison in the actual path

For a fixed θ,D, the ideal constant-turn coordinates are Q_k=(−1)^k R exp(ikθ), where R=D/(2cos(θ/2)). This ideal pattern is for comparing vectors only. The actual path, aligned with the ideal through the exceptional pivot P_j, is obtained by rotating the ideal tail after Q_j by δ=ε−θ about Q_j, since that is the only differing advance of the alternating diameter directions.

If j=1, there is one marked switch, so both wraps must be unit. Choose the frame in which the actual equal-turn core P₁,…,P₇ agrees with Q₁,…,Q₇. Since P₁P₇=1, its ideal other wrap Q₀Q₆ also equals one. For this fixed core, the ray P₀−P₁ has angle 3θ/2−ε, whereas P₆−P₁ has angle 7θ/2 and positive length factor 2R cos(5θ/2). The latter is positive since θ<.471. Their separation angle 2θ+ε lies in (0,π). For fixed core the length P₀P₆ is strictly increasing in ε by the cosine rule; at ε=θ it is the ideal unit wrap. Thus a unit actual P₀P₆ forces ε=θ, contrary to scope.

Now j∈{2,3}. Both wraps straddle the exceptional pivot. In the ideal pattern the angle from the earlier-end ray to the later-end ray, both viewed from Q_j, is π+3θ for the wrap whose endpoints have the parity of j, and 3θ for the other wrap. For instance the differences with endpoints on the same circular row as Q_j are given by the sine half-difference formula, with respective factors −i and +i; the opposite-row differences use the cosine half-sum formula and a common sign. The cosine half-angle factors are positive because the largest relevant index separation is five and θ<.471. Rotating the tail adds δ, so the two true angles are π+2θ+ε and 2θ+ε. Both remain on the same monotonic cosine branches as their ideal angles: 0<2θ+ε<3θ<π. The same-parity wrap therefore grows strictly beyond its ideal length, and the other shrinks strictly below its ideal length. The two ideal wraps have the same length. Since both true wraps are nondiameters and at least one must be unit (e≥3 and only two marked switches), only the grown same-parity wrap can be marked. The actual unit wrap is P₀P₆ at j=2 and P₁P₇ at j=3.

Thus e=3. The original unit inequality e+J≥9+i with i≥1 and J≤7 forces i=1,J=7. Both ordinary double-support sites genuinely occur. The active row order and unit-circle boundary geometry of [2265, §§1–2][2265] identify their support pairs as {P₀,P₇} and {P₆,P₁}, distinct from the same-row active wraps; see also [3222, §1][3222].

## 3. Exact one-parameter reconstruction

After reflection and reversal as above the grown wrap has endpoint radii 2R sin θ and 2R sin 2θ as seen from P_j, because their ideal index separations from j are two and four. Its angle about that pivot is π+2θ+ε. Set

    s=sin(θ/2),  x=cos(θ/2),  U=sin θ,  V=sin 2θ,  W=cos 2θ.

The grown unit wrap squared divided by D² is

    [U²+V²+2UV(W cos ε−V sin ε)]/x².

The marked three-step switch square divided by D² is

    1+4s²−4sx sin ε−4s² cos ε.

The second identity follows by expanding 8sin(θ/2)sin(ε/2)cos((θ+ε)/2). Since both measured chords are unit, equality becomes

    A cos ε+B sin ε=C,
    A=2UVW+U²,    B=2U(x²−V²),    C=x²(1+4s²)−U²−V².

This equation is the same for j=2 and j=3. In the true range A>0 because 0<2θ<π/2. Write H=A²+B² and L=√(H−C²). The two line-circle intersection candidates are

    (cos ε,sin ε)=((AC±BL)/H, (BC∓AL)/H).

Both signs are kept; it is unnecessary to infer which root belongs to a particular true shape. The original D² is the reciprocal of the marked three-step expression. The parameter box 0≤s≤1/4 contains the physical s since θ<.471. The two adjacent-turn choices, D², the original m and the original active coordinates are now computed by interval operations from this single parameter. The active path is generated from P₀=0,P₁=D on the real axis by the recurrence that multiplies each previous edge displacement by the negative rotation of the next full turn (θ except at j).

For each of the five genuinely selected pivots use the near unit-circle intersection formed by its two actual diameter mates. For midpoint T and quarter squared mate span d, that selector is T+(P−T)√(1−d)/√(D²−d), with displacement √(D²−d)−√(1−d). The common selected turn is θ, so d=D²s², and these displacements all equal the original m. The original unselected pivot's possible near site is not included. Both signs of the ordinary unit-circle intersections are tried for both actual ordinary supports.

## 4. Outward interval exclusion

The [checker](verify.py) visits the two remaining exceptional positions, both line-circle signs and four ordinary signs, making sixteen initial boards. It measures only the eight original actives and the seven actual isolates on its board. An actual original pair cannot be below m, above D, or above unit when it is a nondiameter. Thirteen pairwise disjoint measured squared-distance intervals would also contradict the original twelve ranks. Every split covers both closed children. All arithmetic uses outward rounding on grid 2^−44. An enclosing denominator whose lower endpoint is not positive retains the board rather than certifying rejection; an upper radicand below zero excludes only impossible assignments. The code's parameter limits, sign exclusions and strict geometry comparisons all preserve the true board.

All sixteen boards close in 349 intervals, at depth at most 15. Their recorded scale/branch, geometry and rank diagnostics are [276,80,242]. Run `python3 -IB verify.py | cmp - replay.txt` to reproduce the exact display. [Antecedents](antecedents.tsv) pin the public results used; this verifier does not repeat their interval charts.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3222]: https://github.com/blakestone-x/math/blob/3dbdbbaa704314958735c8ad4082d48f8119034d/Erdos-132-convex-lattice/connected-eight-two-bare-rosters-3222/theorem.md
