# A smaller selected-eight scale interval and connected retained orders at least thirteen (3189)

**Theorem.** In the 25-site twelve-distance forest setting of [3185][high], with each nondiameter distance on at least 26 pairs, an actual selected eight-path has displacement q>1/17. Further, no such set has an actual selected diameter path on thirteen or more vertices. In particular, in a 25-point set whose original diameter graph is one tree apart from isolates and whose extreme-mate reduction retains at least thirteen vertices, two distinct realized distances each occur on at most 25 original unordered pairs.

## 1. Exact scale slice for eight vertices

Normalize the second-largest distance to one, and put M=1/q. The full range M≥19 has already been excluded by [3185][high]. In the additional closed interval 17≤M≤19 the scaled diameter satisfies M+.86<D<M+1 by [3183][radial] and [3185][high]. Use the exact twelve-rank source of [3185][high-code], leaving all geometric tests, slot indexing, rank masks, counts and subdivisions unchanged. Seed the lower radial precheck with R=17 instead of 19. Retain the global 33.5 empty radial comparison. Clip M to [17,19] and the scaled diameter to [17,20]. These clips enclose the intended slice. Every radial word of [3183][radial] surviving the precheck for R=17 is kept; for every such word every displacement and span index admitted by the exact root loop is tested. The removed floor-dependent assertion only checked previous word counts; the full word count, every root, zero open, and the split-count identity are checked. No sample or unverified exclusion is used.

The checker visits all 29,700 roots from 1,427 surviving words and 234,820 exact splits, to depth at most 26. It finds zero open. The entire closed M interval [17,19] is impossible. Hence M<17 for an actual selected eight-path, which proves q>1/17.

## 2. An independent angle bound on thirteen path vertices

Consider any induced diameter path on thirteen vertices with a selected internal pivot, without a palette or richness condition. Denote the physical diameter by D₀ and the second-largest distance by one; write x for the mate chord and t for the marked turn. Let s₁,…,s₁₁ be all the successive positive turns of the alternating unit diameter directions, and put ρ²=1−1/D₀, τ=2asin(ρ/2), ψ=2asin(ρ/√2). The path order, its total turn below π, and the strict subunit mate spans are the original polygon facts in [2265, §§1–3][angles], as used in [3103, §1][eight]. The first and last alternating diameter vectors have difference equal, up to signs, to the sum of two nondiameter closing vectors. Each has length at most one; thus if T is the sum of turns, 2D₀ sin(T/2)≤2 and T+2ψ≤π because cos ψ=1/D₀. Ptolemy on every three successive diameter edges, precisely as in [3103, §1][eight], gives s_i s_{i+1}≥τ². In particular τ≥ρ and 2ψ≥2√2 ρ.

For eleven turns, sharpen the adjacent-product sum via weighted AM–GM. Number even turns 2j for j=1,…,5. Give turn 2j weights (6−j)/6 to its left edge and j/6 to its right edge. Give the adjacent odd endpoints weights (6−j)/5 and j/5 to their respective edge incident to turn 2j. Every turn's incident weights sum to one, including the endpoint weights. Applying AM–GM on each edge using its two specified weights gives total at least 2τ times sum over j of ((6−j)+j)/√30 = √30. Thus T≥2√30τ. If D₀≥211/200=1.055 then ρ>0.2283, 2√30>10.95 and 2√2>2.828. The lower bound (10.95+2.828)·0.2283>22/7 contradicts the angle budget. Hence D₀<1.055.

Suppose q≥1/17. The marked near intersection has
D₀²=1+q²+2q√(1−x²/4)
and q<2(D₀−1)/√3 since x<1, by integrating the radial derivative. Thus D₀−1>√3/34>0.0509 and ρ>0.22. If D₀≤527/500=1.054 then the displayed equation forces x>4/5 by comparing with q=1/17 and x=4/5. Hence t≥x/D₀>3/4. If 1.054<D₀<1.055 then ρ>0.226 and the same equation compared with x=7/10 gives x>7/10 and t>0.66. All cited scalar comparisons follow by squaring and are reproduced by the exact companion checker.

In either case put the marked turn in a family of five disjoint adjacent pairs: choose positions (1,2),…,(9,10) or (2,3),…,(10,11), as appropriate. The other four pairs cost at least 8τ, the marked pair at least t+τ²/t, and the leftover turn is positive. Since t<π/3<22/21, if (ρ₀,t₀) is (0.22,0.75) or (0.226,0.66) respectively, then
T+2ψ > (8+2.828)ρ₀+t₀+(21/22)ρ₀² >22/7.
This contradicts the budget. Thus q<1/17 on a selected path of thirteen vertices. A longer selected path contains a subpath of thirteen vertices preserving the actual selected pivot as internal. Such a path also contains a selected eight-path with the same pivot, contradicting §1 in the 25-point setting.

## 3. Connected retained-path corollary

In a 25-point rarity failure with one original diameter tree the diameter is rare by the tree edge count and all remaining lengths have at least 26 pairs. Counting all pairs gives at most twelve lengths; [3162][eleven] excludes eleven or fewer. When the retained path has at least thirteen vertices, the original unit-surplus argument in [3054, §1][selection] gives an actual selecting isolate, with no bound on the palette or special minimum assumption. As explained in [3103, deduction][eight], its tight original mates are retained neighboring vertices because its unit disk covers the whole original fan. Keep this pivot internal in a thirteen-vertex subpath. Section 2 excludes it. This proves the stated corollary. □

This does not settle selected-eight paths for 6.5<M<17, connected retained orders eight through twelve, disconnected diameter forests without a qualifying selection, or arbitrary planar sets of order 25.

**Reproduction.** Check the source manifest, compile and execute the exact native replay as in [replay.txt](replay.txt), and run python3 -IB verify_turn.py for the rational scalar comparisons.

[high]: https://github.com/blakestone-x/math/blob/162d2e61a3bfafa53eee13eb4e0fbe031f0a0827/Erdos-132-convex-lattice/selected-eight-twelve-high-scale-3185/theorem.md
[radial]: https://github.com/blakestone-x/math/blob/a44022c73fd3ffd240feab0c5ee583863b66abed/Erdos-132-convex-lattice/selected-eight-twelve-radial-quotas-3183/theorem.md
[eight]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[selection]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[angles]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[eleven]: https://github.com/blakestone-x/math/blob/61e5f7e533238873670924465d281bde234b220f/Erdos-132-convex-lattice/eleven-label-connected-all-retained-orders-3162/theorem.md
[high-code]: https://github.com/blakestone-x/math/blob/162d2e61a3bfafa53eee13eb4e0fbe031f0a0827/Erdos-132-convex-lattice/selected-eight-twelve-high-scale-3185/verify.cpp
