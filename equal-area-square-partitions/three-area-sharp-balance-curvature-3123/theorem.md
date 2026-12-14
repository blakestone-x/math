# Batch 3123: sharp balance deficit and exact three-wall curvature in rectangles

Scale the short side to one and write \(W\ge1\) for the long side. For three positive label areas ordered as \(m\le n\le l\), with \(m+n+l=W\), let \(J_W(m,n,l)\) be the minimum internal interface length with free walls and disconnected competitors allowed. Set
\[
 \beta=\pi/6,\quad g=\pi/6+\sqrt3/4,\quad
 \mu=M(\beta)=\pi/3-\sqrt3/2,\quad
 s_-=2L(1),\qquad W_c=\tfrac32(2-g),
\]
with \(M\) from [3079] and \(L\) from [3084].

**Theorem A (sharp loss through strip onset).** For \(1\le W\le W_c\), equal thirds uniquely maximize \(J_W\) up to label order. For every positive area vector on this simplex,
\[
 J_W(W/3,W/3,W/3)-J_W(m,n,l)\ \ge\ l-W/3 .
\]
The coefficient one is sharp for each such \(W\), including \(W_c\); equality holds exactly when \(m=n\) and \(m+n\ge s_-\). For \(W>W_c\) the maximum is 2 and is attained on an open neighborhood of equal thirds. More precisely the maximizing ordered vectors are those with \(q=m/n\le q_0\) and \(m\ge m_0\), or with \(q>q_0\) and \(m\ge R(q)\), using all endpoints and the notation of [3084].

**Theorem B (signature of the formal three-wall branch).** In the formal chart of [3079 §4][3079], the junction has \(0<x<1\), \(1/2\le y<1\). Write \(t=2y-1\). For \(t>0\), its length as a smooth function of the two area coordinates has an indefinite Hessian for \(x<x_c(t)\), a negative definite Hessian for \(x>x_c(t)\), and a negative semidefinite Hessian of rank one at equality, where
\[
 x_c(t)=\frac{\sqrt{4/3-t^2}+1/\sqrt3}{2}.
\]
At the symmetric formal points \(t=0\) the analytically continued branch has a negative semidefinite Hessian of rank one. These signatures apply to the actual optimal profile on neighborhoods where this branch is the strict winning entry and the same two labels remain smaller than the third. In particular, in every rectangle with \(W>3g/2\) there is an open patch where the actual profile has negative definite Hessian, as well as the actual saddle wedge from [3091]. We do not assert a necessary width threshold for negative definiteness.

## Proof of Theorem A

The physical selection and fit theorem [3079] applies at every ordered area vector here. Its scores are independent of the numerical third area **subject to** the stated ordering, sum, and \(W\ge1\). All physical comparisons below are on one fixed-width simplex. In particular, for \(S=m+n\), the competitor vector \((S/2,S/2,l)\) lies in the same simplex and has the same largest area. By [3097],
\[
 J_W(m,n,l)\le J_W(S/2,S/2,l).
\]
On the symmetric three-wall chart \(x=S-\mu/2\), this branch is available for \(\mu/2<S<1+\mu/2\) and has exact cost \(S+g\), so it gives an upper bound there. For \(S\le\mu/2\), the global two-quarters bound from [3079, (2)][3079] gives \(J_W(S/2,S/2,l)\le\sqrt{2\pi S}\le\sqrt{\pi\mu}<g\). For \(S\ge1+\mu/2\) the strip bound \(J_W\le2<S+g\) follows from \(\mu/2+g=\pi/3>1\). These strict comparisons include the two chart endpoints. Consequently \(J_W(m,n,l)\le S+g\) everywhere.

For the equal triple one has \(S=2W/3\). In the stipulated width interval, \(s_-<.24<2/3\le 2W/3\le2-g\). The first strict inequality follows either from the explicit \(L(1)\) in [3084] or by evaluating \(S+g<\sqrt{2\pi S}\) at \(S=.24\) between the two quadratic roots of that comparison. The equal-pair phase table gives \(J_W(W/3,W/3,W/3)=2W/3+g\), including the strip tie at \(W_c\). Subtracting the upper bound on \(J_W(m,n,l)\) gives the claim, and \(l=W/3\) is possible only at equal thirds.

