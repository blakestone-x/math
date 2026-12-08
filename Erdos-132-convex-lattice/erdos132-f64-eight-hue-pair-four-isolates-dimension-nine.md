# Four isolates for an eight-hue zero-intercept pair force dimension nine

Use the [zero-intercept pair-isolate obstruction](erdos132-f64-eight-hue-zero-intercept-pair-isolates.md) in the split all-root residue-\(\mathbb F_{64}\) eight-hue full-affine branch of a 17-point #132 counterexample. Thus the diameter hue \(d\) belongs to the unique nonempty even hue relation, and the pair \(\{d,s\}\) of diameter and shorter mono hue has affine indicator intercept zero. Let \(G\) be the union of those two real distance graphs.

**Theorem.** If \(G\) has four isolates, the digit sites have binary affine direction dimension exactly nine. Moreover, two different zero-intercept pair masks containing the diameter hue have at most three common isolated sites. This does not exclude configurations in dimension nine with four isolates for one mask, or give a full eight-hue exclusion.

## The rank setup

Translate one isolate to zero. The pair mask is \(Q=\operatorname{Tr}(\lambda q)\); every occupied site is singular for \(Q\), and \(G\) is its polar graph on the digit sites. Let \(W\) be their binary span and \(R\) the radical of its traced polar form. All isolated digit sites lie in \(R\). Four isolates are affinely independent over \(\mathbb F_2\): a relation among three nonzero differences from the origin would be a four-site binary parallelogram, forbidden by the pinned Sidon theorem used in the pair-isolate obstruction. Thus they span a 3-space \(S\subset R\), giving
\[
                        8\le\dim W\le12-\dim R\le9.
\]
If \(\dim W=8\), the polar rank on \(W\) is even, so \(\dim R\ge3\) and \(\dim R\le4\) force \(\dim R=4\). The nondegenerate polar quotient \(W/R\) then has dimension four. All isolates are in its zero class, and precisely the isolates occupy that class, because the sites span \(W\). There are thirteen nonisolates.

There are six pair sums from the four isolates, all distinct; in the 3-space \(S\) they exhaust all nonzero vectors except the sum \(\tau\) of the three basis vectors determined by those isolates and the origin. Two occupied sites from a common quotient class cannot have any of those six steps, by global Sidon.

## If the quadratic form is nonzero on the radical

On \(R\) the quadratic form is binary linear. It vanishes on \(S\) because the isolates are singular and the form is linear there. If it does not vanish on all of \(R\), its kernel on \(R\) is exactly \(S\). Two occupied singular sites in one quotient class have a singular difference in \(R\), as their polar product is zero. Hence their difference must equal the sole available nonzero step \(\tau\) in \(S\). Sidon permits at most one such pair globally, so the thirteen nonisolates occupy at least twelve different nonzero quotient classes.

A nonzero vector in a nondegenerate binary symplectic 4-space pairs to one with exactly eight classes, none of them zero. At most three of the fifteen nonzero classes are unoccupied. Every nonisolate therefore has graph degree at least five. This gives \(m_G\ge\lceil13\cdot5/2\rceil=33\), contrary to \(m_G\le28\): the latter comes from the other six actual shorter colors each occurring at least 18 times among the 136 total pairs.

## If the quadratic form vanishes on the radical

Now \(Q\) descends to the nonsingular quotient. The available within-class differences are \(\tau\) and the eight vectors in \(R\setminus S\). Since within each of the two affine \(S\)-cosets in a quotient class only the difference \(\tau\) is allowed, that class can have at most two points in either coset. Having two in both would repeat \(\tau\), so a class has at most three occupants. A triple class uses the step \(\tau\) by the pigeonhole principle; hence there is at most one triple class.

The nonsplit quadratic 4-space has only five nonzero singular classes, which could hold at most \(3+4\cdot2=11\) occupants. Thus the form is split, and the nonzero singular classes form the familiar \(3\times3\) grid from the pair-isolate obstruction, with adjacency across different rows and columns. Every repeated cell has vertex degree at most four by the same real common-neighbor bound.

Write \(z\) for the number of empty cells and call a cell with at least two occupants repeated. The degree at a repeated cell is
\[
            4+\hbox{total extra occupants at its opposite cells}
              -\hbox{number of its empty opposite cells},
\]
where opposite means different row and column, and an extra occupant is any beyond the first in a nonempty cell. Thus opposite extra occupants total at most \(z\).

