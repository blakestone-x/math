# Complementary nonaxial maximum-site leaves must use an old spoke label

In the [symmetric minimum-fixed-deficit half](../c5-symmetric-minimum-nonaxial-maximum-pair-atlas.md), two nonaxial maximum-site leaves with complementary orientation cannot have all their spoke-gap labels new in an at-most-eight-distance set. No minimum point count or third diameter leaf is needed.

Use \(0<T<T_*=(\sqrt5-1)/4\), \(C=\sqrt{1-T^2}\), \(k=1/2+T\), \(w=\sqrt{1-k^2}\), \(h=C-w\). The four old squared distances are \(D_0=4T^2<D_c=h^2+1/4<B=1-2T<1\). For gaps \(x,y\) at the two maximum sites, complementary means \(y=\beta-x\), and we may reflect so \(0<x<y<\beta=\arccos k\). The spoke pairs share the labels \(S_x,S_y\), where \(S_t=2-2\cos t\), both novel by hypothesis. There is room for only two more labels. Write
\[
 R(t)=D_c+1+2h\sin t-\cos t,\qquad
 L(t)=1+B-2w\sin t-B\cos t .
\]

## 1. Only two phase systems

We sharpen the atlas using two exact identities:
* \(\gamma=\pi/2-\theta-\beta\), where \(\theta=\arcsin T\), follows from \(2-2\sin(\theta+\beta)=D_c\) by \(k-T=1/2\). Since \(L(t)-S_t=2[\cos(\beta+t)-T]\), it follows that \(L(t)=S_t\) precisely at \(t=\gamma\), and \(L(\gamma)=D_c\). Strict decrease of \(L\) makes \(L=D_c\) equivalent to this same old spoke angle.
* \(R(\beta-2\theta)=B\): at this angle the leaf position is \((1-2kT)(C,T)+2wT(-T,C)\); the basis is orthonormal, so its squared radius is \(1-4kT+4T^2=B\). Since \(R\) strictly increases, \(R=B\) is equivalent to the complementary old spoke angle \(2\theta\).

Consequently no \(R\)-value is \(B\), and no \(L\)-value is \(D_c\) or its co-oriented short label under the no-old hypothesis. The atlas inequalities give
\[
 L(y)<R(x)<R(y),\quad L(y)<L(x)<R(y),\quad
 R(y)>S_y>S_x,\ R(x)>S_x,\ L(x)>S_y,\ L(y)>S_x .
\]
All radial/outer squares lie strictly between \(D_0\) and 1. Of the four \(R(x),R(y),L(x),L(y)\), the only possible internal equality is \(R(x)=L(x)\). The only possible matches to the six already known labels are \(R(x)=S_y,\ L(x)=B,\ L(y)=B\). But \(R(x)=S_y\) is incompatible with \(L(y)=B\), since \(R(x)>L(y)\) and \(S_y<B\).

If all four radial/outer squares are distinct, two must match known labels; this forces \(R(x)=S_y\) and \(L(x)=B\). If \(R(x)=L(x)\), this common middle value cannot be known (the radial value cannot be \(B\) and the outer value exceeds \(S_y\)); the only possible known match is \(L(y)=B\). Thus the two systems are:
\[
\begin{array}{c|c|c}
 & \text{equations} & \text{two additional measured labels}\\\hline
\mathrm{I} & L(x)=B,\ R(x)=S_y & L(y),R(y)\\
\mathrm{II} & L(y)=B,\ R(x)=L(x) & L(x),R(y).
\end{array}
\]
Each forces a full eight-label palette. The remaining square \(|M-N|^2\) must belong to that palette.

## 2. Exact one-parameter exclusion

The unique angle \(b\in(0,\beta)\) satisfying \(L(b)=B\) solves \(B\cos b+2w\sin b=1\). The normal has squared norm \(4B\), hence the required positive-arc pair is
\[
 (\cos b,\sin b)=
 \left(\frac{B+2w\sqrt{4B-1}}{4B},
       \frac{2w-B\sqrt{4B-1}}{4B}\right).
\]
The positive choice of cosine component is the indicated circle-line branch: the other branch has negative cosine (since \(2w\sqrt{4B-1}>B\) on the stated interval), while \(\cos b>k>0\). All denominators are bounded away from zero. System I uses \(x=b,y=\beta-b\); system II interchanges those angles. In system II, \(y>\beta/2\) gives \(L(\beta/2)>B\); by the [axial palette root](../c5-symmetric-minimum-maximum-site-axial-pair/README.md) this requires \(T>.23129919\).

For each such chart, evaluate the necessary radial equality and the mutual square
\[
 |M-N|^2=(\sin x-\sin y)^2+(\cos x+\cos y-1)^2 .
\]
Reject a directed box if the radial equality misses zero or if the mutual square misses every one of its forced eight labels. The exact covers require **61 cells** at depth nine for I, or **33 cells** at depth five for II, no unresolved boxes. We used the closed over-enclosing parameter intervals \([0,T_*]\) and \([.23129,T_*]\); strictly physical conclusions only concern \(0<T<T_*\).

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic source `../d4-symmetric-short-middle/verify.js`. Complementary pairs **with** an old spoke gap, true mirror mates, and nonmatching gap pairs remain distinct cases.
