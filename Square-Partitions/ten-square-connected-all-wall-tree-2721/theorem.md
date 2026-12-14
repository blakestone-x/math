# The all-wall single-tree branch cannot minimize the ten-square perimeter (2721)

Work in the open unit square. Internal interface length \(L\) counts each interface once and excludes the square boundary. Areas of the ten labels are exactly \(1/10\). A chamber is a geometric connected component of the regular representative, so the connected-label assumption below means there are exactly ten geometric chambers.

**Theorem.** An equal-area global BV minimizer whose ten labels are connected cannot have both of the following properties:

1. every chamber has positive trace on a wall; and
2. its internal interface graph, including its wall-tip endpoints but no wall pieces, is connected.

More explicitly, the ten-chamber incidences reconstructed below in this branch have \(L\ge4.230039\), while an exact rational equal-area competitor has \(L<4.23\). The proof rules out only this branch. It gives no label-connectivity theorem, no exclusion of additional corner components or interior chambers, and no global optimality or uniqueness result for a specified candidate.

## 1. Actual topology leads to a wall word and a decagon triangulation

Use [2673][regular] and [2681][holes] for finite regular embedded interfaces and Jordan chambers of a minimizer. In the notation of [2700][geometry], our assumptions give \(m=10,\ q=0,\ x=c-1=0\), where \(m\) is the geometric chamber count, \(q\) the number not contacting a wall, and \(c\) the internal component count. Its relations give \(N=8\) interior triples, \(W=10\) wall tips and \(e=17\) internal edges; the connected internal graph is a tree since its number of edges is one fewer than its number of vertices. In particular there are no closed interface components. Its wall-run argument shows that each chamber occupies one run between consecutive wall tips on the cyclic wall, with the four square corners owned by four distinct chambers: a chamber has at most one interval per side, cannot contact opposite sides, and in this \(x=0\) branch can contact two adjacent sides only by owning their corner. All four corners are away from tips by regularity.

Put vertices \(0,\ldots,9\) on the wall in that cyclic order, one in each chamber's run. The **wall word** \(w_i\) is \(1\) when run \(i\) passes a corner and \(0\) otherwise. There are four ones. Starting on the initial wall of run zero, the sides it contacts are obtained by advancing the wall index by \(w_i\) on run \(i\); a one means both the old and new wall, a zero means just the old. With square isometries and a choice of starting run, the initial outward normal can always be taken as the bottom normal, and the word can be normalized under cyclic shifts and reversal. The checker enumerates exactly sixteen such canonical words, testing all four-subsets and the full ten-vertex dihedral action.

For each internal edge draw a noncrossing dual arc from the boundary vertex of one incident chamber to the boundary vertex of the other. This is possible simultaneously: choose distinct transverse crossings on the open interface edges, and inside each Jordan chamber draw disjoint paths from its chosen boundary vertex to all designated crossing points, meeting only at that common boundary vertex. In a closed disk this is obtained by a homeomorphism to the round disk and chords from one boundary point; use the Jordan property and make the paths proper away from their selected endpoints. Thus the abstract adjacency is an outerplane drawing. Consecutive chamber pairs meet at an actual interface incident to their common wall tip, so the ten boundary pairs are all present. By [2694][repeat], there are no repeated **geometric** chamber adjacencies; distinct labels across regular open interfaces exclude loops. The other seven adjacencies can be straightened as noninterlacing diagonals in a convex decagon, since arcs with alternating distinct endpoints would cross by Jordan separation. Seven noncrossing diagonals triangulate the decagon: cutting by them yields eight polygons with total face side count \(10+2\cdot7=24\), so all eight are triangles.

For any fixed wall-word representative, a dihedral permutation preserving that word need only be tested once per orbit of triangulations. Relabeling the boundary runs and applying the corresponding cyclic shift or reflection of the four physical wall sides realizes the same labeled incidence problem. The wall set of each run is recovered by the old/new index rule, so a permutation preserving the corner marks respects that rule up to one square isometry, including when the starting run itself owns a corner. No formal quotient is taken by a graph transformation that changes the wall word without transforming the wall normals.

## 2. Exact lower bound from convex bodies

Assign to each of the ten chambers a nonempty convex hull \(K_i\) of integer planar points, using scale \(D=10^6\); let \(S_i=2|K_i|\) be the doubled lattice area, and let \(h_i\) be the usual support function. Distinct chambers \(i,j\) are **compatible** if every cross-distance between their hull vertices is at most \(D\). This implies \(h_i(n)+h_j(-n)\le D\) for every unit normal \(n\), since by convexity the same cross-distance bound holds for all points of the two hulls. For each outward square-wall normal \(n\), let \(Z_n\) be the maximum of \(h_i(n)\) over the incident chambers.

