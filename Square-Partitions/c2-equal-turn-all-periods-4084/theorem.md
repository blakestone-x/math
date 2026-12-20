# A C² wall with any equal-turn proper fence orbit is a disk

**Theorem.** Let a strictly convex \(C^2\) arclength oval have a continuous degree-one proper fixed-length chord successor as in 4061 and 4072. If it has a periodic orbit with all normal turns equal, it is a disk. There is no restriction on the period or winding; curvature can vanish elsewhere initially. This does not infer equal turns in general period-five orbits or existence of a successor for general extremizers. It strengthens the equal-turn theorem 3686 requiring a Lipschitz radius, and 3702 requiring \(C^{2,1}\) arclength for the final rigidity step. The new argument combines parity derivative chains from 3686 with a primitive quadratic displacement bound and a maximum/drift argument that does not differentiate curvature.

**Marked equal-turn orbit.** Write its period as \(m\), winding as \(p\), and turn \(U=2\pi p/m\in(0,\pi)\), with \(C=A-D\), \(D=-A'\tan(U/2)>0\) as usual (variable argument in \(C,D\)). The arclength implicit-function argument in 4072 proves the successor \(f\) is an increasing \(C^1\) diffeomorphism even at zero curvature. For marked arclength iterates \(s_i(y)=f^i(s_*+y)\), let \(\alpha_i(y)=\theta(s_i(y))-\theta(s_i(0))\), \(b_i=\alpha_i'(0)\); set \(g(y)=s_m(y)-s_m(0)\). Differentiating chords gives
\[
s_i'=C(u_i)\alpha_i'+D(u_i)\alpha_{i+1}'
=D(u_{i-1})\alpha_{i-1}'+C(u_{i-1})\alpha_i'.
\]
At the equal-turn point \(b_{i+1}=b_{i-1}\) for all integer indices. Two neighboring \(b_i\)'s cannot both be zero since \(s_i'>0\). If \(m\) is odd, \(b_{i+m}=g'(0)b_i\) implies parity values agree: if one is zero the multiplier contradicts the positive other value, and otherwise applying the multiplier twice gives \(g'(0)^2=1\).

If \(m\) is even, suppose the two parity values differ. Expanding the previous exact identity at zero gives
\[
D_*(\alpha_{i+1}'-\alpha_{i-1}')=
2(b_i-b_{i+1})(C'_*b_i+D'_*b_{i+1})y+o(|y|).
\]
Indeed \(u_i'(0)=b_{i+1}-b_i=-u_{i-1}'(0)\); the other derivative factors are continuous. Both \(C'_*,D'_*<0\) by the positive trigonometric series argument in 3686/4072. Summing the integrated identities over the even indices \(0,2,\dots,m-2\), and odd indices \(1,3,\dots,m-1\), gives opposite nonzero signs for \(\alpha_{m-1}(y)-\alpha_{-1}(y)\) and \(\alpha_m(y)-\alpha_0(y)\) for all small nonzero \(y\). This contradicts \(\alpha_{-1}=\alpha_{m-1}\circ g^{-1}\), \(\alpha_m=\alpha_0\circ g\): by strictly increasing normal lifts both differences have the sign of \(g(y)-y\). Thus all \(b_i\) agree and are positive. In either parity, nearby each marked normal is a \(C^1\) coordinate, all angular successor derivatives at the orbit equal 1, and the marked curvature radii equal \(A(U)\) by the differentiated identity above.

