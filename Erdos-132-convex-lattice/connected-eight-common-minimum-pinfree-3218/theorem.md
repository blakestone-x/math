# A common selected minimum on connected eight-paths requires a pin

**Proposition.** In an Erdős–Pach rarity failure on n=25 or 26 original sites with one diameter tree and retained order eight, if any actual selector displacement equals the original minimum, there is at least one original pin. In fact there are at least two distinct selected pivots. A pin is an original diameter-isolate with no original unit partner anywhere.

## 0. The local selected-eight scale band on the original set

In a failure the original diameter graph is a forest by [2199][2199]; its diameter is rare and every nondiameter length occurs at least n+1 times. The retained P8 supplies seven actual diameter pairs. Thirteen ranks would require at least 7+12·26=319>300 pairs at order 25 or 7+12·27=331>325 at order 26; at most eleven ranks in the original connected case are excluded by [3162][3162]. Hence exactly twelve original ranks are present. The order-free unit argument of [3054, §1][3054] supplies a selection. For **every** actual selected junction its unit disk covers the original fan, and its two tight mates are exactly the retained extremes by [2946, §1][2946]. Thus all actual selections use the full original retained P8.

Write M=1/q for the displacement q of any such actual marked path. The local published closed covers exclude M≥10.8: the radial capacity rules out M≥33.5 ([3183, §1][3183], [3185, §1][3185]); the successive closed bands are [19,33.5] ([3185, §§2–3][3185]), [17,19] ([3189, §1][3189]), [15,16] and [16,17] ([3190, §1][3190]), [14,15] ([3191][3191]), [12.9,13] and [13,14] ([3193, §1][3193]), [12.5,12.9] ([3194][3194]), and [10.8,11], [11,12] and [12,12.5] ([3196][3196]). Use only the **local native band** in 3194 and 3196, not, respectively, the second diameter-component hypothesis or the actual original ten-vertex path used for their separate angular lower bounds. The local geometry requires an eight-path, at least 23 actual radial sites other than the pivot and selector, and at least 21 actual signed sites other than the four anchors. These are minimum capacities, as [3192, §1][3192] records: the original 26-site geometry requires 24 and 22, respectively, and keeps every original point. Hence each actual q>5/54>1/13. This is a use of the published local covers, not a replay or an exclusion for the lower M band.

## 1. Scope and setup

Normalize the actual second distance to one, write D for the diameter, σ=D−1 and m for the minimum. Let P0,…,P7 be the true extreme-mate retained path after only strictly intermediate true leaf suppression; u is the original suppressed count, b is the number of actual selected pivots, i is the original pin count, and δ_cut is 1 if a real cut exists. Use the original unit ledger of [2946, §1][2946], in full before its weakening: b≥u+i+δ_cut and b≤6. The original total of actives is 8+u. The displacement bound for the **whole** original set and each of its possible selections is established in §0 below. The geometric theorem of [2946][2946] then gives that all selectors have displacement m when any one does. They all have the same mate span ℓ and full turn t by strict monotonicity. This implies σ<m<w<2σ/√3 and σ>5√3/108>.080. The geometric scale [3103, §1][3103] gives D<1.143 and m<2/13 on the marked eight-path, with no palette premise in those geometric deductions. In particular D+m<√3 and 1/sqrt(1−m²/4)<1003/1000 (since 168·1003²>169·1000²).

Each original fan is a short diameter-circle arc. Set δ=2 asin(m/(2D)), β=2 asin(m/2), and θ=asin(ℓ sin(δ/2)), so 0<θ<δ/2. The near-intersection identity and radial cosine rule as in [2942, §1][2942] show: whenever a true leaf X has a supported mixed minimum partner Y, that partner lies on its own diameter mate's unit circle with angular offset ±θ from the leaf direction. [2797][2797] applies on a six-edge subpath and says every such supported partner of a true leaf has its unique unit support at its own original mate; mixed minimum edges to supported isolates form a matching. From the same identity, β−δ>0 and β−δ<2θ, as in [2942, §1][2942] (strictly q(m)<q(ℓ)=m<ℓ by [2787 A][2787] and the fact an internal retained pivot has at least one nonleaf retained neighbor). Minimum pairs with two active ends join true siblings by [2787 A][2787] and can only join consecutive leaves in their ordered fan. If a nonleaf mate occurs between true leaves in this order, they cannot be a minimum pair, since both adjacent chords are length at least m and chord length increases on the short fan arc.

## 2. The short-fan loss for gap two, and the new losses for gaps three through five

