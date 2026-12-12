# Two persistent circular collisions are one localized shift defect

For a circle \(q_n\) on labels \(1,\ldots,n\), define two circles on labels \(1,\ldots,n-2\):
\[
 S_n=q_n|_{[1,n-2]},\qquad
 T_n=(q_n|_{[3,n]})-2.
\]
The circles inherit the oriented order of \(q_n\). Subtracting two means relabeling each retained value \(v\) by \(v-2\), not rotating the order by two positions.

For a fixed \(b\in [1,n-2]\), the cyclic three-deletions
\[
 A_b=\{1,2,b+2\},\qquad B_b=\{b,n-1,n\}
\]
agree exactly when deleting \(b\) in both \(S_n\) and \(T_n\) gives the same circular word. This is just relabeling: before standardizing the length-\(n-3\) words, both sides have label sets \([1,n-2]\setminus\{b\}\) once the second interval is translated. The two observed persistent cases use \(b=3\) and \(b=16\).

**Swap lemma.** If two circular orders on a common set agree after deleting \(a\), and agree after deleting a distinct label \(b\), then either the orders already agree or they differ only by interchanging the adjacent labels \(a,b\). Assume there are at least two other labels. On deleting both \(a,b\), the remaining circle is common. Deleting only \(b\) identifies the gap of this common circle containing \(a\), and deleting only \(a\) identifies the gap containing \(b\). Different gaps determine the full order; the same gap leaves exactly the order of the two adjacent labels undetermined. This proves the lemma.

Thus, if both three-deletion equalities hold from a given \(q_n\) and \(S_n\ne T_n\), the two long windows agree except for an adjacent interchange of 3 and 16. On the verified path this condition holds beginning at row 18. All later inserts preserve the cyclic order of previously used labels. Equality \(S_n=T_n\) cannot appear later because restricting such an equality to the shorter value windows would give equality at row 18, where the swap is visible. By the same restriction argument, once either of the two deletion equalities fails after row 18, it cannot return later.

**At most three preserving edges.** Suppose both equalities hold at row \(n\ge18\). For row \(n+1\), the source window \(S_{n+1}\) is already fixed: it is the old circle restricted to \([1,n-1]\). If its labels 3 and 16 are no longer adjacent, no placement of \(n+1\) can preserve both equalities. Otherwise the target window \(T_{n+1}\) is required to be exactly this source window with 3 and 16 swapped; it determines a single insertion gap for the new translated value \(n-1\). That gap is in the induced circle on actual labels \([3,n]\). It corresponds to at most three gaps in the full circle, because at most two removed labels, 1 and 2, can lie in it. With the given source and prior windows the allowable gaps are thus exactly the gaps mapping to the required target gap, whenever the swap remains adjacent. This is a candidate-set reduction for **preserving the two collisions**, not yet a reduction for greedy score maximization. Proving the greedy winner chooses one of those few gaps remains a separate problem.

This also exhibits a real limitation of a naive cylindrical extension of the [linear breadth theorem](https://arxiv.org/abs/1608.06931): the verified circles can have circular breadth six and yet lose two distinct three-deletion patterns to this swap defect. The linear words at any seam still have distinct three-deletions by their breadth.

## Checked greedy rows and next preserving gap

The [literal checker](verify_shift_defect.js) recovers the verified greedy circles from the [row-28 word](row-28.md), and on each size from 18 through 28 checks all circular three-deletions, the adjacent-swap description, and the preserving-edge prediction against literal testing at all next edges. In every one of those eleven rows the two displayed collision pairs are the only circular three-deletion collisions; each equivalence class has size two. Row 27 has exactly one edge preserving both in row 28, between old 15 and old 7, and the exact greedy winner uses it. Starting at row 28, the only insertion edge preserving both in row 29 is between old 3 and old 8. This is *not* a claim that the uncomputed greedy row 29 must select that edge.
