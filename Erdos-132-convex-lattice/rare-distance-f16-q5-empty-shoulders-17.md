# A five-frequent-root pivot cannot have an empty shoulder

**Reduction.** In the remaining split dyadic \(\mathbb F_{16}\) quartic case for a hypothetical 17-point Erdős–Pach counterexample, suppose the root contains exactly five frequent colors and the diameter is deeper. A point of minimum root degree cannot have an empty row or column shoulder. This closes only the empty-shoulder subcase of this palette; the case of two nonempty shoulders remains to be tested.

We use the preceding [split normalization and core bounds](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md), and the locally split unramified quartic field with no \(\sqrt3\) and no real cubic subfield. Root pairs are precisely pairs of sites in different rows and columns. With five frequent colors and two frequent plus diameter deeper, the root total \(R\) satisfies
\[
  90\le R\le136-2\cdot18-4=96.
\]
Every row and column uses at most three deeper colors, so has population at most seven. A minimum-root-degree pivot has degree \(t\le\lfloor2R/17\rfloor\le11\). If a shoulder is empty, all points except the outsiders of this pivot lie on a single axis through its cell. Denote this *inside axis group* by \(A\) and the outsiders by \(B\), so \(|A|=17-t\le7\), \(|B|=t\), and \(t\in\{10,11\}\). Every point of \(A\) has at most \(t\) root neighbors because no pair within \(A\) is root. Minimality of \(t\) forces every pair between \(A\) and \(B\) to be root.

## 1. Ten outsiders

If \(t=10\), the seven-point axis group \(A\) uses at most three colors, so it is the centered regular hexagon or the regular heptagon by the Erdős–Fishburn classification used in [the earlier split-grid proof](../Erdos-132-grid/rare-distance-eisenstein-split-F4-17.md). The latter is impossible because the squared ratio of its second chord to its side generates a cubic field. For the centered hexagon every outsider has all its distances to the hexagon and its center in the five root colors, of strictly smaller local norm valuation than the six side distances in the inside group. The [already proved five-cross-color hexagon obstruction](../Erdos-132-grid/rare-distance-eisenstein-split-F4-17.md), Section 4, therefore applies: too many outsiders for a single axis orbit; every multiorbit case either fails the palette equalities or puts the entire set in one rational Eisenstein frame, impossible. Its needed exclusion \(\sqrt3\notin F\) holds because \(K/\mathbb Q_2\) is unramified.

## 2. Eleven outsiders: the underlying boards

Now \(t=11\), \(|A|=6\) and \(|B|=11\). The 66 cross pairs are root. Consequently within \(B\) each vertex has at least five root neighbors (global minimum degree is 11), and at most 30 root pairs occur there. If an axis among \(B\) has at least six points, it has exactly six, since any member would otherwise have fewer than five root neighbors. Its six points each have all five others as root neighbors, using all 30 available root edges in \(B\). The remaining five points have no root edges among themselves, and the six share their axis. Therefore the global deeper graph consists of three complete groups of populations \(6,6,5\), with exactly 40 deeper pairs. The two frequent deeper colors each have at least 18 pairs, and the diameter has at least four; hence their respective multiplicities are exactly \(18,18,4\). Every six-point group would need at least two diameter pairs: after removing at most one incident vertex, fewer than two diameter pairs would leave a five-point regular pentagon, and the removed vertex would see four or five of its anchors at old pentagon chord lengths, impossible by [the pentagon old-radius lemma](../Erdos-132-grid/rare-distance-all-residue-F4-17.md), §2(i). Thus the \(5\)-point group has no diameter pair and exhibits the common old pentagon palette. The same lemma, §2(ii)–(iii), now requires at least three diameter pairs within each \(6\)-point group, impossible.

We may therefore restrict the induced rook board on \(B\) to row and column populations at most five. Enumerate every sorted row and column partition of 11 with parts at most five. For a cell of positive population \(w_{ij}\) and row/column sizes \(r_i,c_j\), the induced root degree of a point there is \(11-r_i-c_j+w_{ij}\), which must be at least five. The root-pair total is
\[
  55-\sum_i\binom{r_i}{2}-\sum_j\binom{c_j}{2}
    +\sum_{i,j}\binom{w_{ij}}{2}\le30 .
\]
The [exact checker](verify_f16_q5_empty_shoulders_17.js) tries every nonnegative integer matrix with those margins, checking the degree condition for each positive cell and the edge cap by an incrementally nondecreasing sum. It keeps one order of row/column partitions up to transpose and enumerates all needed placements within each pair. It finds 70 labeled weighted matrices, all having exactly 30 root edges. No actual distance assignments are made by this rook enumeration. For later use, the maximum weighted matching of supported cells (at most one cell from each row/column, weight the site population) is at most eight; exactly two matrices reach eight, namely
\[
 \begin{pmatrix}0&4&1\\4&0&1\\1&0&0\end{pmatrix},
 \qquad
 \begin{pmatrix}4&0&1\\0&4&1\\1&0&0\end{pmatrix}.
\]
The checker computes these maxima by trying all partial matchings, including the option to skip each row.

