# Completing a four-interface wall chamber from its neighboring stationary sheets (2864)

## Scope and theorem

Work in a rectangle with the top wall on \(y=0\) and interior below it. A candidate geometric chamber \(K\) is an open Jordan disk whose boundary is one positive interval on that wall and a simple four-arc chain with distinct consecutive neighbors \(A,B,C,D\), in that order from the right tip to the left tip. Each arc is a positive-length straight or circular piece; the two tips are perpendicular and lie strictly on the top side, and the other three joins are interior regular \(120^\circ\) triples. The closure of \(K\) has no other wall contacts. The four neighbors are distinct geometric chambers. In particular there is an actual interface between each consecutive pair \(AB,BC,CD\) at the corresponding interior triple. Their endpoints, any other regions and their areas need not be given.

Assume the actual stationary sheet description: a chamber has a real quadratic
\[
 \psi_i(x,y)=\tfrac12 p_i(x^2+y^2)+a_i x+b_i y+v_i
\]
in a common gauge, and on an interface directed with \(i\) left, \(j\) right, \(\psi_i-\psi_j=0\) and its gradient is the oriented outward unit normal of \(i\). Stationary regular rectangle partitions have this description by [2671, §1][sheet]. Here the four neighbor sheets are **fixed inputs**; \(\psi_K\) is unknown. A candidate is counted only if all stated actual geometric, incidence, wall, pressure and sheet conditions hold. Equality of quadratics by itself is not realization.

**Theorem.** For any prescribed positive area of \(K\), there are at most **two** marked chamber completions. More precisely:
* In projected affine rank three, there is at most one compatible sheet.
* In rank two the remaining sheet candidates lie on a line; the unit equations leave at most two points or an entire null line. An entire null line gives at most one actual chamber of the prescribed area.
* Rank zero is impossible. In rank one the only realizable algebraic option is a unit-circle configuration in the projected neighbor plane; its top sheets lie on the union of two null lines, each giving at most one actual chamber of the prescribed area.

Here projected means keeping \((p,a,v)\), not the vertical coefficient \(b\); null is defined by \(q(p,a,v)=a^2-2pv=0\). Each fixed sheet gives at most one marked actual chamber. The result is a local completion bound with fixed neighbor sheets and marked wall, not an assertion that the sheets are known for any unspecified partition, and not a full-incidence or optimality theorem.

## 1. Unit support equations and uniqueness with a fixed sheet

Write \(X_i=(p_i,a_i,v_i)\), \(q(X_i)=a_i^2-2p_iv_i\) and write \(\langle\cdot,\cdot\rangle_q\) for its polarization. For a sheet difference \(\Phi=\psi_i-\psi_j\), direct differentiation gives the constant identity
\[
 |\nabla\Phi(x,y)|^2-2(p_i-p_j)\Phi(x,y)
 =q(X_i-X_j)+(b_i-b_j)^2.
\]
It equals 1 on an actual interface by \(|\nabla\Phi|=1,\ \Phi=0\). Thus throughout the zero support its gradient has unit norm. Such a support is a nonempty circle or line if it participates in a candidate; a constant equation has no unit normal support. At a perpendicular top tip the normal is horizontal, so \(b_A=b_K=b_D=h\), say. Different given \(b_A,b_D\) preclude a completion. The four top unit equations are
\[
 q(X_K-X_j)+(h-b_j)^2=1,\qquad j=A,B,C,D. \tag{1}
\]
In addition the three known neighbor differences across \(AB,BC,CD\) have unit norm in the four-dimensional form \(q(X)+b^2\).

For a completely fixed top sheet, the right and left tips are roots on \(y=0\) of \(\Phi_{KA}\) and \(\Phi_{KD}\), respectively. The signs of their horizontal derivatives are respectively \(+1,-1\), since the top chamber is to the left of its right tip and to the right of its left tip. A quadratic with two simple roots has derivatives of opposite sign there; a nonconstant affine equation has at most one root. Hence at most one choice per tip.

Each interior triple requires a transverse common zero of the corresponding two supports. With the marked order from right to left the off-wall boundary runs clockwise and its outward normal turns by \(-\pi/3\) at each triple. In particular the determinant of the two outward \(K\)-normals has the prescribed strictly negative sign. Two different transverse intersections of two lines/circles have opposite determinant signs for the two ordered defining gradients. One proof is to eliminate the common isotropic quadratic term, obtaining a line. Restrict one defining equation to this line; if there are two transverse roots its derivative along the line has opposite signs there, and this derivative is a fixed nonzero factor times the ordered gradient determinant. If both supports are lines there is at most one transverse zero. Proportional equations, a missing line or a shared tangent cannot yield the required two nonparallel normals. Thus at most one location per triple. For fixed marks and endpoints each arc is unique: the given outward gradient fixes its tangent orientation along its support, and a simple oriented arc joining distinct endpoints traverses the support less than a full circuit. The bounded Jordan chamber is consequently determined. No minor-turn assumption is needed for this argument.

