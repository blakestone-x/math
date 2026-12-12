# Eight mono hues force binary Sidon occupancy

Consider 17 distinct real planar points with at most eight actual squared distances, in the normalized split all-root residue setting \(E=\mathbb F_{64},\ q(x,y)=xy\). Assume their eight active nonzero residue hues affinely span \(E\) over \(\mathbb F_2\). With eight active hues and at most eight actual colors, every hue carries exactly one actual color.

**Proposition.** At least one of the following holds:
1. Four of the real points are collinear.
2. Seven of the real points are concyclic.
3. All 136 unordered pair sums of their digit sites in the binary additive space \(E^2\) are distinct.

In the hypothetical 17-point Erdős #132 counterexample, the first two alternatives are excluded by the [four-collinear classification](https://github.com/blakestone-x/math/blob/62fe746912a22d3951d8927a5a99a4d487a054fc/Erdos-132-grid/four-collinear-complete.md) and the [seven-circle theorem with eight-circle consequence](https://github.com/blakestone-x/math/blob/dee58f32a599b9917b06b58478c3fa94128c4b78/Erdos-132-grid/seven-circle-complete.md). In particular the translated digit sites must then span a binary subspace of dimension at least eight under the hypotheses of this proposition.

## Binary parity at four anchors

Let \(R\) be the eight hues. The map \(\mathbb F_2^R\to E\) adding the hues in its support is onto, so has a two-dimensional kernel. The even-parity part of this kernel has dimension one. Indeed, the homogeneous columns \((r,1)\) for \(r\in R\) span \(E\oplus\mathbb F_2\) by the full affine-span hypothesis. Write \(C_{\rm ev}\) for the unique nonempty even zero-sum hue subset. Its size is 4, 6 or 8, since distinct hues cannot make a relation of size two.

Suppose four distinct digit sites \(T\) have binary sum zero. They form a binary parallelogram. Opposite anchor pairs have the same digit difference and thus the same hue and actual squared distance. Four distinct real planar points with all three pairs of opposite edge lengths equal form a nondegenerate rectangle: write them as \(g+\epsilon U+\delta V+\epsilon\delta W\), for the four sign patterns \((\epsilon,\delta)\), where \(g\) is the centroid. The three opposite-length equalities say \(U,V,W\) are pairwise orthogonal. In the plane at least one is zero; two cannot be zero because the anchors are distinct. The remaining two give a rectangle. Its three opposite-pair actual squared colors add to twice the diagonal squared length by Pythagoras. This reduces to zero in characteristic two after the common residue scaling.

For any digit site \(p\), the sum \(\sum_{t\in T}q(p+t)\) is independent of \(p\). In the polarized expansion the four copies of \(q(p)\) cancel, as do the polar terms against \(\sum T=0\). At a vertex of \(T\) that sum is zero by the preceding rectangle observation. For an outsider its four incident hues therefore have even-parity support either empty or \(C_{\rm ev}\). The latter is possible only if \(|C_{\rm ev}|=4\), in which case these outsiders see exactly the same four hues once each. Their four actual squared anchor distances sum to the same value. For a fixed centroid \(g\), this sum is \(4|p-g|^2+\sum_{t\in T}|t_{\mathbb R}-g|^2\), where \(t_{\mathbb R}\) are the real anchors. Thus all such outsiders lie on a single circle, or at its center if the radius is zero. If there are no seven concyclic real points, there are at most six outsiders of this type.

## The empty-parity outsiders

When the parity support is empty, the four actual anchor distances can be partitioned into two equal-distance pairs, since each hue is mono. The outsider lies on both perpendicular bisectors of the corresponding two pairs of rectangle vertices. There are three pair partitions. Each of the two partitions into parallel side pairs gives one of the two rectangle midlines, because the two perpendicular bisectors in that partition coincide. The partition into the diagonals gives only the rectangle centroid, which is already on both midlines. Therefore the empty-parity outsiders lie in the union of two lines, with at most six points if no four real points are collinear.

Absent the first two alternatives, the two outsider types account for at most twelve points, but there are thirteen outsiders. Thus there is no four-site binary parallelogram. Equality of pair sums of different unordered pairs would force such a parallelogram: pairs sharing a site can agree only if their other sites agree, and the digit sites are distinct in the all-root setting. The 136 nonzero pair sums force a site span of dimension at least eight since \(2^7-1=127\).

This does not exclude the eight-hue all-root case on its own. It identifies a high-dimensional binary Sidon obstruction separate from the seven-hue odd-circuit argument.
