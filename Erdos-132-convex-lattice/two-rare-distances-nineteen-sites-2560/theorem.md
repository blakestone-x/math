# Two rare distances among nineteen planar points

**Theorem.** Every set of nineteen distinct points in the Euclidean plane determines two distinct positive distances that each occur on at most nineteen unordered pairs.

This resolves the nineteenth order of the first [Erdős–Pach question](https://www.erdosproblems.com/132). It is a synthesis of exact geometric and computer-assisted results. It does not resolve the all-orders question, its quantitative variants, or a priority claim. The proof relies on the identified published preprint catalogue and archived computational certificates; it is not a Lean formalization or an account of external peer review.

## Reduction to the nine-distance forest

Suppose the conclusion fails. Write D for the largest distance and let d be the number of distinct positive distances. By [2199][forest], the diameter graph is a forest and has fewer than nineteen edges, and the largest three distances exist. Hence D is the sole rare length and every other length has multiplicity at least twenty. There are 171 unordered pairs, so d≤9. At most seven distances would give at most sixteen sites by [Amit–Claude, v3, Theorem 1(1)][ac]. For d=8 the strict hull must have 12 through 15 vertices by [1014][cover]. The three exact hull cases 13, 14 and 15 are excluded by [1015-13][h13], [1015-14][h14] and [1015-15][h15]; the twelve-vertex case is excluded by [1016][h12]. Thus d=9. Rescale the next-longest length to one. For any gap with smaller rank below one, that rank is rich, so [1319][gap] gives ratio at most two for the next longer length through one. This supplies the nine-slot palette used below.

Write h for the number of nontrivial components (those containing at least one diameter edge). There is at least one. A cut is a unit pair between two diameter isolates. When h≥2 and a cut exists, there are at least four diameter endpoints, so the hypotheses of the diameter-cell ledger [1960][ledger], §1, apply: each cut belongs to one simultaneous jump, with h jumps per half-period including the wrap. Thus 1≤q≤h for the number q of occupied jumps. If there is no cut, define q=0. The h=1 case below does not require this application of 1960.

## One component and two components

If h=1, [2558][connected] gives two rare lengths both with and without cuts. If h=2 with cuts, either q=1, excluded by [2556][one], or q=2, excluded by [2554][two]. Both of these results are independent of the weak or strict minimum regime.

Suppose h=2 and no cuts. Put m for the minimum distance, w*=sqrt(D²−1/4)−sqrt(3)/2. At m≥w*, [2314][weak0] applies, including equality. At m<w*, two stars (counting a single edge as a star) are excluded by [2215][twostars]. Otherwise let R₁≥R₂ be the longest-path orders of the two original components, counting vertices, with R₁≥4 and R₂≥2. If their sum is at least nine, apply [2321][highret]. If their sum is at most eight, the ordered possibilities are (4,2),(4,3),(4,4),(5,2),(5,3),(6,2). In the first two cases the nonstar component is a double star, and the other component is a star. If the double star is the bare four-vertex path, [2244, part 3][smallconnected] applies; otherwise [2228][doublestar] applies, using low deficit from 2199. For the other four retained-order pairs, use [2324][lowret] if the number of actual diameter endpoints a is at least nine and [2295][eightactive] if a=8. For a≤7 only (5,2) with a=7 is possible; [2262][sevenactive] gives the seven-active reduction and [2264][fivepath] excludes the bare five-vertex path plus a single edge. This exhausts h=2.

## At least three components

If all components are stars, use [2183][threestars] for three and [2086][morestars] for four or more. Otherwise the strict minimum regime m<w* is handled by [2312][strictcut] when a≥9 with cuts and [2315][strict0] when a≥9 without cuts. If a<9, a nonstar contributes at least four endpoints and two other components at least two each. Hence a=8, h=3, and the components are a bare four-vertex path plus two single edges; this is [2180][hinge].

In the remaining regime m≥w*, [2322][weakmany0] covers no cuts. With cuts, write β for the number of multiedge components, f for the number of single-edge components. The possibilities (after the all-star case) are:
 
| Multiedge components β | Single-edge components f | Exact result |
|---|---|---|
| ≥3 | 0 | [2318][multicut] |
| ≥3 | ≥1 | [2334, §§3–5][multimix] |
| 2 | 1 | [2337][twoone] |
| 2 | ≥2 | [2344][twomany] |
| 1 | 2 | [2355][onetwo] |
| 1 | ≥3 | [2348][onemany] |

Every listed theorem applies to the original nineteen sites, not to a reduced set on the hull. In particular the mixed weak case β≥3, f≥1 is not inferred from 2318. The whole list includes equality m=w* in the weak cases. All cases contradict the supposed failure.

## Reproduction and limits

The synthesis itself requires no new interval search. Its key finite ingredients are the eight-distance hull certificates, the nine-slot local obstruction [2541][seam] used by the recent connected and occupied-jump theorems, and the expanded eight-site certificate in [2556][one]. Each linked packet supplies its proof, precise domains and exact/interval implementation where used, with replay instructions and internally independent verification. The newer case proofs are not substitutes for the old scoped inputs; the tables above specify where they are used. The theorem is only for nineteen sites, not for all n. The supplementary [case checker](verify.py), run with `python3 -IB verify.py` and compared to [replay.txt](replay.txt), checks the integer case partitions only. It does not replace any linked geometric proof or its certificate.

[ac]: https://hexagonmath.org/pdf/2610.00534v3
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[cover]: https://github.com/blakestone-x/math/blob/9be77e00b5c7106374fffa787fb50f4613e05994/Erdos-132-convex-lattice/n19-eight-cover-1014/theorem.md
[h13]: https://github.com/blakestone-x/math/blob/9be77e00b5c7106374fffa787fb50f4613e05994/Erdos-132-convex-lattice/n19-h13-eight-complete-1015/theorem.md
[h14]: https://github.com/blakestone-x/math/blob/9be77e00b5c7106374fffa787fb50f4613e05994/Erdos-132-convex-lattice/n19-h14-eight-complete-1015/theorem.md
[h15]: https://github.com/blakestone-x/math/blob/9be77e00b5c7106374fffa787fb50f4613e05994/Erdos-132-convex-lattice/n19-h15-eight-complete-1015/theorem.md
[h12]: https://github.com/blakestone-x/math/blob/9be77e00b5c7106374fffa787fb50f4613e05994/Erdos-132-convex-lattice/n19-h12-eight-complete-1016/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[connected]: https://github.com/blakestone-x/math/blob/78d25a7c061152ecd5c0ef0e11827c51b27abe30/Erdos-132-convex-lattice/nineteen-site-connected-diameter-2558/theorem.md
[one]: https://github.com/blakestone-x/math/blob/2b0c68bd96de10aca1ef97b925afcb21af2b29d6/Erdos-132-convex-lattice/nineteen-site-one-occupied-jump-two-components-2556/theorem.md
[two]: https://github.com/blakestone-x/math/blob/315d0d61135b9ebd2e018a6e24130f4dffb9fb93/Erdos-132-convex-lattice/nineteen-site-two-occupied-jumps-two-components-2554/theorem.md
[weak0]: https://github.com/blakestone-x/math/blob/0fc7848a4596c8534e60fffa4093d48a8516b30d/Erdos-132-convex-lattice/n19-two-diameter-components-weak-no-cuts-synthesis-2314/theorem.md
[twostars]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[highret]: https://github.com/blakestone-x/math/blob/a1a0ad2cf2055407eae40a4f0253159deb7e256e/Erdos-132-convex-lattice/n19-two-diameter-trees-high-retention-strict-no-cuts-2321/theorem.md
[smallconnected]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[doublestar]: https://github.com/blakestone-x/math/blob/5b4a17547e3a65aa9593bc1a4a2e1bebc9619a43/Erdos-132-convex-lattice/two-components-double-star-star-no-cuts-2228/theorem.md
[lowret]: https://github.com/blakestone-x/math/blob/dffa1a6de1aef50a9d98ff32e4ef1870cb22906e/Erdos-132-convex-lattice/n19-two-diameter-trees-low-retention-strict-no-cuts-2324/theorem.md
[eightactive]: https://github.com/blakestone-x/math/blob/e549bfcbaff09091817d6e25b333f4fae40b9d23/Erdos-132-convex-lattice/n19-eight-active-disconnected-no-cuts-synthesis-2295/theorem.md
[sevenactive]: https://github.com/blakestone-x/math/blob/78d25a7c061152ecd5c0ef0e11827c51b27abe30/Erdos-132-convex-lattice/n19-seven-active-endpoints-no-cut-reduction-2262/theorem.md
[fivepath]: https://github.com/blakestone-x/math/blob/e53589f6576acf34369a34e6892c13c39796fdc2/Erdos-132-convex-lattice/two-components-five-vertex-diameter-path-star-no-cuts-2264/theorem.md
[threestars]: https://github.com/blakestone-x/math/blob/98646d5c0b3d2833c8f6862c470c25c41f9ccef5/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[morestars]: https://github.com/blakestone-x/math/blob/59fc024d4eab84f299e2264b81a0293bcf9553db/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[strictcut]: https://github.com/blakestone-x/math/blob/2f7f3ccba6212099a346e90e42624d34bd297fd5/Erdos-132-convex-lattice/n19-three-or-more-diameter-trees-nonstar-strict-with-cuts-2312/theorem.md
[strict0]: https://github.com/blakestone-x/math/blob/4a584cb6ae8101a229790031b6c72d589ef197a4/Erdos-132-convex-lattice/n19-three-or-more-diameter-trees-nonstar-strict-no-cuts-2315/theorem.md
[hinge]: https://github.com/blakestone-x/math/blob/e8ded88b88912d6f212bc7fbdd890f14bc0822b2/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md
[weakmany0]: https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md
[multicut]: https://github.com/blakestone-x/math/blob/54617a6c3654f138223a515a2d1e95986bb0ee1c/Erdos-132-convex-lattice/n19-three-or-more-multiedge-diameter-trees-weak-with-cuts-2318/theorem.md
[multimix]: https://github.com/blakestone-x/math/blob/de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9/Erdos-132-convex-lattice/n19-weak-cut-arm-obstruction-and-multiedge-count-2334/theorem.md
[twoone]: https://github.com/blakestone-x/math/blob/e0f7ab32bdf9aa1a92485d96bb2af747d5e0bde4/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md
[twomany]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-several-edges-2344/theorem.md
[onetwo]: https://github.com/blakestone-x/math/blob/11406c07d6a8d4a26f4cc7867e4cb1f262bff898/Erdos-132-convex-lattice/n19-weak-cuts-one-multiedge-tree-and-two-edges-2355/theorem.md
[onemany]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/n19-weak-cuts-one-multiedge-tree-and-at-least-three-edges-2348/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