**No triple cell.** The number \(t\) of double cells satisfies \(t=4+z\), so \(z\le2\).
- If \(z=0\), the four repeats must pairwise share row or column. Any such set is in one line: two cells sharing a row but not a column force all others into that row, and likewise for columns. Four in one line are impossible.
- If \(z=1\) or \(2\), a repeat with row and column repeat counts \(a,b\) has \(t+1-a-b\) opposite repeats. Therefore \(a+b\ge5\), so each repeat is in a full repeated row or column. For five repeats this requires a full row and column (one full line alone covers only three), making their cross of five cells. The arm cells on either side each have two opposite repeats, exceeding \(z=1\). For six repeats, two full parallel lines are the only way to cover them by full lines: a full row and column cover five, and adding one cell outside that cross gives no new full line. In the two-parallel-lines pattern every repeat has two opposite repeats, requiring both empties to be opposite every repeat. The empties are in the remaining parallel line, and one of their columns (respectively rows) meets repeats, which contradicts that requirement.

**One triple cell.** The remaining repeats are doubles, numbering \(2+z\), so \(z\le3\). Put the triple at position \((0,0)\); its four row-or-column neighbors are called arms, the other four positions corners.
- If \(z=0\), the triple and the two doubles must share one line. The unweighted \(3\times3\) graph has eighteen edges, and the four extra occupants each add four edges (they are mutually nonadjacent in that line). The resulting total 34 is impossible.
- If \(z=1\), no double can be a corner, since a double opposite the triple sees two extra occupants and cannot be compensated by one empty. Thus three arms are doubles. The lone double arm in one of the two line directions sees two doubled arms in the other, impossible.
- If \(z=2\), let \(t_c\) be the number of doubled corners. The triple's degree bound gives \(t_c\le2\). If \(t_c=0\), all four arms are doubled; each arm needs both empties to compensate its two opposite doubled arms, and no position is opposite all four arms. If \(t_c=1\), its corner double already uses both possible extra-occupant slots on the triple, so its three doubled arms must all share a row or column with that corner. Only two arms can do so. If \(t_c=2\), the corners must share a row or column (neither can be opposite any further double), and the two remaining doubled arms must each share a line with both corners. Only one common arm exists. All three cases fail.
- If \(z=3\), the six occupied cells are one triple and five doubles. Each occupied cell has at most two occupied opposite cells because each contributes at least two graph neighbors. Thus each loses at least two of its four unweighted grid neighbors to empty cells. This needs at least twelve occupied-to-empty incidences; the three empties can supply at most twelve. Hence every occupied cell has exactly two occupied opposite cells. The triple then has an occupied opposite cell, but that cell would see the triple's three occupants and at least two more at its second neighbor, exceeding degree four.

Thus a four-isolate graph cannot have dimension eight. The only dimension left is nine.

## Two masks cannot share four isolates

If two distinct qualifying shorter hues \(s,t\) gave four common isolates, each pair graph would have exactly four (by the pinned at-most-four result) and the common direction span \(W\) would have dimension nine by the above. The four common isolates span the same 3-space \(S\). For each of the two distinct trace coefficients \(\lambda_1,\lambda_2\), the corresponding polar radical equals the entire 3-dimensional orthogonal space \(W^{\perp_{\lambda_i}}\): it contains \(S\) and the ambient dimension is 12. Thus both orthogonal spaces equal \(S\). The scalar \(\lambda_2/\lambda_1\ne1\) preserves \(S\), because the two traced polar forms are obtained from one another by multiplying either vector by that scalar.

It follows that \(S\) is linear over the subfield of \(E\) generated by this scalar; its degree over \(\mathbb F_2\) divides \(\dim_{\mathbb F_2}S=3\). The scalar is nontrivial, so the field is \(\mathbb F_8\) and \(S\) is a one-dimensional \(\mathbb F_8\)-line in \(E^2\). Both coordinate projections are nonzero, since the common isolate differences are all root. On such a line \(q\) is a nonzero fixed factor times the square of the scalar parameter and is injective. The six distinct pair sums of the common isolates would therefore have six different hues, while they must avoid all of \(d,s,t\), leaving only five available hues. Contradiction.
