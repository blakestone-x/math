# Two larger unselected turns on a bare four-selector eight-path

Let a planar set of n=25 or 26 distinct original sites have two greatest distinct realized distances D>1 and one. A distance is rare if it occurs on at most n original unordered pairs. Suppose its original diameter graph is a single bare eight-vertex path P₀,…,P₇ apart from isolates. Exactly four retained internal pivots are actually selected: an actual selector is an original diameter-isolate unit from the two diameter mates of its pivot. Suppose some actual selected displacement equals the original minimum m.

**Theorem.** If the true full turns at both unselected pivots are strictly larger than the true full turns at the four selected pivots, the original set has two distinct rare distances. Original cuts (unit pairs of diameter-isolates) are allowed. This result does not include equality, a smaller unselected turn, omitted original leaves, or all retained eight-paths.

## 1. The original unit marks force two no-cut patterns

Suppose a failure. By [3218][3218] all actual selectors then have displacement m and the same actual mate span, giving a common full turn θ at their pivots. The original palette has exactly twelve ranks and at least one original pin (diameter-isolate without any unit partner) occurs. By [3217][3217] and the local displacement transfer of 3218, m>1/10. The geometric part of [3103, §1][3103] gives m<2/13 and D<1.143.

Both unselected pivots are blocked: a mixed minimum ray to either pivot would have to be within half the common selected turn of each actual mate ray, by the cosine-rule argument of [3220, §1][3220], impossible at the strictly larger turn. Each active has at most one mixed minimum by [2809][2809]. There is no original active-active minimum by [2787 A][2787]: a bare eight-path has only two true leaves and they have different diameter parents. Thus there are at most six mixed minima. If there were just one original pin, the supported isolates would number n−9, with at most n−9 supported hull minimum sides and at most three minimum contacts to the sole pin by [2249, §2][2249]. That local result applies also to cut-supported sites, with the needed D+2m<√3 following from the above physical bounds. There is no pin-pin pair, so μ(m)≤(n−9)+3+6=n. This contradicts failure; hence i≥2 pins.

For adjacent full turns a,b let F(a,b) be the actual three-step chord length. By [2265, §3][2265], F is strictly decreasing in either argument on the true turn range. Since four of six positions have turn θ, at least one θ–θ switch exists. Every switch touching a larger turn is strictly shorter than that F(θ,θ), whose actual original pair is a nondiameter and at most unit. Consequently only θ–θ switches can be marked, and there are at most three of them.

In the presence of a cut, the only ordinary jump is occupied. The original [2946, §1][2946] ledger gives g+i+k≤j_E≤4, where g≥1 is the number of cut-graph components and k≥k_A the unused active and cut-arm mark count. The original active slot count of [1960, §2][1960] gives e=5−k_A≥1+g+i≥4. These active marks would all have to be switches, since the ordinary jump is occupied. This is impossible with at most three θ–θ switches. Thus the cut branch is excluded without a chart.

In the absence of a cut, the original unit identity gives μ(1)=e+(n−8−i)+J with J≤b+2=6 double-supported isolates. Richness gives e≥9+i−J≥5. There are at most three θ–θ switches and two ordinary same-row wraps, so e=5, i=2 and J=6. All three θ–θ switches and both genuine wraps are unit. Three switches among four selected positions means the four θ-turn pivots form one consecutive run. By reversal the two unselected indices are either {1,2} or {1,6}. Since J=6, both actual ordinary sites occur. The true ordinary support pairs are {P₀,P₇} and {P₆,P₁}, while the unit same-row wraps join {P₀,P₆} and {P₁,P₇}; see [2265, §§1–2][2265] and [3222, §1][3222]. These roles are distinct.

## 2. Equal-turn core, original placements and strictly larger turns

The original equal-turn core of six consecutive sites has four turns θ, with all three literal core switches unit. The step-two rotation of its alternating diameter directions gives opposite-phase equal row radii as in [3222, §2][3222]. Indeed a positive odd-row phase would put two disjoint original diameter edges in disjoint short sectors, contrary to their crossing. The two even and odd row radii agree by the equal true mate span on both rows. Choose coordinates so its sites are Q_k=(−1)^k R exp(ikθ), k=0,…,5. Then

    R=1/[2 cos(3θ/2)],     D=2R cos(θ/2).

