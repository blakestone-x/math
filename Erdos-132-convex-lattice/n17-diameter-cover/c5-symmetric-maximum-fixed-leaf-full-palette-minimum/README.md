# Symmetric maximum-deficit C5: complete fixed-leaf palette excludes a minimum-site leaf

Let a planar set of diameter one have at most eight distances, and contain a symmetric nonregular diameter five-cycle in the maximum fixed-deficit half. Suppose a diameter leaf \(L\) at the fixed site has direction strictly inside its trunk spoke arc, and the five trunk points together with \(L\) measure all eight distances. Then no minimum-deficit site can support a diameter leaf in its open trunk spoke arc. In particular the theorem applies to the subcubic diameter trunks considered in the [shape classification](../c5-nonregular-shape-and-finite-support.md). No lower bound on set size or vertex-cover number is needed for this result.

Use the trunk coordinates
\[
 X_0=(0,0),\ X_1=(C,T),\ X_2=(h,-1/2),\ X_3=(h,1/2),\ X_4=(C,-T),
 \quad C=\sqrt{1-T^2},\quad k=1/2+T,\quad w=\sqrt{1-k^2},\quad h=C-w,
\]
with \(T_*=(\sqrt5-1)/4<T<1/2\). Put \(\theta=\arcsin T\), \(\beta=\arccos k\), \(B=1-2T\), \(D_c=h^2+1/4\), \(D_0=4T^2\). The old squares are \(B<D_c<D_0<1\) and the minimum deficit is \(\beta<2\theta\).

## 1. An exact phase forced by the minimum-site gap

Reflect to write \(L=(\cos\phi,\sin\phi)\), \(0\le\phi<\theta\). Its two squares to \(X_1,X_4\) have respective chord angles \(\theta-\phi,\theta+\phi\). The squares to \(X_2,X_3\) are
\[
 H_\pm=1+D_c-2h\cos\phi\pm\sin\phi.
\]
Both exceed \(B\): \(H_-\) decreases strictly on the arc, by \(2h\sin\phi-\cos\phi\le 2hT-C<0\), and \(H_-(\theta)=B\). Thus the only palette entries with chord angle strictly below \(\beta\) could arise from \(\theta-\phi,\theta+\phi\). If a minimum-site leaf exists, its two constituent spoke-gap angles (each below \(\beta\)) must be drawn from these since the eight-label palette is complete. Their sum must be \(\beta\). The mixed sum is \(2\theta>\beta\) and using \(\theta+\phi\) twice is also too much. Therefore the minimum-site leaf is axial, with angle \(\beta/2\) at each spoke gap, and necessarily
\[
                    \phi=\theta-\beta/2>0.
\]
This leaves just \(T\) and the binary choice of which minimum-deficit site supports the leaf. With \(p=\cos(\beta/2)=\sqrt{(1+k)/2}\), \(s=\sin(\beta/2)=w/(2p)\), the two possible leaf coordinates and the fixed leaf are
\[
 P=(h+s,\ \pm(p-1/2)),\qquad L=(Cp+Ts,\ Tp-Cs).
\]
Test all squares from \(P\) to the six known points against their eight-label palette and upper bound 1.

## 2. Last phase near \(T=1/2\)

Write \(e=1/2-T\), \(v=s/(1+p)\). In either sign choice, the square from \(P\) to the opposite lateral ordinary (\(X_4\) when its ordinate is positive, \(X_1\) otherwise) equals
\[
 g=(s-w)^2+(p-e)^2=1-2e(2p-1).
\]
Because \(0<2p-1\le1<2k\), it lies strictly between \(D_0=1-4ek\) and 1. Both new spoke chords from \(L\) have angle less than \(2\theta\) and hence are strictly below \(D_0\). Only \(H_+\) could still hit \(g\).

The near-endpoint change of \(L\) from \(X_1\) factors as
\[
 L-X_1=s(T-vC,-C-vT),\qquad
 H_+=1+s\delta,\quad
 \delta=2[(T-vC)w+(-C-vT)k+v].
\]
For \(T\ge .4999\) the checker verifies the strict sign
\[
      -\frac{\delta}{2p}>\frac{4kw}{1+k}.
\]
These are the regularized values \((1-H_+)/w\) and \((1-D_0)/w\). Thus \(H_-<H_+<D_0\) in any box where the check succeeds, excluding the necessary label \(g\). This comparison does not subtract either of two vanishing unit gaps numerically.

The two \(T\) covers require 63 and 71 cells, each at maximum depth 12. All outward enclosures use denominator \(2^{55}\); any interval not excluded by the endpoint comparison is tested directly for palette membership. The axial fixed-leaf case cannot spend all eight labels and was treated separately under stronger global assumptions. This theorem does not exclude maximum-side fixed leaves with fewer than eight currently measured colors or with both minimum sites leafless.

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic source `../d4-symmetric-short-middle/verify.js` present.
