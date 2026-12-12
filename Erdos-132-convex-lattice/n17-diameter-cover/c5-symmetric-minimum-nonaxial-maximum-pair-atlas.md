# Phase atlas for two nonaxial maximum-site leaves in the symmetric minimum half

Use the [symmetric five-cycle shape](c5-nonregular-shape-and-finite-support.md) in \(0<T<T_*\) with the fixed site leafless, \(\tau\ge4\), and a subcubic diameter graph. The [axial-pair](c5-symmetric-minimum-maximum-site-axial-pair/README.md) and [mixed-pair](c5-symmetric-minimum-maximum-site-mixed-pair/README.md) results leave two nonaxial maximum-site leaves. Write their respective spoke-gap pairs as \(\{x,\beta-x\},\{y,\beta-y\}\), with
\[
 M=(h+\sin x,-1/2+\cos x),\quad N=(h+\sin y,1/2-\cos y),\quad
 0<x,y<\beta,\qquad x,y\ne\beta/2 .
\]
The remaining mandatory leaf is at a middle site. Here \(D_0<D_c<B<1\), \(\theta=\arcsin T\), \(\beta=\arccos k\), \(2\theta<\gamma<\beta\), and \(C,k,w,h\) are the established trunk parameters.

This note reduces the possibilities if the four spokes at \(M,N\) meet **no old nonunit label**. If an old label is met, it must be \(D_0\) or \(D_c\), since the gap angles are strictly below \(\beta\). Reflecting so the first leaf meets that label gives the four separate phases \(x=2\theta,\gamma,\beta-2\theta,\beta-\gamma\).

## 1. Formulas and inequalities

Write \(S_t=2-2\cos t\). For a maximum-site leaf of parameter \(t\),
\[
 R(t)=D_c+1+2h\sin t-\cos t,\quad
 L(t)=1+B-2w\sin t-B\cos t .
\]
These are its squared distances to \(X_0\) and the opposite lateral trunk vertex. The first increases strictly from \(D_c\) to 1, and the second decreases strictly from 1 to \(D_0\); the latter derivative is negative since \(\cos t>k,\ \sin t<w,\ 2k>B\). Moreover:
\[
 R(t)>S_t,\qquad L(t)>S_{\beta-t},\qquad
 L(t)-S_t=2[\cos(\beta+t)-T].
\]
For the first, \(R(t)-S_t=D_c-1+2h\sin t+\cos t\) is concave with strictly positive endpoint values. For the second, the difference is \(2T(2\cos t-1)>0\). The last follows by the angle-addition identity. The remaining radial gap comparison is
\[
 R(t)-S_{\beta-t}=D_c-1+2C\sin t+2T\cos t,
\]
whose derivative is positive (\(C\cos t>T\sin t\)).

For genuine mirrors \(y=x\), their mutual square is \(D(t)=(2\cos t-1)^2\), with \(D_0<D(t)<1\) and \(D(t)>L(t)\). For the last, use
\[
 D(t)-L(t)=2w\sin t-(4\cos t+B)(1-\cos t).
\]
If \(v=\tan(t/2)\), the derivative of \((4\cos t+B)v\) with respect to \(v\) has the sign of \(4+B+(2B-16)v^2+(B-4)v^4\). The polynomial decreases with \(v^2\). At \(v^2=(1-k)/(1+k)\), its value multiplied by \((1+k)^2\) is \(8(2k-1)(k+1)>0\). Therefore the function strictly increases to \(2w\) at \(t=\beta\), proving the claim.

For comparison across complementary orientations, the reverse of the maximum-half inequality holds:
\[
                         R(t)>L(\beta-t)\qquad(0<t<\beta).
\]
Their reverse difference is \(B-D_c+A\cos t+J\sin t\), with \(A=4k^2-2k-1<0\) and \(J=4kw-2C\). It is negative at \(0\) and zero at \(\beta\). If \(J\ge0\) it increases strictly on the arc; otherwise it is strictly convex and below its chord. Both cases prove strict negativity in the open interval.

