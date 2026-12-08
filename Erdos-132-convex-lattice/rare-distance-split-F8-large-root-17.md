# Split dyadic residue-F8: two large root palettes are impossible

**Reduction.** Let \(F\subset\mathbb R\) be a number field of squared-distance ratios for a hypothetical 17-point Erdős–Pach #132 counterexample. Suppose the metric is split at a characteristic-zero dyadic completion with residue \(\mathbb F_8\). There are at most six actual root colors. If there are six, all six are frequent and the diameter is deeper. There is no assumption that the base completion be unramified over \(\mathbb Q_2\), and the result does not assert a sextic or full residue-F8 exclusion.

Use the split normalization and core bounds of [the split-grid proof](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md): there are eight actual squared colors, seven frequent of multiplicity at least 18 and the diameter the only rare. Independently scale and translate the split coordinates to have integral values and their own first varying digits. Root means different digits in both coordinates. The deeper pairs are all pairs sharing a row or column.

## 1. No equilateral triangle and no one-color deeper palette

A planar equilateral triangle would put a primitive cube root in the complex metric field via the quotient of its oriented side differences. A split local projection would put that root in the dyadic completion. It is integral and reduces to a root of \(X^2+X+1\) over \(\mathbb F_8\), impossible because \(\mathbb F_8^\times\) has order seven. Thus there is no equilateral triangle. Also, the ratio field cannot contain \(\sqrt5\): the integral element \((1+\sqrt5)/2\) would satisfy \(X^2-X-1\), giving the same impossible reduction.

For 17 points and eight row digits there is at least one deeper pair. If only one color is deeper, every row uses one distance and holds at most two points by the absence of equilateral triangles. The eight rows would hold at most 16 points, impossible. Thus no root palette has seven or eight actual colors.

## 2. Four-point axes must be squares when just two colors are deeper

Suppose there are exactly two deeper colors. If four points share an axis, their squared ratio belongs to \(\{2,3,2+\sqrt3,(3+\sqrt5)/2\}\) by [the exact four-point ratio theorem](four-point-two-color-ratios-17.md). Ratio 3 forces an equilateral triangle, since the [exact ratio-three masks](rare-distance-f16-six-frequent-empty-shoulders-17.md) give a rhombus with equilateral subtriangle or equilateral triangle with center. The golden ratio case is excluded by absence of \(\sqrt5\).

To exclude \(2+\sqrt3\), the two squared colors have equal valuations and, after division by that common uniformizer power, the same residue: the ratio reduces to 1 because \(\sqrt3\) is integral and reduces to 1. There cannot in fact be even three points all of whose squared colors are in this pair. On such three points, re-normalize each split coordinate by translating and dividing by its own minimum difference valuation \(\alpha,\beta\). Each new coarse digit coordinate is nonconstant; there is some pair differing in both digits (if a pair distinct in the first projection shares its second digit, a point with another second digit differs from one of them in both). Its original product valuation is \(\alpha+\beta\), the common value for every pair. Therefore all pairs attain both coordinate minima and differ in both newly normalized digits. All three fine products then have the same nonzero residue \(\lambda\). Translating one point to zero, label the other two \((u,\lambda/u),(v,\lambda/v)\) in coarse digits. Their mutual product gives
\[
      (u+v)(\lambda/u+\lambda/v)=\lambda
      \ \Longrightarrow\  (u/v)^2+(u/v)+1=0,
\]
again impossible in \(\mathbb F_8\).

The sole remaining ratio is 2, and every four points on that axis form a square by the same four-point theorem. An axis of five would have every four-point subset a square; three vertices of a square determine the fourth uniquely (the unique long side among the three is its diagonal), so five cannot occur. Thus the axis cap is four.

## 3. Square-axis overlap bounds

In split coordinates a square is a complex affine image of \(\{0,1,i,1+i\}\) projected in both conjugate choices, with independently absorbed affine normalizations. The quotient giving \(i\) lies in the complex metric field; splitting puts its two projections in the completion. Each projected side difference is a unit times that projection's affine multiplier; the template residues reduce to \(\{0,1,1,0\}\), since \(i\) is integral with residue 1. If all four square points share one original axis, the other digit coordinate either is constant or occupies exactly two sites of size two. Indeed the varying projection's multiplier has nonnegative valuation by integrality of the square's coordinate differences, and its reduction is nonzero precisely in the second case. In that second case the two projected pairs are opposite vertices in the real square.

Consequently a size-four axis is either a single weight-four cell, necessarily producing one size-four axis of each orientation, or two weight-two cells whose internal pairs are both square diagonals. A weight-two cell cannot belong to two different size-four axes: if it did, the two Euclidean squares would share a diagonal, which uniquely determines a square. If the squares coincide as point sets then all their vertices would belong to the intersection cell, contrary to weight two.

Let \(q\) count all axes of size four. For an axis of population \(s\le4\), \(\binom s2\le s+2\mathbf1_{s=4}\). Thus the sum of row and column axis-pair counts is at most \(34+2q\). To obtain the number \(D\) of distinct deeper pairs, subtract \(\sum\binom w2\) over occupied cells of weight \(w\) (pairs in one cell were counted on both axes). Each size-four axis of the two-double type has two distinct weight-two cells unavailable to any other such axis, contributing two to this overlap sum. A weight-four cell contributes six to the overlap sum and accounts for two size-four axes, so contributes at least two per axis as well. Hence \(\sum\binom w2\ge2q\), and \(D\le34\).

If precisely six actual colors are root and the diameter is among them, the two deeper colors are both frequent and \(D\ge36\). That contradiction proves the claimed large-palette exclusions. The six-frequent-root case with deeper diameter has a weaker required deeper count and remains open here.
