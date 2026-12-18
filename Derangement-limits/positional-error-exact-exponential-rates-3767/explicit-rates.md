# Closed-form positional-error rates for fully occupied and five-cell opposite-row grids

Use top decreasing, bottom increasing; value complement swaps which row is single without changing counts after renormalizing the row signs. Let \(r_D\) denote the marked growth constant after deleting the occupied cell \(D\) from the template, allowing the resulting template to be disconnected. For a pair \(J\) of physically adjacent occupied cells in the same row, let \(r_J\) denote the following weighted marked growth constant: merge their two columns, retain just one cell of weight 1 in that row, and give the merged other-row cell weight equal to the number of its original occupied cells (0 means blank). Other weights are 1. The score of a template with top weight sum \(U\), bottom weight sum \(V\), and shared-column sum of square roots of the two weight products \(S\), is
\[
 \lambda(U,V,S)=\frac{U+V+\sqrt{(U-V)^2+4S^2}}2.
\]
For a connected template this is the marked growth of [3758](https://github.com/blakestone-x/math/blob/cfc7efc74af24c1e842448e80b601df81016574d/Derangement-limits/opposite-rows-blank-spectral-ledger-3758/theorem.md) and its weighted version [3761](https://github.com/blakestone-x/math/blob/180ef6a9816a442949b88afd1989f6b7f6c1c2b4/Derangement-limits/weighted-opposite-row-local-gaussian-3761/theorem.md). With \(S=0\) it follows by summing \(U^a V^{n-a}\), with the empty template eventual-zero.

Let \(L\) be the maximum of all \(r_J\) and all \(r_D\) for which \(D\) has a physically adjacent occupied cell in its row, taking zero if there are none. Let \(U_*\) be the maximum over all \(r_J\) and all \(r_D\). Then the error growth limit lies in \([L,U_*]\). We do not assert equality of the two bounds for arbitrary blank placements.

In particular for \(k\ge2\) fully occupied columns the exact error growth is
\[
 \boxed{\frac{2k-1+\sqrt{1+4(k-2+\sqrt2)^2}}2}.
\]
For two shared columns and one bottom-only column, in any of the three orders, the exact rate is \(\boxed{4}\) (also for a top-only column by value complement). The full marked growth in those five-cell cases is \((5+\sqrt{17})/2>4\).

## Upper bound

Take a witness consisting of two full griddings with different positional vectors. Their heights differ by at most the fixed bound \(B\) in [3744](https://github.com/blakestone-x/math/blob/d643dfd7f67c3baed1a9a257660373522b61552d/Derangement-limits/opposite-uniform-two-row-distinct-dfinite-3744/theorem.md). Delete every value between the two height cuts; at most \(B\) points are removed, so reinserting them, and restoring either mark, costs only a polynomial factor. The surviving marks have the same row assignment.

If survivor cuts differ, call their positional cuts \(x_i,y_i\) and if needed exchange the two marks. Choose the first \(i\) with \(y_i>x_i\). Then \(y_{i-1}\le x_{i-1}\), so the alternate column \(i\) contains all original survivor column \(i\) and the first point to its right. If an occupied survivor cell is empty, this is counted by one of the cell deletions. Otherwise every column and every permitted row cell is nonempty. The transferred first point comes from the adjacent column \(i+1\), is leading within its row there, and must be assignable to that row in column \(i\). The same-row monotone order along the enlarged column forces **all** original points of that row in column \(i\) to precede all those in column \(i+1\) in the row direction. Thus that marked survivor is counted by an ordered adjacent pair.

If survivor cuts coincide, some removed point still changed columns in the original marks because otherwise all full column assignments, hence cuts, coincide. Such a switched point was in the last \(B\) positions of its original row within its original column, since the switched ranks are extreme in the relevant row direction. In fact every survivor of that original row in the column precedes it. It cannot move earlier if one such survivor is present. If it moves later it precedes every survivor of the target column, and a survivor of the new row there would give the wrong monotone direction: the switched point exceeds all bottom survivors on a downward move, and is smaller than all top survivors on an upward move. Thus a permitted old or target cell has no survivors. This also reduces to a cell deletion. Taking the maximum gives the upper bound.

## Counting one ordered pair

The order in the value word for the chosen row can be reversed first if it decreases. If the two ordered cells contain \(x,y\) points, merge their two labels in that row's value word; splitting the common label at counts \(x,y\) restores the word uniquely. Let \(z=x+y\) and let the other row counts in the same two columns be \(a,b\), with total \(w=a+b\). For fixed \(a,b,z\) the two column-word factors sum to
\[
 \sum_{x+y=z}\binom{a+x}{a}\binom{b+y}{b}
   =\binom{a+b+z+1}{z}.
\]
The identity follows by multiplying the negative-binomial series. The ratio to \(\binom{w+z}{z}\), the merged-column count, is \((w+z+1)/(w+1)\), between 1 and \(n+1\). In the other row value word, merging its two labels and then splitting gives \(\binom{w}{a}\) choices if both cells were occupied. Summing over \(a+b=w\) contributes \(2^w\); when only one is occupied the corresponding factor is 1, and when neither is occupied \(w=0\). Hence the marked ordered-pair count is between the merged weighted count and \(n+1\) times that count. Its rate is \(r_J\).

## Lower bounds and evaluations

For a mark with that adjacent ordered pair, insert a point of the common row at the shared positional seam, and choose its value between the two row-cell sets in their monotone order (at a suitable extreme if one is empty). Either cell may contain the new point, giving genuinely different cuts at the same height. For a supported deletion, start with the deleted cell empty, take its same-row neighbour and insert at the common seam, choosing the extreme value compatible with that neighbour. Once again either cell may contain it. All other cell assignments are unchanged in either construction; if a bottom point is inserted, increase the height by one. A polynomial bounds the number of inputs mapping to the same output or witness, by choices of a deleted point and cuts. Thus each \(r_J\) and each supported \(r_D\) is a lower bound, with constructions for all large sizes. The ordered-pair comparison in the [algorithm paper](theorem.md) then gives the asserted sandwich.

For fully occupied width \(k\), every deletion is supported. The two candidates have row totals \(k-1,k\); their shared sums are \(k-1\) (delete one cell) and \(k-2+\sqrt2\) (merge one ordered pair). The latter wins. For \(k=2\) this specializes to 3, in agreement with the [OEIS A163824](https://oeis.org/A163824) formula \(\Delta_n=2\cdot3^{n-1}-2^{n-1}\) for \(n\ge1\). For the five-cell layouts the deletion maximum 4 is attained by deleting the bottom leaf, which is supported because every column occupies the bottom row. Merging a bottom pair shared/leaf gives 4. The other potential merges, of two shared columns, have scores \(2+\sqrt2\) for a bottom-row constraint and \(2+\sqrt3\) for a top-row constraint, both below 4. In particular even though the three placements can have different exact counts, they have the same positive error root limit. This does not determine the root limit of any signed difference or a precise polynomial prefactor.
