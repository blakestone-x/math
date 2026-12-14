# Finite-branch stationary reconstruction for ten-square incidences 14427 and 14428 (2856)

## Scope and result

In the open unit square let all ten labeled chambers be connected open Jordan disks of area \(1/10\), with an embedded finite regular stationary interface network. Each internal interface is a simple positive-length straight or circular arc, counted once, with distinct labels on its two sides. Three distinct chambers meet only at regular \(120^\circ\) interior triples; each wall tip lies on an open side and its single incident interface is perpendicular to that side. The interiors of edges lie in the open square, with no other contacts. For an arc directed with \(i\) on the left and \(j\) on the right, signed curvature is \(p_i-p_j\), with positive turn counterclockwise. Assume exactly one of the following two marked incidences from [2802][roster]. These are hypotheses about stationary geometry, not assertions of realization or minimum.

\[
\begin{array}{c|l}
14427&01,02,06,07,08,09,12,23,29,34,39,45,48,49,56,58,67,68,89\\
14428&01,06,07,08,09,12,19,23,29,34,39,45,48,49,56,58,67,68,89 .
\end{array}
\]
Wall labels \(0,\ldots,7\) run counterclockwise; matching wall tips \(W_i\) between \(i,i+1\bmod8\) are on sides \((B,R,R,T,T,L,L,B)\), in the stated order. Corner labels are \(1,3,5,7\), respectively bottom-right, top-right, top-left, bottom-left. The wall-free labels are 8 and 9. The cyclic interior triples are
\[
\begin{array}{c|l}
14427&012,\ 029,\ 067,\ 086,\ 098,\ 239,\ 349,\ 458,\ 489,\ 568\\
14428&019,\ 067,\ 086,\ 098,\ 129,\ 239,\ 349,\ 458,\ 489,\ 568 .
\end{array}
\]
Cyclic orders are counterclockwise orders of the chambers at a triple, not unordered names. The marked octagon of [2802][roster] has ten distinct triangular faces; each listed graph has exactly ten graph three-cycles, as the checker enumerates directly. Thus they must be precisely those faces. Orient the disk by the stated wall cycle: adjacent face orders reverse their shared direction, so the boundary order propagates through the connected disk. The displayed oriented triangles have each internal dual edge once in each direction and boundary edges \(i\to i+1\) once. Digits in brackets below refer to that triple irrespective of cyclic spelling.

**Theorem.** For either named graph the stationary problem has an explicit finite-branch reconstruction using eight real inputs, and one may reduce to seven inputs by solving one additional one-variable area equation. For fixed eight inputs the method proposes at most 72 prepared drawings for 14427 and 432 for 14428. For fixed seven inputs the corresponding bounds are 936 and 5,616. The reconstruction includes the parallel central-chord case, both elbow degeneracies, zero curvature, and all sign tests described below. A proposal represents a stationary partition only after its remaining pressure equations, areas, orientation, wall, positivity and embedding checks pass. No dimension, global root count, existence, uniqueness, optimality, or conclusion for other incidences is asserted.

## 1. Turning bounds, directions and one corner chamber

Orient each face counterclockwise, so its smooth turning equations are
\[
 \sum_j \ell_{ij}(p_i-p_j)=b_i\,\pi/6 .
\]
A wall-free degree-\(d\) chamber has \(d\) triple turns \(+\pi/3\). A wall degree-\(d\) chamber has \(d-1\) triple turns, two wall-tip turns \(+\pi/2\), and, exactly for a corner owner, another \(+\pi/2\). Wall segments have no smooth turn. This yields
\[
 b^{14427}=(-4,1,0,-1,0,-1,0,1,2,2),\quad
 b^{14428}=(-2,-1,2,-1,0,-1,0,1,2,0).
\]
For any pressure level not equal to a chamber pressure, sum over the chambers above it. Every crossing turn has its nonnegative outgoing sign, and the sum is the corresponding sum of defects. Any nonzero edge turn is strictly smaller than its pressure-cut total at a level strictly between its pressures: at an incident triple, the third label joins one of the two sides and there is a second strictly crossing edge of positive length. The cyclic list ensures every edge has such a triple. Therefore every turn has magnitude \(<\pi\) in 14427 and \(<5\pi/6\) in 14428 (a zero turn is already minor). Two turns of the same sign outgoing from or into one chamber have their sum in absolute value bounded by the relevant total positive defect, using one pressure level crossing both. In particular a sum of two incident signed turns is in \([-\pi,\pi]\) in either graph.

