# A short-wall trace gate and a two-junction bound for four equal labels (2987)

Let \(Q=(0,W)\times(0,1)\) with \(W\ge13/6\), and prescribe four labels each of area \(a=W/4\). Count interface length once and do not charge the rectangle walls. Then **every global BV minimizer has at most two interior triple junctions**, without assuming any label connected. In particular this holds at \(W_0=6-2\pi/3-\sqrt3\).

A separate geometric fact holds before stationarity or minimality: for any finite regular such partition, with \(\lambda_i\) the relative perimeter of label \(i\), all \(\lambda_i\ge1\), and at most two labels have \(\lambda_i<13/10\). In fact each such label occupies more than half of one of the two vertical unit walls in its interior trace. This theorem does not compare the remaining junction topologies, prove exact strip onset, or assert historical priority.

## 1. Decomposition of one label boundary

Fix a label of area \(a\) with relative perimeter \(\lambda\). Its oriented positively signed boundary is the sum of its interior interfaces (with the label on their left) and the marked wall subsegments it occupies, with the wall orientation counterclockwise. Its signed Green area is \(a\). This holds by summing the oriented boundaries of its geometric chambers; holes have negative orientation, and it also follows from Green's theorem on the finite piecewise-smooth representative.

Delete the wall portions and cut at every wall tip, leaving a finite list of directed interior paths between wall tips and closed interior curves, each interface counted once. To see the decomposition directly, the oriented original boundary has zero boundary at every interior vertex. Pair incoming to outgoing intervals there. At a regular triple the selected label is either absent or occurs at precisely one sector between two incident interfaces; in the latter case there is one incoming and one outgoing edge. This may connect two different interface types, and the boundary of one label can give many independent paths, even for a connected chamber. Full interior circles and path cycles are included. No pairing is made across wall segments. Consequently every path has endpoints on designated rectangle sides and the sum of piece lengths is \(\lambda\). The argument does not require a label to be a single chamber.

For each nonopposite-wall path \(P:x\to y\), replace it by the oriented direct wall segment \(R:x\to y\) when both endpoints are on the same side, or by the oriented two segments through the common corner for adjacent sides. Then \(\ell(R)\le\sqrt2\,\ell(P)\), by the chord and the two-coordinate \(\ell^1\) bound. Dropping an interior closed curve and replacing a nonopposite path cause signed Green-area changes of absolute value at most, respectively, \(\ell^2/(4\pi)\), \(\ell^2/(2\pi)\) (same side), or \(\ell^2/\pi\) (adjacent sides). Indeed a rectifiable oriented closed curve of length \(s\) has absolute signed area at most \(s^2/(4\pi)\), by subtracting its arclength mean and using Cauchy–Schwarz and periodic Wirtinger in the Green integral. The original path and its reversed reflection give a closed twice-copy curve for a single wall: the signed area of \(P-R\) is doubled. For perpendicular walls put the common corner at zero; \(R\) has zero Green integral. Join \(P\), its reversed reflection in the second wall, its half-turn, and its reversed reflection in the first wall, in that order. The signs of all four Green integrals agree, so applying the closed-curve inequality to length \(4\ell\) proves the third coefficient. This is the local reflection argument of [2599], valid here with actual unscaled lengths. Possible repeated geometric contacts or overlapping wall replacements do not enter the signed Green bound. Zero-size segments contribute zero.

## 2. A short label chooses a vertical wall

Assume \(\lambda<13/10\). No path can join the two vertical sides, at distance \(W\), and at most one path can join the two horizontal sides, at distance one. If no such horizontal-sides path exists, replace every cut path and drop every closed curve as in §1. The result is an integer chain supported on the rectangle wall with zero boundary. Subdivide at endpoints and corners: the signed integer coefficient must agree on every pair of consecutive subsegments, so it is one constant winding \(j\) times the full counterclockwise wall. Its signed wall length is between \(-\sqrt2\,\lambda\) and \(2(W+1)+\sqrt2\,\lambda\), since the original selected wall trace has coefficient zero or one. As \(\sqrt2\,\lambda<2(W+1)\), this forces \(j=0\) or \(1\). The signed Green area of the replacement is \(jW\). By §1,
\[
 |a-jW|\le\sum_{\text{pieces}}\ell^2/\pi\le\lambda^2/\pi<a,
\]
where \(\pi a\ge13\pi/24>(13/10)^2\). Both \(j=0,1\) contradict this. Therefore there is exactly one oriented top-to-bottom or bottom-to-top path \(D\), of length at least one. In particular any \(\lambda<1\) is impossible.