## 2. Shared nonold gap: mirror or complementary

If the two gap pairs share one angle, the pairs are equal, since each sums to \(\beta\). Thus \(y=x\) or \(y=\beta-x\), and the two shared nonold gaps already spend two new labels.

For **mirror mates**, the three additional squares \(R(x),L(x),D(x)\) must fit in at most two further labels. The inequalities above reduce the indispensable equality to one of:
\[
 \begin{array}{lll}
 R(x)=B,&R(x)=S_{\beta-x},\\
 L(x)=D_c,&L(x)=B,&L(x)=S_x,\\
 D(x)=D_c,&D(x)=B,&D(x)=S_x,\\
 R(x)=L(x),&R(x)=D(x).
 \end{array}
\]
In particular \(D=S_x\) is exactly \(x=\pi/5\). Every entry other than \(R=D\) is a linear trigonometric, a direct cosine or an explicit angle equation. For \(R=D\) the first function strictly increases and the second strictly decreases, so there is at most one solution for each \(T\); it is algebraic via \(v=\tan(x/2)\). Thus this is a finite list of one-parameter angle charts, not a free two-angle region.

For **complementary mates** exchange sites by reflection to suppose \(x<y=\beta-x\). The strict comparisons show that \(L(y)\) is the least and \(R(y)\) the greatest of the four radial/outer squares; the other two, \(R(x)\) and \(L(x)\), lie strictly between those. There are therefore at least three distinct such squares, but room for only two novel ones. At least one of the four must be old or one of the known two short levels. The formulas reduce these necessary aliases to just
\[
 R(x)=B\text{ or } S_y;\quad R(y)=B;\quad
 L(x)=D_c\text{ or } B;\quad
 L(y)=D_c,\ B\text{ or } S_y.
\]
Indeed \(R(y)>S_y>S_x\), \(R(x)>S_x\), \(L(x)>S_y>S_x\), \(L(y)>S_x\), \(R>D_c\), and \(D_0<L<1\). Each is again a single linear trigonometric or explicit angle equation. The cross square \(|M-N|^2\) may impose further constraints; it is not needed for necessity of the list.

## 3. Disjoint nonold gap pairs: complete palette and a smaller band

When the two pairs are disjoint and lack old spokes, the four new spoke labels fill the entire palette. Each strictly lies below \(B\), so every \(R(t),L(t)\) at both leaves is at most \(B\) (it cannot be the label 1 because it is strictly lower). This requires \(T\) at most the unique axial \(B=L(\beta/2)\) threshold, bracketed by \((.23129919,.23129923)\) in the axial-pair proof. In fact above that threshold, \(L(\beta/2)>B\) and \(R(\beta/2)>L(\beta/2)\), hence for every \(t\), either \(L(t)>B\) when \(t\le\beta/2\), or \(R(t)>B\) otherwise.

The obligatory middle-site leaf has positive spoke gaps summing to \(\gamma\). Every gap must come from
\[
                     \{2\theta,x,\beta-x,y,\beta-y\};
\]
the other old labels are too large. At most thirteen unordered choices remain after discarding the two complements whose sum is \(\beta\). Each imposes a linear relation between \(x,y\) at fixed \(T\), except choosing \(2\theta\) twice, which fixes \(4\theta=\gamma\). This last \(T\) is unique: from \(\gamma'=hh'/\sin\gamma\), \(h<.37\), \(h'\le k/w<1.4\), and \(\sin\gamma\ge1/2\), we have \(\gamma'<1.04<4\theta'\). At zero \(\gamma=\pi/6\), and at \(T_*\), \(4\theta>\gamma\). The disjoint case therefore reduces to at most two continuous parameters rather than three.

All these are necessary phase restrictions, not exclusions of the remaining nonaxial pairs. Nothing here treats a five-distinct-deficit trunk.
