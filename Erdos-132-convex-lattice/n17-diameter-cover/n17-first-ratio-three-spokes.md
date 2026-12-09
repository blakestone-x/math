# A sharper first distance ratio in the 17-point frequency regime

Let \(d_1<d_2\) be the first two distinct distances in a planar 17-point set and assume that \(d_1\) is measured by at least 18 pairs. Then
\[
 d_2\le 2\sin(75^\circ)d_1=\sqrt{2+\sqrt3}\,d_1.
\]
This uses only the frequency of the smallest distance. It can strengthen the first step of the universal 17-point ratio bound, although none of the published cyclic exclusions requires it.

The graph of pairs at distance \(d_1\) has average degree at least \(36/17>2\), so some point has three distinct neighbors at that distance. On its radius-\(d_1\) circle, every smaller pairwise angular separation of these three neighbors is at least \(60^\circ\): a smaller separation would give a distance less than \(d_1\).

There is a pair whose smaller angular separation is strictly greater than \(60^\circ\) and at most \(150^\circ\). To see this, order the neighbors circularly. If one cyclic gap is greater than \(180^\circ\), the other two sum to less than \(180^\circ\) and are individually at least \(60^\circ\). If either exceeds \(60^\circ\), that gap is less than \(120^\circ\), and otherwise their sum is \(120^\circ\). If all gaps are at most \(180^\circ\), then all are at least \(60^\circ\); one is at most \(120^\circ\). If it is exactly \(60^\circ\), the other two sum to \(300^\circ\), so the smaller of those two is between \(120^\circ\) and \(150^\circ\). This proves the asserted pair exists.

Its chord is longer than \(d_1\) and at most \(2\sin(75^\circ)d_1\), and hence its length is at least \(d_2\). For outward rational interval computations one can use the slightly weaker squared ratio \(d_2^2\le (15/4)d_1^2\), since \(\sqrt3<7/4\).