Close \(D\) with the counterclockwise wall route \(C_D\) from its terminal back to its initial tip. This route covers one of the two vertical sides completely and misses the other. For example, a bottom-to-top \(D\) uses the route from its top tip along the remainder of the upper wall to the left side and then along the lower wall to its starting tip. Replace all residual paths by the same short wall routes and drop their cycles, retaining \(D\). Subtract the closed chain \(D+C_D\). The resulting zero-boundary wall chain is
\[
 C_{\rm trace}+\sum_{\rm residual} R-C_D = j\,\partial Q
\]
for a constant integer \(j\) by the same subdivision argument. The residual wall routes, with multiplicity before cancellation, have total length at most \(\sqrt2(\lambda-\ell(D))<3\sqrt2/10<1/2\). On the vertical side covered by \(C_D\), the coefficient of \(C_{\rm trace}-C_D\) is nonpositive, so \(j\ge1\) would require residual routes of total variation at least its length one. On the unused side that coefficient is nonnegative, so \(j\le-1\) would require the same. Thus \(j=0\). On the covered side the original trace therefore has length at least one minus the total length of the residual wall routes, strictly greater than \(1/2\). The argument measures occupation by this whole label, not connectedness or which geometric chamber owns a given subsegment. Distinct labels have disjoint traces except at finitely many tips, so at most one short label can choose either vertical side, and at most two short labels exist.

## 3. Pressure elimination and the junction count

A minimizer has the finite regular representative and label pressures of [2673]. Let \(L\) denote its total interface length and \(N\) its interior triple count. Set \(S=\sum_i\lambda_i^2\). Four equal vertical strips give \(L\le3\), and \(\sum_i\lambda_i=2L\le6\). By §2, all four perimeters are at least one and at least two are at least \(13/10\). For a fixed lower vector \((13/10,13/10,1,1)\), the maximum of the convex sum of squares on the remaining nonnegative simplex is at a vertex, and adding the available excess to the largest baseline is best. Hence
\[
 S\le (27/10)^2+(13/10)^2+1+1=549/50.
\]

Apply [2671] to the geometric chambers of this actual network. That identity allows disconnected chambers with the same pressure, so the bulk terms group by equal area \(a\) and the edge terms group by \(\lambda_i\) at each whole label. With centered pressures \(q_i=p_i-\tfrac14\sum_jp_j\), and \(X,Y\ge0\), \(X+Y=L\) as in that identity, it reads
\[
 \frac{XY}{W}=
 a\sum_iq_i^2-\frac12\sum_i\lambda_iq_i+N\frac{\sqrt3}{4}.
\]
Because \(\sum_iq_i=0\), complete the square after replacing \(\lambda_i\) by \(\lambda_i-L/2\). The pressure terms are bounded below by \(-(S-L^2)/(16a)\). The other side is at most \(L^2/(4W)=L^2/(16a)\). Thus \(N\le S/(\sqrt3 W)<3\), since \(3\sqrt3(13/6)>549/50\). The claimed \(W_0\) is larger than \(13/6\), by \(\pi<22/7\) and \(\sqrt3<26/15\).

The included standard-library arithmetic checker verifies the rational comparison windows by Machin's alternating series and rational square bounds, for Python 3.10+ with assertions enabled: run **python3 -IB verify.py** and compare stdout with \(\texttt{replay.txt}\). The mathematical proof is analytic; the checker does not enumerate partitions.

[2599]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[2671]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
