# Selected diameter paths: exact scale atlas and order-25 exclusion above scale fifteen (3190)

Use units in which the second-largest distance is one. Write D for the diameter, and q for the displacement from an internal pivot to an actual diameter-isolate unit from its two retained neighboring mates. The eight-path and all longer paths discussed here are induced diameter paths; when counting additional components, cuts or another fan block, take a segment of the original extreme-mate-retained path. Let M=1/q.

**Theorem.** In the 25-site, twelve-distance forest setting with all eleven nondiameter ranks of multiplicity at least 26, an actual selected eight-path has M<15. The angular table below gives lower bounds on M independently of the palette and the number of sites. Together, these imply rarity at order 25 for a connected original diameter tree retaining at least twelve vertices. They also exclude any rarity failure at 25 with an actual selected eight-path and (i) three or more edge-bearing diameter components, (ii) exactly two edge-bearing components and a selected path of at least ten vertices, (iii) exactly two edge-bearing components whose other retained path has at least four vertices, or (iv) exactly two edge-bearing components with at least one occupied ordinary jump. These last conclusions require an actual selection on the stated path; they do not assert its existence in all disconnected forests.

## 1. The native scale slice

The selected-eight bound M<17 was proved in [3189][preceding]. Use the same twelve-rank source, unchanged in its geometric filters, radix indexing, candidate slot population and exact closed subdivision. For each compile-time F in {15,16} precheck with R=F, clip M to [F,F+1] and the scaled diameter to [F,F+2] (the actual scaled diameter is strictly between M+.86 and M+1). The asserted zero surviving radial words at R=33.5 is unchanged. The source visits every admissible root, and split or rank-domain exhaustion is not counted as an exclusion.

| Interval | Radial words kept | Roots | Splits | Depth | Open |
|---|---:|---:|---:|---:|---:|
| [15,16] | 2,278 | 45,903 | 341,980 | 27 | 0 |
| [16,17] | 1,962 | 37,653 | 202,692 | 24 | 0 |

Thus M<15. Full native stdout fingerprints are in [replay.txt](replay.txt).

## 2. Angular scale independent of rank and population

In the selected path of r vertices write k=r−2 and let t be the marked one of its k positive turns. Put ρ²=1−1/D, τ=2asin(ρ/2), ψ=2asin(ρ/√2). The path angles and positivity are as in [2265][angles] and [3103][eight]. Adjacent turns have product at least τ² by the Ptolemy and log-concavity argument there. Put B_k=2√(floor(k/2)ceil(k/2)). By disjoint pairing for even k, and weighted AM–GM over adjacent products for odd k, the sum is at least B_k τ. For k=2p+1 give the odd left endpoint and even right endpoint of the (2j−1,2j) edge weights (p+1−j)/p and (p+1−j)/(p+1). Give the even left and odd right endpoints of the (2j,2j+1) edge weights j/(p+1) and j/p, for j=1,…,p. Each turn sees weight one overall, and the sum of square roots of the edge weight products is √(p(p+1)). The same weighted idea appears in [2870, §2][cut]. In addition, put the marked turn into one of floor(k/2) disjoint adjacent pairs (shift the matching by one for the last endpoint of an odd path). The total of the selected block is at least 2(floor(k/2)−1)τ+t+τ²/t.

For the one-component column, the first/last exchanged endpoints give budget T+2ψ≤π for the sum T of this path's turns; this is the local estimate of [3103][eight] and [3189][preceding], so even if there are more components it remains valid. For c≥2, each original edge-bearing component occupies a circular block of the rolling half-period [1964][rolling], [3011, §1][outer]. Thus there are at least c interblock jumps around the half-period, including the wrap with the endpoints exchanged; each spends at least 2ψ. Their interiors are disjoint from all retained fan turns. When the row charges a second retained path on at least four vertices, its two consecutive turns lie in a different block and contribute at least 2τ. For exactly two actual components, an occupied ordinary jump has cost at least 2γ instead of 2ψ, by the cut insertion of [2870, §1][cut], with cos γ=(3−D²)/(2D). This gives sin(γ/2)=ρ√(D+3)/2≥ρ, so 2γ≥4ρ(1+ρ²/6). A row using one occupied jump charges the other jump only at 2ψ. No cost is double counted. For c≥2 an external diameter edge also gives the strict bound x<2−D on the marked span x by the crossed strict quadrilateral of [3011][outer]; for c=1 we only require x<1.