Apply planar anisotropic isoperimetry to each chamber extended by zero outside the square, as in [2504, Section 2][nine] (primary inequality: [Figalli, Maggi and Pratelli, equations (1.4) and (1.6)][fmp]). Translation of a body does not change the full perimeter integral, by zero total boundary-normal flux; thus the origin need not lie in every body. Degenerate nonempty convex hulls are allowed: approximate each by its parallel body \(K_i+\epsilon B\) and pass to the limit in the individual anisotropic inequality, by convergence of the area and uniform convergence of the supports. This gives
\[
             2\sqrt{|K_i|/10}
           \ \le\ \int_{\partial^*F_i}h_i(\nu_i)\,d\mathcal H^1.
\]
On an internal edge of adjacent chambers, the two outward normals are opposites and the two support contributions are together at most \(D\) times its length, provided every adjacency is compatible. On one square side the traces partition length one (tips and corners have zero length), so the total wall term there is at most \(Z_n\), including if some supports are negative. Summing,
\[
                 DL
       \ \ge\ \sum_{i=0}^9\sqrt{S_i/5}-\sum_{n}Z_n
       \ \ge\ \sum_{i=0}^9\operatorname{isqrt}(\lfloor S_i/5\rfloor)
                       -\sum_n Z_n .                                   \tag{1}
\]
Only this exact integer score is used in the certification; no stationarity angle or pressure enters (1).

## 3. Complete static cover

The checker builds the \(1430\) triangulations by the unique triangle incident to the closing edge \((0,9)\), recursing on the two resulting subpolygons. The same recursion applies to every subpolygon, with a two-vertex segment as the terminal case; this proves both coverage and absence of duplicates. A triangulation mask records all seventeen adjacencies. For each of the sixteen cyclic words up to reflection, take the least mask in each orbit under the stabilizer of that exact word. The verifier reconstructs every convex hull by the integer monotone-chain algorithm, computes all \(45\) potential pair compatibilities by squared integer distances, and tests (1) using shoelace areas and integer wall support maxima. It removes a target mask only when every edge lies in its certified compatibility mask. Each of the sixteen terminal uncovered-mask sets is empty.

Independent of any geometry generator, the static body files have this certified census. The last column is the minimum recorded score for that word divided by \(10^6\).

| Word | Orbit representatives | Body lists | Lowest certified floor |
|---|---:|---:|---:|
| `0010100101` | 382 | 378 | 4.230074 |
| `0010010101` | 729 | 709 | 4.230071 |
| `0010010011` | 715 | 684 | 4.230078 |
| `0001100011` | 382 | 366 | 4.230077 |
| `0001010101` | 729 | 650 | 4.230067 |
| `0001010011` | 1430 | 1315 | 4.230073 |
| `0001001101` | 1430 | 1153 | 4.230039 |
| `0001001011` | 1430 | 1211 | 4.230077 |
| `0001000111` | 729 | 483 | 4.230076 |
| `0000110011` | 715 | 572 | 4.230078 |
| `0000101101` | 715 | 467 | 4.230077 |
| `0000101011` | 1430 | 1070 | 4.230073 |
| `0000100111` | 1430 | 810 | 4.230077 |
| `0000011011` | 729 | 427 | 4.230076 |
| `0000010111` | 1430 | 629 | 4.230078 |
| `0000001111` | 715 | 205 | 4.230082 |

In total, \(15{,}120\) orbits (before quotient, \(16\cdot1430=22{,}880\) word/triangulation pairs) are covered by \(11{,}129\) body lists. The weakest floor is \(4.230039\). By [2543][upper], a rational polynomial-arc competitor has \(L<4.229706<4.23\). This proves the exclusion.

## Reproduction and scope

The sixteen files `body-00.b64` through `body-15.b64` each represent one exact ASCII base64 line plus an LF. The decoded gzip stream contains a JSON array consisting of its binary wall word and the list of body witnesses. A witness consists of ten lists of integer vertex coordinates. Both the compressed and decompressed hashes are in `archive.md`. No external optimizer is needed to check a witness: use
```bash
sha256sum -c SHA256SUMS
python3 -IB verify.py | diff -u replay.txt -
```

The optional `generate.py` records the numerical proposal search that selected the witness pools. Its version-dependent floating-point optimizer is not a proof input and a future generator replay need not reproduce identical bodies. Reproduction of the mathematical test uses the frozen static bodies and only standard-library integer arithmetic. This packet is computer-assisted, not external peer review. In particular the all-wall, single-interface-component argument is not a claim about the remaining connected-label branches or any fragmented-label minimizer.

[fmp]: https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf
[geometry]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[repeat]: https://github.com/blakestone-x/math/blob/75e316cf24e92482d1191ed17f76d8cd67d31fea/Square-Partitions/rectangle-repeated-geometric-adjacency-2694/theorem.md
[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/4805195a6c5d23d3804c48d107439721de6e43d3/Square-Partitions/nine-equal-area-square-connected-chamber-topology-2504/theorem.md