Use complex coordinates and \(C(\alpha,\tau)=e^{i(\alpha+\tau/2)}\operatorname{sinc}(\tau/2)\), with \(\operatorname{sinc}t=\sin t/t\), continuously 1 at zero. A directed arc of length \(\ell\), start tangent angle \(\alpha\), and signed turn \(\tau\) has displacement \(\ell C(\alpha,\tau)\). Its signed Green area contribution from endpoint \(X\) to \(Y\) is
\[
 \tfrac12\det(X,Y)+\frac{\ell^2}{2}\frac{\tau-\sin\tau}{\tau^2},
\]
with continuous zero segment term at \(\tau=0\). Tangents at the end add the turn. At a triple, outgoing bearings for the three left labels in the displayed cyclic order increase by \(2\pi/3\), modulo \(2\pi\). This fixes the sign when switching an outgoing edge.

For each degree-two corner owner (1 and 7 in 14427; 7 in 14428), use the [2775][corner] cap variables \((a,r)\). The local positive \(x\) direction runs along the next side away from the corner, and positive \(y\) backwards along the old side. From the respective wall tips to the triple the arcs have lengths \(u,v\) and turns \(a,b=a-\pi/6\), with \(r=u/(u+v)\in(0,1)\). Define \(s(t)=\operatorname{sinc}t\), \(k(t)=(1-\cos t)/t\), and \(B(t)=(t-\sin t\cos t)/t^2\) with their continuous limits. Then
\[
\begin{split}
 Q_0&=r(1-r)s(a)s(b)+\tfrac12\bigl(r^2B(a)-(1-r)^2B(b)\bigr),\\
 u+v&=(10Q_0)^{-1/2},\qquad
 (x,y)=(v s(b),u s(a)),\\
 w_{\rm next}&=x+u k(a),\quad w_{\rm old}=y-v k(b).
\end{split}
\]
The hypotheses require \(Q_0>0\), proper tip positions, and minor turns. Indeed the two tip-to-triple displacement vectors are \((-u k(a),u s(a))\) and \((v s(b),v k(b))\). Add the two signed circular segments to the straight-chord area \((w_{\rm next}y+xw_{\rm old})/2\), obtaining \(1/10=(u+v)^2Q_0\). The corner triple is \((1-y,x)\) for label 1 and \((x,y)\) for label 7 in global coordinates.

## 2. Inputs and the lower central construction

Gauge \(p_0=0\). Cap 1 fixes \(p_1=-b_1/v_1\), \(p_2=p_1-a_1/u_1\); cap 7 fixes \(p_7=a_7/u_7\), \(p_6=p_7+b_7/v_7\). The other lower inputs are:

| Graph | Six lower inputs | Two shared inputs for the eight-input chart |
|---|---|---|
| 14427 | cap pairs \((a_1,r_1),(a_7,r_7)\), lengths \(s=\ell_{02}\), \(t=\ell_{06}\) | right central turn \(\sigma_R\), interior length \(\lambda=\ell_{89}\) |
| 14428 | cap pair \((a_7,r_7)\), \(W_0\) bottom coordinate \(\xi\), length \(w=\ell_{01}\), turn \(\eta\) on \(01\) from \(W_0\), length \(t=\ell_{06}\) | same \(\sigma_R,\lambda\) |

For 14427, the right leg is 02 along the CCW boundary of label 0, starts at cap 1 with angle \(5\pi/6+b_1\), has curvature \(-p_2\), and ends at port \(P_R=[029]\). For 14428, the right leg is 01 from \((\xi,0)\) inward with angle \(\pi/2\), length \(w\), turn \(\eta\), fixing \(p_1=-\eta/w\), and ends at \(P_R=[019]\). In both, the left leg is the reverse of label 0's traversal of 06: start at cap 7 with angle \(\pi/6+a_7\), curvature \(p_6\), end at \(P_L=[068]\). At each port the cyclic rule gives the start angles \(\beta_R,\beta_L\) toward \(Q=[089]\) on 09 and reversed 08. In particular for these ports the deflection from right-leg arrival is \(+\pi/3\), from left-leg arrival \(-\pi/3\).