**Derivative chains and return defect.** Use these angular charts and write \(t_i=F^i(t)\), \(k_i=F'(t_i)\), centered at \(t_*\). Put \(z_i=t_i-(t+iU)\), \(v_i=z_{i+1}-z_i\) for \(0\le i<m\), \(M=\max_i|v_i|\), \(q=z_m=F^m(t)-t-2\pi p\), and \(J(t)=|\int_{t_*}^t M(\tau)d\tau|\). The angular identities \(\rho(t_i)=C_i+D_i k_i\), \(\rho(t_{i+1})=C_i+D_i/k_i\) imply
\[
k_i k_{i+1}-1=\frac{D_i-D_{i+1}+(C_i-C_{i+1})k_i}{D_{i+1}}
=O(M)
\quad (0\le i\le m-2).
\]
So the derivatives of the even iterates are \(1+O(M)\) and of the odd iterates \(k_0+O(M)\), grouping adjacent factors starting at \(0\) or \(1\) respectively. Integrating from the marked point gives \(z_i=O(J)\) for even \(i\) and \(z_i=z_1+O(J)\) for odd \(i\), including \(i=m\).

Write \(S\) for the local arclength lift in angular coordinates and let \(B'=C-D=A-2D\). From the same identities,
\[
\frac{d}{dt}[S(F(t))-S(t)]=(C-D)(F'(t)-1),
\]
so \(S(F(t))-S(t)=B(F(t)-t)+\text{constant}\) on each source chart. Sum along the \(m\) iterates and subtract the corresponding marked identity. The constants and \(p\) periods of arclength cancel:
\[
S(t+q)-S(t)=\sum_{i=0}^{m-1}[B(U+v_i)-B(U)].
\]
By continuity of \(\rho=S'\) at \(t_*\), the left side is \((A_*+o(1))q\), including \(q=0\). The right side is \(B'_*\sum v_i+O(M^2)=B'_*q+O(M^2)\). Since \(A_*-B'_*=2D_*>0\), \(|q|\le C_0 M^2\) locally.

If \(m\) is odd, then \(q=z_1+O(J)\), so \(M=O(M^2+J)\) by the integrated parity chains. Absorb \(O(M^2)\) in a small chart. Gronwall or differentiation of \(J\) on either side gives \(M=0\) locally.

If \(m\) is even, \(v_i=(-1)^i z_1+O(J)\) for every \(i\). At even \(i\) the exact pair-product relation above, using \(k_i\to1\), gives
\[
k_i k_{i+1}-1
=2(A'_*/D_*)z_1+O(J)+o(M).
\]
Multiply over the \(m/2\) pairs; cross products are \(O(M^2)\). Thus \(q'=m(A'_*/D_*)z_1+O(J)+o(M)\), with a nonzero coefficient. Center \(t_*=0\), take a small \(T>0\), and let \(a=\max_{[0,T]}|z_1|\). From \(M\le |z_1|+C J\) and Gronwall, \(M\le C_1a\), \(J\le C_1Ta\) throughout this interval. If \(a>0\), choose an attaining point \(t_2\) and let \(t_1\) be the last point before it where \(|z_1|=a/2\); \(z_1(0)=0\) ensures existence. On \([t_1,t_2]\), \(z_1\) has fixed sign and magnitude at least \(a/2\), so for \(T\) small the drift estimate gives \(q'\) fixed sign and magnitude at least \(c a\). Put \(\varepsilon(T)=\sup_{[0,T]}|z_1'|\), which tends to zero as \(z_1'(0)=0\). The interval length is at least \(a/(2\varepsilon(T))\), but \(|q(t_j)|\le C_0C_1^2a^2\) for \(j=1,2\). Integrating \(q'\) contradicts these bounds when \(T\) is small. Thus \(a=0\); the same argument on the reflected interval applies to the other side. Again the parity chains and Gronwall give \(M=0\) locally.

The set of marked \(m\)-return points of winding \(p\) with all turns equal to \(U\) is nonempty and closed by continuity, and open by the local argument. It is the whole circle. The successor is the angular translation by \(U\), with constant radius \(A(U)\) by the chord identities. Thus the wall is circular.

**Status.** Analytic proof, no computational dependence. Compare [3686](https://github.com/blakestone-x/math/tree/main/Square-Partitions/continuous-fence-successor-rigidity-3686), [3702](https://github.com/blakestone-x/math/tree/main/Square-Partitions/quasianalytic-arclength-successor-zero-curvature-3702), and the C² 4061/4072 period-three/four results. The quarter proof had a specialized polygon kernel; here the parity-chain maximum argument handles all periods without that classification. The exact-five global theorem 3966 has a different hypothesis and does not resolve general rotation 1/5 or 2/5. An independent internal audit checked positive angular rates at the marked orbit, parity integration, the primitive return defect, and the maximum-point drift contradiction on either side. No priority or external peer-review claim.