# Three equal-smaller rosters on a bare four-selector eight-path

Let an original planar set of n=25 or 26 distinct sites have greatest and second-greatest distinct distances D>1 and one. A distance is rare if it occurs on at most n unordered pairs. Suppose the original diameter graph consists of one bare eight-vertex path P₀,…,P₇ apart from isolates. Suppose there are four actually selected internal pivots and one selecting displacement equals the original minimum m; a selector is an original diameter-isolate unit from its two actual diameter mates. In a failure to have two rare distances the selected full turns agree, by [3218][3218]; denote their common value by θ.

**Theorem.** No such failure with two equal strictly smaller unselected turns p<θ can have any of these three rosters:
1. There is an original cut, there is exactly one original pin, and both exceptional pivots are interior and nonadjacent (their indices lie in {2,3,4,5} and differ by at least two).
2. There is no cut, and the smaller turns occur at (1,3) or (1,5) up to reversal.
3. There is no cut, the smaller turns occur at (2,5), and both genuine same-row active wraps are unit.

A cut is a unit pair of original diameter-isolates, and a pin is an original diameter-isolate without an actual unit partner. Equal-smaller configurations not in this list, unequal comparisons and original omitted leaves are not asserted here.

## 1. Original scale and switch marks

In a failure [3218][3218] gives exactly twelve original realized lengths, every actual displacement equal to m, and at least one pin. Its scale transfer with [3217][3217] gives m>1/10. The physical selected-eight bounds of [3103, §1][3103] give D<1.143, m<2/13 and positive actual turns below π/3. All the position pairs in the theorem are nonadjacent. Their literal three-step switches have turn pairs θ,p or θ,θ. The strict original three-step formula from [2265, §3][2265] is

    F(a,b)²=D²[1−8 sin(a/2) sin(b/2) cos((a+b)/2)].

Thus F(θ,p)>F(θ,θ), and both are true nondiameters. The original unit ledgers of [2946, §1][2946] force some marked switch: without a cut the active unit count e is at least 9+i−J≥4, where i≥1 is the number of pins and J≤6 counts actual double supports, and at most two marks are active wraps. With a cut the only active slots are switches at the unoccupied within-component turns, and e=5−k_A≥1+g+i≥3, since the active-defect count k_A is at most the total missing-slot count k and g+i+k≤j_E≤4 with g≥1 cut components. Hence every θ–p switch is unit and every θ–θ switch is strictly below one.

## 2. An occupied wrap with one pin forces two missing minimum sides

Use Roster 1. Let ρ=√(1−1/D), γ=acos((3−D²)/(2D)). At the sole occupied original ordinary wrap, the local real-cut insertion of [3226, §2][3226], before its separate nonminimum substitution, gives angular cost at least 2γ≥4ρ(1+ρ²/6). Three disjoint original adjacent Ptolemy pairs contribute at least 6ρ. Thus D<256/231<1.109, because 10ρ+(2/3)ρ³≤π and its value at ρ=5/16 exceeds 22/7. Also m<1/8, since a true selector satisfies m<2(D−1)/√3.

The true full turns have sum 4θ+2p, and an adjacent original θ,p pair has product at least ρ². Let ℓ=2D sin(θ/2) be a genuine selected span and c₀=√(1−ℓ²/4). From D²=1+m²+2mc₀ we get D−1≥mc₀. The following rational bounds sharpen θ:
* From m>.1 and m<2(D−1)/√3, we have ρ>.28. At θ=.42, the lower budget 4θ+2(.28)²/θ+4(.28)(1+(.28)²/6) exceeds 22/7 and increases for larger θ. Thus θ<.42.
* Then ℓ<1.109·.42, c₀>.972, D−1>.0972 and ρ>.297. At θ=.363 the analogous budget with .297 exceeds 22/7, so θ<.363.
* Now c₀>.979, D−1>.0979 and ρ>.2985. At θ=.36 the analogous budget exceeds 22/7, so θ<.36.

Write β=2asin(m/2) and η=asin(m sin(θ/2)). The true unit switch equation gives

    8D² sin(θ/2) sin(p/2) cos((θ+p)/2)=m(2c₀+m).

Since (θ+p)/2≥ρ>.2985 and c₀>.979, we have cos((θ+p)/2)<.956 and hence sin(p/2)>1.215m by D<1.109 and sin(θ/2)<.18. On the other side, θ>p and cos((θ+p)/2)>.935, D>1.0979 and m>.1 give

    sin²(p/2)/m² < 21/[8·1.0979²·.935],    sin(p/2)<1.53m.