Here are exact strict lower bounds on M; c is a lower bound on the number of original edge-bearing components except in the two special rows, which refer to exactly two. On a longer selected path pass to a segment preserving the selected pivot as internal.

| c | Selected path vertices | Further assumptions | M strictly exceeds |
|---:|---:|---|---:|
| 1 | 8 | none | 6.8 |
| 1 | 9 | none | 7.9 |
| 1 | 10 | none | 10.8 |
| 1 | 11 | none | 12 |
| 1 | 12 | none | 15 |
| 1 | 13 | none | 17 |
| 2 | 8 | none | 12.5 |
| 2 | 9 | none | 14 |
| 2 | 10 | none | 17 |
| 3 | 8 | none | 20 |
| 2 | 8 | other retained path has at least four vertices | 17 |
| 2 | 8 | one occupied ordinary jump | 15 |

**Exact arithmetic cover.** The universal starting interval is 0≤ρ≤.36, since the baseline of six turns and 2ψ alone excludes the upper endpoint by (6+2.828)·.36>22/7. Split it into all 3,600 fixed closed intervals [a,b] of width 1/10000. On each use the lower bounds τ₀=a(1+a²/24), 2ψ≥2.828a(1+a²/12), and when charged, 2γ≥4a(1+a²/6); these follow from the cubic arcsine lower bound. The baseline sum with B_k rounded down to four decimals and any extra angular charges rejects a bin only if it exceeds 22/7. Otherwise, after lower-bounding those extra costs and the other disjoint adjacent pairs, write C for the remaining allowance of t+τ₀²/t. If C<2τ₀ reject; otherwise the larger root of t²−Ct+τ₀²≤0 is enclosed from above by exact rational bisection on [C/2,C]. Clip that upper bound to 22/21 for t. Put Dhi=1/(1−b²). The span x=2D sin(t/2) is at most Dhi(tbar−tbar³/24+tbar⁵/1920) by the alternating sine bound and monotonicity of the polynomial on [0,22/21]. Clip to 1, or to 2−1/(1−a²) in an external-edge case. For each claimed threshold F, put q₀=1/F. To rule out q≥q₀ it suffices that Dhi²<1+q₀²+2q₀√(1−xbar²/4), by the actual near-intersection equation. The checker verifies this exact inequality by squaring only when its residual left-hand side is positive. Each row certifies every possible bin; no floating-point estimate is used.

## 3. Transfer to scarcity of distances

For a 25-site forest failure every nondiameter rank must occur at least 26 times, since the diameter is rare. There are at most twelve ranks by counting 300 original pairs; at most eleven with an actual selected eight-path is excluded by [3103][eight]. In a connected retained path of order at least twelve the original surplus [3054, §1][selection] supplies an actual selection whose tight mates are precisely the retained extremes, as in [3103, proof][eight]. Thus every stated failure has twelve ranks and an actual selected eight-path, which forces M<15 by §1. The relevant rows of the scale table force M>15 or stronger. This proves the asserted exclusions. □

Other cases, including connected retained orders eight through eleven, disconnected forests without an appropriate actual selection, and unrestricted order 25, are not settled here.

**Reproduction.** Run sha256sum -c 3190.sha256, python3 -IB verify_atlas.py and compare with atlas.replay. Compile the two immutable C++20 versions with the assertions and sanitizer listed in replay.txt and compare their complete stdout fingerprints.

[eight]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[selection]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[angles]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[rolling]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[outer]: https://github.com/blakestone-x/math/blob/6bf3cebb2dc810cbfaac40ba28cec1d7c208ae9c/Erdos-132-convex-lattice/selected-eight-path-ten-lengths-3011/theorem.md
[preceding]: https://github.com/blakestone-x/math/blob/b6b1d48561126a81e32581e18f6f8fbc219e919d/Erdos-132-convex-lattice/selected-eight-17-and-long-retained-3189/theorem.md
[preceding-code]: https://github.com/blakestone-x/math/blob/b6b1d48561126a81e32581e18f6f8fbc219e919d/Erdos-132-convex-lattice/selected-eight-17-and-long-retained-3189/verify.cpp