Subtract one equation in (1) from the other three. The remaining conditions on \(X_K\) are affine linear with homogeneous coefficients spanning the projected affine rank of the four \(X_j\), because \(q\) is nondegenerate and the \(b_j,h\) are fixed. When the rank is three there is at most one solution of the linear equations. When it is two, the linear solution set is empty or a line; one of (1) on that line is quadratic or lower degree. If this polynomial is identically zero, (1) holds throughout the line, its direction \(d\ne0\) has \(q(d)=0\), and \(\langle d,X_K-X_j\rangle_q=0\) for all \(j\). We handle that line geometrically in §3.

## 2. Every lower-rank case

Rank zero gives all four \(X_j\) equal. Along \(AB\) and \(CD\), the known unit norm and \(b_A=b_D=h\) then require \(b_B-h,b_C-h\in\{-1,1\}\). Their difference cannot have magnitude 1, contrary to \(BC\).

Suppose the rank is one. Write \(X_j=X_*+t_j d\) for a nonzero direction \(d\); put \(\beta_j=b_j-h\) so \(\beta_A=\beta_D=0\). First consider \(X_A=X_D\), which means \(\psi_A=\psi_D\) exactly. In the full four-coordinate coefficient form let \(R_B=\psi_B-\psi_A,\ R_C=\psi_C-\psi_A\), viewing quadratics as their coefficient vectors. They both have squared norm 1 by the known \(AB,CD\) edges, and their difference has norm 1 by \(BC\). Their Gram determinant is \(3/4>0\), so their two-dimensional span is positive definite; it is exactly the plane spanned by the projected line direction and the vertical coefficient direction, as the two vectors are independent. By (1) the full vector \(Z=\psi_K-\psi_A\) has unit norm and inner products \(1/2\) with both. Its orthogonal projection onto their plane is \((R_B+R_C)/3\). The vertical direction belongs to the plane, and \(Z\) has vertical coefficient zero, so \(\beta_B+\beta_C=0\). The unit equations for \(R_B,R_C\) then force \(t_B-t_A=\pm(t_C-t_A)\). The negative alternative would give \(R_B=-R_C\), inconsistent with their unit difference. Thus \(X_B=X_C\) but \(\beta_B\ne\beta_C\), and \(\psi_B-\psi_C\) is a nonzero multiple of \(y\). Its zero set is only the top wall, inconsistent with the actual interior \(BC\) interface. Hence \(X_A\ne X_D\).

If \(q(d)=0\), subtract the two top equations for \(A,D\) to get \(\langle X_K-X_A,d\rangle_q=0\). All projected norm terms in (1) are then identical, forcing \(\beta_B=\beta_C=0\). The known consecutive neighbor difference norms would all be zero, impossible.

If \(q(d)\ne0\), project \(X_K-X_*\) onto the \(d\) line with respect to \(q\). Its coordinate is \(t_0=(t_A+t_D)/2\) by the \(A,D\) equations. The orthogonal remainder contributes the same squared term in all of (1); subtract it to see that
\[
 q(d)(t_j-t_0)^2+\beta_j^2=q(d)(t_A-t_0)^2
\]
for all four neighbors. In these two-dimensional coordinates the consecutive differences along \(A,B,C,D\) have squared norm 1. If \(q(d)<0\), this is a timelike hyperbola with \(A,D\) in opposite branches. Rescale the first coordinate positively to use \(-s^2+\beta^2\); points on opposite branches can be written \((R\cosh u,R\sinh u)\), \((-R\cosh w,R\sinh w)\), whose difference has negative squared norm. No step of the required positive unit chain crosses between branches. Thus \(q(d)>0\).

In the positive case the four points lie on a Euclidean circle of radius \(R\), with \(A,D\) antipodal. Each of the three unit chords subtends a common unsigned minor angle \(\theta\in(0,\pi]\). Their oriented sum, congruent to \(\pi\) modulo \(2\pi\), is one of \(\pm\theta,\pm3\theta\). Thus \(\theta=\pi\) or \(\pi/3\), giving \(R=1/2\) or \(1\). In the first case the neighbors alternate the two antipodes: \(\psi_C=\psi_A\) and \(\psi_B=\psi_D\), including the equal vertical coefficients. Their supports against \(K\) reduce to the two distinct supports of \(KA,KD\), which are invariant under reflection across \(y=0\) since their vertical linear coefficients vanish. Both the rightmost and middle interior triples of the \(K\) chain would be simultaneous zeros of these two supports below the wall. Two different circles or lines invariant under this reflection have at most one intersection below the wall: each such intersection reflects to a distinct one above, and two distinct line/circle supports have at most two intersections. They cannot coincide, since the middle triple is transverse. The two triples are distinct by the prescribed chain, contradiction.

