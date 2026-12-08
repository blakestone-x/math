# Five root colors cannot include the diameter in the split dyadic quartic case

**Reduction.** In the remaining split residue-\(\mathbb F_{16}\) dyadic case for a hypothetical real-quartic 17-point counterexample to Erdős–Pach #132, the root layer cannot consist of exactly four frequent colors and the diameter. The [earlier result](../Erdos-132-grid/rare-distance-f16-four-frequent-root-17.md) requires at least five actual root colors. This further proves that at least **five root colors are frequent**: if there are exactly five root colors, the diameter is deeper. It still leaves the cases of five frequent roots or of six or seven total root colors.

Use [the usual split normalization](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md) and the global 17-point frequency bounds. Root pairs are precisely those differing in both split digits; one exact squared color cannot mix root and deeper pairs or split across norm residues within the root. Under the palette assumed here, exactly three frequent colors are deeper, so
\[
   76=4\cdot18+4\le R\le136-3\cdot18=82
\]
for the root pair count. Every row and column uses at most three deeper distances, and so has population at most seven. Pick a minimum-root-degree pivot \(t\le9\). Its exclusive row/column populations satisfy \(A,B\ge10-t\ge1\). The \(t=0\) case and every palette with at most two active residues are [already excluded analytically](rare-distance-f16-five-root-diameter-two-residues-17.md). We therefore have \(1\le t\le9\), two positive shoulders, and three to five active norm residues.

## 1. The finite support workload

Normalize the pivot cell and one occupied site in each shoulder to \((0,0),(0,1),(1,0)\); this scales the root norm residues so that 1 is active. For each possible number \(k=3,4,5\) of residues enumerate palettes \(\mathcal R\subset\mathbb F_{16}^\times\) of size \(k\) containing 1, taking one representative under field Frobenius. A shoulder's digit set is a subset of \(\mathcal R\) containing 1, since comparison with the normalized opposite shoulder gives that digit as the root residue. The product of any digit from each shoulder must also belong to \(\mathcal R\). Take one order of shoulder sets under transpose. These normalizations only quotient equivalent necessary finite-field conditions.

For the outside support, list every site whose two digits are nonzero and whose anti-rook root pairs to the already chosen sites have allowed norm residues. Enumerate its compatible subsets recursively: after selecting one outside site, retain only later sites whose root pair to it (if any) has allowed residue. A completed outside support has size at most nine and uses all candidate root residues together with the pivot and shoulders. This determines a finite, fully specified enumeration:

| Active residues | Raw palettes | Frobenius reps | Shoulder branches | Compatible supports using all residues | Max outside candidates per branch | Max support size | Unrestricted weight upper bound |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 91 | 25 | 111 | 5,191 | 9 | 16 | 48,081,960 |
| 4 | 364 | 94 | 856 | 694 | 11 | 8 | 3,067,908 |
| 5 | 1,001 | 257 | 5,112 | 13,406 | 17 | 12 | 106,337,998 |

The last column sums the unrestricted positive-composition count \(\binom{16}{s-1}\) over supports of \(s\) sites, before any row/column, outside-population, or color pruning. It is an upper bound on finite integer profiles, not a count of distinct real configurations. In particular the scan never blindly iterates over arbitrary point subsets or over real coordinates. The [independent workload checker](verify_f16_five_root_workload_17.js) replays these counts with no inputs.

## 2. Necessary residue constraints

For every palette, enumerate allocations with \(f_\lambda\ge0\) frequent colors and \(d_\lambda\in\{0,1\}\) diameter indicator at each active residue \(\lambda\), requiring \(f_\lambda+d_\lambda\ge1\), \(\sum f_\lambda=4\), \(\sum d_\lambda=1\). Its weighted root pair count \(E_\lambda\) must lie in
\[
  18f_\lambda+4d_\lambda\ \le\ E_\lambda\ \le\ 18f_\lambda+4d_\lambda+6 .
\]
The upper bound uses total \(R\le82\) and a combined lower bound of 76 for the five colors. Each edge between supported sites has multiplicity the product of their populations.

The following constraints are universal for the **whole residue graph** in the indicated allocation. For a pair of vertices chosen in two distinct digit sites take the intersection of their residue neighborhoods; for a pair of distinct vertices in a single site (population at least two), take that site's full residue neighborhood. The common-neighbor population cannot exceed the indicated cap.

