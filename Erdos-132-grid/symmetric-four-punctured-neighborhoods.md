# Punctured real neighborhoods of the symmetric gap ratios 1 and 2

**Theorem (computer-assisted).** Let a planar set have at least 17 points and at most eight distinct positive distances, and let a line contain exactly four of its points, with gaps proportional to \(1:t:1\). Its real ratio \(t>0\) cannot lie in any of
\[
[1-1/86,1),\qquad (1,1+1/100],\qquad
[2-1/201,2),\qquad (2,2+1/123].
\]
The outer endpoints are included. If the line instead contains five or more points, the prior [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) forces five equally spaced points and hence \(t=1\) or \(2\) for any symmetric four-point subset. Thus the displayed exclusions also hold without assuming the line contains exactly those four points.

The ratio \(t=2\) itself **does occur**: remove the center from the 19-point triangular-lattice hexagon and use four of the surviving points on a diameter. The four surviving diameter points have successive gaps \(1,2,1\). Deleting another point off the anchor line leaves a 17-point witness. The [small gap-ratio certificate](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Erdos-132-grid/symmetric-four-small-gaps.md) classifies this fiber. The punctured-interval exclusions show it is isolated among real ratios admitting 17 points with the given symmetric anchors. The separate fiber \(t=1\) is the [equally spaced case](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Erdos-132-grid/four-equally-spaced-eight-distance.md); it is not excluded or reclassified by this note.

## Certificate

Use the exact affine profile and stationary-pair obstruction of [the real-tail certificate](symmetric-four-real-tails.md). For each center \(c\in\{1,2\}\) and side \(e\in\{-1,1\}\), formally substitute \(t=c+e s\) with \(s>0\). All row operations remain exact over the rational-function field. The signs of nonzero polynomials are the signs of their first nonzero coefficients after substitution, the order at \(s\to0^+\).

Guard every nonzero polynomial needed for pivots, canceled factors, order tests and forbidden stationary-distance equalities. If a guarded polynomial in \(s\) is \(P\), reverse its coefficient list to obtain \(u^{\deg P}P(1/u)\), with any leading zero coefficients removed. Normalize its leading sign to positive. For each row of the table below, the verifier checks that for every such reversed polynomial either its coefficients are all nonnegative, or its coefficients after the exact shift \(u=T+v\) are all nonnegative with a positive constant. Since \(u\ge T>0\), these tests guarantee that no guarded polynomial vanishes for \(0<s\le1/T\). Hence every pruning decision in the formal search holds throughout its displayed real interval. This covers a continuum and makes no assertion at \(s=0\).

| Center | Side | \(T\) | Visited flats | Critical flats | Nonfinite critical flats | Guard polynomials | Survivors |
|---:|:---:|---:|---:|---:|---:|---:|---:|
| 1 | left | 86 | 12,975 | 139 | 49 | 10,004 | 0 |
| 1 | right | 100 | 14,112 | 146 | 49 | 10,560 | 0 |
| 2 | left | 201 | 14,737 | 150 | 50 | 10,647 | 0 |
| 2 | right | 123 | 14,373 | 144 | 50 | 10,462 | 0 |

The combined optional verifier [verify_symmetric_four_real_intervals.js](verify_symmetric_four_real_intervals.js) repeats the two earlier tails and verifies these four punctured intervals. Run it with Node.js 18 or newer, without dependencies. All polynomials, rational-function expressions and signs are exact. The exclusions leave other ratios unresolved; they are not a classification of the all-real symmetric family.
