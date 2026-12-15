# Disconnected diameter forests with an actual selected eight-path (3194)

**Theorem.** Let S have 25 or 26 distinct planar points. Suppose its diameter graph has at least two edge-bearing components. In one component, take the retained path obtained by suppressing only true leaves strictly intermediate in their original diameter fan. Suppose it has at least eight vertices and an actual diameter-isolate at unit distance from both retained neighbors of one of its internal pivots, using units in which the second-largest distance is one. Then two distinct positive distances each occur at most |S| times. No conclusion is asserted for disconnected sets without such a selected pivot on a sufficiently long path.

## Proof

Assume a failure. Its original diameter graph is a forest by [2199][forest]; the diameter is rare and the other ranks each occur at least |S|+1 times. The long path and a separate edge give at least eight original diameter pairs. Thirteen ranks are impossible because \(8+12\cdot26=320>300\) at order 25 and \(8+12\cdot27=332>325\) at order 26. At most eleven ranks is impossible by [3103][eight], which allows more than one component in the presence of an actual selected eight-path. Hence the palette has exactly twelve ranks. Take eight consecutive retained sites around the selected pivot, keeping it internal and retaining its two actual unit supports; this is possible at any interior position on the longer path.

Let \(q\) be the displacement between that pivot and its selector, and \(M=1/q\). The original angular row of [3190, §2][atlas] for at least two edge-bearing components and a selected eight-path gives \(M>12.5\). In particular this geometric bound counts the additional angular jump and uses an original disjoint diameter edge; it does not treat an isolate as a second component or change the palette by deleting sites.

Conversely all \(M\ge12.9\) are impossible by the bands in [3193, §1][eleven], [3191][mark] and [3190][atlas]. The native necessary tests retain at least 23 sites outside the pivot/selector and at least 21 signed clique sites outside the four anchors, not exactly those populations. Thus they apply to the original twelve-rank failure at either 25 or 26 without deleting a point, as audited in [3192, §1][monotone].

For the remaining closed interval \([12.5,12.9]\), use the unchanged native source of [3193][native] with \(\mathrm{LO10}=125,\mathrm{HI10}=129\). The precheck uses the exact fractional scale floor, and bounding intervals round outward. Every one of the 151,239 indexed roots from the 6,989 retained radial words closes. The replay checks the complete word ledger and all roots, not just the aggregate counts. This contradicts \(M>12.5\) and proves the theorem. □

The corresponding connected open orders at both sizes are still eight, nine and ten. Disconnected forests with all selections on shorter retained paths, or with no selection, are not covered. The theorem is not a complete order-25 or order-26 result.

**Reproduction.** Use the exact source and checker with the commands and canonical stream fingerprints in replay.txt. The shard checker requires complete disjoint coverage and zero open roots.

[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[atlas]: https://github.com/blakestone-x/math/blob/9515d1b84b313efcd56e7f491539256ba01ba77e/Erdos-132-convex-lattice/selected-eight-15-angular-atlas-3190/theorem.md
[eight]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[mark]: https://github.com/blakestone-x/math/blob/c1ee4268fde7caed9cd197b1d7153c8adb6026f7/Erdos-132-convex-lattice/selected-eight-14-marked-turns-3191/theorem.md
[monotone]: https://github.com/blakestone-x/math/blob/273d843e0c18a95e4f6db9ab5955dead7cc7123b/Erdos-132-convex-lattice/order26-connected-monotone-transfer-3192/theorem.md
[native]: https://github.com/blakestone-x/math/blob/cfd6497cf7dae9fb906f04532c96f8644662baf9/Erdos-132-convex-lattice/connected-eleven-order25-and26-3193/verify.cpp
[eleven]: https://github.com/blakestone-x/math/blob/cfd6497cf7dae9fb906f04532c96f8644662baf9/Erdos-132-convex-lattice/connected-eleven-order25-and26-3193/theorem.md
