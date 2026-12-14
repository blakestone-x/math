# Uniqueness of the stationary ten-cell square network in an ordered reflection-incidence class

The [exact stationary competitor of 2544](https://github.com/blakestone-x/math/commit/f6fe5f51a93f36440f939bb8e3c7853792a5ead6) is the only stationary partition in the class specified below, with the orientation and cell names fixed. The proof is a rigorous exhaustion of a coarse analytic box, followed by uniqueness in a small contraction neighborhood of the already certified exact root. This is not uniqueness for all symmetric partitions, for nonsymmetric stationary networks, or for global minimizers.

## Class and hypotheses

The square is \((-1/2,1/2)^2\). Require both axis reflections and the ten-cell labeled incidence of 2544. In the upper-right quadrant there is the axis cut joining \(O=(0,0)\) to \(A=(a,0)\), the arcs \(AB,BD,DM,BS,DT\), wall tips \(S=(1/2,S_y)\), \(T=(T_x,1/2)\), and the join \(M=(0,M_y)\). Their reflection makes the full network. No other axis segment is an interface. The four open quarter faces are the interior face \(OABDM\), right face \(AESB\) with \(E=(1/2,0)\), top face \(MDTN\) with \(N=(0,1/2)\), and corner face \(BSKTD\) with \(K=(1/2,1/2)\). Require the arcs to be embedded and in the open quadrant except for these prescribed endpoints. Each primitive arc is a minor circular arc, including the possibility of zero turn (a segment): its absolute total turn is \(<\pi\). The coordinate-order hypotheses are
\[
0<a<D_x<T_x<B_x<1/2,\qquad
0<B_y<S_y<M_y<D_y<1/2 .
\]
In particular \(S_y>B_y\) is a hypothesis. We do not assume signs of curvatures or lifted tangent angles, stations near the known root, or area bounds other than ten equal areas. Mirroring forces the first three quarter areas to be \(1/20\); the corner is \(1/10\).

Stationarity refers to the first variation of interior-once length under variations preserving the ten areas, with the wall fixed as a set. The test variations need not maintain the two symmetries. A smooth normal bump supported in the interior of a single edge transfers area between its two incident labels with a nonzero first derivative. Their dual graph is connected, so a dual spanning tree gives nine independent area directions. The finite implicit function theorem with those nine bumps gives Lagrange pressures (after subtracting an overall constant), and the arcwise first variation implies curvature \(p_{\rm left}-p_{\rm right}\), \(120^\circ\) triple balance, and orthogonal wall ends. At a degree-two reflection seam it also implies tangent continuation. The pressure equations may be averaged under both reflections, so that the two interior pressures agree; the central axis cut consequently is straight. In this argument, localized endpoint tangent-to-wall variations or interior junction variations give the force balances, since the pressures absorb the first area derivatives and the edge area integrals have no point-boundary term.

## Deduced angle phases and signs

Orient the five quadrant arcs as written, with lengths \(R,C,g,r,b\). Take \(u\) and \(v\) as the signed minor turns of \(AB\) and \(BD\), with \(w=u+v\). The direction of \(AB\) at \(A\) is \(\pi/3\): \(AO\) points to the left, the upper ray is in the quadrant, and the triple is balanced. Cyclic order of the three labeled faces forces the initial directions at \(B\) to be \(2\pi/3+u\) for \(BD\) and \(u\) for \(BS\) modulo \(2\pi\). At \(D\) it likewise gives \(\pi+w\) for \(DM\) and \(\pi/3+w\) for \(DT\). These choices are determined by the left/right pairs \(AB:(I,J)\), \(BD:(I,K')\), \(DM:(I,H)\), \(BS:(K',J)\), \(DT:(H,K')\), where \(I,J,H,K'\) are respectively interior, right-side, top-side, and corner labels in the quadrant.

At \(S\) the arrival direction is \(0\) modulo \(2\pi\) (orthogonal and arriving from inside), hence the minor turn of \(BS\) equals \(-u\): their sum is \(0\) modulo \(2\pi\) and strictly in \((-2\pi,2\pi)\). The chord has direction \(u/2\), and \(S_y>B_y\) gives \(u>0\). Setting \(p_I=0\), the signed curvatures on \(AB,BD,BS\) give
\[
p_J=-u/R,\quad p_{K'}=-v/C,\quad v/C=u/R+u/r>0.
\]
Thus \(v>0\). The \(BD\) chord must point up and left. Its lifted direction \(2\pi/3+u+v/2\) is between \(2\pi/3\) and \(13\pi/6\) by the minor bounds; the only possible upper-left directions in this range are less than \(\pi\). Hence \(u+w<2\pi/3\) and \(0<w<2\pi/3<\pi\).

At \(M\) the arrival direction is \(\pi\) modulo \(2\pi\): the reflected tangent joins smoothly, so it is horizontal, and arrival is from the right. Indeed a vertical tangent would be reversed, rather than continued, when reflecting and reversing traversal. With \(0<w<\pi\) and a minor arc, the turn of \(DM\) therefore is \(-w\), without a wrap. If \(t\) is the signed minor turn of \(DT\), its arrival direction \(\pi/2\) at the top wall gives \(w+t=\pi/6\) modulo \(2\pi\). Since \(0<w<2\pi/3\) and \(|t|<\pi\), this forces \(w+t=\pi/6\) exactly. The two curvatures give \(p_H=w/g\), \(t/b=w/g+v/C>0\). In particular all \(u,v,w,t\) strictly lie in \((0,\pi/6)\). No zero-turn or wrapped branch was discarded by assumption; the positive conclusions follow from the coordinate order, pressure signs and minor bounds. The interval cover below nevertheless includes the zero endpoints.

The endpoint conditions, three quarter area equations, pressure equations and angle identity are now exactly the nine-equation system in [root2544.py](root2544.py). We use auxiliary variables to enclose *all* such stationary corners, not merely those near its numerical solution.

## Twelve-variable positive enclosure

Use the variables
\[
\begin{gathered}
h=1/2-B_x,\quad k=1/2-D_y,\quad Y=B_y,\quad U=D_x,\quad
d=B_x-D_x,\quad e=D_y-B_y,\quad s=v/C,\\
C=\text{length of } BD,\quad u,v,w,t.
\end{gathered}
\]
Define \(H(x)=\operatorname{sinc}x\), \(J(x)=(x-\sin x\cos x)/(2x^2)\) by continuity, \(F(x)=J(x)/H(x)^2\), and put
\[
\theta=\pi/3+u/2,\quad \phi=\pi/3-(u+w)/2,\quad
r_y=H(u/2)\sin\theta,\quad r_x=H(u/2)\cos\theta,\quad
G=\tfrac12(r_x/r_y-J(u/2)/r_y^2).
\]
Constant curvature gives
\[
Y=Rr_y,\quad B_x-a=Rr_x,\quad
d=C H(v/2)\cos\phi,\quad e=C H(v/2)\sin\phi,\quad
h=r H(u),\quad U=g H(w),\quad k=b H(t).
\]
The cover uses these (or the following equivalent necessary equations):
\[
\begin{aligned}
u+v&=w,& w+t&=\pi/6,& h+d+U&=1/2,& k+e+Y&=1/2,& s C&=v,\\
Yh+G Y^2+F(u)h^2&=1/20,\\
Uk+F(w)U^2+F(t)k^2&=1/20,\\
hk+he+kd+de/2&=1/10+F(u)h^2+F(t)k^2+C^2J(v/2)/2,\\
sYh&=u(r_y h+H(u)Y),&
skU+wH(w)k&=tH(t)U.
\end{aligned}
\]
Include also the two displayed equations for \(d,e\). The last line simply clears denominators in \(s=u/R+u/r\) and \(t/b=w/g+s\).

Here is a derivation of all three area equations used in the cover. For an arc of length \(l\), signed turn \(\alpha\), the signed segment beyond its chord determinant is \(Q(l,\alpha)=l^2(\alpha-\sin\alpha)/(2\alpha^2)=l^2J(\alpha/2)/2\). For an arc whose projected displacement is \(p=lH(\alpha)\) and whose transverse displacement magnitude is \(\delta=l(1-\cos\alpha)/\alpha\) at \(\alpha>0\), its shoelace half-triangle plus its positive segment give
\[
p\delta/2+Q(l,\alpha)=p^2F(\alpha).
\]
Let \(\delta_u,\delta_w,\delta_t\) denote the positive transverse displacements of \(BS,DM,DT\). The right face's shoelace area is \(Yh+(B_x-a)Y/2+h\delta_u/2\), and its correction is \(Q(r,u)-Q(R,u)\); substitution yields \(Yh+GY^2+F(u)h^2\). The top face's shoelace area is \(Uk+U\delta_w/2+k\delta_t/2\), with correction \(Q(g,w)+Q(b,t)\). In coordinates centered at the square corner, the corner face's shoelace area is \(hk+he+kd+de/2-h\delta_u/2-k\delta_t/2\) with correction \(-Q(r,u)-Q(b,t)-Q(C,v)\). These give precisely the top and corner equations above.

From coordinate bounds \(h,k,Y,U,d,e\in[0,1/2]\). The chord \(BD\) is shorter than \(\sqrt{1/2}\), \(v/2<.262\), and \(H(v/2)\ge1-(v/2)^2/6>.98\), so \(C<1\). On \([0,\pi/6]\), \(F\) is increasing: \(J\) increases and \(H\) is positive decreasing there. The endpoint \(F(\pi/6)=\pi/3-\sqrt3/2<.182\). Thus if \(k\le.008\), the top area would be at most
\[
(1/2)\cdot.008 +.182\big((1/2)^2+.008^2\big)<1/20,
\]
a contradiction. Hence \(k>.008\), and \(s=v/C<t/b=tH(t)/k<.524/.008<66\). These are the coarse initial box bounds, not numerical guesses about a solution. Each turn is included in its closed interval \([0,523598775599/10^{12}]\).

## Complete cover and root uniqueness

The [checker](cover.py) uses grid endpoints at scale \(10^{12}\) and outward-rounded integer interval operations. For each row of the polynomial-in-parameters contractor, coefficients are fixed enclosures for the current angular box and all factors are nonnegative. If left total lies in \([L_0,L_1]\), right total in \([R_0,R_1]\), and a given left term initially lies in \([l,h]\), then equality necessitates that term lie in \([R_0-L_1+h,\ R_1-L_0+l]\); this follows by summing the other term bounds, without any independence assumption. Smooth coefficients may depend on box variables: to contract a selected factor it is valid to hold the original coefficient enclosure fixed while improving the other factor bounds. Dividing by their nonnegative interval (or skipping the unavailable upper division at zero) produces only necessary bounds. In scaled integer units the new lower endpoint is rounded **down** and the new upper endpoint **up**; the real factors are not restricted to grid points. The checker includes the regression \(3x=1\), for which \(x\) is strictly between the adjacent bounds \(333333333333/10^{12}\) and \(333333333334/10^{12}\). Repeated factors are safe, since the old bound on a separate occurrence is still a valid bound. Each strict rejection is an interval contradiction. Bisections take both closed children, overlapping at their rational midpoint; an exhausted queue therefore covers the initial box including its endpoints. Hitting a search cap, any unsupported arithmetic domain or an unsplit unclassified box raises rather than claiming coverage.

For trigonometric enclosures the checker evaluates through the first eleven Taylor monomials by integer Horner formulas. The first omitted alternating term is bounded on \([0,7/5]\) for \(H,\sin,\cos\) and on \([0,3/5]\) for \(J\) by less than one \(10^{-12}\) grid unit, verified by integer inequalities. On these ranges \(\sin,J\) are increasing and \(\cos,H\) are decreasing, permitting the respective endpoint interval bounds. For \(J'\) at \(x\le3/5\) the first two terms of its decreasing alternating derivative series give \(J'(x)\ge1/3-3\cdot8x^2/5!>0\). The endpoint brackets for \(\pi/6,\pi/3\) are checked against the Machin interval in 2544.

The complete cover uses 587 boxes, with 15 retained leaves and maximum depth 29. Each retained leaf encloses only candidate values in the radius-\(0.005\) box around the exact rational center used in 2544, on converting by
\[
 R=Y/r_y,\quad a=1/2-h-Rr_x,\quad g=U/H(w),\quad r=h/H(u),\quad b=k/H(t)
\]
and taking \(C,u,v,t\) unchanged. In fact the certified coordinate deviation is \(<0.004963\). No assertion that the retained boxes each contain a root is needed.

Finally, the checker evaluates the interval Jacobian of the original nine-equation system on that entire radius-\(0.005\) box and certifies \(\sup\|I-P Df\|_\infty<0.685\) for a rational preconditioner \(P\). Every root there is a fixed point of \(z\mapsto z-Pf(z)\), which is strictly contracting between any two points of the box. There is therefore at most one such root. The already verified 2544 root lies in the much smaller radius-\(10^{-31}\) box and meets all hypotheses, including the required coordinate order, embedding and stationarity. Thus the class has exactly one stationary partition; each recovered minor arc is determined by these parameters.

Replay:
```bash
set -eo pipefail
env -u PYTHONPATH python3 -B cover.py | diff -u cover.txt -
```
