# The connected retained ten-path at orders 25 and 26 (3196)

**Theorem.** Let S be 25 or 26 distinct planar points whose diameter graph has exactly one edge-bearing component. If its retained path has ten vertices, it determines two distinct positive distances each occurring on at most |S| unordered pairs. Retention suppresses only original true leaves strictly intermediate among mates of a pivot; the point set and all pair counts are unchanged. This is not a result for other connected path orders or for arbitrary disconnected sets.

## Proof

In a failure the diameter graph is a forest and every nondiameter distance occurs on at least |S|+1 pairs [2199][forest]. The retained path uses nine original diameter pairs. Thirteen ranks would need at least \(9+12\cdot26=321>300\) pairs at 25 and \(9+12\cdot27=333>325\) at 26. At most eleven ranks in a connected failure are already excluded by [3162][eleven]. Thus the original palette has exactly twelve ranks.

Normalize the second-largest distance to one. The order-free original ledger [3054, §1][selection] supplies an actual selected pivot on the retained ten-path, with its actual two extremal mates retained [3103][eight]. Take eight consecutive vertices with this same pivot internal and both mates present. Put q for the original pivot-to-isolate displacement and M=1/q. The original ten-vertex path in the one-component row of [3190, §2][atlas] gives \(M>54/5=10.8\).

Conversely, the native exclusions of [3190][atlas], [3191][marked], [3193, §1][preceding], and [3194][outside] collectively exclude \(M\ge12.5\) on a selected eight-path with the original twelve ranks. Use only the *local native cover* of [3194][outside], not its hypothesis of two components for the final angular implication. These radial and signed-candidate tests merely require at least 23 sites besides the pivot and selector and at least 21 signed clique sites outside the four fixed anchors. Hence they apply to the original 25- and 26-site geometry, as verified in [3192, §1][monotone]. There is no deletion or transfer of multiplicity to a smaller point set.

In \([10.8,12.5]\) run the unchanged [3194 native source][native] in the following three closed bands. The fractional scale endpoints are exact (compile-time integer tenths), and the interval filters round outward. Each root is covered exactly once in its band; the shared real endpoints of distinct bands are intentionally covered twice. The canonical word and root streams, with full range and rejection checks, are in replay.txt.

| Closed M interval | Retained words | Roots | Open |
|---|---:|---:|---:|
| [10.8,11] | 13,461 | 318,824 | 0 |
| [11,12] | 11,075 | 271,403 | 0 |
| [12,12.5] | 7,556 | 173,987 | 0 |

All three exclusions give \(M<10.8\), contradicting the original ten-path angular bound. □

In combination with [3193][preceding] and the earlier connected exclusions, only retained orders eight and nine remain in the connected case at 25 and 26. The unrestricted conjecture and other disconnected cases remain open.

**Reproduction.** Compile each band from the same full source. check-join.py verifies contiguous disjoint indexed-root coverage, common word streams, every root closed, and exact canonical stream hashes. Compare against replay.txt.

[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[atlas]: https://github.com/blakestone-x/math/blob/9515d1b84b313efcd56e7f491539256ba01ba77e/Erdos-132-convex-lattice/selected-eight-15-angular-atlas-3190/theorem.md
[eleven]: https://github.com/blakestone-x/math/blob/61e5f7e533238873670924465d281bde234b220f/Erdos-132-convex-lattice/eleven-label-connected-all-retained-orders-3162/theorem.md
[preceding]: https://github.com/blakestone-x/math/blob/cfd6497cf7dae9fb906f04532c96f8644662baf9/Erdos-132-convex-lattice/connected-eleven-order25-and26-3193/theorem.md
[monotone]: https://github.com/blakestone-x/math/blob/273d843e0c18a95e4f6db9ab5955dead7cc7123b/Erdos-132-convex-lattice/order26-connected-monotone-transfer-3192/theorem.md
[selection]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[eight]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[marked]: https://github.com/blakestone-x/math/blob/c1ee4268fde7caed9cd197b1d7153c8adb6026f7/Erdos-132-convex-lattice/selected-eight-14-marked-turns-3191/theorem.md
[native]: https://github.com/blakestone-x/math/blob/4744fd44cfe3f0d00b843439ed2b039df4e3a297/Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/verify.cpp
[outside]: https://github.com/blakestone-x/math/blob/4744fd44cfe3f0d00b843439ed2b039df4e3a297/Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/theorem.md