The elementary arcsine derivative bounds with m<.125 give β<1.003m, η<.181m, and p<2·1.017·1.53m. Also η>.148m by θ≥ρ>.2985, while p≥2sin(p/2)>2.43m and β≥m. Therefore

    2β < p−2η < 3β.                                      (1)

The companion [guard checker](verify-guards.py) verifies the strict rational comparisons and Taylor bounds used in these estimates.

At either exceptional interior pivot P_j, its two original path neighbors are selected because the exceptional pair is nonadjacent. Their two actual selectors both lie on the unit circle centered at P_j. Relative to the original D rays from P_j to its first and second neighbors, their directions are rotated inward by η. For the first neighbor X, take u toward P_j from X. The near selector bisector from X is in direction e^(−iθ/2)u, since the original alternating diameter directions advance positively. Viewed from P_j its selector is therefore −u(D−m e^(−iθ/2)). The parentheses have positive real part and positive imaginary part m sin(θ/2), with modulus one, so its offset from the ray P_jX is +η. The second neighbor's offset is −η by the reversed local order. Their short joining unit-circle arc thus has angle p−2η.

To count actual hull sides, intersect the unit disks about **all** original sites, and call this convex body K. Both selector endpoints are in K. Every other defining disk cuts a short arc of the unit circle at P_j containing those endpoints, so their whole minor arc is in the boundary of K. Each supported isolate is on the boundary and strictly exposed by a unit disk about an actual partner, which may itself be an isolate. The supported convex hull order therefore follows the boundary order of K. In particular the supported chain on this arc has each intervening site on that very circle. If all its sides were minimum, their common arc angle β would make its total angle an integer multiple of β, contradicting (1). This gives at least one missing minimum side on each of the two original p-pivot arcs. They are different sides: two distinct original unit-circle centers have at most two common points, whose mutual distance is at least √(4−D²)>1, impossible for two actual isolates. These boundary and distinct-charge facts are the original unit-circle argument of [2942, §3][2942], used only in this local form.

All supported minimum chords are hull sides and the only pin has at most three supported minimum contacts by [2249, §2][2249], since D+2m<√3. For N=n−9 supported isolates there are therefore at most N−2 supported minimum sides. Original active-active minima would have to be true siblings by [2787 A][2787], impossible in the bare path; there are at most eight mixed minima by [2809][2809]. Hence μ(m)≤N−2+3+8=n. The original diameter is already rare. This proves Roster 1 without a geometric chart.

## 3. Terminal plus same-parity interior exception without a cut

Use Roster 2. There are three θ–p marks, so e≥4 requires a unit wrap. Let E_j=(−1)^j(P_(j+1)−P_j)/D be increasing unit diameter directions with E₀=1, total turn T, and Q=−E₁+E₂−E₃+E₄−E₅. The squared difference of the actual wraps P₀P₆ and P₁P₇ is −4D²H sin(T/2) with H=Im(Q exp(−iT/2)). This follows since the normalized wrap vectors are E₀+Q and E₆+Q, and E₀−E₆=−2i exp(iT/2)sin(T/2).

Put h=θ−p>0. With the exceptional indices 1 and 3 the centered sine sum gives H=(2cosθ−1)[sinθ−sin(θ−h)]>0; with indices 1 and 5 it gives H=sin2θ−sin(2θ−h)>0. To obtain these expressions, the angle at E_j after centering at T/2 is (j−3)θ with correction +h before both exceptions, zero between them, and −h after both. Since θ<.588 by 4θ+2ψ<π, the relevant sine arguments are increasing in this range. Thus only the longer wrap P₁P₇ can be unit. Now e=4,i=1,J=6; the ordinary support pairs {P₀,P₇},{P₆,P₁} have both actual original junctions.

In the subpath P₁,…,P₇ an ideal equal-turn chain at fixed θ,D has radius R=D/[2cos(θ/2)]. Its only true exception is the interior p at P₃ or P₅. Relative to its pivot, the earlier and later wrap endpoints have actual distances 2R sinθ and 2R sin2θ (in either order) and actual angle π+2θ+p: rotate the ideal tail through p−θ from the ideal raw angle π+3θ, as in the [3245, §§2–3][3245] local wrap comparison. Thus for x=cos(θ/2), s=sin(θ/2), U=sinθ, V=sin2θ and W=cos2θ the increased unit wrap square divided by D² is

    [U²+V²+2UV cos(2θ+p)]/x².

