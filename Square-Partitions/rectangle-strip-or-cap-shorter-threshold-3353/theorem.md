# A square-root area threshold for the rectangle strip-or-cap theorem

**Theorem.** Keep the free-wall height-one rectangle, \(k\ge3\) labels, and exceptional area \(a>0\) of [3352][B]. Put
\[
 K=\sqrt{4\pi/3-\sqrt3},\quad a_*=K^{-2},\quad
 C=k-2+\min\{1,K\sqrt a\},\quad T=\sqrt{C^2-(k-3)^2}.
\]
If every ordinary label has area **at least** \(T\), the exact minimum internal interface length is \(C\), among all finite-perimeter competitors with these areas. The minimizers are exactly those of [3352][B]: one straight full-height strip per label for \(a>a_*\), one cap on a long wall between two neighboring ordinary strips for \(a<a_*\), and both families at equality. The condition is sufficient, not claimed sharp.

Unlike the previous sufficient condition (all ordinary areas strictly greater than \(C\)), \(T\) grows as \(\sqrt{k}\) at fixed \(a\). For instance, in the ten-label strip regime it is \(\sqrt{32}\) instead of \(9\). With the shorter side \(h\), divide areas by \(h^2\) and lengths by \(h\).

## Proof

Let \(b=k-2\ge1\). Since \(C\ge b\) we have \(T^2\ge b^2-(b-1)^2=2b-1\ge1\). The cap construction in [3352, §1][B] needs starting neighboring widths larger than the cap's horizontal reach \(\sqrt a/K\le a_*<1/2\) when \(a\le a_*\), and its depth is less than one. Our ordinary widths are at least one even before the enlargement by \(a/2\). Thus the same upper bound \(C\) holds, and a minimizer exists by the existence input in [3352][B].

For any competitor with cost \(L\le C\) define \(X=\tfrac12\sum_i |D_x1_{E_i}|(\Omega)\) and \(Y=\tfrac12\sum_i |D_y1_{E_i}|(\Omega)\). Thus horizontal fibers count changes for \(X\) and vertical fibers count changes for \(Y\). If \(\nu=(\nu_x,\nu_y)\) is the density of an indicator gradient with respect to its variation, then \(\|(|\nu_x|,|\nu_y|)\|_2=1\) almost everywhere. Integrating this vector and using the triangle inequality gives
\[
   \sqrt{X^2+Y^2}\le \tfrac12\sum_i|D1_{E_i}|(\Omega)=L.
\]

Call a transverse vertical fiber pure for a label if that label fills it up to a null set; otherwise it is mixed. Suppose \(m\ge1\) ordinary labels have zero measure of pure fibers of their own. Their combined area is at least \(mT\) and is supported, up to null sets, in the mixed fibers. Since the rectangle has height one, their combined area is at most the measure of the mixed abscissae. Each mixed fiber has at least one internal label change, giving \(Y\ge mT\) by vertical slicing. If \(m=1\), the area inequality is **strict**: on almost every mixed fiber the one missing label has length strictly below one, and the mixed set has positive measure since this label has positive area. Consequently \(Y>T\) when \(m=1\).

Each of the remaining \(p=k-1-m\) ordinary labels has a positive-measure set of pure abscissae. Choose disjoint ordered open intervals, one around a distinct density point from each of these sets, each containing a positive-measure subset of its label's pure fibers. Fubini then gives, on almost every horizontal fiber, positive length of the corresponding label in each of the ordered intervals. That fiber has at least \(p-1\) changes if \(p\ge1\), even when other labels intervene. Counting changes by horizontal slicing gives \(X\ge (b-m)_+\), where \(t_+=\max(t,0)\).

For real \(u\ge1\), the function
\[
 R(u)=\frac{C^2-(b-u)_+^2}{u^2}
\]
is strictly decreasing. On \(1\le u\le b\) it is \((C^2-b^2)/u^2+2b/u-1\); for \(u\ge b\) it is \(C^2/u^2\). The formulas agree at \(b\) and \(R(1)=T^2\). If \(m>1\), we therefore have \(m^2T^2+(b-m)_+^2>C^2\). If \(m=1\), the same strict inequality for \(X^2+Y^2\) follows from \(Y>T\). Both contradict \(L\le C\).

Hence all ordinary labels have positive-measure pure sets, even when one or more ordinary areas equal \(T\). Now choose trace-good cuts from these sets and apply [3352, §§2–3][B] verbatim: its block costs, collar construction and equality analysis use only the existence of the pure cuts, not their area hypothesis. They give the stated cost and every equality geometry for the weaker hypothesis.

This proof is a threshold extension in the same rectangle regime. It does not settle general prescribed areas, equal-area squares, or the sharp threshold for availability of this geometry. It was independently audited internally, not externally peer reviewed or formally verified.

[B]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
