# Rigidity for growing odd winding deficit

**Theorem.** Let a strictly convex planar \(C^2\) arclength oval have a global proper fixed-length fence successor of globally exact odd least period \(q\), winding \(p\). Put \(m=q-2p\), which is positive and odd by properness. If
\[
                     q\ \ge\ 10^5 m^2 e^{m/4},
\]
the wall bounds a disk. In particular, every fixed positive odd deficit is rigid at all sufficiently large odd periods, and this reaches \(m\le(4-o(1))\log q\), for example \(m\le 4\log q-8\log\log q-60\) for large \(q\). This is not all odd periods or any fixed winding fraction bounded away from \(1/2\).

We use the arclength transfer of [4091](https://github.com/blakestone-x/math/blob/6ae7c478ceddacefa1aa4ca43bdca1383008a578/Square-Partitions/odd-return-finite-contact-order-4091/theorem.md) and the closure idea from [4130](https://github.com/blakestone-x/math/blob/6ae7c478ceddacefa1aa4ca43bdca1383008a578/Square-Partitions/maximal-winding-no-rotational-symmetry-4130/theorem.md), both linked in the pinned same tree. The independently checkable harmonic argument extends the explicit maximal-only theorem and the compactness proof in [4143](https://github.com/blakestone-x/math/blob/6ae7c478ceddacefa1aa4ca43bdca1383008a578/Square-Partitions/high-odd-maximal-winding-rigidity-4143/theorem.md). Crucially, the maximal-winding cap and strict curvature positivity from 4143 are **not** assumed here.

## Uniform (in q) rates before any small-angle information

Rescale to length one. In arclength, 4091 gives positive arclength rates \(x_i\) and nonnegative normal rates \(b_i\) at cyclic orbit points. Some \(b_i>0\) on every orbit, since otherwise the transfer would give \(x_i=0\). Thus the canonical mean normal angle \(\tau=q^{-1}\sum_{i=0}^{q-1}\theta(f^i(s))\) has strictly positive derivative, and is a \(C^1\) increasing coordinate of period \(2\pi\). Here \(\theta\) is the increasing real lift of the normal angle. The successor shifts \(\tau\) by \(U=2\pi p/q=\pi-d\), \(d=m\pi/q\). Now write \(b=d\theta/d\tau\ge0\) and \(b_i=b(\tau+iU)\); the orbit average is one by the definition of \(\tau\). With \(S\) shifting by \(U\), put \(\delta=\pi-(\theta(\tau+U)-\theta(\tau))>0\), so \(\sum_i\delta_i=m\pi\), and its circle mean is \(d\). Subscripts on functions are evaluations at the orbit points.

As in 4143, the transfer coefficient functions with deficit argument \(x\) are
\[
 D(x)=\frac{x/\sin x-1}{x^2},\quad E(x)=\frac{2}{x^2}-\frac{\cot(x/2)}x,\quad
 A(x)=E(x)+2D(x)=\frac{\tan(x/2)}x,\quad C(x)=E(x)+D(x).
\]
For all \(0<x<\pi\), \(D(x)\ge1/6\): the sine upper Taylor bound implies \((\sin x)/x\le1/(1+x^2/6)\) after multiplying by \(1+x^2/6\), since \(x^2<14\). Also the [cotangent partial fraction expansion](https://dlmf.nist.gov/4.22) gives \(E(x)=\sum_{j\ge1}(\pi^2j^2-x^2/4)^{-1}\), so
\[
           0\le E(x)-1/6\le x^2/270.
\]
Indeed, the difference is bounded by \(x^2(4/3)\sum_{j\ge1}(\pi j)^{-4}/4=x^2/270\). We also have \(D(x)\le1/4\) for \(0\le x\le1\), by bounding \(|\sin z/z-1|\le\sinh(1)-1<1/5\) on \(|z|=1\) and applying the maximum principle to \(D(z)\).

Set \(w_i=D_i(b_i+b_{i+1})\). The transfer reads \(x_i=w_i+E_i b_i=w_{i-1}+E_{i-1}b_i\). In particular \(w_i>0\) (zero would force \(b_i=b_{i+1}=0\) and \(x_i=0\)), and \(b_i\le6\min(w_i,w_{i-1})\). Therefore \(|\log w_i-\log w_{i-1}|\le6|E_i-E_{i-1}|\). A cyclic list's oscillation is at most half its total variation. Consequently
\[
   \log(\max w_i/\min w_i)
    \le 3\sum_i|E_i-E_{i-1}|
    \le6\sum_i(E_i-1/6)
    \le m\pi^2/45 <m/4.
\]
At least \(q/2\) indices have \(\delta_i\le1\): otherwise the sum exceeds \(q/2\ge m\pi\). These have \(D_i\le1/4\). As \(\sum w_i/D_i=2\sum b_i=2q\), this gives \(\min w_i\le1\). It follows that \(b\le6e^{m/4}\), without a strict lower bound for \(b\) at every point. With \(\epsilon=2d\), the exact lift relation \(2U=2\pi-\epsilon\) gives
\[
  \delta+S\delta=\int_{\tau-\epsilon}^{\tau} b(s)\,ds.
\]
By positivity of \(\delta\), we obtain
\[
  \Delta:=\|\delta\|_\infty\le12d e^{m/4}<.00038/m.
\]

## Baseline estimates after concentration

Let \(\eta=\|\delta-d\|_\infty\). If it vanishes, the chord law gives \(X(\theta)-A(d)n(\theta)\) invariant under shift by \(U\); its derivative in the arclength coordinate is parallel to both shifted tangents, hence zero, as in 4143. Thus the oval is a circle. Equivalently, in this case \(\theta'\) is invariant under the successor shift and its orbit mean forces \(\theta'=1\), so the usual normal-coordinate derivative argument requires no further curvature hypothesis.

Assume \(\eta>0\). For \(0\le x\le.12\), the coefficient estimates \(|D'|\le.042x,\ |E'|\le.009x,\ |C'|\le.051x\) follow from the Taylor coefficients \(D=(1/6)+(7/360)x^2+(31/15120)x^4+\cdots\), \(E=(1/6)+(1/360)x^2+(1/15120)x^4+\cdots\), \(A=(1/2)+(1/24)x^2+(1/240)x^4+\cdots\) and the derivative tail \(13x^5\) (bounded by Cauchy, as in the explicit-cutoff analysis: all even coefficients of \(D,E,A\) bounded by 2 on the unit circle). For a constant baseline \(x_*\in[0,.12]\), put \(D_*=D(x_*)\), \(E_*=E(x_*)\), \(S_D=\sum|1-D_*/D_i|\), \(S_E=\sum|E_i-E_*|\), \(M=\max b_i,\ W_f=\max w_i\). From \(w_i-w_{i-1}=(E_{i-1}-E_i)b_i\), total positive variation of the \(w_i\) is at most \(MS_E\). Since \(q\) is odd, alternating sums of \(w_{i+j}\) lie in \([W_f-2MS_E,W_f+MS_E]\); each is its first term plus disjoint adjacent signed differences. Replacing every \(w_j\) by \(D_*w_j/D_j\) costs at most \(W_f S_D\) and the new alternating sum is \(2D_*b_i\). Hence \(\operatorname{osc}_i b_i\le9MS_E+(W_f/D_*)S_D\).

At baseline \(x_*=0\) use \(W_f/D_*\le2.001M\) because \(D-1/6\le.021\Delta^2\), \(S_D\le.126\sum\delta_i^2\) and \(S_E\le.0045\sum\delta_i^2\). This gives oscillation \(\le .92m\Delta M\) since \(\sum\delta_i^2\le m\pi\Delta\). Mean one gives \(M<1.001\). At baseline \(x_*=d\), \(\sum\max(\delta_i,d)\le2m\pi\), so \(S_D\le6(.042)(2m\pi)\eta,\ S_E\le.009(2m\pi)\eta\). With \(W_f/D_*\le2.004\) the flux inequality now gives \(\|a\|_\infty\le4m\), where \(a=(b-1)/\eta\). Put \(V=(\delta-d)/\eta\), with \(\|V\|=1\). The exact lift gives \(\delta+S\delta\le2d(1+4m\eta)\) and since \(\eta\le\Delta<.00038/m\), improves \(\Delta\le3d,\ \eta\le2d\). Also \(V'=a-Sa\) and
\[
 \|V'\|_\infty\le8m,\qquad \|V+SV\|_\infty\le8m d,\qquad
 \|V+V(\cdot+\pi)\|_\infty\le16m d.
\]

## Transfer and closure in the common harmonics

The shared-endpoint transfer is \(D_1(b_2-b_0)=(D_0-D_1)b_0+(C_0-C_1)b_1\). Upon dividing by \(\epsilon\eta\), the right side is the normalized \(A\)-difference plus error bounded by \((.042+.051)\cdot4m\Delta\eta/d\le2.232m d\). The \(A\) quadratic term is \((\delta+S\delta)(\delta-S\delta)/(24\epsilon\eta)\), differing from \(V/12\) by at most \([8m\eta+8m d(1+4m\eta)]/24<1.01m d\). The derivative of \(A\)'s residual after its quadratic is at most \(.02x^3\) here, so its normalized difference costs \(.02\Delta^3/d\le.54d^2\). Divide by \(D_1\ge1/6\), accounting for the change of \(V/(12D_1)\) from \(V/2\) at cost \(\le3\cdot.021\Delta^2\); altogether
\[
 \left\|(a(\cdot-\epsilon)-a)/\epsilon-V/2\right\|_\infty<20m d.
\]
The backward \(\epsilon\)-averages \(W\) of \(V\) and \(J\) of \(a\) satisfy \(W'=J-SJ\) and \(J'=(a-a(\cdot-\epsilon))/\epsilon\). Thus \(W\) is \(C^2\), \(\|W-V\|_\infty\le8m d\) and \(\|W''+W\|_\infty\le(8+4+40)m d=52m d\).

For closure set \(\beta_i=\theta_i-i\pi\) on the angle lift; then \(\beta_{i+1}=\beta_i-\delta_i\) and \(\beta_q=\beta_0-m\pi\). Since \(m\) and \(q\) are odd, the endpoint normals are opposite and the alternating average of consecutive normals telescopes to zero, just as in 4130. Subtract this equality from chord closure:
\[
 \sum_i (-1)^i F(\delta_i)n((\beta_i+\beta_{i+1})/2)=0,
 \quad F(x)=2\sin(x/2)/x-\cos(x/2).
\]
The signed normal equals \(n(\theta_i-\delta_i/2)\). Integrate over \(\tau\), so by shift invariance \(\langle F(\delta)n(\theta-\delta/2)\rangle=0\). Here \(n\) is identified with \(e^{i\theta}\) and averages are normalized. Normalize the angle origin at \(\theta(0)=0\); since \(\|a\|\le4m\), the normal differs from \(n(\tau-d/2)\) by at most \((8\pi m+1/2)\eta<26m\eta\). Since \(0\le F(x)\le x^2/12\) by the sine-integral argument of 4130, \(\langle F(\delta)\rangle\le\Delta d/12\). Divide by \(d\eta\), subtract the exact zero mean term \(F(d)n(\tau-d/2)\), and Taylor expand \(F\). This gives first harmonic relation
\[
 |\langle [V/6+(\eta/12d)V^2] e^{i\tau}\rangle|\le6.5m d+.27d^2.
\]
The normal cost is \(26m\Delta/12\le6.5m d\); the Taylor cost uses \(|(F(x)-x^2/12)'|\le.01x^3\) in this range via \(F_4=-1/480\) and Cauchy derivative tail \(26x^5\). By half-turn comparison \(|\widehat{V^2}(1)|\le16m d\), so \(|\widehat V(1)|<56m d\).

Finally the Fourier multiplier of \(W''+W\) on modes \(k\ne\pm1\) is \(1-k^2\), with \(\sum_{k\ne\pm1}|1-k^2|^{-1}=5/2\). Its off-resonant part therefore has sup norm at most \((5/2)52m d\). The average does not increase the first harmonic, and \(W\) is real, so
\[
  1=\|V\|_\infty\le(8+112+130)m d=250m d<1.
\]
The last inequality uses \(m d=\pi m^2/q\le\pi/10^5\). This contradiction proves rigidity. The result does not establish existence of a global successor for planar area optimizers, or say anything about exactness merely on a single orbit.


The generalized transfer through possible curvature zeros, closure sign, numerical bounds, and Fourier contradiction were independently checked internally. No external peer review is claimed.
