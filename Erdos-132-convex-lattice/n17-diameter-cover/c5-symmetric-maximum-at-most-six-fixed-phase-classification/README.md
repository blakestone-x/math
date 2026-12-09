# The at-most-six fixed-leaf palette in the symmetric maximum half

Use the [six functional fixed-leaf charts](../c5-symmetric-maximum-eight-fixed-phase-charts.md) for a nonregular symmetric diameter five-cycle in its maximum fixed-deficit half. Reflect its nonaxial fixed leaf to positive ordinate. If its trunk and fixed leaf use at most six distances, the shape is one of **two paired one-parameter charts or two isolated additional phases**, described below. The only shapes with fewer than six colors are two explicit points on the paired charts. This classification concerns the six reference points only; it does not assert that any can be extended to a 17-point set.

Write \(C=\sqrt{1-T^2}\), \(k=1/2+T\), \(w=\sqrt{1-k^2}\), \(h=C-w\), \(T_*<T<1/2\); \(\theta=\arcsin T,\ \beta=\arccos k,\ \gamma\) are as in the linked shapes. The old labels are \(B,D_c,D_0,1\); the four fixed-leaf squares are \(S_+,S_-,H_+,H_-\).

## 1. Two paired charts and their only five-label exceptions

The paired equalities are \(S_+=B\Leftrightarrow H_+=D_c\) and \(S_-=B\Leftrightarrow H_-=D_c\). Define \(T_0=(\sqrt7-1)/4\), where \(\beta=\theta\) by \(C=k\). The nonaxial representatives are:
* **Plus**, \(T_0<T<1/2,\ \phi=\theta-\beta\). The remaining labels \(S_-,H_-\) are both strictly between \(B\) and \(D_c\), so the only possible further coincidence is \(S_-=H_-\). Exact substitution gives
\[
 S_--H_- = 4T^3+6T^2-1-4CTw.
\]
This is strictly increasing on \(T>T_0>.4\): the polynomial part is strictly increasing and \((CTw)'/(CTw)=1/T-T/C^2-k/w^2<0\), using \(1/T<2.5\) and \(k/w^2>.9/.19>2.5\). The exact endpoint signs in \((.44330480,.44330485)\) bracket its unique zero. Thus it has six labels except for this one five-label phase.
* **Minus**, \(T_*<T<T_0,\ \phi=\beta-\theta\). Here \(S_+<B\) and \(D_c<H_+<1\), so the only further coincidence is \(H_+=D_0\). Since \(H_-=D_c\),
\[
 H_+=D_c+2\sin(\beta-\theta)=2-2T-4T^2.
\]
The unique equality occurs at \(T=(\sqrt{17}-1)/8\), inside this chart. This is the other five-label phase.

At \(T_0\) the paired angles \(\phi=0\) are axial, not part of this nonaxial classification.

## 2. Finitely many unpaired phases

If neither paired identity holds, two distinct equalities must occur among
\[
 A:\ S_-=D_c,\quad B':\ S_-=H_-,\quad C':\ H_-=D_0,\quad D:\ H_+=D_0.
\]
Notational primes distinguish these chart names from the labeled square \(B\) and the coordinate \(C\). The combinations \(A+B'\), \(B'+C'\), and \(C'+D\) are impossible: the first would force \(H_-=D_c\), hence \(S_-=B\ne D_c\); the second contradicts \(S_-<D_0\); the third contradicts \(H_-<H_+\).

For \(A+C'\), \(A+D\), and \(B'+D\), respectively parameterize the first equality by its exact phase. In chart \(A\), \(L\) is the unit direction \(\gamma-\theta\). Since \(2(1-C)<D_c<D_0\), one has \(\theta<\gamma<2\theta\), so this is the unique physical solution. In chart \(B'\), use \(L\cdot N=a\) where \(N=(-w,k)=X_3-X_4\) is unit and \(a=(D_c-1)/2\). The physical solution is
\[
 L=(-aw+k\sqrt{1-a^2},\ ak+w\sqrt{1-a^2}).
\]
Indeed \(S_-\) increases and \(H_-\) decreases on the positive fixed arc, with the difference changing sign from \(S_\theta-H(0)<0\) at zero to \(D_0-B>0\) at \(\theta\); the displayed branch is the only solution with positive first coordinate. The other branch has first coordinate \(-aw-k\sqrt{1-a^2}<0\), since \(a^2<k^2\). Subtract \(D_0\) from \(H_-\) in \(A+C'\), or from \(H_+\) in either combination with \(D\).

The exact certificate proves:
\[
\begin{array}{c|c}
 A+C' & \text{no zero}\\
 A+D & \text{exactly one zero in }(.44737795,.44737800)\\
 B'+D & \text{exactly one zero in }(.41262430,.41262435).
\end{array}
\]
In the last two rows the endpoints have opposite signs and the derivative is bounded strictly negative on the isolating bracket. Both are exactly-six-label shapes; no third unpaired equality can hold, by the mutual incompatibilities above (including \(A+C'\)), nor can a paired identity hold in either of these two combinations.

## 3. Complete coverage and replay

The compact outward bisections run on \([.31,.49999]\), yielding 17/203/103 cells (depths 7/26/26). The only zero-containing cells in the last two rows are inside their respective open isolating brackets. Two endpoint shells use the same exact field jets and sign comparison as the [exact-seven supplement](../c5-symmetric-maximum-exact-seven-final-charts/README.md): for \(T_*\le T\le.31\) use order-three jets in \(T\) about \(T_*\), with coefficient field \(\mathbb{Q}(\cos(\pi/10))\); for \(0\le w\le1/200\) (overlapping \(.49999\)) use order-four jets about zero in \(\mathbb{Q}(\sqrt3/2)\). The signs of the three differences on the first shell are \(-,+,+\), and on the upper shell all are negative. If an interval derivative is used, all exact lower Taylor coefficients of the difference are checked first, so the endpoint zeros themselves do not affect the open physical domain. Derivatives on isolating brackets are also outward enclosures. None of these certificates relies on sampling or an assumed transverse root.

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic reference `../d4-symmetric-short-middle/verify.js`. The isolated roots and both paired charts remain a geometric completion problem.