The first formula uses an actual unit core three-step chord. The four true selecting sites belong to the four internal core indices; the near unit-circle intersection gives their positions using radius scalar X=√(1−R²sin²θ)−R cosθ instead of R. Here m=R−X. No unselected near site is asserted to exist.

Original adjacent-turn Ptolemy in the core gives θ≥ρ=√(1−1/D), since it has two consecutive θ turns. The genuine q=m>.1 has m<2(D−1)/√3, so ρ>.28. The original full turn sum below π contains four θ and two turns strictly larger than θ, so θ<π/6. Thus x=cos(θ/2) is in [.965,.991]: the lower comparison follows from cos(π/12)>1−(11/42)²/2>.965, and the upper from cos(.14)≤1−.14²/2+.14⁴/24<.991.

The original placements outside the equal-turn core are fixed by these distance requirements:

| Unselected indices | Core sites | First remaining site | Second remaining site |
|---|---|---|---|
| {1,2} | P₂,…,P₇ | P₁ is at D from P₂ and one from P₇ | P₀ is at D from P₁ and one from P₆ |
| {1,6} | P₁,…,P₆ | P₀ is at D from P₁ and one from P₆ | P₇ is at D from P₆ and one from P₁ |

In both rows the unit requirements are the actual original wrapping marks. Each new point is one of two circle-intersection signs from two already located original centers. Both signs are retained; the center squared distance of each construction is strictly above 1/100 because all original sites are distinct and m>1/10. The code's lower clip at 1/100 on those denominator intervals therefore preserves actual geometry.

The global positive orientation, after an allowed reflection, is checked on the actual original alternating diameter vectors E_k=(−1)^k(P_(k+1)−P_k). Their cross products at consecutive indices are strictly positive. This strict inequality is checked with an enclosing upper bound, not an approximate sign. The angles at the two unselected pivots are below π/3 as all retained turns are. Hence their actual retained mate spans must each be strictly larger than the common selected span 2R sin θ, by monotonicity of the chord in the turn. An interval whose upper endpoint is at most the lower bound of the selected squared span cannot contain an actual larger turn.

## 3. Exact interval cover

The [checker](verify.py) takes the two original patterns, both signs at both original remaining active placements, and both signs at each of the two actual ordinary support intersections. Thus there are 32 boards over one scalar x. The four actual selectors lie inside the equal-turn core, and the ordinary sites are genuine originals because J=6. The measured list on a true board is eight original actives and six actual isolates; no extra candidate at either unselected pivot is measured.

Products, quotients and square roots round outward on grid 2^−44, and both closed children include their shared split point. A nonpositive interval denominator leaves its board for refinement. The tests use the actual positive-turn and strictly larger span comparisons, the original minimum, the diameter upper bound, the unit upper bound for any original nondiameter pair, and the rank contradiction of at least thirteen pairwise disjoint measured squared-distance intervals. Such disjoint intervals are certified by sorting by increasing upper endpoint and selecting strictly separated intervals. Every tested property is necessary of an actual board, and the charts do not assert feasibility of a surviving interval.

All 32 boards close after 109 visits at maximum depth 9, with diagnostics [89,99,65] for original order/placement, geometry, and ranks. Run `python3 -IB verify.py | cmp - replay.txt` to reproduce. Exact immutable input pins are in [antecedents.tsv](antecedents.tsv). The checker does not rerun the earlier public high-band charts.

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3220]: https://github.com/blakestone-x/math/blob/9f5776ae28e5958ea1cfb1b77ecad9bb90661a41/Erdos-132-convex-lattice/connected-eight-common-minimum-one-pin-two-selectors-3220/theorem.md
[3222]: https://github.com/blakestone-x/math/blob/3dbdbbaa704314958735c8ad4082d48f8119034d/Erdos-132-convex-lattice/connected-eight-two-bare-rosters-3222/theorem.md
