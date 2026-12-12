# A four-root-color palette with diameter needs three active residues

**Reduction.** In the remaining split residue-\(\mathbb F_{16}\) quartic case at 17 points, if the root uses exactly four colors and includes the diameter, it must have at least three active norm residues, and every point has a root neighbor. This does not close that palette: three or four active residues remain.

Use the [independent split normalization and square exclusion](rare-distance-split-root-two-colors-17.md). With the diameter and three frequent root colors, and four frequent deeper colors, the root pair count satisfies \(58\le R\le64\). Every row/column has population at most nine since it uses four deeper colors. At a minimum-root-degree pivot \(t\le7\), write \(A,B,C\) for its exclusive row, exclusive column, and cell populations; then \(A+B+C+t=17\), \(A,B\ge8-t\).

If \(t=0\), necessarily \(A=B=8,C=1\) and \(R=64\). Both a row and column then have nine points, intersect just at the pivot, and use precisely the four deeper colors. Over a quartic with 2 inert, the [complete four-color nine-point census](rare-distance-ramification-parity-17.md) leaves only the two rational triangular shape types: the other two need a cubic ratio field or \(\sqrt3\), which cannot occur in this quartic (its dyadic completion is unramified). These two rational types both have squared palette proportional to \(\{1,3,4,7\}\) and at least 15 pairs in the shortest color, as in [the original split-grid proof](rare-distance-eisenstein-split-F4-17.md). Their shortest colors coincide because both use the whole deeper palette; their pair sets are disjoint since the two cores share only the pivot. Hence the shortest color would occur at least 30 times. But the 72 deeper pairs are split into four frequent colors and so each occurs exactly 18 times, a contradiction.

For \(t>0\) both shoulders are nonempty. If there are at most two active residues, the [characteristic-2 support argument](rare-distance-split-root-two-frequent-17.md) puts the board on exactly four occupied sites, with the outside cell either the rectangle's fourth corner or a third row and third column. For the rectangle \(R=AB+Ct\) and \(t\) is the smallest positive weight. Hence \(1\le t\le4\), \(C\ge t\), \(A+B=17-C-t\ge2t\), and
\[
 R\le \tfrac14(17-C-t)^2+Ct
 \le \tfrac14(17-2t)^2+t^2.
\]
The last inequality holds because the first expression is nonincreasing in \(C\) over this interval (its derivative is \(-\tfrac12(17-C-t)+t\le0\)). For integer \(t=1,2,3,4\) the resulting integer caps are \(57,46,39,36\), all below 58. In the nonrectangular alternative the outside cell is root adjacent to all other cells, so
\[
 R=AB+t(17-t)\ge(8-t)^2+t(17-t)=64+t>64.
\]
This is also impossible. No finite computation beyond the previously pinned four-color catalog and established support lemma is needed.