## 3. One digit among the six inside points

Normalize the inside site to \((0,0)\). Every occupied outside cell \((x,y)\) has both components nonzero (all cross pairs with the inside are root). Its radial norm residue is \(xy\). For each fixed nonzero residue, the outside sites with that radial value constitute a matching of digit rows and columns, since fixing either component determines the other. Thus at most eight outsiders have any single radial residue. Moreover, if a residue carries one frequent actual color, then at most one outsider has that radial residue (two would give a monochrome \(K_{2,3}\) against the six inside). If a residue carries exactly two actual frequent colors, then at most three outsiders have it: four outsiders against the six inside would give \(K_{4,5}\) across two colors, impossible without squares by [the earlier cross-color lemma](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md).

The distributions of five frequent colors among their active norm residues are the partitions of 5. For the allocations \(5\), \(4+1\), \(3+1+1\), \(2+2+1\), \(2+1+1+1\), and \(1+1+1+1+1\) the corresponding sums of these radial population caps are \(8,9,10,7,6,5\), all less than the eleven outsiders. This remains true if some active residue occurs only on outside/outside pairs, as then its radial population is zero. The only remaining allocation \(3+2\) forces exactly eight outsiders of one residue and three of the other. By the matching census, the eight must be the two weight-four cells in one of the two displayed matrices; those are the only ways to achieve matching weight eight. The other three singleton sites include two in the same column (or same row after transpose), so they cannot share one radial norm residue. This removes the one-digit inside case.

## 4. At least two inside digits: bounded finite-field check

Orient the axes so that \(A\) has second digit 0. After translating and scaling the two coordinates independently, make one occupied inside site \((0,0)\) and the first occupied site of the chosen outer matrix \((1,1)\); the latter differs in both coordinates from every inside site. All local root norm residues change by one common nonzero scalar under this scaling. The active root residue set \(R\) therefore contains 1. A cross pair from \((u,0)\) on the inside to \((1,1)\) has residue \(u+1\), so the inside coordinate set \(I\) satisfies
\[
             0\in I\subseteq 1+R.
\]
The number of actual root colors is five, giving \(2\le |I|\le|R|\le5\) in this case. The inside **weights** need not be assigned at all, since the digit support alone will fail.

Take each of the 70 outside matrices in both orientations and deduplicate exact matrices, giving 135 oriented boards. Frobenius permits retention of one least representative of each active residue palette with 1, since squaring fixes the normalized sites and preserves every product and axis equality. For each such palette of sizes 2 through 5 enumerate every set \(I\subseteq1+R\) containing 0 and containing at least two elements. A possible outside site \((x,y)\) must have \(x\notin I,\ y\ne0\), and \((x+u)y\in R\) for every \(u\in I\). Its pair to the normalized outer site also obeys the root residue condition if it differs in both digits. Using precisely these digit pairs, the exact backtrack assigns each supported outside matrix cell a pair. It requires the two digit-equality relations to agree exactly with equal matrix rows and equal matrix columns, and the product of differences of every anti-rook pair to belong to \(R\). Whenever a site is assigned, intersect every future site's domain with its compatibility set; an empty domain rules out the branch. For speed choose the smallest remaining domain at each step. Every possible normalized digit assignment is included; no extra frequency or geometric condition is used. The exact counts are:

| Active residues | Palette representatives | Inside digit sets tested | Instances with initially nonempty site domains | Partial assignments | Complete digit assignments |
|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 4 | 0 | 0 | 0 |
| 3 | 25 | 75 | 270 | 330 | 0 |
| 4 | 94 | 658 | 14,040 | 15,546 | 0 |
| 5 | 257 | 3,855 | 97,545 | 125,969 | 0 |

Thus neither single-site nor multisite inside support is possible for eleven outsiders, completing the empty-shoulder reduction. The checker uses Node.js 18 or later, no inputs or external packages:

    node verify_f16_q5_empty_shoulders_17.js
