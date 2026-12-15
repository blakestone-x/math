# Connected retained order eleven, for both 25 and 26 points (3193)

**Theorem.** Let S have 25 or 26 distinct planar points. Suppose its diameter graph has one edge-bearing component and its retained path has order eleven, suppressing only strictly intermediate true leaves in each original diameter fan. Then two distinct positive distances occur on at most |S| unordered pairs each. This leaves connected retained orders eight through ten at both sizes when combined with the earlier range exclusions. It does not settle disconnected forests or the unrestricted conjecture.

## 1. Radial band, with the original geometry retained

Use the notation of [3191][band14]: the second-largest distance is one and M=1/q for the displacement q at an actual selected fan. Suppose there are exactly twelve realized ranks, the point set is a forest, and each of the eleven nondiameter ranks is rich (more than |S| occurrences). For |S|≥25 the exact selected-eight-path interval tests are valid as necessary conditions. The explicit population audit in [3192, §1][order26] shows why: the test asks for at least 23 radial slots other than the pivot and selector, and a clique of size at least 21 besides the four original anchors. The remaining tests concern interval ranks, signs, compatibility, and the original eight path vertices. No cardinality deletion or preservation of ranks under deletion is used. The same audit applies to [3191][band14], whose only native changes from [3190][atlas] were its scale endpoints and a diagnostic root range.

Here use the exact same native source as [3191][native], compiling two closed intervals [12.9,13] and [13,14]. Its precheck uses the exact rational endpoints, and its interval filtering rounds outward. The two canonical ledger streams, comprising every word and every indexed root, are hashed in the replay. The independent ranges tile the full root domains with no duplicate or omitted root. The newly closed native cover is:

| Closed M interval | Words retained | Roots | Max split depth | Open |
|---|---:|---:|---:|---:|
| [12.9,13] | 5,761 | 136,268 | 26 | 0 |
| [13,14] | 5,533 | 127,666 | 29 | 0 |

The established bounds [3190][atlas] and [3191][band14] exclude M≥14, still by the same cardinality necessity. Thus any selected eight-path of the claimed orders in a twelve-rank failure would have M<12.9.

## 2. An eleven-vertex selected path requires M>12.9

A putative failure with one diameter tree at these orders has at most twelve ranks: at 25, thirteen require at least 12·26+10=322 pairs, more than 300; at 26 they require 12·27+10=334, more than 325. Here the retained eleven-path itself supplies at least ten diameter pairs. At most eleven ranks is already impossible by [3162][eleven]. The selection transfer from [3054, §1][selector], [3103][eight] supplies an actual selector with its two retained extremal supports along the eleven-path. Keep the selected pivot internal in an eight-vertex subpath. The original eleven-vertex path with that same selector has M>12.9 by the exact marked-turn atlas in [3191][band14] (the row for at least one component). This contradicts §1, excluding the failure. Combined with [3190][atlas] and the earlier small-order cases at 25 (including [3188][seven25]), and [3192][order26] at 26, only connected retained orders eight, nine and ten remain. □

**Reproduction.** Compile the unchanged source with the flags and closed scale endpoints in replay.txt. Each shard emits the whole word ledger but only its own interval of indexed root lines. check-join.py checks full disjoint coverage, exactly matching word ledgers, correct root sequence, zero unresolved, and matching aggregate totals; the canonical root stream is concatenated in increasing root order and never double-counts a boundary. Compare the output against replay.txt.

[atlas]: https://github.com/blakestone-x/math/blob/9515d1b84b313efcd56e7f491539256ba01ba77e/Erdos-132-convex-lattice/selected-eight-15-angular-atlas-3190/theorem.md
[eleven]: https://github.com/blakestone-x/math/blob/61e5f7e533238873670924465d281bde234b220f/Erdos-132-convex-lattice/eleven-label-connected-all-retained-orders-3162/theorem.md
[selector]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[eight]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[seven25]: https://github.com/blakestone-x/math/blob/4a76fead54ab48014a250c02414c27042f23f4d9/Erdos-132-convex-lattice/order25-seven-four-five-selectors-3188/theorem.md
[native]: https://github.com/blakestone-x/math/blob/c1ee4268fde7caed9cd197b1d7153c8adb6026f7/Erdos-132-convex-lattice/selected-eight-14-marked-turns-3191/verify.cpp
[band14]: https://github.com/blakestone-x/math/blob/c1ee4268fde7caed9cd197b1d7153c8adb6026f7/Erdos-132-convex-lattice/selected-eight-14-marked-turns-3191/theorem.md
[order26]: https://github.com/blakestone-x/math/blob/273d843e0c18a95e4f6db9ab5955dead7cc7123b/Erdos-132-convex-lattice/order26-connected-monotone-transfer-3192/theorem.md