The oriented label-0 turns from \(P_R\) to \(Q\) and from \(Q\) to \(P_L\) are \(\sigma_R,\sigma_L\), with *real unreduced* sum
\[
\Sigma=\begin{cases}
 -2\pi/3-b_1+a_7+p_2s+p_6t &(14427),\\
 -\pi/3-\eta+a_7+p_6t &(14428).
\end{cases}
\]
This is its actual turning equation, not an angular congruence. Put \(a=\sigma_R/2,\ c=\Sigma/2\). The chord directions from the two ports are
\[
 e_R=e^{i(\beta_R+a)},\qquad e_L=e^{i(\beta_L-c+a)},
 \qquad \beta_L-\beta_R\equiv 2c-2\pi/3\pmod{2\pi}.
\]
Solve \(d_R e_R-d_L e_L=P_L-P_R\). If nonparallel this linear equation gives the signed chord lengths, required positive. Then \(Q=P_R+d_R e_R=P_L+d_L e_L\); arc lengths are \(d_R/\operatorname{sinc}a,\ d_L/\operatorname{sinc}(c-a)\). Pressures \(p_9,p_8\) are respectively the negatives of the two CCW label-0 turns divided by those arc lengths. Demand all actual checks, including that the two ports are distinct interior triples and \(Q\) is in the open square.

If the chord directions are parallel, the congruence and \(|\Sigma|\le\pi\) give only \(\Sigma=-2\pi/3\). The directions are opposite. Require that \(P_L-P_R\) is a positive multiple of \(e_R\); the ports cannot coincide. Put \(D=|P_L-P_R|>0\). Then \(Q\) lies on that chord with \(d_R=d\), \(d_L=D-d\) for \(0<d<D\). The polygon part of the Green area of label 0 is unchanged by this collinear choice. Its remaining terms are
\[
\tfrac14 \bigl[d^2 H(a)+(D-d)^2 H(c-a)\bigr],\qquad
H(x)=\frac{x-\sin x\cos x}{\sin^2 x},\quad H(0)=0.
\]
Demanding actual area \(1/10\) gives a nonconstant quadratic or affine equation in \(d\): constancy would require \(H(c-a)=H(a)=0\), hence \(\Sigma=0\), not this case. At most two choices survive. This uses no division by the vanishing central determinant.

## 3. Side wires: at most six choices from one chamber area

From \(P_R\) follow 29 in 14427, or 19 in 14428, leaving the respective interior label 9 on the left; from \(P_L\) follow 68 with label 6 on the left. The starting direction and curvature are already known, and only the arclength to the next triple is unknown. The first right endpoint attaches the wall arc 23 (14427) or 12 (14428), and the left endpoint attaches 56. In 14428 the right edge 29 then repeats the construction and attaches 23. A forced wall arc provides the next wall pressure as well as its endpoint. The right sequences end at \([239]\) and the left at \([568]\).

Here is the exact one-variable wall operation. Reflect the left construction into the right one if needed, and put the relevant wall at \(x=1\), with outward perpendicular pointing right. A partial chamber of known required area is on the right of the oriented incoming wire and of its outgoing wall arc. All of its other boundary pieces are already fixed. Let the wire start at \(S\), have signed curvature \(\kappa=p_{\rm inner}-p_{\rm wall}\), and reach \(P(r)=(x(r),y(r))\) at distance \(r\). Write \(\alpha(r)=\alpha_0+\kappa r\), \(D(r)=1-x(r)>0\). The chamber has right-hand exterior turn \(-\pi/3\) there, so the direction \(\gamma\) that starts the wall arc is \(\alpha-\pi/3\) modulo \(2\pi\). Use the representative \(-\pi<\gamma<\pi\): the final tangent toward the right wall is horizontal right, its turn is \(-\gamma\), and its length is \(D/\operatorname{sinc}\gamma\). This follows by taking the outward normal component of its chord displacement. Its tip coordinate is \(y+D\tan(\gamma/2)\). The signed turn divided by length is the next wall pressure minus the current one. The straight limit of all formulas is used.