Equate it to the true marked switch square divided by D², namely 1+4s²−4sx sin p−4s² cos p. This gives A cos p+B sin p=C with A=2UVW+U², B=2U(x²−V²), C=x²(1+4s²)−U²−V². The line-circle formula uses both signs of

    (cos p,sin p)=((AC±BL)/H₀,(BC∓AL)/H₀),
    H₀=A²+B²,     L=√(H₀−C²).

The true scalar domain is 0<s<.3 by θ<.588. Reconstruct the original full turn word, with **both** p indices (including P₁), by rotating each preceding path edge by the negative complex advance. D² is the reciprocal of the marked switch expression. The four actual near selector points are reconstructed at their real two D mates, and both signs at both ordinary units are covered. Mode 1 of [verify.py](verify.py) closes all sixteen boards after 457 visits through depth 15.

## 4. Central palindrome with both actual unit wraps

Use Roster 3. The actual turn word is θ,p,θ,θ,p,θ. The factorization of [3223, §3][3223] applies to this palindrome with its two genuine unit wraps and true marked θ–p switch, before any restriction there on selector positions. It gives 2θ+p=π/3. More explicitly with u=sin(θ+p/2), v=sin(p/2), the normalized unit-wrap versus unit-switch difference factors as (4u²−1)(4v²−4uv+1). The second factor equals (2v−u)²+1−u²>0, since 0<u<1. Thus u=1/2 and D²=1/(1−2v+4v²). Here 0<p<θ gives v<sin(π/18)<.174 by the increasing sine triple-angle cubic. The exact root chart takes v in [0,.174], reconstructs both turns, then the original path and the four real selectors at indices 1,3,4,6. An actual ordinary junction is **not** required or measured in this roster.

Near the regular endpoint, mode 2 has a true ordered rank test: with indices 0,…,7 for original P sites and 8,…,11 for Y at 1,3,4,6, its eleven measured pairs are

    (6,11), (8,9), (1,9), (5,7), (8,11), (5,8),
    (1,5), (8,10), (9,10), (7,8), (2,5).

The last pair P₂P₅ is a true θ–θ chord, strictly below the marked θ–p unit. If the eleven squared intervals separate in this displayed order, all are actual positive lengths below one, giving thirteen realized ranks together with original unit and D. No interval claim about equality at the excluded regular endpoint is needed. The mode 2 scan closes its one board after 297 visits through depth 10.

## 5. Reproduction and limits

The two scalar modes round outward on grid 2^−44 and cover both closed children at each split. A denominator enclosure that is not strictly positive leaves the current assignment for refinement. They otherwise test the original common minimum lower bound, the diameter upper bound, the original unit upper bound for nondiameters and pairs involving an isolate, and at least thirteen pairwise disjoint measured squared-distance intervals. All ordinary signs in mode 1 correspond to two genuine original ordinary sites; none is inserted in mode 2. Neither mode proves a broader two-variable roster.

Run with Python 3 and standard library:

```sh
set -euo pipefail
{ python3 -IB verify-guards.py; python3 -IB verify.py 1; python3 -IB verify.py 2; } | cmp - replay.txt
```

The finite guard verifies the strict scalar inequalities used in Section 2; the arc debit itself is analytical. Exact earlier inputs are pinned in [antecedents.tsv](antecedents.tsv). The cut and no-cut results above do not decide the other equal-smaller rosters.

[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2942]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/original-pinfree-retained-seven-2942/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3220]: https://github.com/blakestone-x/math/blob/9f5776ae28e5958ea1cfb1b77ecad9bb90661a41/Erdos-132-convex-lattice/connected-eight-common-minimum-one-pin-two-selectors-3220/theorem.md
[3223]: https://github.com/blakestone-x/math/blob/77823e626c61b892e633b49099a26827683e8401/Erdos-132-convex-lattice/connected-eight-central-missing-switch-3223/theorem.md
[3226]: https://github.com/blakestone-x/math/blob/fd4d3e2229b5661b16af97ae4a07f771adb3bce5/Erdos-132-convex-lattice/connected-eight-nonminimum-selected-cut-3226/theorem.md
[3245]: https://github.com/blakestone-x/math/blob/9b10bad786de2abfc5c110eaa0542a5f030ce791/Erdos-132-convex-lattice/connected-eight-bare-five-selectors-smaller-turn-3245/theorem.md