In the radius-one case put \(X_0=(X_A+X_D)/2\) and \(d_0=(X_D-X_A)/2\), so \(q(d_0)=1\). The \(A,D\) equations give
\[
 \langle X_K-X_0,d_0\rangle_q=0,\qquad q(X_K-X_0)=0.
\]
The orthogonal complement of this spacelike direction in the projected form of signature \((2,1)\) has signature \((1,1)\); its null cone is exactly two lines. It remains to bound actual completions on such lines, not to assert that all points on them pass the other checks.

## 3. Null lines: top-wall inversion and strict area nesting

Consider a line of top sheets with projected direction \(d=(\dot p,\dot a,\dot v)\ne0\), \(q(d)=0\), and fixed \(b=h\). If two actual candidates on this line satisfy all four unit norms, each equation is identically true along the line: its quadratic coefficient is zero and it vanishes at two distinct parameters. Consequently \(\langle X_K-X_j,d\rangle_q=0\) for each \(j\). This is also the situation of a flat rank-two line. It suffices to compare these two actual candidates, not to assume all interposed sheets are realized.

If \(\dot p=0\), the null identity gives \(\dot a=0,\dot v\ne0\). Orthogonality then forces \(p_K=p_j\) for every neighbor. All four supports are straight, and the sheet variation is the constant \(\dot v\), so the inward halfplanes shift in the same signed direction with parameter.

If \(\dot p\ne0\), write \(O=(-\dot a/\dot p,0)\) on the top line. The sheet variation is \(\dot p\,|x-O|^2/2\), where \(x\) denotes the planar point. Orthogonality is precisely \(-\dot p\,\Phi_{Kj}(O)=0\) for each \(j\). All four supports pass through \(O\), and their gradients there are fixed along the line. Invert at \(O\), writing \(x=O+u/|u|^2\). Then
\[
 |u|^2\Phi_{Kj}(x)
 =\nabla\Phi_{Kj}(O)\cdot u+(p_K-p_j)/2.
\]
Thus the supports become straight lines with fixed nonzero normals, shifted by the same signed constant per unit parameter; the top halfplane remains a fixed halfplane. Inversion applies to actual curves away from \(O\); if \(O\) lies on their closure it is a point at infinity, not another finite boundary. The sign defining the inward halfplane is always the negative side, because \(\nabla\Phi_{Kj}\) points outward from \(K\).

In either case the resulting actual chamber is convex, possibly unbounded in the inversion. To see this, its closure is connected and closed and locally convex at every finite point: support edges are now straight, and inversion preserves the interior \(120^\circ\) and \(90^\circ\) sectors. There are no other finite boundary contacts. The inverse origin is not in the closure because the original rectangle is bounded. The elementary Tietze–Nakajima argument applies: closure points can be connected by a finite polygonal path, since local convex neighborhoods make polygonal-path classes open in the connected closure. A finite-length connecting path yields a bounded minimizing sequence of constant-speed paths; a uniformly convergent subsequence gives a shortest one. In a locally convex neighborhood, a shortest subpath must be its straight chord. Therefore a shortest path is a segment and the closure is convex. The chamber itself is the interior of the closure (all its finite boundary points have an exterior sector), hence equals the intersection of the four inward support halfplanes and the inward wall halfplane. Indeed, choose one interior point; any straight segment from it to another point strictly satisfying all the wall/interface halfplanes cannot first leave across a line where an inequality becomes equality. Mixing with the interior point similarly obtains the closed intersection.

As the parameter increases in the direction that increases all four support constants, this intersection is nested inward. Between distinct actual parameters the nesting is strict with positive area difference: take a finite open internal side point of the smaller polygon away from the wall; all four inequalities of the larger polygon are strictly satisfied there, and a small open region just outside that side remains in the larger. In the inverted case this region can be chosen away from the inverse origin, so its inverse image also has positive area. The prescribed area of \(K\) therefore occurs at most once on any such null line. This proves all cases of the theorem, since rank one has at most two lines, rank two at most two points or one line, and each accepted sheet determines at most one chamber.

## Related work and replay

Public [2671][sheet] supplies the general stationary quadratic-sheet representation. Circle inversion of planar stationary bubble families appears, for example, in [Paolini–Tortorelli, §§2–3][quad]. The convexity argument above is the Euclidean Tietze–Nakajima principle; see also [the local/global treatment][tn]. No novelty or global optimizer claim is made. In particular these are alternative completions for **given** exact neighbor sheets and wall marks, not competing partitions with separately generated exterior geometry.

Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\) and compare \(\texttt{replay.txt}\). The checker gives exact rational algebra and inversion regressions (one vertical coordinate is stored as a rational multiple of \(\sqrt3\)); its algebraic fixtures do not assert existence of entire geometric chambers. The rank classification and strict geometric nesting are proved above.

[sheet]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[quad]: https://doi.org/10.1007/s00526-019-1687-9
[tn]: https://arxiv.org/abs/math/0701745