Use the oriented area integral \(\int (1-x)\,dy\) on the right-hand chamber. This returns the positive area in its clockwise orientation; contributions from already-fixed boundary pieces are constants. Along the moving wire the derivative is \(D\sin\alpha\); on the final wall arc its integral is \(D^2H(\gamma)/2\). For the latter, the straight chord gives \(D^2\tan(\gamma/2)/2\), and the negative signed segment gives \(D^2(\gamma-\sin\gamma)/(2\sin^2\gamma)\); the sum has the stated form. Let \(A(r)\) be this continued signed chamber area, and \(C_0=D(0)\kappa+\sin\alpha_0\). On any minor branch,
\[
 \frac{A'(r)}{D(r)}
  =\sin\alpha-H(\gamma)\cos\alpha+\frac12 D\kappa H'(\gamma)
  =\frac{H'(\gamma)}2\left(C_0+\frac{\sqrt3}{2}R(\gamma)\right),
 \qquad R(x)=\frac{x-\sin x\cos x}{\sin x-x\cos x},\quad R(0)=2 .
\tag{1}
\]
For the second equality, \(D\kappa=C_0-\sin\alpha\), \(H'=2(1-\gamma\cot\gamma)/\sin^2\gamma\), and \(\alpha=\gamma+\pi/3\) modulo \(2\pi\). For example the first two terms before substituting \(D\kappa\) equal \(\frac14\sin\gamma\,H'(\gamma)+\frac{\sqrt3}{2}\gamma/\sin\gamma\). All expressions in (1) extend at \(\gamma=0\); \(H'(0)=2/3\). The derivative \(H'\) is positive on \((-\pi,\pi)\), since \(\sin x-x\cos x>0\) on \((0,\pi)\). The function \(R\) is even, strictly decreases from 2 to 1 on \((0,\pi)\), and is nonconstant. In fact the sign of \(R'(x)\) is the negative of the sign of \(F=x^2+x\sin x\cos x-2\sin^2x\); \(F(0)=F'(0)=0\) and \(F''(x)=4\sin x(\sin x-x\cos x)>0\) there.

For nonzero \(\kappa\), the possible physical \(r\) values lie in the interval before the initial circular wire leaves or even touches the open square, and in \(|\kappa r|<\pi\). Additional tests can be deferred without breaking this containing interval. The real angle \(\alpha_0+\kappa r-\pi/3\) traverses an interval of width at most \(\pi\), so at most two minor branches are needed, separated by a missing turn-\(\pi\) endpoint. On each branch (1) has at most two derivative zeros, hence at most three roots of \(A(r)=1/10\) by Rolle's theorem. Reject wrong side or nonpositive wire lengths, incorrect wall order, or intersection with already determined curves afterwards. There are at most six candidates for any such wire.

When \(\kappa=0\) the derivative is \(D\) times the constant \(\sin\alpha-H(\gamma)\cos\alpha\). A flat area requires \(\gamma=-x_*\), where \(x_*\) uniquely satisfies
\[
 1/x_*-\cot x_*=\sqrt3,\qquad 2\pi/3<x_*<5\pi/6.
\]
Indeed for \(\gamma\ge0\) the simplified derivative has positive sign, and for \(\gamma=-x<0\) the zero is \(\sin x-x\cos x=\sqrt3\,x\sin x\); the left side of \(1/x-\cot x=\sqrt3\) strictly increases from 0 to infinity by \(\sin x<x\), and the stated endpoints separate it. In this flat case \(p_{\rm wall}=p_{\rm inner}\), the new wall pressure is larger, and its outward turn toward the old wall label is \(x_*>2\pi/3\). This is impossible in each relevant location:

* **14427 right 29 and reflected left 68.** A pressure level strictly crossing this wall arc excludes respectively \(9\) or \(8\), a positive defect of 2. The remaining total positive defect is at most \(4\pi/6=2\pi/3\).
* **14428 reflected left 68.** The same cut excludes \(8\), leaving at most \(3\pi/6=\pi/2\).
* **14428 right second wire 29.** Here \(p_2=p_9<p_3\), and the same cut excludes the positive-defect label \(2\), again leaving at most \(\pi/2\).
* **14428 right first wire 19.** Then \(p_1=p_9<p_2\) and the signed outgoing turn \(t_{21}=x_*\), where \(t_{ij}=\ell_{ij}(p_i-p_j)\). Label 2 has neighbors \(1,3,9\), defect \(\pi/3\), hence \(t_{32}=x_*+t_{29}-\pi/3>x_*-\pi/3>0\). Then \(p_3>p_2>p_9\). Label 3 has neighbors \(2,4,9\), defect \(-\pi/6\), hence \(t_{43}=t_{32}+t_{39}+\pi/6>x_*-\pi/6>\pi/2\). A level crossing \(4\to3\) excludes label 2 and has total positive defect at most \(\pi/2\).

Thus the straight case is strictly monotone wherever valid, with no flat branch. In 14427 the side area conditions exhaust labels 2 and 6; in 14428 they exhaust labels 1, 2 and 6. The area expressions use only the side wire and its forced wall arc, plus already-known boundaries, read directly from the listed triples. For example in 14428 the area of 1 uses the lower 01 arc, 19, 12 and the square-corner wall segments; the area of 2 can then use 12, 29, 23 and its right-wall interval. For 14427 use 12, 02, 29, 23 and the corresponding right-wall segment for area 2. In either left construction the boundary of 6 consists of 67, 06, 68 and 56 with its left-wall interval.

## 4. Upper closure: ordinary and exceptional elbows

From \(Q=[089]\), move along 89 the input length \(\lambda>0\) with the prescribed outgoing angle and curvature \(p_8-p_9\) to \(Q'=[489]\). The other outgoing bearings at \(Q'\) are then fixed. The remaining two chains are: from \(S_R=[239]\) along 39 to \(T_R=[349]\) and then 49 to \(Q'\); and from \(S_L=[568]\) along 58 to \(T_L=[458]\) and then 48 to \(Q'\). Their first signed curvatures and start tangents are known. Each unknown elbow \(T\) also has one perpendicular arc to the top wall (34 or 45).

Consider a generic one of these chains. Write \(S,\alpha,\kappa\) for its starting point, start tangent and first curvature. If the length to \(T\) is \(r>0\), the second arc starts at angle \(\alpha+\kappa r+e\) with \(e=+\pi/3\) on the right chain and \(e=-\pi/3\) on the left. Its terminal tangent \(\beta\) at \(Q'\) is prescribed by that triple. Set \(A=(\alpha+e+\beta)/2\), \(B=(Q'-S)e^{-iA}\). Its chord must be parallel to \(e^{i(A+\kappa r/2)}\). For \(\kappa\ne0\), substitute \(T=S+e^{i\alpha}(e^{i\kappa r}-1)/(i\kappa)\): the collinearity condition is
\[
 \kappa\operatorname{Im}B\,\cos(\kappa r/2)
 -\bigl[\kappa\operatorname{Re}B+2\sin(\alpha-A)\bigr]\sin(\kappa r/2)=0 .
\]
With \(D=\kappa\operatorname{Re}B+2\sin(\alpha-A)\ne0\) this gives at most one length,
\[
 r=\frac{2\operatorname{Im}B}{D}\frac{\arctan U}{U},\qquad U=\kappa\operatorname{Im}B/D .
\]
Use \(\arctan U/U=1\) at zero. The tangent branch is unique because \(|\kappa r|<\pi\) on the actual first arc. Replacing \(\beta\) by \(\beta+2\pi\) flips both \(D\) and \(B\) and does not change this result. For \(\kappa=0\) the exact condition is \(\operatorname{Im}B-r\sin(\alpha-A)=0\), also the displayed limit. If the coefficient of the unknown vanishes but the constant does not, no solution. In the ordinary case require \(r>0\), the unique minor signed second turn, and positive projected chord in its bisector direction; divide this projection by its sinc to get the second length. Require correct curvatures as below, not just chord collinearity.

It remains to handle an identically vanishing collinearity equation. In this case \(Q'\) lies on the first support: if \(\kappa=0\), it lies on the supporting line directly; otherwise \(\operatorname{Im}B=0\) and \(\operatorname{Re}B=2\sin(A-\alpha)/\kappa\), which substituted into the first circle equation gives the assertion. The oriented tangent of this support at \(Q'\) is known. If a nondegenerate \(T\ne Q'\) exists, the first and second tangents at \(Q'\) differ by \(-e\): reflection of each oriented tangent at \(T\) in the common chord line gives its oriented tangent at \(Q'\). This reflection fact also applies to a straight support. In particular the two tangent lines at \(Q'\) are not parallel.

Use \(I\) for the inner chamber common to the arcs, \(J\) for the first wall chamber (3 or 5) and \(K=4\) for the top chamber. Orient the normalized support differences \(\Phi_{IJ},\Phi_{IK}\) with \(I\) on the left, reversing the chain orientations if necessary. A support difference normalized at a point \(X\) on its support has the formula
\[
 \Phi_{ij}(x)=\tfrac12(p_i-p_j)|x-X|^2+n_{ij}(X)\cdot(x-X)
\]
where \(n\) is the right normal. It vanishes on the supporting line or circle, and its gradient along the corresponding oriented interface is the right normal. These follow by differentiating \(n'=(p_i-p_j)T\), or directly from the support circle. At \(T\), the pressure differences and the three \(120^\circ\) normals imply that the normalized difference for the top wall arc with \(K\) on the left and \(J\) right is \(\Phi_{KJ}=\Phi_{IJ}-\Phi_{IK}\): coefficients and gradients agree and each value is zero at \(T\).

Both terms vanish at \(Q'\) in the exceptional case, and their gradients there are known from the tangent bearings. At the perpendicular top-wall tip \(W\), \((\nabla\Phi_{KJ}(W))_y=0\), giving the exact price
\[
 (p_K-p_J)(1-Q'_y)=-\bigl(\nabla\Phi_{IJ}(Q')-\nabla\Phi_{IK}(Q')\bigr)_y .
\]
The denominator is positive, including when this price is zero. Thus both first and second supports are now known. Put \(z=T-Q'\), and let \(N\) have their two (nonparallel) gradient normals at \(Q'\) as rows. Their common zero equations give \(z=|z|^2 V_0\) where \(V_0=-N^{-1}(p_I-p_J,\ p_I-p_K)^T/2\). The only possible nonzero choice is \(z=V_0/|V_0|^2\) if \(V_0\ne0\); if \(V_0=0\) there is none. This resolves an exceptional elbow with no additional continuous parameter and does not require both supports curved. Test its actual straight or minor branch, tangent orientation, positive length, pressure and top wall price just as in the ordinary case.

In either reconstruction the wall arcs 34 and 45 are forced from their elbow starts by the wall-normal component formula of §3, rotating coordinates. They supply values of \(p_4\) from both sides; require equality. The two closing edges 48 and 49 must each satisfy the signed curvature-length equation using that \(p_4\). These are three pressure equations. The other not-yet-imposed areas may be taken as \(0,3,4,5,8\): area 9 follows because the sum of the ten signed Green areas is one, each interface cancels twice with opposite sign and the outer side traversal contributes the unit-square area exactly once. In the parallel branch area 0 has already been used. Overall require the true embedded regular incidence and wall order, not only positive area for signed closed walks. If these equations and geometry pass, the reconstructed network is indeed stationary with the required areas. Every actual stationary network is included because every reconstruction step derived a necessary identity from its actual oriented arcs, retaining both signs, zero curvature and all exceptional cases. This establishes the eight-input result, with \(2\cdot6^2\) and \(2\cdot6^3\) upper branch counts respectively.

## 5. Seven-input refinement and finite central area root count

Keep only the six lower inputs and \(\lambda\). In the central parallel case the true chord from \(P_R\) to \(P_L\) fixes the right bearing \(\beta_R+a\), hence \(a\) uniquely in its open minor interval of width \(\pi\). The quadratic test from §2 still gives at most two junction choices. In the nonparallel case fix the six lower inputs, so the two ports, \(\beta_R,\beta_L\) and \(c=\Sigma/2\) are fixed, and treat \(a\) as the lone variable in the intersection \(|a|<\pi/2,\ |c-a|<\pi/2\). If this intersection is empty there is no branch. The two chord coefficients \(d_R(a),d_L(a)\) are real signed sinusoidal linear forms in \(\cos a,\sin a\) from the fixed nonzero determinant, and \(Q=P_R+d_R(a)e_R\). The Green area equation is
\[
 A_0(a)=A_{\rm fixed}+G(a)+\tfrac14\bigl[d_R(a)^2H(a)+d_L(a)^2H(c-a)\bigr]=1/10,
\]
where \(G(a)=\tfrac12\det(P_R-P_L,Q)\) has frequencies 0 and 2 in \(a\) (a product of first-frequency functions plus a constant). Signed coefficients just extend the formula analytically and do not represent physical negative lengths; reject them when reconstructing a root.

First \(A_0(a)\) is not constant. Its formula is meromorphic in \(a\); a constant on a real interval would give an entire identity after clearing sine-squared denominators, and in particular no genuine poles. If \(c\ne0\), then \(|c|\le\pi/2\) and the nonzero-multiple-of-\(\pi\) pole families of \(H(a)\) and \(H(c-a)\) are disjoint. Cancellation of all double poles requires \(d_R(0)=0\) and \(d_L(c)=0\), since the corresponding sinusoidal values at these poles repeat up to sign. The first condition says the left direction at \(a=0\), \(\beta_L-c\), is parallel to the port baseline; the second says the right direction at \(a=c\), \(\beta_R+c\), is parallel to it. The ports are distinct, so both would imply \(\beta_L-\beta_R\equiv2c\pmod{\pi}\), contradicting the actual \(2c-2\pi/3\) relation. If \(c=0\), use \(H(-a)=-H(a)\). The coefficient \(d_R^2-d_L^2\) is a difference of equal-amplitude squared sines whose phases differ by the nonparallel chord angle modulo \(\pi\); the common amplitude is the port distance divided by the absolute chord determinant. The sine-square difference is a nonzero pure second-frequency sine up to shift, with only simple zeros. Therefore it cannot remove the double pole of \(H\) at a nonzero multiple of \(\pi\), even if it reduces its order. In both cases constancy is impossible.

For an explicit finite root count multiply the equation by \(\sin^2 a\,\sin^2(c-a)\). The result is \(a\) times an even-frequency trigonometric polynomial of degree at most 4 (here even-frequency means only multiples of 2, not an even function), plus such a polynomial of degree at most 6. Indeed \(d_R^2,d_L^2,\sin^2 a,\sin^2(c-a)\) each have only frequency 0 and 2, and the numerator of \(H\) is the linear argument minus a frequency-2 sine. Set \(z=\tan a\), using \(a=\arctan z\) on the actual minor branch. After multiplication by \((1+z^2)^3>0\) the equation is \(P(z)\arctan z+Q(z)=0\), with real polynomials of degrees at most 6. They cannot both vanish identically. If \(P=0\) identically there are at most six roots. Otherwise, on the components of the physical \(z\)-interval with \(P\ne0\), differentiate \(\arctan z+Q/P\). Its derivative has numerator
\[
 P^2+(1+z^2)(Q'P-QP')
\]
of degree at most 13. It is not identically zero: a derivative of a rational function cannot have a simple pole in its complex Laurent expansion, whereas the equality \((Q/P)'=-1/(1+z^2)\) would give such poles at \(\pm i\). Rolle's theorem over at most seven components now gives at most \(13+7=20\) roots there, and at most six further points with \(P=0\). Reject spurious zeros introduced when \(a=0\) or \(c-a=0\) by testing the continuous original area expression, including its zero-turn limits. Thus at most 26 central choices suffice in either case.

The seven-input construction therefore has at most \(26\cdot6^2=936\) proposals for 14427 and \(26\cdot6^3=5616\) for 14428. In this chart area 0 is always used in the reconstruction, leaving areas \(3,4,5,8\) and the three pressure equations of §4, as well as physical guards. This is a finite-branch reduction and not an exhaustive search of the seven-dimensional parameter domains.

## Reproduction and prior scope

Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\) and compare \(\texttt{replay.txt}\). The standard-library checker verifies the two exact incidence/direction and defect tables and a few numerical formula regressions, including the previously found two high-perimeter stationary-shaped states. These numerical states are checks of conventions only, not existence, embedding, uniqueness, or completeness certificates. The finite-branch completeness and degeneracy analysis is the proof above. This theorem uses the marks of [2802][roster] and the local corner formula of [2775][corner]; the curvature and area arguments are reproduced explicitly here. Stationary weighted-circle reconstructions and using circle inversions or curvatures to reduce planar bubble families have earlier precedents, for example [Paolini–Tortorelli][quad]. No uniqueness or priority claim follows from that comparison.

[roster]: https://github.com/blakestone-x/math/blob/bba2d6dd7419868cdc57cdddf48cc7939bd393c9/Square-Partitions/ten-square-two-interior-three-candidate-2802/theorem.md
[corner]: https://github.com/blakestone-x/math/blob/bebcaa90b07fca61d1fc6797d832e497c8f8a8d2/Square-Partitions/ten-square-topology-4835-curvature-reversed-wulff-2775/theorem.md
[quad]: https://cvgmt.sns.it/media/doc/paper/4089/PaoTor18.pdf
