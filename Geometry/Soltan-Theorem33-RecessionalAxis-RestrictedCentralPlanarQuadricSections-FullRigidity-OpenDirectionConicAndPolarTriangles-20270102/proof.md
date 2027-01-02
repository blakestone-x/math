# Central planar quadric sections near a recessional axis: the full missing case of Soltan's Theorem 3.3

January 2, 2027. All dimensions, arbitrary convex solids, no regularity assumption. Based on the [immutable Problem 7.1 rank-free conic graph proof](https://github.com/blakestone-x/math/blob/f3d26df4a8cf49e42ff061da213f16d717384ab0/Geometry/Soltan-Problem71-ClosedOrthogonalProjectionQuadrics-FullConvexSolidClassification-RankFreeConicSupportRigidity-20270102/proof.md) and [immutable connected/local Problem 3.1 proof](https://github.com/blakestone-x/math/blob/c21cb78df71c9b1ac1cc500bb5885b83dc0c4a8b/Geometry/Soltan-Problem31-ConnectedLocalQuadricRigidity-CompletePlanarFacetExceptionClassification-20270102/proof.md).

## 1. Source and theorem

V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, [DOI 10.1007/s00010-018-0620-1](https://doi.org/10.1007/s00010-018-0620-1), [author full text](https://www.researchgate.net/publication/329744219_Characteristic_properties_of_ellipsoids_and_convex_quadrics_Aequationes_Math_93_2019_no_2_371-413), Section 3.1, Theorem 3.3, proves that a convex solid has a convex quadric boundary if all proper planar sections through an interior point sufficiently near a given non-recessional line are convex quadric curves. Immediately following the theorem, the survey explicitly asks whether the non-recessional hypothesis on the line can be removed. The non-recessional result is credited to the author's 2011 paper *Convex solids with hyperplanar midsurfaces for restricted families of chords*, Bul. Acad. Ştiinţe Repub. Moldova. Mat. 2011, no. 2, 23–40, and appears also as Theorem 5 of his 2012 chapter *Convex quadrics and their characterizations by means of plane sections*, [DOI 10.1007/978-1-4614-4559-3_12](https://doi.org/10.1007/978-1-4614-4559-3_12), [author full text](https://www.researchgate.net/publication/268635000_Convex_quadrics_and_their_characterizations_by_means_of_plane_sections_In_Bridging_Mathematics_Statistics_Engineering_and_Technology_pp_131-145_Springer_Proc_Math_Stat_24_Springer_New_York_2012).

**Theorem.** Let \(K\) be a convex solid of \(\mathbb R^n\), \(n\ge3\), \(p\in\operatorname{int}K\), \(l\) any line through \(p\), and \(\epsilon>0\). Suppose that for every two-dimensional plane \(P\) through \(p\) properly meeting \(K\) and making angle less than \(\epsilon\) with \(l\), the section \(P\cap\partial K\) is a convex quadric curve in \(P\). Then \(\partial K\) is a convex quadric.

The converse is the classical proper-section property of convex quadrics and requires no restriction on \(l\). In particular Theorem 3.3 remains valid for **every** line \(l\), including those parallel to one-sided or two-sided recession directions. This proves precisely the extension asked for after the theorem. The source's non-recessional case is not new. We will prove the recessional case; the curved-section part in fact works irrespective of the recession behavior.

**Direction-family corollary.** Theorem 4 of the 2011 paper ([actual PDF](https://www.mathnet.ru/links/f406639a236ee80a5c070f629f088948/basm286.pdf), printed p. 28) assumes a nonempty open set \(T\subset S^{n-1}\setminus(\operatorname{rec}K\cup-\operatorname{rec}K)\), and that all proper central planes whose direction subspace meets \(T\) have convex quadric boundary sections. We can now allow an arbitrary nonempty open \(T\subset S^{n-1}\). Choose \(e\in T\) and a sufficiently small spherical neighborhood about \(e\) contained in \(T\); every plane whose angle with \(\mathbb R e\) is sufficiently small contains a unit vector in that neighborhood. The theorem applies. This broader formulation is an immediate corollary, not a separate proof. In contrast, the recession assumption in the same 2011 paper's Theorem 5 concerns *parallel* planes rather than planes through an interior point, and its Remark 3 gives a cube-times-line counterexample to removing it. We make no such claim for the parallel-plane theorem.

As in the source, a convex solid is a proper closed full-dimensional convex set, possibly unbounded. A proper section is one that meets the interior and boundary, so since the planes here pass through \(p\in\operatorname{int}K\), the only excluded planes are those entirely contained in \(K\). Convex quadric curves include the ellipse, parabola, single hyperbola branch, boundary of a convex angle with two distinct rays, line, and two parallel lines.

Our proof splits the problem into a genuinely curved case and a purely degenerate, planar case. In the first, a local conic graph lemma originally established for Problem 7.1 can be restricted to an open set of directions, producing one nonlinear patch. A two-step open-cone continuation propagates it to every point of the convex boundary, even when directions parallel to \(l\) themselves have no boundary point. In the second case, polarity converts all the near-axis sections into triangle or segment projections of a compact set. A recessional axis exposes the origin of that polar set and its opposite bottom face determines the entire set. A small tilt of the axis then rules out a bottom face of dimension two or greater.

The dependencies are the rank-free conic graph proof in the companion Problem 7.1 manuscript (its pure directional smoothness, sextactic identity, tensor equation, and rank-one argument are reproduced in restricted form below), and the local nonlinear-arc propagation and branch-selection argument in the companion Problem 3.1 manuscript. The latter propagation idea itself has classical antecedent in Soltan's 2012 chapter Theorem 6. No novelty is claimed for the classical proper-section or local-convexity classification of quadrics.

## 2. Radial coordinates and open families of directions

Translate \(p\) to zero and write \(l=\mathbb R e\) for a unit vector \(e\). Call a linear two-plane \(P\) allowable if its angle with \(l\) is less than \(\epsilon\). This is an open condition on the Grassmannian; in particular all planes containing \(e\) are allowable. For any nonzero \(u\), there is an allowable two-plane containing \(u\): take the span of \(u,e\) when independent, and any two-plane through their line otherwise.

Let
\[
g(v)=\inf\{s>0:v\in sK\}
\]
be the finite nonnegative convex homogeneous gauge of \(K\). It is continuous because \(0\) is interior. As shown in the companion Problem 3.1 proof, \(\partial K=\{g=1\}\), and \(u\mapsto u/g(u)\) is a homeomorphism from the open angular set \(\{u\in S^{n-1}:g(u)>0\}\) to \(\partial K\). In a chart with \(x_n>0\), the projectivity
\[
(y,z)=\left(\frac{x'}{x_n},\frac1{x_n}\right),\qquad
x=\frac{(y,1)}{z}
\tag{1}
\]
carries the boundary to the graph of the finite convex function \(f(y)=g(y,1)\) on its positive domain.

For each affine line \(L=\{y+tv:t\in\mathbb R\}\), \(v\ne0\), its central plane is
\[
P(y,v)=\operatorname{span}\{(y,1),(v,0)\}.
\tag{2}
\]
This depends continuously on \(y,v\) and is independent of the sign or magnitude of \(v\). At each \(y\) there is at least one \(v\) for which \(P(y,v)\) is allowable, since every plane containing \((y,1)\) has this form. In particular the set of allowable directions through each \(y\) is nonempty and open. More precisely, for any \(y_0\) in this chart and any such \(v_0\), there is a ball \(U\) around \(y_0\) and an open double cone \(\mathcal C\) of directions around \(\mathbb R v_0\) such that
\[
P(y,v)\text{ is allowable whenever }y\in U,\quad v\in\mathcal C.
\tag{3}
\]
This follows directly from continuity and sign-invariance in (2), taking small neighborhoods of \(y_0\) and of \(v_0/|v_0|\).

Inside the positive gauge domain each line graph with allowable central plane lies in a quadratic planar curve, as in the companion proof: a nondegenerate conic stays nondegenerate under (1), and other convex quadrics give a graph that is affine or piecewise affine with at most one kink. If an allowable proper plane section is a genuine nondegenerate conic, every point of its boundary section has a local nondegenerate graph arc in an appropriate radial chart, with positive second directional derivative. This is because its regular tangent cannot be vertical for a finite locally Lipschitz convex function, and its curvature is nowhere zero.

## 3. A rank-free local conic lemma with only an open set of directions

We need a local variant of the rank-free conic graph lemma from the Problem 7.1 proof. Suppose \(f\) is finite convex on an open ball, and for each base point and each direction from a fixed nonempty open direction set its line graph lies on a quadratic curve. Suppose a chosen direction in that set has a genuine nonlinear nondegenerate conic arc through a point. Then the graph contains a nonempty relatively open regular piece of a single irreducible quadratic hypersurface.

Here all directions outside the open set are left wholly unconstrained. We prove the claimed local result, in particular the rank-one step under this restriction.

### 3.1 Joint smoothness and a polynomial identity

At the point on the nonlinear arc, choose five distinct line parameters in the ball. Their graph points lie on a nondegenerate conic, with no three collinear. The five-point evaluation matrix in the six planar quadratic monomials has rank five. This rank and a chosen nonzero minor remain valid for nearby base points and directions by continuity of \(f\). The continuously normalized coefficients of their unique conic are obtained by solving the linear system from that minor. All directions remain allowable by openness, and all their graphs lie on the determined nondegenerate conics. Their implicit value derivatives are nonzero at the base point, because these are locally Lipschitz regular graphs. Hence every pure directional derivative \(D_v^j f(y)\), \(j\ge1\), is a continuous function of nearby \(y,v\) determined by repeated univariate implicit differentiation.

For each order \(j\), finitely many \(j\)-th symmetric tensor powers of directions from the open direction neighborhood span the whole symmetric tensor space. This follows since a homogeneous polynomial vanishing on an open set vanishes identically. Integrating along parallel lines identifies the continuous pure derivatives as the corresponding distributional derivatives, and linear combination supplies continuous mixed distributional derivatives. Local convolution and the fundamental theorem of calculus, successively through the derivative orders, show that \(f\) is \(C^\infty\) on a smaller open neighborhood. Its Hessian \(H\) is positive semidefinite and nonzero everywhere on that neighborhood by the positive directional second derivative of the genuine conics.

At a fixed base point, subtract the tangent from an allowable conic restriction with positive second derivative. Its equation is normalized to
\[
z=A t^2+Btz+C_0z^2,\qquad z(0)=z'(0)=0,\quad A=H(v)/2>0 .
\]
Writing \(T(v)=D_v^3 f\) and \(H(v)=D_v^2 f\), this gives by Taylor differentiation
\[
D_v^3f=3H B,\quad D_v^4f=12H B^2+6C_0H^2,\quad
D_v^5f=60H B^3+90C_0H^2B .
\]
Eliminating \(B,C_0\),
\[
9H(v)^2D_v^5 f-45H(v)T(v)D_v^4 f+40T(v)^3=0.                 \tag{4}
\]
Crucially, although we know this from actual conics only in an open set of directions, its left side is a polynomial in \(v\) for the now smooth \(f\). Thus it vanishes in all directions. The same reasoning applies at each base point of the neighborhood.

The rank-free cubic divisibility argument of the Problem 7.1 lemma now applies unchanged. If rank \(H\ge2\), the PSD quadratic form is irreducible over the reals, and (4) forces \(H\mid T\). If rank \(H=1\), for every null vector \(w\) the nonnegative function \(D_w^2 f\) attains its zero minimum at the base point, so its first derivatives vanish there; polarization of two null arguments in the third derivative then shows \(T\) is divisible by the square of the active coordinate, hence again by \(H\). There is a unique smooth covector field \(a\) with
\[
T(v)=3H(v)(a\cdot v),\qquad
\partial_k H_{ij}=a_iH_{jk}+a_jH_{ik}+a_kH_{ij}.                \tag{5}
\]
Smoothness of \(a\) follows by evaluating the first identity on finitely many independent directions of positive Hessian value and solving a fixed linear system.

### 3.2 Integrability and the open-cone rank-one argument

Set \(P_{il}=\partial_l a_i-a_i a_l\) and \(S(v)=\sum_{i,l}P_{il}v_iv_l\). Commuting the Hessian derivatives in (5) gives
\[
P_{il}H_{jk}+P_{jl}H_{ik}
-P_{ik}H_{jl}-P_{jk}H_{il}
+(P_{kl}-P_{lk})H_{ij}=0.                                    \tag{6}
\]
For rank at least two, the coordinate calculation in the audited Problem 7.1 lemma gives \(P=\sigma H\): in diagonal active/null coordinates it first forces symmetry, then zero off-diagonal entries involving active indices, a common active diagonal, and zero null-null block. In rank one, (6) at least forces the null-null block to vanish. We show that its remaining mixed part in \(S\) also vanishes, using only the actual conic equations in the available open directions.

Fix a base point, and write
\[
F(w)=f(y+w)-f(y)-Df(y)\cdot w .
\]
For any allowable direction of positive Hessian value, the genuine line conic equation and differentiation of (5) in that direction give
\[
B=a\cdot w,\qquad C_0=\frac{S(w)}{2H(w)}.
\]
Indeed \(D_w^4 f=9H(w)(a\cdot w)^2+3H(w)D_w(a\cdot w)\), which compared with the fourth derivative above gives exactly this value of \(C_0\). Evaluate the genuine conic equation at line parameter 1 for sufficiently small \(w\) in these available directions and multiply by \(2H(w)\):
\[
S(w)F(w)^2-2H(w)(1-a\cdot w)F(w)+H(w)^2=0.                    \tag{7}
\]
We only claim (7) for these open-cone \(w\), not all \(w\).

Suppose rank \(H=1\) and \(S\) has a nonzero mixed active/null part. Choose the active coordinate vector itself inside the available open cone with positive Hessian value, normalizing it so \(H(xv)=x^2\). Choose a null direction \(q\) with the mixed coefficient nonzero; this is possible for any active vector, because the null-null block is zero. Restrict to coordinates \((x,y)\) on the span of \(v,q\), with
\[
H=x^2,\quad S=s_0x^2+s_1xy,\quad s_1\ne0,\quad a\cdot w=a_1x+a_2y .
\]
A whole open cone about the positive \(x\)-axis of this two-dimensional coordinate plane remains allowable. Hence for sufficiently small \(x>0\) in that cone, (7) is the exact equation. Put
\[
u=1-a_1x-a_2y,\quad v_1=s_0x+s_1y,\quad R=F(x,y)/x.
\]
Dividing (7) by \(x^3\) gives
\[
v_1R^2-2uR+x=0.                                               \tag{8}
\]
On the positive \(x\)-axis \(R=x/2+O(x^2)\). Choose a sufficiently small positive \(R_0\) attained on that axis, with \(s_1R_0^2+2a_2R_0\ne0\). At the corresponding axis point \(x>0\), the derivative of the left side of (8) in \(R\) is nonzero. The level \(R=R_0\) is locally a nontrivial straight affine segment
\[
x=2uR_0-v_1R_0^2 .                                           \tag{9}
\]
This follows by the implicit root uniqueness in (8); the affine equation has nonzero \(x\)-coefficient for small \(R_0\). Take the segment short enough to stay wholly inside the available open cone. The function \(F=R_0x\) is affine on it, so its gradient must be constant there by convexity and differentiability: a tangent support plane at any interior point also supports at all other interior points along an affine segment.

But differentiating (8) in \(y\) gives on this segment
\[
F_y=-\frac{x(s_1R_0^2+2a_2R_0)}{2v_1R_0-2u}.
\]
The quotient is nonconstant. Indeed (9) gives
\[
\frac{x}{v_1R_0-u}
=R_0\frac{2-(v_1/u)R_0}{(v_1/u)R_0-1}.
\]
The right side has nonzero derivative in \(v_1/u\). If \(v_1/u\) were constant on the segment, (9) would force the affine image \((x,u,v_1)\) into a one-dimensional linear subspace through zero. The map \((x,y)\mapsto(x,u,v_1)\) is injective onto an affine plane not containing zero, since the three affine coordinate functions are independent (the determinant in basis \(1,x,y\) is \(\pm s_1\ne0\)). Such a plane meets a linear line through zero in at most one point. This contradicts the nontrivial segment. Thus \(F_y\) varies, contradicting convexity. The rank-one mixed part must vanish.

This repeats the original rank-one proof entirely inside the available open cone; no equation (7) across unallowed directions or null lines has been assumed. We have proved in all ranks
\[
S(w)=\sigma H(w)
\tag{10}
\]
as a quadratic identity at the fixed base point.

### 3.3 One regular quadratic patch, not an unsupported global analytic claim

For available positive-curvature directions the true conic now has \(C_0=\sigma/2\). Therefore all sufficiently small \(w\) in a nonempty open cone satisfy the genuine quadratic equation
\[
F(w)=\tfrac12H(w)+(a\cdot w)F(w)+\tfrac{\sigma}{2}F(w)^2.
\tag{11}
\]
Its implicit derivative in the value coordinate is nonzero near zero. This defines an irreducible quadratic hypersurface: the total linear part of its polynomial is just the negative value coordinate, and its nonzero quadratic \(H(w)\) is independent of that coordinate. Were it a product of two affine linear factors, the zero-constant factor would have only that value coordinate as its linear part and would divide all quadratic terms, contradicting \(H\ne0\).

The open cone of sufficiently small nonzero \(w\) contains a nonempty open ball, so (11) gives a regular open graph patch of this irreducible quadric. This proves the restricted-direction local lemma. We have not inferred that (11) holds on arbitrary disallowed directions, nor is such a conclusion needed for the subsequent global continuation.

## 4. Global continuation of a curved patch along allowable planes

Suppose there is one allowable genuinely nonlinear conic section. Use Section 3 in the radial chart at a point of that section. The projective inverse (1) sends the resulting regular irreducible quadratic graph patch to a regular irreducible quadratic hypersurface patch in \(\partial K\). As in the companion Problem 3.1 proof, projective irreducibility is preserved, and Soltan's Theorem 2.2 local-convexity classification and Corollary 2.1 identify this hypersurface \(Q\) as an ellipsoidal, parabolic, two-sheet hyperboloidal or double-conical quadric, possibly cylindrical. Choose the convex branch \(S\) carrying the patch; in the two-sheet or double-conical case this is the selected sign of the distinguished affine time coordinate. The irreducible polynomial excludes hyperplane and wedge-only variants.

Let \(V\) be the set of points \(x\in\partial K\) that have a relatively open neighborhood in \(\partial K\) contained in \(S\). This is open and nonempty. We will prove it is closed in \(\partial K\). The central-plane nonlinear-arc propagation from Section 4 of the Problem 3.1 proof can only be used here on allowable planes, so we first state the exact local version needed.

In any positive radial chart, choose a point \(x\in V\) that is regular on \(Q\), and whose entire radial line through zero is not contained in \(Q\). Such points are dense in each open patch of \(V\). The singular set of the irreducible quadratic hypersurface is a proper affine subset of dimension at most \(n-2\), so it cannot contain a relatively open boundary patch. The radial-line condition also fails on no relatively open patch, since otherwise the polynomial would vanish on an open family of rays and hence on an open subset of \(\mathbb R^n\). These excluded conditions are closed. At a regular point the smooth graph in the gauge chart has nonvertical tangent by local Lipschitz continuity, and thus is an implicit smooth quadric graph. Its Hessian is nonzero: if all directional second derivatives vanished, every restriction to an affine line in a sufficiently small chart ball through the point would be a straight arc, since a nondegenerate conic graph has positive second derivative and the polynomial is nonzero on each such vertical plane (the original plane contains the chosen radial line). Convexity and the tangent-support inequality would then make the graph affine on a neighborhood; equivalently, take positive and negative short coordinate-axis intervals and their convex hull as in the Problem 3.1 proof. This contradicts irreducibility of \(Q\). Hence \(H_x\) is PSD and nonzero.

Let \(y_x\) be the radial coordinate of such an \(x\). For any other positive chart coordinate \(y\) with \(P(y_x,y-y_x)\) allowable and \(y-y_x\notin\ker H_x\), the gauge graph along this line has positive second derivative near \(x\), so supplies a genuine nonlinear conic arc of the regular \(S\) patch in that plane. The section hypothesis applies (the plane has a boundary point and contains zero interior to \(K\)). The quadratic polynomial restriction of \(Q\) to the plane is nonzero because the radial line of \(x\) is not contained in \(Q\), and is nondegenerate because it contains this nonlinear arc. Thus it agrees up to a nonzero multiple with the section conic polynomial, by uniqueness from five points of the arc. The entire section belongs to that conic, and to the same convex branch \(S\): for a two-sheet hyperboloid the time coordinate cannot vanish; in the double-cone case vanishing of that coordinate would be a singular point of the full quadric, and hence a singular point of the plane restriction, also impossible. The connected nondegenerate convex conic curve has fixed time sign, that of the patch. In the single-branch cases this issue does not arise. Consequently the boundary point with coordinate \(y\) belongs to \(S\).

In particular, if an open chart ball consists of targets whose joining directions from \(y_x\) are allowable, then all its points outside the proper affine linear set \(y_x+\ker H_x\) belong to \(S\). Density and closedness of \(S\) yield containment of the entire target ball. It is then an open patch of \(\partial K\) in \(S\) and lies in \(V\).

Now let \(z\in\overline V\) with closure relative to \(\partial K\). Work in one positive gauge chart about \(z\), writing its coordinate \(y_z\). By Section 2 choose a small ball \(U\) about \(y_z\), with \(f>0\), and a common open double cone \(\mathcal C\) of allowable directions valid for all base coordinates in this ball. Choose a nonzero \(d\) in the cone and scale it to be small enough that \(y_z+d\in U\). There are balls \(B_0\) about \(y_z\) and \(B_1\) about \(y_z+d\), with closures in \(U\), sufficiently small that
\[
b-a\in\mathcal C,\quad a-b\in\mathcal C
\qquad(a\in B_0,\ b\in B_1).
\tag{12}
\]
This follows by openness around \(d\) and \(-d\).

The open set \(V\) meets the radial patch from \(B_0\) because \(z\) is in its closure. Choose there a regular \(x\in V\) with radial line not contained in \(Q\), as above. Every direction from \(y_x\) to \(B_1\) is allowable by (12). The preceding dense-target continuation shows that the whole \(B_1\) radial patch is contained in \(S\) and hence in \(V\). Choose a regular \(w\) in this patch with radial line not contained in \(Q\). Every direction from \(y_w\) to \(B_0\) is allowable by (12) again. Dense-target continuation now gives the entire \(B_0\) radial patch in \(S\). Thus \(z\in V\).

The two-step use of the open cone is essential: no assertion is made that a single allowed plane connects an arbitrary closure point to an arbitrary pre-existing curved patch, or that the recessional axis has any finite radial boundary point.

The convex hypersurface \(\partial K\) is connected except when it is a pair of parallel hyperplanes, as noted in the source's definitions. Here is also a direct radial explanation. Let \(C=\operatorname{rec}K=\{g=0\}\) and \(L=C\cap(-C)\) be its lineality space. In a complement to \(L\), the quotient recession cone is pointed. If this complement has dimension at least two and the pointed cone is zero, its nonzero-vector complement is connected. If it contains a nonzero vector \(v\), every vector \(u\) outside the cone can be joined within its complement to the direction \(-v\) by the path of directions of \(u-tv\) as \(t\to+\infty\): if \(u-tv\) belonged to the cone, then adding \(tv\) would put \(u\) there, a contradiction. The path never vanishes, and pointedness gives \(-v\) outside the cone. The lineality component does not affect membership of \(C\) and can be removed continuously. Thus the finite radial direction set in sphere is connected whenever this complement has dimension at least two. In codimension one, \(K\) is the product of its lineality space with an interval or a halfline, hence is a slab or halfspace and already a convex quadric. A genuinely nonlinear section rules these out. Since \(V\) is nonempty, open and closed in the connected boundary, all of \(\partial K\) lies in \(S\). By invariance of domain the inclusion of the convex boundary into the convex quadric branch is relatively open, and it is closed by closedness of \(\partial K\). The selected nondegenerate branch \(S\) is connected, so \(\partial K=S\).

This completes the curved case, without using a recessional or non-recessional condition on \(e\).

## 5. Purely degenerate sections as projections of a polar set

Assume henceforth that every allowable proper section is degenerate: a convex angle boundary, a line, or a pair of parallel lines. Indeed if any section were an ellipse, parabola, or hyperbola branch, it would supply the genuinely nonlinear case already treated.

Let
\[
A=K^\circ=\{a:a\cdot x\le1\ \text{for all }x\in K\}.
\]
This is a compact convex set containing zero, not necessarily full-dimensional. Compactness follows from an interior ball of \(K\), and polarity gives \(K=A^\circ\). For every linear plane \(P\), the polar of \(K\cap P\) taken within \(P\) is the ordinary orthogonal projection \(A|P\): indeed \((A|P)^\circ_P=\{x\in P:h_A(x)\le1\}=K\cap P\), and the bipolar theorem applies to the compact convex projection containing zero.

For an allowable proper plane, its convex solid section has degenerate convex quadric boundary, hence is a wedge, halfplane, or slab containing zero in its relative interior. It is described by one or two supporting inequalities \(a_i\cdot x\le1\) after dividing their positive offsets; its polar is the convex hull of zero and these one or two vectors. If \(P\subset K\), then \(A|P=\{0\}\). Thus for every allowable plane
\[
A|P=\operatorname{conv}(0,c_P,d_P)
\tag{13}
\]
where either or both nonzero generators may be absent, repeated, or collinear so this includes segments.

We now use the missing assumption of the source: \(l\) can be recessional. Since the line is recessional, one choice of sign of \(e\) belongs to \(\operatorname{rec}K\). Indeed an unbounded intersection with some line parallel to \(e\) provides a ray of \(K\) in one of its directions, and a ray in a closed convex set is a recession direction (translate any fixed point by this direction via large convex combinations of the ray points and use closedness). Choose this sign. Then
\[
h_A(e)=0,\qquad e\cdot a\le0\quad(a\in A),
\tag{14}
\]
because the gauge equals the polar support function and vanishes on recession directions, or directly from the definition of the polar using arbitrarily large recession translates.

We prove the following elementary compact-convex lemma.

**Polar triangle lemma.** Let \(A\subset\mathbb R^n\), \(n\ge3\), be compact convex with \(0\in A\), and suppose \(h_A(e)=0\) for a unit vector \(e\). Suppose (13) holds for every two-plane sufficiently close in angle to the line \(\mathbb R e\). Then \(A\) itself is the convex hull of zero and at most two points.

### 5.1 Positive bottom depth: the bottom face is nonsingleton

Write \(a=(a_\perp,a_e)\) with \(a_e=e\cdot a\), and define
\[
h=-\min_{a\in A}a_e\ge0,\qquad B=A\cap\{a_e=-h\}.
\tag{15}
\]
First assume \(h>0\). Suppose \(B\) is not a singleton. For every horizontal unit vector \(u\in e^\perp\) for which \(B\) has positive width in direction \(u\), take the plane \(P=\operatorname{span}\{u,e\}\). It contains the axis so is allowable. In its coordinates \((u\cdot a,a_e)\), the projection has a nontrivial bottom segment at height \(-h<0\). Its form (13) forces both nonzero vertices to be the endpoints of this bottom segment: zero is strictly above it and a bottom face of a triangle with zero as one generator can have two distinct points only if both other generators are at its minimum height. It follows that the projection of \(A\) equals the projection of the pyramid \(\operatorname{conv}(0,B)\) onto this plane.

Since \(B\) is nonsingleton, such horizontal \(u\) are dense (their complement is the orthogonal complement to the nonzero span of \(B-B\) on the sphere). Equality of the two projected support functions on these planes, followed by continuity, gives
\[
A=\operatorname{conv}(0,B).
\tag{16}
\]
It remains to show \(\dim B\le1\). Otherwise choose a horizontal unit vector \(u\in e^\perp\) with a unique minimum and a unique maximum of its linear functional on \(B\), say \(b_-,b_+\), with different values. Such a direction exists: the support function of the bounded convex set is locally Lipschitz and differentiable almost everywhere in \(e^\perp\); differentiability at \(u\) and \(-u\) gives unique corresponding extrema, and the directions of zero width lie in a proper linear subset. One may normalize the chosen direction. Because \(\dim B\ge2\), there is another point \(b_0\in B\) not on the segment \([b_-,b_+]\). Its horizontal coordinate \(x_0=u\cdot b_0\) lies strictly between \(x_-=u\cdot b_-\) and \(x_+=u\cdot b_+\), by uniqueness. Put \(\lambda_0=(x_0-x_-)/(x_+-x_-)\). The nonzero vector
\[
b_0-(1-\lambda_0)b_- -\lambda_0b_+
\]
is in \(e^\perp\cap u^\perp\). Choose a unit vector \(v\) in that space with its inner product against the displayed vector strictly negative. Thus
\[
v\cdot b_0<(1-\lambda_0)v\cdot b_-+\lambda_0v\cdot b_+ .
\tag{17}
\]

For sufficiently small \(t>0\), the plane spanned by \(u,e+t v\) is allowable. Instead of rescaling to orthonormal coordinates in this plane, use the equivalent linear projection coordinates
\[
T_t(a)=(u\cdot a,\ e\cdot a+t v\cdot a).
\tag{18}
\]
These are orthogonal-projection coordinates followed by an invertible linear coordinate map, so (13) still holds. By (16), its image is \(\operatorname{conv}(0,T_t(B))\), all points of the projected base having vertical coordinate \(-h+t v\cdot b<0\) for small \(t\). It has nonempty planar interior because \(T_t(b_-),T_t(b_+),T_t(b_0)\) are noncollinear by (17). If it is a triangle with zero as one generator, both other vertices belong to \(T_t(B)\); extreme points of the convex hull of zero and a compact convex set, other than zero, belong to that set. Write those vertices as \(T_t(c_-(t)),T_t(c_+(t))\), ordering them by the slope ratio of horizontal coordinate to minus vertical coordinate. They realize the minimum and maximum of
\[
\frac{u\cdot b}{h-t v\cdot b},\qquad b\in B .
\tag{19}
\]
In fact slope ratios of every point in the triangle with negative vertical coordinate lie between the ratios at these two vertices, and those extreme ratios are achieved by points of \(B\).

As \(t\downarrow0\), the continuous quotients (19) converge uniformly on the compact \(B\) to \((u\cdot b)/h\). Unique extrema at \(t=0\) imply
\[
c_-(t)\longrightarrow b_-,\qquad c_+(t)\longrightarrow b_+ .
\tag{20}
\]
For small enough \(t\), the horizontal coordinate \(x_0\) is strictly between those of the two vertices. Let \(\lambda_t\) be the corresponding linear interpolation coefficient of \(x_0\); it tends to \(\lambda_0\). The height at \(x_0\) of the line through the two vertices is
\[
-h+t\big((1-\lambda_t)v\cdot c_-(t)+\lambda_t v\cdot c_+(t)\big).
\]
By (17) and (20) this is strictly above the vertical coordinate \(-h+t v\cdot b_0\) of \(T_t(b_0)\) for all sufficiently small positive \(t\). The origin is on the opposite (upper) side of that line: its height at horizontal coordinate zero tends to \(-h<0\), since the horizontal coordinates of the two vertices have distinct limits and their heights tend to \(-h\). Hence the triangle with those vertices and zero lies in the upper closed halfplane determined by their base line, whereas \(T_t(b_0)\) lies strictly below. This contradicts containment of \(T_t(B)\) in the triangle. Therefore \(\dim B\le1\), and (16) is the required hull of zero and at most two points.

### 5.2 Positive bottom depth: the bottom face is a singleton

Still assume \(h>0\), but now \(B=\{b\}\). For each horizontal unit \(u\), the projection to \(\operatorname{span}\{u,e\}\) is a segment or triangle of form (13), and its unique bottom point is the projection of \(b\). Thus its two fixed generators are zero and that bottom point, and there is at most one other generator. The entire projection lies on one closed side of the line through zero and the bottom point.

Define the horizontal residual vector
\[
w(a)=a_\perp-\frac{-a_e}{h}\,b_\perp,\qquad a\in A .
\tag{21}
\]
For the plane \(\operatorname{span}\{u,e\}\), the signed horizontal displacement of the projected \(a\) from the line through zero and the projected \(b\) at height \(a_e\) is exactly \(u\cdot w(a)\). Thus for each horizontal \(u\), all the numbers \(u\cdot w(a)\), \(a\in A\), have the same weak sign (the sign may depend on \(u\)). If two nonzero residual vectors were not nonnegative scalar multiples, some horizontal linear functional would take opposite strict signs on them. This elementary fact follows by separating the two oriented rays, or by choosing a linear functional on their two-dimensional span with assigned opposite values if independent; for negative proportional vectors the conclusion is immediate. Therefore all residuals vanish or belong to one common nonnegative ray.

If they all vanish, \(A\) is contained in the line through zero and \(b\), and is a segment. Otherwise there is a nonzero horizontal vector \(w_0\) with \(w(a)\in\mathbb R_+ w_0\) for all \(a\), and (21) places \(A\) in the two-dimensional linear span of \(b,w_0\). Choose horizontal \(u\) with \(u\cdot w_0\ne0\). The projection onto \(\operatorname{span}\{u,e\}\) is injective on this span: in the basis \(b,w_0\) the two coordinate functionals \(e,u\) have nonzero determinant, since \(e\cdot b=-h\ne0\) and \(e\cdot w_0=0\). Its image is of form (13). Inverting this linear map on the span shows \(A\) itself is the hull of zero and at most two points. This proves the singleton case.

### 5.3 Zero bottom depth

Finally if \(h=0\), (14) gives \(A\subset e^\perp\). For any orthonormal pair \(u,v\) in \(e^\perp\), the plane spanned by \(u,e+t v\) is allowable for sufficiently small positive \(t\). On \(A\), the coordinates (18) become \((u\cdot a,t\,v\cdot a)\). Undoing the invertible diagonal scaling \(t\) using (13), we see that **every** two-dimensional projection of \(A\) onto a plane in \(e^\perp\) is a hull of zero and at most two points.

If \(\dim\operatorname{span}A\le1\) this is already the desired segment case. Otherwise put \(E=\operatorname{span}A\), a subspace of \(e^\perp\). Since \(0\in A\), this is also its affine span. The origin cannot be in the relative interior of \(A\): a relative interior ball would project to a planar disk centered at zero in every two-plane of \(E\), whereas a compact triangle of the form \(\operatorname{conv}(0,c,d)\) with nonempty planar interior has zero as a vertex. Therefore zero is on the relative boundary of \(A\) in \(E\). Take a supporting unit vector \(e'\in E\) with \(h_A(e')=0\). Since \(A\) spans \(E\), not all \(e'\)-coordinates are zero; hence the bottom depth for this axis in \(E\) is strictly positive.

All planar projections within \(E\) have the required triangle/segment property, so the preceding positive-depth proof applies to \(A\) as a convex set in \(E\). If \(\dim E=2\), the conclusion follows directly from taking \(P=E\); if larger, the same positive-depth proof works verbatim with \(e'\). We conclude again that \(A\) is the convex hull of zero and at most two points. This finishes the polar triangle lemma.

## 6. Conclusion for the degenerate case and the source extension

By the lemma, under the purely degenerate and recessional hypotheses \(A=\operatorname{conv}(0,c,d)\), with the possibility of only one generator. The zero set \(A=\{0\}\) would imply \(K=\mathbb R^n\), excluded by the convex-solid convention. Since \(K=A^\circ\), we have
\[
K=\{x:c\cdot x\le1,\ d\cdot x\le1\}
\]
after omitting absent or zero generators. If one inequality is redundant or the two supporting planes are identical, this is a halfspace. If the active generators are negatively proportional, it is a slab. Otherwise two independent active generators give a convex wedge, a cylinder over a planar convex angle. These all have convex quadric boundaries with the source convention. Thus the degenerate case is complete.

Combining it with Section 4 proves the desired implication for every recessional line, and combining with the source's already established non-recessional Theorem 3.3 proves the implication for every line. The converse is Soltan's classical proper-section lemma (2012 chapter Lemma 1), since the boundary of any convex solid quadric intersects a properly meeting plane in a convex quadric in that plane. This completes the full extension explicitly requested after Theorem 3.3.

The novel steps are the restricted-direction rank-free local conic construction (not requiring all central planes), the two-step continuation which never uses a finite endpoint of the recessional axis, and the polar triangle lemma using bottom-face recovery and a small tilted-plane obstruction. The prior theorem with non-recessional axis, the full-boundary all-plane theorem, and the classical conic/cylinder classification retain their original attribution.