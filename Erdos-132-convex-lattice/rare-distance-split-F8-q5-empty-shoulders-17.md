# A five-frequent-root split-F8 pivot must have both shoulders

**Reduction.** Consider a hypothetical 17-point Erdős–Pach #132 counterexample at a split dyadic place with residue \(\mathbb F_8\). Suppose the root contains exactly five frequent colors and the diameter is deeper. No minimum-root-degree pivot can have an empty exclusive shoulder. The proof allows a ramified dyadic base completion. It does not address this palette with both shoulders positive or a five-actual-color palette with the diameter at root.

Use the [split normalization and core bounds](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md), and the [local absence of equilateral triangles and of \(\sqrt5\)](rare-distance-split-F8-large-root-17.md). The root count is \(90\le R\le96\), because five frequent colors are root and the deeper palette is two frequent colors and the diameter, with multiplicities at least \(18,18,4\). Each axis uses only three deeper colors, so it holds at most seven points by [Erdős–Fishburn, Theorem 1](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf). Choose a minimum-root-degree pivot, of degree \(t\le\lfloor2R/17\rfloor\le11\). If it has an empty shoulder, the \(17-t\) inside points occupy just one axis, so \(t=10\) or 11. Every inside point has at most \(t\) root neighbors, and hence must have all \(t\) outsiders as root neighbors by the minimum-degree condition.

## 1. Ten outsiders: the heptagon's four cosine levels

At \(t=10\) the seven inside points form a three-distance set. The same Erdős–Fishburn theorem classifies it as the regular heptagon or the regular hexagon plus its center. The latter contains an equilateral triangle and is impossible at the local split place. An outsider sees all heptagon anchors in the common palette of five root squared colors.

