# A lower area cutoff for the exact rectangle strip-or-cap regime

For the free-wall height-one rectangle and \(k\ge3\) labels of [3352][B], distinguish one area \(a>0\), and put
\[
 b=k-2,\quad K^2=4\pi/3-\sqrt3,\quad a_*=K^{-2},\quad
 C=b+\min(1,K\sqrt a),\qquad
 V=\sqrt{\max\{b,C^2-b^2\}}.
\]

**Theorem.** If every ordinary area is at least \(V\), the minimum total internal interface length is \(C\). The full list of minimizers from [3352][B] is unchanged: full-height strips for \(a>a_*\), one wall cap between neighboring ordinary strips for \(a<a_*\), and both families at \(a=a_*\). There is no connectivity assumption on the competitors. The cutoff \(V\) is sufficient and is included, not asserted sharp.

This strictly improves the sufficient cutoff \(T=\sqrt{C^2-(b-1)^2}\) of [3353][P] for every exceptional area: \(T^2=C^2-b^2+2b-1>C^2-b^2\) and \(T^2>b\), since \(b\ge1\) and \(C>b\). When \(k=10\) in the strip regime, \(V=\sqrt{17}\) replaces \(\sqrt{32}\). Normalization for physical dimensions is as in [3352][B].

## Count the extra change on a horizontal fiber

The ordinary widths are at least \(V\ge1\), so the cap and strip competitors of [3352][B] still fit and give \(L\le C\) for a minimizer. In a partition of cost \(L\le C\), let \(X,Y\) be the directional interface variations, counting each interface once, as in [3353][P]: \(X\) counts changes on horizontal fibers after integration, and \(Y\) counts changes on vertical fibers. In particular \(X^2+Y^2\le L^2\) by the Euclidean triangle inequality for these two directional contributions.

Suppose \(m\ge1\) ordinary labels have no positive-measure set of pure vertical fibers. Write \(A\) for their combined area, and \(p=b+1-m\) for the number of remaining ordinary labels. The union of the \(m\) labels is supported, modulo zero area, on the mixed vertical fibers. Their abscissae form a set \(H\) of measure at most \(Y\) by vertical slicing. Consequently \(Y\ge A\ge mV\). If \(m=1\), then \(Y>A\): the single missing label has length strictly below one on almost every mixed vertical fiber, and the mixed set has positive measure. 

For \(p\ge1\), the pure-fiber intervals of [3353][P] show by Fubini that almost every horizontal fiber sees all \(p\) remaining labels in positive length. It therefore makes at least \(p-1\) changes. A horizontal fiber also seeing the missing union in positive length makes at least \(p\) changes, since that union contains none of the \(p\) labels. The length occupied by the missing union on any such fiber is at most \(|H|\le Y\); Fubini shows that the set of these fiber heights has measure at least \(A/Y\). Therefore
\[
 X\ge p-1+A/Y,\qquad
 L^2\ge Y^2+(p-1+A/Y)^2. 
\]

For \(y\ge A\), the right-hand expression as a function of \(y\) is strictly increasing past \(A\). Indeed its derivative divided by two is
\[
 y-\frac{A(p-1+A/y)}{y^2}\ge y-\frac{Ap}{y^2},
\]
which is nonnegative for \(y\ge A\) and strictly positive for \(y>A\), as \(A^2\ge m^2V^2\ge b\ge p\). Thus \(L^2\ge A^2+p^2\). When \(m=1\), strictness in \(Y>A\) gives \(L^2>V^2+b^2\ge C^2\). When \(m>1\), using \(C^2\le b^2+V^2\) and \(p=b+1-m\), we obtain
\[
\begin{aligned}
 A^2+p^2-C^2
 &\ge(m-1)\big((m+1)V^2-2b+(m-1)\big)\\
 &\ge(m-1)^2(b+1)>0 .
\end{aligned}
\]
This again contradicts \(L\le C\).

If \(p=0\), we instead have \(L\ge Y\ge(b+1)V>C\). The strict inequality follows from \(V\ge1\) and \(C\le b+1\); if \(C=b+1\), then \(V^2\ge C^2-b^2=2b+1>1\).

Every ordinary label thus has a positive-measure pure set. Choose trace-good cuts from these sets and apply the block and equality arguments of [3352, §§2–3][B], which require no other use of the area threshold. This proves the exact minimum and all minimizing geometries.

This additive result concerns the one-exceptional-area regime only. It was independently audited internally, not formally verified or externally peer reviewed.

[B]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[P]: https://github.com/blakestone-x/math/blob/ffc9f14f6d22575be203a75940f05a2721ad811c/Square-Partitions/rectangle-strip-or-cap-shorter-threshold-3353/theorem.md