| Actual colors within that residue | Cap on common neighbors | Additional complete bipartite obstruction at the final check |
|---|---:|---|
| Diameter alone | 1 | — |
| One frequent alone | 2 | — |
| One frequent and the diameter | 7 | \(K_{4,4}\) |
| Two frequent colors | 8 | \(K_{4,5}\) |
| Three colors | No extra test | — |

These come respectively from the diameter \(K_{2,2}\), the monochromatic \(K_{2,3}\), and the [diameter and ordinary two-color bipartite bounds](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md). No new assertion is made about three-color bipartite geometry.

We also use elementary monochromatic tests.
- Four distinct sites forming a clique of a monochromatic residue would give four equidistant points in the real plane. A triangle of such sites cannot have any doubled site: five equal root edges on four points would force the within-site squared color to be three times the root color, as the two completions of the same equilateral base, but 3 is a dyadic unit while within-site edges are deeper.
- A monochromatic **diameter** triangle of sites cannot have a disjoint diameter edge. Disjoint plane diameter edges cross properly. None of the four endpoints can lie in the convex hull of the other three: strict convexity would make the distance from that point to its diameter partner less than the maximum distance. In a convex quadrilateral, if the two disjoint diameter edges are sides, the diagonals have strictly greater total length than those two sides (sum the strict triangle inequalities through the diagonal intersection), which is impossible. Thus an edge disjoint from the triangle's vertices would have to cross all three sides, impossible.
- If all edges of a given monochromatic **frequent** residue have first-coordinate differences in just one multiplicative coset \(a_0\mathbb F_4^\times\), that color is not frequent. For fixed norm residue \(\lambda\), the permitted increments restricted to that coset, together with zero, are
  \[
    \{\, (a_0 u,(\lambda/a_0)u^2):u\in\mathbb F_4\,\},
  \]
  an additive subgroup. The site graph for that direction therefore consists of disjoint \(K_4\)'s. In any such clique, at most three sites can be occupied. With three sites all are singletons by the previous triangle argument, contributing three edges on three points; with two sites the monochrome \(K_{2,3}\) bound gives at most as many edges as points. Thus the whole color contributes at most 17 edges. This proof does not assume that the whole support belongs to \(\mathbb F_4^2\).

## 3. Exact weighted scan

The [standalone checker](verify_f16_five_root_with_diameter_17.js) verifies the arithmetic of the polynomial field \(\mathbb F_2[z]/(z^4+z+1)\), including inverses and the encoding of the \(\mathbb F_4^\times\) subgroup. It applies the above support enumeration and color allocations, and assigns positive weights totaling 17, with row/column caps seven and outside population \(t\le9\). At a partial assignment, give each unassigned occupied site its lower-bound weight one. The partial residue edge counts and common-neighbor counts, evaluated at these lower weights, can only increase as additional weight is assigned. Therefore the upper windows and pair caps give valid monotone pruning. Shared-site pairs are tested once their population is at least two, and the doubled-triangle condition is enforced when a site gets its assigned weight. At completion, also require \(t\) to be the minimum root degree among all inhabitants and apply all lower frequency windows.

The last column of the following table tests for the larger mixed-residue obstructions in Section 2. A search of left-site subsets accumulates their assigned weights until at least four vertices are available, while intersecting common-neighbor site masks. Sufficient right population supplies a forbidden complete bipartite graph: a left site itself is not in this common neighborhood because there are no loops, so the two sides are disjoint. The search can stop when the common-neighbor weight is already too small, as it only decreases.

| Active residues | Supports | Static surviving allocations | Complete weighted assignments | Minimum-pivot-degree assignments | Full frequency-window allocations | After larger mixed bipartite checks |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 5,191 | 1,649 | 1,320 | 580 | 8 | 0 |
| 4 | 694 | 2,811 | 24 | 12 | 0 | 0 |
| 5 | 13,406 | 5,255 | 0 | 0 | 0 | 0 |

All eight full allocations in the three-residue case violate the mixed two-frequent-color \(K_{4,5}\) bound; no geometry beyond the listed tests is needed. Thus every necessary weighted profile is ruled out. Counts may include different descriptions of an identical board, and nothing is inferred about realizability from any intermediate count.

Reproduce with Node.js 18 or later, no packages or external data:

    node verify_f16_five_root_with_diameter_17.js

This proof addresses exactly five root colors including the diameter, not five frequent root colors with deeper diameter.
