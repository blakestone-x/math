# Two off-circle points throughout the physical \(a=1\) rectangle curve

In the seven-old \(3\times2\) angular rectangle, every physically admissible real parameter with \(a=1\) has an explicit pair of compatible off-circle points. This is a lower bound, valid even on the finite exceptional ledger; it does not by itself rule out a third point on that ledger.

Use the anchor indexing \(t^{-1},1,t,ut^{-1},u,ut\) and the rational chart \(q\), and put \(D=q^2-q+1>0\), \(h=2q-1\). One may take \(t=(1+i\sqrt3)/2\) and \(u=(2D-3+i\sqrt3(2q-1))/(2D)\). The seven old squared colors are
\[
O_0,\ldots,O_6=1,\ 3,\ \frac{3(q-1)^2}{D},\
\frac{(q-2)^2}{D},\ \frac3D,\ \frac{(q+1)^2}{D},\ \frac{3q^2}{D}.
\]
Their exact physical criterion (all positive and pairwise distinct) excludes the real zeros of
\[
q(q-1)(q-2)(q+1)(2q-1)(2q^2-2q-1)(q^2-4q+1)(q^2+2q-2).
\]
Indeed these are precisely the real factors of the scaled old colors and their pairwise differences, as the standalone symbolic checker verifies.

In the normalized coordinates \(X=2\operatorname{Re}w,\ Y=\sqrt3\operatorname{Im}w\), take
\[
V=\left(\frac{h^2}{D},\frac{3h}{2D}\right),\qquad
W=\left(\frac{h(q+1)}{D},\frac{3(q+1)}{2D}\right).
\]
The metric is \(X^2/4+Y^2/3\). The squared norms of \(V,W\) are \(h^2/D,(q+1)^2/D\), so they are zero only at \(q=1/2,-1\), respectively, and equal one only at \(q\in\{0,1\}\) and \(q=0\), respectively. Their mutual squared length is \(O_3\), zero only at \(q=2\). Every one of these degeneracies is already excluded by the physical criterion.

The six squared radii in anchor order are
\[
 \begin{array}{c|cccccc}
 V&O_6&O_0&O_2&O_2&O_0&O_6\\
 W&N&O_4&O_0&O_0&O_4&N
 \end{array}
 \qquad N=\frac{q^2+2q+4}{D}.
\]
Thus both points are compatible with the same at most one new color \(N\). If \(N\) is already old no new color is needed at all. The pair is therefore attainable on the entire physical curve, so away from the isolated exceptional ledger the earlier generic two-point cap is sharp.

Run \(\texttt{python verify_six_circle_rectangle_seven_chord_a1_family.py}\) for exact polynomial distance and degeneracy checks.