For every P_j with 1≤j≤6 choose the remote diameter P6P7 if j≤3 and P0P1 if j≥4. Both endpoints are outside j−2,…,j+2, so all their contacts to P_j and its two retained extreme mates are nondiameters. The span of the selected fan is an original retained polygon side. Thus [2942, §2][2942] transfers literally for an arbitrary selected P8 pivot (there is no exceptional central pivot as existed at P7). Its proof uses D<1.194 and m<.219, ensured by [3103][3103] here. It gives 2δ−2θ>β. In more detail, the remote quadrilateral forces ℓ<2−D; the determinant estimate for its slack Δ=2−D−ℓ is strictly above (4/25)σ³ if ℓ≥.8 and above .006 if ℓ<.8. These both exceed the scalar comparison error 2σ⁴/3 in the range D<1.194. No unit equality is required.

Claim: for g∈{3,4,5}, if at least g pivots are selected, then
    ℓ < 1−1.003 (g−1)σ,
and therefore
    gδ−2θ > (g−1)β.
For the implication, put z=m/(2D), so δ/2=asin(z), β/2=asin(Dz), θ=asin(ℓz). The arcsine derivative is at least one, giving asin(z)−asin(ℓz)≥(1−ℓ)z, and
    asin(Dz)−asin(z) ≤ σz/sqrt(1−m²/4) < 1.003σz.
The claimed span cap therefore gives the asserted strict inequality of angles.

For the cap, bin σ on the 63 closed intervals [a,h]=[i/1000,(i+1)/1000] for 80≤i≤142. Let r be an exact lower bound on ρ=sqrt(σ/(1+σ)), and set
    t0=(1−1.003(g−1)h)/(1+h).
If the claimed span bound fails, then t=2 asin(ℓ/(2D)) ≥ℓ/D≥t0. The exact [scalar check](verify.js) gives t0≥r>0 in every bin. Each adjacent pair's product is at least τ²≥ρ²≥r², from [3103, §1][3103]; the wrap contributes at least 2.828 r. Mark exactly g of the g or more equal turns and use the three disjoint adjacent pairs (1,2),(3,4),(5,6). A pair with zero, one, or two marks costs at least 2r, t+r²/t or 2t respectively. Since t≥r, replacing a pair with two marks and an empty pair by two singly marked pairs can only reduce the lower sum, algebraically. Because g≥3, the minimum consequently uses all three pairs and costs g t+(6−g)r²/t. On t≥r this is nondecreasing (derivative g−(6−g)r²/t²≥0). Thus the whole budget is bounded below by
    2.828 r+g t0+(6−g)r²/t0.
The exact [scalar check](verify.js) proves this is >22/7 in every bin, contradicting the genuine turn sum plus wrap ≤π. No floating point enters the proof.

## 3. Every pin-free matched-leaf successor pays one missing hull side

Assume no original pins. Use [2942, §3][2942]'s supported-site boundary model K, the intersection of all original closed unit disks: all isolates are in K, supported isolates are strictly exposed boundary points (any actual unit partner supplies a strict supporting tangent), and convex hull order is boundary order. By the normal argument [2249, §2][2249] any isolate minimum chord joins consecutive boundary points, using D+m<√3. This works for cut-supported sites. If there are only two isolates the one unordered pair is the available side; charge arguments still apply. In a failure N≥2 anyway by the usual surplus argument.

In an original fan, break the true leaves into runs of successive minimum sibling edges. For any pair of successive supported matched leaves along one such run, let g denote their number of leaf steps. The partner directions at the common pivot are separated by
    G=gδ+η_end−η_start,   η_start,η_end∈{−θ,+θ}.
Their order remains the leaf order since 2θ<δ. This is the short arc: either the original arc is ≤π/3 and shifts total <δ<π/3, or just use the bound (g+1)δ≤6δ<π in the cases below. All of this unit-circle arc belongs to K: every other defining disk meets the pivot circle in a short allowed arc and contains the two endpoints, hence includes their unique minor connecting arc. All intervening supported sites on the boundary interval therefore lie on that same pivot circle. If every consecutive supported hull side in the interval were a minimum, G would equal pβ for some positive integer p.

For g=1, only the two outward offsets can give a distance at least m, because any other G≤δ<β. The outward G=δ+2θ is >β, since β−δ<2θ, and <2β, since 2θ<δ<β. It cannot equal pβ.

For g≥2, we next justify that g always lies in the covered range and that the corresponding lower bound on G applies. If b≤5, any one fan has at most 1+u≤1+b true leaves: retained endpoints' mates are distinct, so at most one retained true leaf is in that fan. Thus g≤b. If b=6, all full turns equal t. The wrap and ρ>.272 give t≤(22/7−2.828·.272)/6<.396. Yet six true leaves at any pivot would yield five adjacent angular gaps, each at least m/D (chord ≤ diameter times angle), so its full turn would exceed 5(5/54)/1.143>.405. Hence no fan has six true leaves if b=6, and g≤4. In either case g=2 uses the remote estimate of §2, and g=3,4,5 necessarily has ≥g actual selections. Thus G≥gδ−2θ>(g−1)β, while G≤gδ+2θ<(g+1)β. An all-minimum chain could only have p=g. Then η_end−η_start=g(β−δ)>0, forcing outward offsets and g(β−δ)=2θ. The first intervening supported site has offset −θ+β−δ from the next original leaf ray, strictly between −θ,+θ, since g≥2. Its distance to that original leaf, by the same radial cosine rule that gives distance m at angular offset θ, is strictly below the minimum. This is impossible.