Normalize the heptagon circumradius to one. Every noncentral outsider lies on a reflection axis, because seven anchor distances in only five colors force an equal pair and hence the point lies on that pair's perpendicular bisector, a heptagon symmetry axis. A noncentral point lies on a unique such line. Orient its axis toward the vertex it contains and let \(t'\ne0\) be the signed radial coordinate. Its distinct squared distances to the seven anchors are the four levels
\[
         1+(t')^2-t'\,c_j,\qquad c_j=2\cos(2\pi j/7),\quad 0\le j\le3.
\]
For two noncentral outsiders, these two four-element level sets have at least three common values, since both are contained in a palette of size five. Equality of a level for signed radii \(t',u'\) gives the affine rule
\[
             c_k=(t'/u')c_j+\big((u')^2-(t')^2\big)/u'.
\]
Thus a common triple defines a nonzero-slope affine map sending three distinct elements of \(C=\{c_0,c_1,c_2,c_3\}\) into \(C\).

For three increasing labels \(a<b<c\), the ratio \((b-a)/(c-a)\) determines their ordered affine shape. A positive-slope map preserves this ratio, and a negative-slope map exchanges it with its complement. The [standalone cosine verifier](verify_heptagon_cosine_triples_17.js) checks that the four increasing triples of \(C\) have distinct ratios, and none is the complement of another (including itself). This is exact cross multiplication over \(\mathbb Q[s]/(s^3+s^2-2s-1)\) with \(s=2\cos(2\pi/7)\). The cyclotomic identity \(1+c_1+c_2+c_3=0\) gives the polynomial after the cosine recurrence, and it is irreducible by the rational-root test. The four values in increasing order are \(c_3,c_2,c_1,c_0\), since cosine decreases on the relevant angles in \([0,\pi]\). The script verifies four increasing matches (each triple to itself) and zero reversing matches.

Consequently the affine map for the common levels is the identity, and \(t'=u'\). All noncentral outsiders use that one signed radius, so there are at most seven possible positions, one per oriented reflection axis. The center contributes at most one more, for at most eight outsiders, contrary to ten. This geometric heptagon step does not require the heptagon to occupy one digit site, nor any unramified hypothesis.

## 2. Eleven outsiders: the 70 weighted rook boards

At \(t=11\), write \(A\) for the six inside points and \(B\) for the eleven outsiders. There are 66 root cross pairs, so the root graph induced by \(B\) has at most 30 edges. Each point of \(B\) has induced root degree at least five, since it has six inside root neighbors and full degree at least eleven.

If an axis among \(B\) contains six or more points, it has exactly six: any point in a larger group would have fewer than five possible root neighbors within \(B\). All six must then be joined by root edges to all five remaining outsider points, already accounting for all 30 permitted outside root edges. Thus the three groups of sizes \(6,6,5\) partition the deeper graph into three cliques, with \(D=40\) old pairs. Its two frequent old colors consume at least 36 pairs and the diameter at least four, so exactly four pairs have diameter. But in split residue \(\mathbb F_8\) no five-point set can use at most two colors: Erdős–Fishburn gives the regular pentagon as the only possibility, and its squared ratio would force \(\sqrt5\) into the field. Therefore each group of six has at least two diameter edges (with at most one, delete one vertex and obtain five at two colors), and the group of five at least one. This contradicts four. Thus both outsider axis caps are five.

Enumerate each sorted row and column partition of 11, with parts at most five, up to swapping the two partitions. For a cell of positive weight \(w_{ij}\) and margins \(r_i,c_j\), its root degree in \(B\) is \(11-r_i-c_j+w_{ij}\), at least five. The number of outside root edges is
\[
    55-\sum_i\binom{r_i}{2}-\sum_j\binom{c_j}{2}+\sum_{i,j}\binom{w_{ij}}{2}\le30.
\]
The [standalone rook verifier](verify_split_F8_q5_empty_shoulders_17.js) replays this finite enumeration: 37 partitions, 70 matrices, and exactly 30 outside root edges for every retained matrix. It also computes the maximum weight of a supported matching of cells, which is at most eight. Precisely two matrices reach eight:
\[
 \begin{pmatrix}0&4&1\\4&0&1\\1&0&0\end{pmatrix},\qquad
 \begin{pmatrix}4&0&1\\0&4&1\\1&0&0\end{pmatrix}.
\]

## 3. All six inside points in one site

Translate the inside site to \((0,0)\). All outside sites \((x,y)\) have nonzero digits, and the fixed radial residue \(\lambda=xy\) identifies a matching of outside sites, of population at most eight by Section 2. If its residue contains one actual color, it has at most one outside point by the monochromatic \(K_{2,3}\) obstruction. If it contains two actual colors, it has at most three outside points by the unconditional \(K_{4,6}\) two-color obstruction, taking four outsiders as the anchors and six inside points as their putative centers.

For this last bound, the [pinned four-anchor analysis](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/rare-distance-split-root-two-colors-17.md#2-the-needed-complete-bipartite-bounds) shows that collinear four anchors admit at most two centers, and nonconcyclic noncollinear four anchors at most four by the affine subset-sum count. For concyclic anchors, the same analysis **before using square-freeness** gives at most two fixed-point-free reflection axes, at most two noncentral centers on each, plus at most one circumcenter. Thus at most five centers even for square anchors. We invoke only this unconditional bound, not a square-free \(K_{4,5}\) bound.

The allocations of five actual root colors among active residues have radial population caps
\[
 \begin{array}{c|rrrrrrr}
 \text{allocation}&5&4+1&3+2&3+1+1&2+2+1&2+1+1+1&1+1+1+1+1\\
 \text{cap}&8&9&11&10&7&6&5 .
 \end{array}
\]
Only \(3+2\) can hold 11, and it requires a radial matching of population eight and the other radial class of population three. The two possible population-eight matrices above force this matching to be the two weight-four cells. The remaining three singleton sites in each matrix include two in the same column (or the same row after transpose). These cannot all occupy a single radial matching, a contradiction.

## 4. Starting from at least two occupied inside sites

Orient the inside axis to be the digit column \(y=0\), and normalize one inside site to \((0,0)\) and the first supported outside site of its matrix to \((1,1)\). Since all cross pairs are root, its product with \((0,0)\) shows \(1\in\mathcal R\), and its products with the inside digit positions show their set \(I\) is contained in \(1+\mathcal R\) and includes zero. Enumerate all possible residue palettes \(\mathcal R\) of size \(2\le h\le5\) containing 1 up to Frobenius, and all such \(I\) of size at least two. Enumerate each of the 70 matrices in both orientations, deduplicating identical profiles, which gives 135. A candidate outside digit pair \((x,y)\) must satisfy \(x\notin I\), \(y\ne0\), and \((x+a)y\in\mathcal R\) for each \(a\in I\). Products with the anchor \((1,1)\) and any other assigned outside site must agree with the specified axis sharing and have their residue in \(\mathcal R\) when nonzero. The small backtrack requires the exact two digit-equality relations of every matrix and checks every root residue, with smallest remaining domain first. It uses the exact field \(\mathbb F_2[Z]/(Z^3+Z+1)\); no old palette shape, unramified base, or square-free condition is used in this traversal.

| Active residues | Palette reps | Inside sets | Prepared matrix instances | Partial candidate assignments | Complete digit assignments |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 0 | 0 | 0 |
| 3 | 5 | 15 | 270 | 270 | 0 |
| 4 | 8 | 56 | 3,030 | 4,052 | 0 |
| 5 | 5 | 75 | 4,175 | 26,993 | 704 |

The verifier hard-checks that each of the 704 necessary digit descriptions has exactly two occupied inside sites and at least three outside points in a single site (largest outside weight three in 272 descriptions and four in 432). Therefore at least one inside site has at least two of the six inside points. Its cross product to that outside site has a single residue; with five active residues and five actual root colors it is monochromatic. This would give a monochromatic \(K_{2,3}\), impossible. The 704 profiles are not geometric realizations.

This completes both possibilities for an empty shoulder. Replay with Node.js 18 or later, no packages or inputs:

    node verify_heptagon_cosine_triples_17.js
    node verify_split_F8_q5_empty_shoulders_17.js