We now verify exactly when the bound is an equality. Outside the open symmetric chart the preceding strict bound suffices. Inside, if \(m<n\), choose an intermediate ordered pair \((m',n')\) on the fixed-sum segment strictly between \((m,n)\) and its equal pair, as close as needed to equality so that the analytic three-wall inverse exists. Since \(l\ge n\), these points still satisfy the original ordered physical constraints. The slope of the branch as \(m'\) increases with \(S\) fixed is \(p_B-p_A=\sin\delta/x>0\) off the equal pair by [3079, (8)][3079]. Thus its length at the intermediate pair is strictly less than \(S+g\). A second application of balancing monotonicity bounds the original value by the intermediate profile, itself bounded by that available branch, so equality is impossible. If \(m=n\), the equality criteria on the exact equal-pair ray are \(s_-\le S\le2-g\); its upper bound already follows from \(S\le2W/3\le2-g\). The endpoints are genuine ties in [3084]. Sharpness follows by taking \(l=W/3+\epsilon\), \(m=n=W/3-\epsilon/2\) for any sufficiently small positive \(\epsilon\); this gives equality with nonzero deficit even at \(W=W_c\).

Finally the upper bound 2 is globally feasible by strips. The chart table [3084, (3)][3084] identifies all its winning and tying vectors, exactly as in the statement. At equal thirds and \(W>W_c\), one has \(W/3>R(1)=(2-g)/2\) and \(1>q_0\); continuity of the upper boundary at \(q=1\) gives the asserted open neighborhood on the area simplex.

## Proof of Theorem B

For the formal chart write \(z=1-y\), \(c=\sqrt3+(1-t^2)/(2x)\), and \(\delta=\arctan(t/c)\). Let \((A,B)=(n,m)\) on the ordered physical side. The local pressure formulas are
\[
 p_A=\frac{\sin(\beta+\delta)}y,\qquad p_B=\frac{\sin(\beta-\delta)}z,
 \qquad d\Lambda=p_A\,dA+p_B\,dB .
\]
The Jacobian of \((A,B)\) with respect to \((x,y)\) is strictly negative: put \(T=A+B\), use \(T_x>0\), and \((\partial_y B)_T<0\) on the full formal chart from [3079 §4][3079]. For \(t>0\), \(\delta_x>0\). Differentiate the two displayed pressures in independent coordinates \((\delta,y)\):
\[
 \det\frac{\partial(p_A,p_B)}{\partial(\delta,y)}
     =\frac{t\sin(2\beta)-\sin(2\delta)}{2y^2z^2}.
\]
Indeed the products in the determinant are \(y\cos(\beta+\delta)\sin(\beta-\delta)\) and \(z\sin(\beta+\delta)\cos(\beta-\delta)\), with the second subtracted. The chain rule reverses the sign of this numerator in the area Hessian, as in [3091]. For \(t>0\) its sign is that of \(\sqrt3(c^2+t^2)-4c\), using \(\sin(2\delta)=2tc/(c^2+t^2)\). The smaller root of this quadratic in \(c\) is below \(\sqrt3\), and its larger root is \(2/\sqrt3+\sqrt{4/3-t^2}>\sqrt3\). The actual \(c\) decreases strictly with \(x\). Solving for \(x\) at the larger root and rationalizing gives \(x_c(t)\). Thus the area Hessian determinant is negative below the curve, zero on it and positive above it.

To distinguish the latter two signatures, at fixed \(T\) put \(a=\sqrt3x+(1-t^2)/2\). The fixed-sum area slope is
\[
 P(x,t)=p_B-p_A=\frac{t}{\sqrt{a^2+t^2x^2}}.
\]
At fixed \(x\), \(P_t=a(a+t^2)/(a^2+t^2x^2)^{3/2}>0\). At fixed \(t\), \(P_x=-t(\sqrt3a+t^2x)/(a^2+t^2x^2)^{3/2}\le0\). Since \(x_y|_T=-T_y/T_x\le0\), the slope strictly increases with \(y\) at fixed \(T\), while \(B\) strictly decreases. Thus \((\partial_B^2\Lambda)_T<0\), including at \(t=0\) via the analytic inverse. There \((T,d)=(A+B,A-B)\) are affine area coordinates; reflection makes the branch even in \(d\), hence \(\Lambda_{Td}=0\) at \(d=0\). On this line \(\Lambda=T+g\) makes \(\Lambda_{TT}=0\), while \(\Lambda_{dd}<0\) by the same fixed-sum slope. This proves the rank-one statement at symmetry. The determinant and negative-direction tests prove the other signatures. All are preserved under invertible affine changes of the area coordinates.

To obtain the actual negative-definite patch, for \(W>3g/2\) choose
\[
 g<S<\min(2-g,2W/3),
\]
a nonempty interval since \(g<1\). Take \(m=n=S/2\), \(l=W-S>n\). The equal-pair phase table places this point strictly in the three-wall winning interval, since \(s_-<g<S<2-g\). Its junction has \(x=S-\mu/2>g-\mu/2=\sqrt3/2=x_c(0)\). The strict value comparison and area order persist under a sufficiently small imbalance with \(t>0\); so does \(x>x_c(t)\). Thus the actual optimum there agrees analytically with the branch on an open patch. At a phase tie we make no assertion about Hessians of the actual minimum. No variation across rectangle widths was used in the area derivatives.

The rational comparisons of constants can be reproduced with `python3 -IB verify.py | diff -u replay.txt -`; the determinant and curvature arguments above are analytic.

No novelty, external review, quantitative stability of shapes, or concavity on the whole area simplex is claimed.

[3079]: https://github.com/blakestone-x/math/blob/d8ea520ce19bb4e64b811c26f945bd78655b7c9d/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[3084]: https://github.com/blakestone-x/math/blob/6d7ddc98332c5f32b97ea34ddc58d1034e511f3f/equal-area-square-partitions/three-label-rectangle-ray-phase-diagram-3084/theorem.md
[3091]: https://github.com/blakestone-x/math/blob/598a9128a39aa5b72c56f49054549f0fc3f25740/equal-area-square-partitions/three-area-jensen-nonconcavity-3091/theorem.md
[3097]: https://github.com/blakestone-x/math/blob/8f068175e67e991157dc9797581e6deb11cf989c/equal-area-square-partitions/three-area-balancing-directional-concavity-3097/theorem.md