Hence charge one missing minimum side per matched-leaf successor interval. Charges are distinct within a pivot by order-preserving offsets, even across separate sibling runs. Across pivot circles the same side cannot be charged because two distinct common points of the unit circles at pivots T,T′ would have mutual distance sqrt(4−|TT′|²)>1 since |TT′|≤D<√3; all actual isolates are mutually at most one. This is the original charging argument of [2942][2942] and counts all real sites including cuts.

A run of F true leaves and J supported matched leaves pays F−1+J active-involved minimum pairs and charges max(J−1,0) distinct missing supported sides, leaving at most F. Every nonleaf active contributes at most one mixed minimum by [2797][2797], and has no active-active minimum. With no pins, all isolates are supported, so charging against their convex hull side upper bound gives μ(m)≤(number of actives)+(number of isolates)=n. This is a second rare distance besides the diameter, contradiction.

## 4. One selection also impossible with a pin

If only one selection, the original unit bound b≥u+i+δ_cut implies that the remaining possibility has no cut, u=0, i=1. There are a=8 actives and N=n−9 supported isolates. In the no-cut original unit formula μ(1)=e+N+J the bounds are e≤7 and J≤b+2=3 (five literal three-step switches and two same-row closing legs; one true selector and two ordinary junctions). Richness forces e+J≥10 hence saturates both. In particular all literal three-step chords and both closing legs are unit on the original *bare* active path. The even rotating-row argument of [2265, §3][2265] (only its algebra at this point, not its saturation-created no-pin premise) gives equal row radii, equal six turns π/9, and the eight active sites form a regular 9-gon minus one vertex. The theorem of [2224][2224] has unrestricted original isolated sites, including pins and cuts, and closes that configuration. Therefore b≥2, and §3 gave i≥1 in all surviving common-minimum failures.

## Reproduction

Run `node verify.js | cmp - replay.txt`. The verifier checks only the elementary rational constants used here and the three 63-bin scalar angle inequalities. It does not rerun an antecedent native chart. Literal public source commits and exact text hashes are in [antecedents.tsv](antecedents.tsv).

[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2224]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2942]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/original-pinfree-retained-seven-2942/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3054]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3162]: https://github.com/blakestone-x/math/blob/61e5f7e533238873670924465d281bde234b220f/Erdos-132-convex-lattice/eleven-label-connected-all-retained-orders-3162/theorem.md
[3183]: https://github.com/blakestone-x/math/blob/a44022c73fd3ffd240feab0c5ee583863b66abed/Erdos-132-convex-lattice/selected-eight-twelve-radial-quotas-3183/theorem.md
[3185]: https://github.com/blakestone-x/math/blob/162d2e61a3bfafa53eee13eb4e0fbe031f0a0827/Erdos-132-convex-lattice/selected-eight-twelve-high-scale-3185/theorem.md
[3189]: https://github.com/blakestone-x/math/blob/b6b1d48561126a81e32581e18f6f8fbc219e919d/Erdos-132-convex-lattice/selected-eight-17-and-long-retained-3189/theorem.md
[3190]: https://github.com/blakestone-x/math/blob/9515d1b84b313efcd56e7f491539256ba01ba77e/Erdos-132-convex-lattice/selected-eight-15-angular-atlas-3190/theorem.md
[3191]: https://github.com/blakestone-x/math/blob/c1ee4268fde7caed9cd197b1d7153c8adb6026f7/Erdos-132-convex-lattice/selected-eight-14-marked-turns-3191/theorem.md
[3192]: https://github.com/blakestone-x/math/blob/273d843e0c18a95e4f6db9ab5955dead7cc7123b/Erdos-132-convex-lattice/order26-connected-monotone-transfer-3192/theorem.md
[3193]: https://github.com/blakestone-x/math/blob/cfd6497cf7dae9fb906f04532c96f8644662baf9/Erdos-132-convex-lattice/connected-eleven-order25-and26-3193/theorem.md
[3194]: https://github.com/blakestone-x/math/blob/4744fd44cfe3f0d00b843439ed2b039df4e3a297/Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/theorem.md
[3196]: https://github.com/blakestone-x/math/blob/8108ce354ee00705b1e644ea3fadd38210dcce71/Erdos-132-convex-lattice/connected-ten-order25-and26-3196/theorem.md
