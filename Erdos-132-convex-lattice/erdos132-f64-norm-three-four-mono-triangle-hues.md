# Three monochromatic triangle hues, or four with the #132 frequency conditions

Retain the scoped all-root scalar-\(\mathbb F_8^\times\) norm-plane model in residue \(\mathbb F_{64}\): there are 17 distinct occupied sites, eight actual squared colors, seven active norm hues, one hue carrying two actual colors, and no full \(\mathbb F_4\)-lines. Normalize the doubled hue to 1. An \(\mathbb F_4\)-collinear triple in a monochromatic hue gives an equilateral triangle in the original plane.

**Geometry-only conclusion.** At least three distinct monochromatic hues carry such triples.

**Counterexample-frequency conclusion.** At least four distinct monochromatic hues carry such triples if the ordinary 17-point #132 conditions hold (the diameter occurs on 4–10 pairs, and all seven other colors occur on at least 18 pairs).

These are restrictions within the specified scalar-subfield branch, not a closure. In particular no ratio between the two actual colors of hue 1 is assumed.

## Cover and symmetry

The [previous exact theorem](erdos132-f64-norm-two-mono-triangle-hues.md) gives at least two monochromatic triangle hues. To prove the next threshold, suppose the number is exactly \(m\), first for \(m=2\), then for \(m=3\) using the result for \(m=2\). There are respectively five and eight Frobenius orbits of \(m\)-subsets of \(k^\times\setminus\{1\}\), where \(k=\mathbb F_8\). Use a representative permitted set \(D\) from each orbit. The bit labels in the table below are for the exact field \(\mathbb F_2[Z]/(Z^6+Z+1)\).

Take the least hue \(r\in D\), which occurs on a monochromatic triple under the exact-\(m\) assumption. Translate a vertex to zero, order the other two sides along their \(\mathbb F_4\)-line so the quotient is a fixed \(\omega\in\mathbb F_4\setminus\mathbb F_2\), and multiply by an element of norm one. This makes the distinguished triple \(A=\{0,a,\omega a\}\) for a fixed \(a\) of norm \(r\). The five affine planes through its line cover all sites outside that line exactly once. Fourteen more sites imply that at least one such plane contains at least six sites. The checker tests candidate intersections of sizes six through ten; none of size ten pass the necessary tests, so exact six- through nine-site seeds suffice. The already excluded fourth point on the anchor line is not eligible. Within these five planes, reduce seeds by the six maps preserving \(A\) among
\[
  x\longmapsto u(x+b)^{2^j},
  \qquad N(u)=1,\quad b\in A,\quad j\in\{0,3\}.
\]
These maps preserve every hue of \(k\), both subfield structures, and every tested predicate. They only normalize the finite problem.

The tests are the same as before: no \(\mathbb F_4\)-triple outside the doubled hue and \(D\), no full \(\mathbb F_4\)-line, no \(k\)-independent binary parallelogram with all hues monochrome, and bipartiteness of each fixed-step doubled-token incompatibility graph. All are necessary. A passing seed need not be realizable.

## Exact completion and frequency filter

For an exact seed, complete it outside its plane. Two outside points are statically compatible if adjoining both to the seed passes the tests. During recursion, prune any candidate that fails a singular extension to the current prefix. To bound the remaining clique size, greedily partition the static compatibility graph on the current list into independent color classes. Any clique in the prefix through class \(j\) has size at most \(j\). Traverse the class-ordered vertices backwards, retaining prior compatible vertices after each addition; a branch is discarded only if the stated upper bound cannot bring it to 17. This coloring is just a checked clique-size overestimate, not a heuristic rejection. Every geometry-consistent terminal board has its seven exact hue multiplicities counted.

For the frequency test write \(E_1\) for the doubled-hue count. If it contains the diameter and a frequent color, then \(22\le E_1\le28\) and the six monochromatic counts must all be at least 18. If both its colors are frequent, then \(36\le E_1\le42\) and the other counts must consist of five at least 18 and one in \([4,10]\). These are exhaustive necessary windows from 136 total pairs. Frequency is tested only at completed supports.

| Permitted hue set \(D\) | Raw seeds | Normalized seeds | Nodes | Completed descriptions | Pass frequency |
|:---|---:|---:|---:|---:|---:|
| 14,15 | 158 | 35 | 4,746 | 0 | 0 |
| 14,22 | 224 | 46 | 5,219 | 0 | 0 |
| 14,23 | 296 | 59 | 4,772 | 0 | 0 |
| 14,24 | 128 | 28 | 3,366 | 0 | 0 |
| 15,22 | 221 | 43 | 3,701 | 0 | 0 |
| 14,15,22 | 390 | 81 | 15,425 | 24 | 0 |
| 14,15,23 | 347 | 71 | 11,164 | 0 | 0 |
| 14,15,24 | 179 | 40 | 9,653 | 0 | 0 |
| 14,15,25 | 335 | 69 | 16,261 | 5 | 0 |
| 14,22,24 | 236 | 50 | 11,631 | 0 | 0 |
| 14,22,25 | 410 | 82 | 13,562 | 0 | 0 |
| 14,23,25 | 1,130 | 214 | 58,789 | 349 | 0 |
| 15,22,24 | 344 | 65 | 11,761 | 0 | 0 |

For \(m=2\), all five searches terminate within 21,804 nodes with zero completed geometric descriptions. For \(m=3\), the eight searches visit 148,246 nodes, giving 378 completed necessary descriptions but zero frequency passes. Descriptions need not be distinct residue supports up to all symmetries and are not real realizations. Thus the first conclusion is geometry-only while the second is conditioned on the multiplicity windows.

Run \(\texttt{node verify_f64_norm_three_four_mono_triangle_hues_17.js}\), standalone with no packages or inputs. A hard node bound aborts if exceeded. The checker asserts all table entries and totals.
