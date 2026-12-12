# Symmetric true crossings in the degree-four six-chord case

**Proposition.** In the degree-four six-chord regime, suppose a true crossing \(P Q\) has equal reversed endpoint-incidence pairs:
\[
 |P-A_0|=|Q-A_3|,\qquad |P-A_3|=|Q-A_0|.
\]
Then the seven-reference support cannot be extended by even one point while retaining at most eight distances. In fact the sole possible support, up to isometry and diameter normalization, has an exact algebraic realization on seven points. This rules out the symmetric subclass at \(n=17\), not asymmetric crossings. It includes both zero and two extreme contacts, superseding the special [duplicate-near exclusion](diameter-degree-four-d6-duplicate-near-novel.md).

## 1. Reflected incidence ledger

Take \(P=0,Q=1\) and the anchors above the real axis. The two stated equalities and the positive-height determination by two distances imply \(A_3\) is the reflection of \(A_0\) in the line \(X=1/2\), and \(O\) belongs to the same line. Thus the parametrized unit arc \(A(s)\), measured clockwise from \(A_0\), reflects by \(s\mapsto\delta-s\), where \(\delta=x+y+z\) is the angular span. The swapped endpoints share the same contact status: both have far unit contact, or neither does.

Orient \(x<z\). Reflecting the incidence list for \(Q\) into the one for \(P\) gives six distinct angular offsets
\[
 0,\quad \operatorname{sort}(x,z,x+y,y+z),\quad \delta .
\]
Distances from \(P\) strictly increase on this full arc. By the [all-old exclusion](diameter-degree-four-d6-all-old.md), the list must use the one novel label, exactly once. A unit is allowed only at the final slot, and precisely when these are double contacts. Choose the novel slot, and fill the other nonunit slots by an increasing selection of old chord labels. Apply [strict angular contraction](diameter-degree-four-d6-double-contact-old.md#1-strict-angular-contraction-leaves-sixteen-profiles) to each pair of consecutive old incidences, even when the skipped position between them is novel, and use the relaxed terminal unit constraint when applicable. Rational clipping in the five reflected angular-order chambers gives ten profiles without contacts and ten with both contacts.

Let \(d=2\sin(\delta/2)\), \(D=d^2\), and \(V=e^{-i\delta}-1\). The extreme horizontal coordinates are \(X_0=(1-d)/2\), \(X_3=(1+d)/2\). The positive vertical coordinate \(Y\) is shared. At least one extreme incidence from \(P\) is known, as the effective list has just one novel slot. Accordingly \(Y\) is computed as the positive square root of its prescribed squared distance minus the squared horizontal coordinate. This determines \(B_0=A_0=X_0+iY\) and \(\Delta=A_3-A_0=d\). All incidence equations and ordering can then be tested using \(V A(s)=B_0V+d(e^{-is}-1)\). For each pair of complementary offsets with assigned squared values, additionally compare their known difference with \(2\sin(\delta/2-s)\). Also require \(O=1/2+i(Y-\cos(\delta/2))\) below the diameter line and of radius less than one.

At least one interior arc anchor has both incidences old and nonunit, because among the four interior incidences of \(P,Q\) only one can bear the novel label. The triangle bound gives \(\delta>1/2\), as in the all-old case. In the double-contact case both near values are below some old interior value and hence their angle is below \(\delta\), giving the stronger bound \(\delta>\pi/5\). Apply the same rigorous directed-integer intervals and rational subdivision as in the preceding packets, with \([1/2,22/21]\) or \([3/5,22/21]\) respectively. This disposes of 19 profiles in 7,281 exact cells of maximum depth 26. The one remaining profile is handled algebraically in its entirety, without relying on any incomplete interval search.

Its ordered offsets and labels are
\[
 (0,x,z,x+y,y+z,\delta),\qquad (z,y,x+y,y+z,\text{novel},1).
\]
It is in the chamber \(x<z<y\).

## 2. One degree-five field suffices for the exceptional support

Set \(c=\cos z\), \(s=\sin z>0\), \(\gamma=\delta/2\), and \(w=\cos\gamma\). The old near incidence is \(z\) and the far one is unit, so
\[
 A_0=1-e^{-iz},\quad A_3=e^{iz},\quad O=(1/2)+i(s-w),\quad \sin\gamma=c-1/2 .
\]
Let \(B=A(z)\), the star-circle point at offset \(z\); its mirror is the actual anchor \(A_2=A(\delta-z)=A(x+y)\). The incidence tag \(x+y=\delta-z\) gives \(|P-B|=|A_3-B|\). Thus \(2 B\cdot A_3=1\). Its coordinates from the symmetric circle are
\[
 B_X=1/2+\sin(z-\gamma),\qquad B_Y=s-w+\cos(z-\gamma).
\]
Expanding the dot equation with \(A_3=(c,s)\) gives
\[
 s w(2c-1)=c(4c^2-3)/2 .
\]
Squaring and substituting \(s^2=1-c^2\) and \(w^2=1-(c-\tfrac12)^2\) shows that
\[
 -32c^5+16c^4+40c^3-20c^2-8c+3=0.
\]
This polynomial is irreducible, as checked over \(\mathbb Q\), and has just one root in \((86/100,1)\) by exact Sturm counting. The physical \(c\) lies there since \(z<\delta/2<\pi/6\). The positive-root isolating interval used for the sign checks is \((9433048/10^7,9433049/10^7)\).

Use vertical coordinate \(Y_{\rm physical}/s\); the squared metric is then \(DX^2+kDY^2\), where \(k=1-c^2\). In these scaled coordinates \(O,P,Q,A_0,A_3,B,A_2\) are rational in \(c\): put \(g=c-1/2\), \(J=c(4c^2-3)/(2(2c-1))\), so \(sw=J\) and \(w/s=J/k\). In particular \(B=(1/2+J-cg,\ 1+g+(c-1)J/k)\), and \(A_2\) is its reflection in \(X=1/2\).

Two remaining tags determine \(A_1\) linearly in the same field. Its tag \(y\) gives \(|P-A_1|=|A_2-A_1|\); the tag \(y+z\) of \(A_2\) gives \(|P-A_2|=|A_3-A_1|\). Subtract the first squared equality to get a linear equation in \(A_1\), and subtract the known \(|O-A_1|^2=1\) from the second to get another. The checker verifies their determinant is nonzero in \(\mathbb Q[c]\) modulo the quintic. Thus each possible physical realization is an embedding of this single explicit field support, with no additional free phase.

As a check on exact existence, the code verifies all circle equalities and all necessary support distances in the field, forms the eight distinct palette values, and uses rational interval Horner evaluation at the isolated root to verify positivity, that no length exceeds one, that the arc anchors are in the required strict order above the diameter, that \(O\) is below it and at radius less than one from \(P,Q\), and that the strict gaps obey \(x<z<y\). The two opposite unit contacts also hold exactly. Thus this remaining support really is possible at seven points; it is not disposed of by an unphysical phase assumption.

## 3. No further point

The full palette is the six distinct squared distances among the four anchors, one, and the novel incidence \(|Q-A_1|^2\). Any additional point would have squared distances to the noncollinear \(P,Q,O\) in this palette. For each of the \(8^3=512\) assignments the squared equations after subtraction determine at most one weighted-coordinate point in the same quintic field. Test all seven squared incidences, not just the three used for reconstruction, requiring every value to lie in the positive eight-element palette. There are **zero** compatible additional points. Arithmetic in the field is exact, and a genuine point from any allowed embedding would be covered because its linear reconstruction is in that field. This completes the symmetric subclass.

**Replay.** Python 3. The interval part uses only the standard library; the quintic field calculation uses SymPy 1.14:
`python diameter-degree-four-d6-symmetric.py | diff -u diameter-degree-four-d6-symmetric-replay.txt -`.
