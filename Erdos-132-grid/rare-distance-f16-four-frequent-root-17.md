# Five root colors are necessary in the split dyadic quartic case

**Reduction.** In the remaining split residue-\(\mathbb F_{16}\) dyadic case for a hypothetical real-quartic 17-point Erdős–Pach counterexample, the root layer contains at least **five actual colors**. The [prior four-color result](rare-distance-f16-four-root-with-diameter-17.md) already excludes a four-color root layer containing the diameter. Here we exclude the other four-color possibility, exactly four frequent root colors with diameter deeper. Together with the earlier one- through three-color exclusions and the residue pigeonhole upper bound, the necessary range is **five through seven root colors**, of which at least four are frequent. This is not a full quartic exclusion.

We use the same split-coordinate normalization, the same no-square fact, and the [same core bounds](rare-distance-split-root-two-colors-17.md). With four frequent root colors and three frequent deeper colors plus the diameter, the root pair count satisfies
\[
  72\le R\le136-3\cdot18-4=78.
\]
Every row and column uses just the four deeper colors, so has population at most nine. Pick a minimum-root-degree pivot point of degree \(t\le\lfloor2R/17\rfloor\le9\); let \(A,B\) count the exclusive row/column shoulders and \(C\) its cell population, with \(A+B+C+t=17\). Then \(A,B\ge8-t\).

## 1. Degree zero and empty shoulders

If \(t=0\), the entire root graph is the shoulder bipartite graph, giving \(R=AB\le (9-C)^2\le64\), contrary to \(R\ge72\).

If either shoulder is empty, say \(A=0\), the pivot column has \(C+B=17-t\le9\) points, so \(t=8\) or 9. Every point in that column has root degree at most \(t\): its only possible root neighbors are the \(t\) outsiders. The minimum-degree choice of pivot therefore makes **all** column-to-outside pairs root edges. They account for \(t(17-t)=72\) pairs.

If \(t=8\), the column is a nine-point four-color core. By [the complete four-color nine-point catalog](rare-distance-ramification-parity-17.md) it is a rational Gram-class-3 core: the other records require a cubic ratio field or \(\sqrt3\), neither available in this inert-dyadic quartic. Normalize within the usual Eisenstein metric so these nine anchor coordinates are rational. For an irrational outsider with coordinates \(x,y\in F\), choose a rational linear functional \(T\) which kills 1 but is nonzero on at least one of \(x,y\). For a rational anchor \((a,b)\),
\[
 T((x-a)^2+3(y-b)^2)=T(x^2+3y^2)-2aT(x)-6bT(y).
\]
This is a nonconstant affine function of the anchor. For **any fixed** squared color, rational or irrational, its anchors lie both on a level line of that function and on a circle about the outsider, so number at most two. Since all cross edges are root and there are only four root colors, the outsider can see at most eight anchors. This excludes an irrational outsider. If all points are rational in this frame, the rational-spectrum theorem excludes \(P\).

If \(t=9\), there are eight points in the pivot column and nine outside. Each outside point already has eight root neighbors in the column, so to meet the global minimum root degree nine it must have at least one root neighbor among the nine outsiders. There are at most \(78-72=6\) root edges among them. Choose within their induced root graph a minimum-degree point, necessarily of degree \(1\) (each vertex has degree at least one and the average is at most \(12/9\)). Use \(A',B'\) for its exclusive shoulders inside these nine points, and \(C'\) for its cell population. Their sum is eight, and the root pairs include at least \(A'B'+C'=(A'-1)(B'-1)+7\). To be at most six requires one shoulder empty (if both are at least one the product is nonnegative). Then eight of the nine outsiders share one axis. Every one of these eight must have a root neighbor in the nine-point outside graph, so all must be root adjacent to the unique remaining vertex, giving at least eight edges, a contradiction.

Thus \(t>0\) and both shoulders are nonempty.

## 2. At most two active norm residues

Apply the [previous characteristic-2 support classification](rare-distance-split-root-two-frequent-17.md). The digit support is four cells, either a two-by-two rectangle or the nonrectangle with outside digit \((w,w)\), \(w=1+\lambda\), \(\lambda^2+\lambda+1=0\), when the two root residues normalize to \(\{1,\lambda\}\).

In the rectangle \(t\) is the smallest of the positive cell populations, so \(t\le4\) and
\[
 R=AB+Ct\le\tfrac14(17-C-t)^2+Ct\le\tfrac14(17-2t)^2+t^2.
\]
The last bound follows from decreasing the value of \(C\) toward \(t\), using \(A+B=17-C-t\ge2t\). The integer caps for \(t=1,2,3,4\) are \(57,46,39,36\), all below 72.

In the nonrectangle the residue \(\lambda\) edges are exactly \(K_{C,t}\) across the pivot and outside cells. It cannot carry one frequent color (the monochromatic \(K_{2,3}\) obstruction and side sizes at most nine give fewer than 18 edges). If it carries two frequent colors, \(Ct\ge36\); with side sizes at most nine this requires both at least four, at least one at least five, impossible by the two-color \(K_{4,5}\) bound. If it carries three frequent colors, \(Ct\ge54\) gives \(C,t\ge6\). The other residue would then contain just one frequent color, yet includes the complete bipartite graph between the \(t\) outside points and all \(A+B\ge2\) shoulder points, a monochromatic \(K_{2,3}\). It cannot carry four colors because the other residue is active. Thus neither support is possible.

## 3. Three or four active residues

Normalize the pivot and chosen shoulder cells to \((0,0),(0,1),(1,0)\). With three active residues, the special palette \(\mathbb F_4^\times\) is excluded as in [the preceding diameter proof](rare-distance-f16-four-root-with-diameter-17.md): the normalized support lies in \(\mathbb F_4^2\); each monochromatic residue graph splits into disjoint cliques \(K_4\) on cells and its geometric edge count cannot exceed 17. Here three active residues and four frequent colors require two such mono frequent colors. For completeness, in a size-four cell clique four occupied sites would force four equidistant points, three occupied sites cannot allow a doubled cell because five equal-length edges require a within-cell squared ratio 3 with the root color (same dyadic valuation), and two occupied sites have edge cap equal to their population by the monochrome \(K_{2,3}\) bound.

For the remaining normalized palette orbits with three or four residues the [exact verifier](verify_f16_four_frequent_root_17.js) uses the same necessary support/weight approach as the [diameter-included enumeration](rare-distance-f16-four-root-with-diameter-17.md). Choose one palette representative under \(\mathbb F_{16}\) Frobenius and one orientation up to axes swap. Each shoulder digit set is a subset of the residue palette containing 1; each product of one digit from each shoulder must belong to the palette. For the outside support take any nonempty subset of up to nine outside digit cells compatible with these chosen cells and each other, using the exact product of digit differences. Assign positive integer weights of total 17, row and column caps nine, outside population \(t\le9\), and root pair bound 78. Require \(t\) to be the minimum root degree on the whole board.

For three active residues, exactly one carries two frequent colors and the others each carry one. For four residues all are monochromatic. A mono frequent residue must contain 18–24 pairs and has common-neighbor cap two; a mixed residue containing two frequent colors must contain 36–42 pairs and has common-neighbor cap eight (the two-color \(K_{2,9}\) bound). These edge windows come from the minimum of 18 per frequent color and the root total upper bound of 78. For two distinct points in the same cell, common neighbors are the full residue-neighbor set of that cell; for points in distinct cells use the intersection of those cell neighborhoods. Lower-bound weight one for every remaining occupied site allows monotone necessary pruning, as before. The checker validates the finite-field arithmetic directly and performs no real-coordinate search.

| Active residues | Palette representatives | Shoulder branches | Supports | Static surviving allocations | Complete weighted assignments | Minimum-pivot-degree assignments | Full residue-multiplicity allocations |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3, excluding \(\mathbb F_4^\times\) | 24 | 101 | 84 | 252 | 4,000 | 1,046 | 0 |
| 4 | 94 | 856 | 694 | 694 | 0 | 0 | 0 |

Thus the last possibilities for four frequent root colors, and hence for four actual root colors, are excluded. Replay with Node.js 18 or later (no packages or data inputs):

    node verify_f16_four_frequent_root_17.js

The reduction stops here. It does not rule out the split quartic case with five, six, or seven root colors.
