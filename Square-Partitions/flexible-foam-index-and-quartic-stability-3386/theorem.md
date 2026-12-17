# A one-petal index calculation for flexible foam rings

## Abstract

A necklace of bubbles whose inner and outer chambers have equal pressure can be flexible even at fixed areas. We treat embedded quadrilateral rings and periodic chains constructed from circular petals, allowing unequal pressures at adjacent petals in ratio between \(1/2\) and \(2\). In the fixed-incidence \(C^1\) class, fixing every petal area makes the necklace locally length minimizing, with equality precisely along the hinge motions. This remains true if the central area is also fixed. With only the two alternating label totals prescribed on a periodic \(2n\)-petal chain, the index is instead exactly \(2n-2\).

For the regular planar flower at zero central pressure, fixing the center as well makes the local minimum strict modulo rigid motions. The optimal local growth in the distance defined below is quartic, not quadratic.

The argument cuts a neighborhood into one-petal actions with moving endpoints. Each such action has one negative direction and one hinge zero mode modulo rigid motions. A negative-definite pressure-to-area Jacobian accounts for the negative directions, while strict convexity on short arcs handles noncircular competitors.

## 1. Setting and relation to prior work

Buckling, hinges and equal-energy shapes in two-dimensional foams have an extensive physical literature. See [Cox, Vaz and Weaire, §2][CVW] on freely hinged flowers, [Fortes et al.][FVCT] on flowers and periodic chains, and the discussion of flexible necklaces in [Morgan, Remark 1.6 and Fig. 1][M]. We are not claiming discovery of those mechanisms. Our focus is the variational inequalities and index for the following precisely specified class. We do not address global minimality, a change of topology or arbitrary finite-perimeter perturbations.

Consider \(m\) disk petals in cyclic order. They fill an embedded annulus in the plane, or an embedded primitive annulus in a flat cylinder with prescribed nonzero period vector in its Euclidean development. A separator joins the two boundary loops between each pair of consecutive petals. Each petal is a quadrilateral with two separators and two exposed edges; its two exposed edges lie on one circle. In the planar setting we call the bounded complementary disk the center, and call both complementary components the background. Pressures are measured relative to background pressure zero. An interface counts once, including an interface between consecutive petals. In a periodic chain \(m=2\) is allowed, with two separate contacts between the same pair.

Here is the exact family of reference shapes. Use complex coordinates, counterclockwise positive. Write \(\beta=\pi/6,\ c=\sqrt3/2\). Give the petals pressures \(p_i>0\), with \(1/2<p_i/p_k<2\) at every contact. At a contact with pressures \(p,q\), put
\[
 d=d(p,q)=\arctan\frac{\sqrt3(p-q)}{p+q},\qquad
 a=\beta-d,\quad b=\beta+d,\quad
 l=\frac{2\cos a}{p}=\frac{2\cos b}{q}.
 \tag{1}
\]
Thus \(|d|<\beta,\ 0<a,b<2\beta\) and \((p-q)l=2\sin d\). Interchanging pressures changes the sign of \(d\) and exchanges \(a,b\).

Direct separator chord \(i\) by its unit direction \(u_i\) so petal \(i\) traverses it positively, the petal boundary being counterclockwise. Petal \(i\) traverses separator \(i+1\) against \(u_{i+1}\). Subscripts are cyclic; on the cylinder take consecutive Euclidean lifts. Use chord lengths from (1) and write \(a_i^-,a_i^+\) for the two \(a\)'s from this petal's perspective, with \(p=p_i\) in each case. Require
\[
 \Delta_i=\arg(u_{i+1}/u_i),\qquad |\Delta_i|< a_i^-+a_i^+ .
\]
The petal center \(O_i\) and the chord midpoints \(m_i,m_{i+1}\) satisfy
\[
 O_i=m_i+\mathrm i u_i\frac{\sin a_i^-}{p_i}
     =m_{i+1}-\mathrm i u_{i+1}\frac{\sin a_i^+}{p_i}.
 \tag{2}
\]
On the circle of center \(O_i\), radius \(1/p_i\), take the positive exposed arcs connecting the corresponding endpoints. Their turns are \(a_i^-+a_i^+\pm\Delta_i\), as follows by taking the radial directions of the endpoints in (2). On each separator take the minor arc of signed turn \(2d\) in this petal's traversal, or the straight chord if \(d=0\). These formulas give the pressure curvatures and \(120^\circ\) angles: for example in the frame of the first chord the outgoing exposed tangent at its end has angle \(\pi/2-a_i^-=\pi/3+d\), while the separator ends with tangent angle \(d\).

We assume these prescribed edges form the indicated embedded annulus, with no additional contacts. The vectors between successive centers are
\[
 O_i-O_{i-1}=\mathrm i u_i D_i,\qquad
 D_i=\frac{\sin a_i^-}{p_i}+\frac{\sin a_{i-1}^+}{p_{i-1}} .
 \tag{3}
\]
Their sum is zero in the plane, and the given period on the cylinder. A **hinge motion** varies the directions with pressures fixed, subject to this closure, strict angle conditions and embedding. Rigid motions preserving the ambient geometry are also allowed.

A competitor is a sufficiently \(C^1\)-close embedded network of regular parametrized edges with the same endpoints matched to one another as in the given graph; the vertices themselves may move. No circularity, pressure law or prescribed junction angles are imposed on competitors. In statements about index we use second derivatives under smooth variations preserving the specified areas, ignoring mere reparametrizations. Equivalently the index is the largest dimension of a parameter space for a local smooth family through the reference configuration with negative-definite second derivative of perimeter at zero. Normal bumps in the interior of an exposed arc of each petal give independent area variations, so first-order area-preserving variations admit exact corrections without changing the second derivative of the stationary Lagrangian.

**Theorem 1.** With the individual petal areas prescribed, every reference shape is a local length minimum in this class. Equality holds exactly for nearby hinge configurations, modulo rigid motions. No central area constraint is needed. Imposing it gives the same characterization restricted to the corresponding central area.

**Theorem 2.** Suppose the periodic reference shape has \(m=2n\) petals with two labels alternating, and one common pressure per label (the two pressures may agree). Fix only the total area of each label. Then the index is \(2n-2\). In particular none of these chains with \(n\ge2\) is locally minimizing under the two totals alone.

## 2. Area under a change of pressures

In this section and the proof below, forget closure temporarily. Each petal has its own coordinate frame with first chord horizontal, directed to the right, midpoint at zero. The two copies of any shared chord have the same length, and the two copies of its arc agree after identification in opposite boundary traversals. All other relative placement conditions around the cycle can be dropped. These independent frames permit the \(m\) angles \(\Delta_i\) to vary freely near their reference values. This enlarges the comparison space; the cost and the \(m\) petal areas are still defined by summing the indicated lengths and taking each petal's signed boundary area.

Write
\[
 M(d)=\frac{d-\sin d\cos d}{2\sin^2d},\qquad M(0)=0 .
\]
The area of petal \(i\) is
\[
 {\cal A}_i(p)=\sum_{k\sim i} f(p_i,p_k),\quad
 f(p,q)=\frac{h(d)}{p^2},\qquad
 h(d)=a+\sin a\cos a+2\cos^2 a\,M(d).
 \tag{4}
\]
Count contacts with multiplicity. In the area integral about \(O_i\) the two exposed arcs contribute \((a_i^-+a_i^+)/p_i^2\); the chords contribute \(\sin a\cos a/p_i^2\) per contact; replacing the chords by the separators adds \(l^2 M(d)/2\) per contact. This proves (4), in particular independence of all hinge angles. Perimeter is also hinge-independent: the exposed turns sum to \(2(a_i^-+a_i^+)\) and the separator lengths are fixed.

**Lemma.** The matrix \(J=D_p{\cal A}\) is symmetric negative definite.

Indeed, \(1-M'=2\cot d\,M\) gives
\[
 h'(d)=-4\cos a\cos\beta\, M(d)/\sin d .
\]
Use \(M(d)/\sin d\to1/3\) at zero. Since \(d_q=-2\sqrt3 p/[(p+q)^2+3(p-q)^2]\), the derivative \(f_q(p,q)\) is positive and invariant under interchanging \(p,q\), by \(\cos a/p=\cos b/q\). This proves symmetry and nonnegative off-diagonal entries. Homogeneity gives \(Jp=-2{\cal A}\). Consequently
\[
 v^T Jv=-2\sum_i\frac{{\cal A}_i}{p_i}v_i^2
          -\sum_{i<k}J_{ik}p_i p_k(v_i/p_i-v_k/p_k)^2<0
                      \quad (v\ne0).
 \tag{5}
\]
Here the petal areas are strictly positive.

## 3. Short-arc reduction

Let \(p\) now vary near the base vector \(p^0\). Consider the action perimeter minus \(\sum p_i A_i\), where \(A_i\) denotes the actual area, not necessarily (4). For two fixed endpoints at distance \(l\) and prescribed signed curvature \(\kappa\) with \(|\kappa|l<2\), the action length minus \(\kappa\) times signed segment area of the minor arc equals
\[
 g_\kappa(l)=\int_0^l\sqrt{1-\kappa^2t^2/4}\,dt .
 \tag{6}
\]
This follows directly by the segment formula, including \(\kappa=0\). It is strictly least among nearby graphs over the chord with those endpoints: length has integrand \(\sqrt{1+y'^2}\), the area term is linear in the graph, and the minor arc satisfies the Euler equation. For uniformly bounded slopes the action excess dominates a positive constant times the squared \(L^2\) distance of the slopes, by uniform convexity on that bounded interval. It therefore controls the squared uniform distance of the graphs as well.

Use each separator intact. Split each exposed arc at its midpoint by a fixed short transverse line in its petal frame, normal to that arc. Nearby edges intersect that line once locally; keep this intersection as a free point on the line. Each of the resulting subarcs originally turns by less than \(2\pi/3\), so all short-arc comparisons hold uniformly nearby. In fact the full exposed turns are below \(4\pi/3\), and the separator turns in absolute value are below \(\pi/3\).

In the independent frames let \(v\) collect the following \(6m\) scalar data:

* the \(m\) separator lengths **of chords**;
* in each petal frame the midpoint and angle of the second chord, three scalars;
* the two exposed cut points, one scalar each, for each petal.

Replace the short arcs by the minor arcs determined by these endpoints and \(p\). Their action, denoted \(G(v,p)\), is the sum of (6) over exposed subarcs with \(\kappa=p_i\) and over separators counted once with \(\kappa=p_i-p_k\), minus \(\sum_i p_i\) times the respective signed polygon areas (join the endpoints and cuts by chords). This last expression means \(-\sum_i p_i\,\operatorname{area}(\text{polygon}_i)\). It is smooth near the base configuration. It is a lower bound for the action of the original edges at these data, with the strictness of (6). Also
\[
 G_p(v,p)=-A(v,p),\qquad G_{pp}(v,p)<0
 \tag{7}
\]
as quadratic forms for the second assertion. Indeed \(A\) denotes the vector of areas after replacement. At fixed endpoints the derivative in \(\kappa\) of (6) is minus the signed segment area by stationarity, and its second derivative is strictly negative by differentiating the integral. Each petal has exposed subarcs contributing strict negativity in its own pressure coordinate.

## 4. The one-petal calculation

At fixed \(p\), split the separator term \(g_{p-q}(l)\) between its two petals. Give the \(p\)-petal a function \(\psi_{p,q}(l)\) with
\[
 \psi'_{p,q}(l)=\sin(\beta-d_l),\qquad
 d_l=\arcsin((p-q)l/2).
\]
The two derivatives sum to \(\cos d_l=g_{p-q}'(l)\), so additive constants can be chosen to make the split exact. Now \(G\) is a sum of single-petal actions. In each single-petal action allow the two chord lengths to vary independently. Along with the two cut points and the relative position and direction of the second chord there are seven variables.

**Single-petal lemma.** At a configuration (1)–(2) this action is stationary. Its Hessian has one negative eigenvalue, one zero eigenvalue and five positive eigenvalues. The kernel consists of the angular hinge motion with lengths fixed.

**Proof.** One may release the first chord's rigid frame to test endpoint derivatives. The action is invariant under the rigid motion of the entire petal and its cut lines. Equivalently release both cuts to move in the plane: at a smooth join their gradients vanish, and after restricting them to transverse lines the first-order join condition remains the same. More explicitly, the gradient in a cut point is the incoming terminal unit tangent minus the outgoing initial unit tangent, by (6) and differentiation of polygon area. At a smooth join its differential is normal to that tangent. Thus at a Hessian kernel vector testing the cut along the transverse line forces the full linearized tangent mismatch to vanish. Terms due to any motion of the line under a change of frame then vanish in the linearized endpoint tests.

For a separator chord \(A B\) oriented in the traversal of this petal let \(w\) be its unit direction and \(N=\mathrm i w\). The endpoint stationarity conditions on the adjacent exposed tangents are
\[
 T_{\rm out}(B)=\psi'_{p,q}(l)w+(pl/2)N,\qquad
 T_{\rm in}(A)=\psi'_{p,q}(l)w-(pl/2)N.
 \tag{8}
\]
Indeed a minor exposed subarc with chord direction \(w'\) and chord length \(h\) has endpoint tangents \(g'_p(h)w'\pm (ph/2)\mathrm i w'\), with plus at the terminal endpoint. Combining the length-potential gradients with the polygon area gradient at a vertex \(B\) between \(A,C\), namely \((p/2)\mathrm i(C-A)\) for the negative weighted area, gives (8). The reference tangents satisfy (8) by (1)–(2). This also verifies stationarity in the released frame, since the cuts join smoothly.

For a kernel vector the linearizations of (8) must hold. The squared norm on the right is \(\sin^2(\beta-d_l)+(pl/2)^2\). Its derivative in \(l\) is nonzero at the reference length: factor its difference from 1 using \(pl-2\cos(\beta-d_l)\), whose derivative there is
\[
 p-(p-q)\sin a/\cos d=(p\sin b+q\sin a)/\cos d>0.
\]
Both lengths are therefore fixed to first order. With the first chord fixed, (8) fixes its exposed tangents to first order. Hence both exposed circle centers are fixed to first order, since each is the endpoint plus its inward normal divided by \(p\). This conclusion propagates through each cut by the linearized matching condition; the cut itself cannot slide to first order because its line is transverse. At the second chord, (8) now requires its midpoint to satisfy (2) to first order, so only its rotation about the common center remains. Conversely this rotation, adjusting the exposed arcs on the same circle, gives a smooth family of stationary petals by (8). This proves the asserted kernel dimension, including when an unsplit exposed arc exceeds a semicircle.

The signs of the other eigenvalues are constant as the positive pressures of the petal and its two neighbors vary with the specified ratio bounds and \(|\Delta|<a^-+a^+\). Indeed one can first move \(\Delta\) to zero, then the pressures to 1 inside the convex ratio inequalities. Along this path the nominal cuts and transverse lines can be chosen smoothly. The algebraic action and kernel proof require only the positive lengths and the short-arc conditions, not embedding during this continuation. Continuity and constant nullity thus suffice.

At the reference point of this continuation all pressures are 1, both chord lengths \(\sqrt3\), and \(\Delta=0\). Each exposed arc has chord length 1 and turn \(\pi/3\). The cut variables contribute two strictly positive squares and may be eliminated by minimizing at fixed endpoints: the whole exposed minor arc is the minimizer, and strict positivity in a cut transverse to it follows from the uniform graph inequality of §3, since the distance of the cut to the arc grows linearly with its displacement. The same convexity argument applies to the two-piece graph at that cut.

For the remaining five variables write the chord lengths as \(l=\sqrt3+w,\ l'=\sqrt3+w'\), with second chord midpoint \((U,1+V)\) and direction angle \(\phi\). The reduced action, up to a constant, is
\[
 \begin{aligned}
 &g_1(h_+)+g_1(h_-)+(l+l')/2\\
 &\quad-\tfrac12\big[(l+l'\cos\phi)(1+V)-l'\sin\phi\,U\big],\\
 h_\pm^2&=\big[U\pm(l'\cos\phi-l)/2\big]^2+
                   \big[1+V\pm l'\sin\phi/2\big]^2 .
 \end{aligned}
\]
Using \(g_1'(1)=c,\ g_1''(1)=-1/(2\sqrt3)\), its quadratic term is
\[
 c(U+\phi/2)^2+\frac{\sqrt3}{4}(w^2+w'^2)
     -\frac{(V+c(w+w'))^2}{2\sqrt3}.
\]
This has exactly the asserted signs after restoring the two cut squares. \(\square\)

## 5. From the index to local minimality

Restore the shared chord lengths of the independent-frame model. At a reference shape let \(H=G_{vv}\). The single-petal lemma gives index at most \(m\), since identifying the copies of each length restricts a direct sum of \(m\) forms of index one. It gives at least \(m\) independent kernel vectors, by the hinge angles.

Write \(v_*(p,\Delta)\) for the data (1)–(2) in the independent frames, taking cut intersections on the original fixed lines. Then
\[
 G_v(v_*,p)=0,\qquad G_p(v_*,p)=-{\cal A}(p)
\]
by stationarity and (4). With \(V=D_p v_*\) and \(D=-G_{pp}>0\), differentiation gives
\[
 HV+G_{vp}=0,\qquad -V^THV-D=-J,
 \quad\text{so}\quad V^THV=J-D<0 .
 \tag{9}
\]
Thus \(H\) has index exactly \(m\). Also its kernel has dimension exactly \(m\): represent the independent-frame data as a subspace at the tangent level of the direct sum before identifying lengths. The \(m\)-dimensional negative subspace in (9) is maximal even there. Its orthogonal complement for that form is nonnegative with zero vectors exactly in the direct-sum kernel, by diagonalizing a finite real symmetric form. Hence every kernel vector after restriction already lies in the direct-sum kernel, whose only motions are the \(m\) hinges.

We give the pressure elimination also for grouped constraints. Partition the petals into \(r\) nonempty groups with one common base pressure per group, and let \(E:\mathbb R^r\to\mathbb R^m\) repeat group coordinates on their petals. Set \(p=E z\) and use target totals \(B=E^T{\cal A}(p^0)\). Define
\[
 \Phi(v,z)=G(v,E z)+z^T B.
\]
Its differential is zero at the reference point. Its full Hessian has index \(m\) and nullity \(m\): indeed the substitution
\(\dot v=w+V E\dot z\) splits its quadratic form as
\[
             w^T H w-\dot z^T E^T J E\dot z
\]
by (9), with the last term positive definite. On the other hand \(\Phi_{zz}=-E^T D E\) is negative definite. Solve \(\Phi_z=0\) locally for \(z=z(v)\) and put \(R(v)=\Phi(v,z(v))\). Completing the square in the \(z\) block shows that \(R''\) has index \(m-r\) and nullity \(m\). Its kernel is precisely the hinge tangents, since these are stationary at the same pressures and totals for all nearby angles.

For any actual competitor of the specified totals, §3 at \(p=Ez(v)\) gives
\[
                   P_{\rm competitor}\ \ge\ R(v).
 \tag{10}
\]
Equality requires every short replacement to be the original arc. The reference gives equality. This proves an index upper bound \(m-r\) for actual constrained networks as well: the difference in (10) has nonnegative second derivative at equality along every smooth constrained family.

With \(r=m\), \(R\) is a local minimum exactly along the smooth hinge manifold \(v_*(p^0,\Delta)\). Indeed, the direction angles are among the data coordinates. Use them as the first \(m\) coordinates and subtract the corresponding stationary data from all the other coordinates. The transverse Hessian is positive definite and remains uniformly so nearby. Taylor expansion therefore bounds the excess from below by a positive constant times the squared transverse displacement. Together with (10) this proves Theorem 1. In the actual network the oriented chord placements restore the closure condition (3). Conversely all nearby motions satisfying the closure preserve cost and areas by (4) and §2.

We record a quantitative implication. If the individual areas agree and \(\varepsilon=\sqrt{P-P_0}\), with \(P_0\) the base length, each petal in its own frame is within \(O(\varepsilon)\) of the hinge petal at its actual direction angle, uniformly on each edge up to reparametrization. Indeed the data and the smooth pressure choice differ from the corresponding hinge data and \(p^0\) by \(O(\varepsilon)\); the lengths and cut positions remain nondegenerate. The uniformly convex graph estimate in §3 bounds the remaining short-arc errors by the same order.

## 6. Negative variations when area can move between petals

It remains to attain the index upper bound for Theorem 2. More generally, if two chord directions are nonparallel, a perturbation of all individual pressures can be realized near the chain by adjusting directions to maintain (3) and the period: the two derivatives in those angles are linearly independent. For the planar case this same observation applies if the central area is not constrained.

On the resulting stationary family for the individual pressures,
\[
                     dP=p^T d{\cal A},
 \tag{11}
\]
by differentiating the action at its stationary data, or by the pressure and junction conditions. By (5) use the individual areas as parameters. Restrict their changes to \(E^T\dot{\cal A}=0\) along an affine \((m-r)\)-plane. The Hessian of perimeter there is the restriction of \(J^{-1}<0\) by (11), giving the lower bound.

In the remaining collinear periodic case, all directions coincide because consecutive directions cannot be opposite. For alternating groups take pressure velocities \(\lambda\) whose sums over each label vanish. These have dimension \(m-2\) and satisfy \(E^T J\lambda=0\): the matrix in (4)–(5) commutes with cyclic shifts by two at the base, so it preserves vectors whose averages over these shifts vanish. Likewise the derivative of \(\sum D_i\) vanishes on these velocities by shift invariance. Vary pressures by these velocities and keep directions fixed, rescaling the whole chain by the original sum of \(D_i\) divided by its new value to maintain the period. The rescaling is \(1+O(|\lambda|^2)\), hence the new pressures (divided by this factor) have the requested first derivatives. Embedding persists for small changes.

The group areas now agree to first order. Correct them exactly by two smooth normal bumps on exposed edges, one of each group, with parameters of second order by the implicit function theorem. The Hessian of perimeter minus the base pressure-weighted areas is unchanged by the correction since its first derivative is zero for all network variations: the edge curvature terms cancel and the three tangents balance at each vertex. Before correction that Hessian is \(\lambda^TJ\lambda<0\) on nonzero velocities by (11). After correction it equals the constrained perimeter Hessian. This proves Theorem 2.

## 7. A sharp quartic minimum for a regular planar flower

Take \(m\ge7\), all \(p_i=1\), and centers the vertices of a counterclockwise regular polygon of side one. Here \(D_i=1,\ \Delta_i=2\pi/m,\ l=\sqrt3\); each separator is straight. Each petal is the unit disk about its center cut by the two bisectors between neighboring centers. These bisectors run through the polygon center, which is farther than 1 from each vertex since \(1/(2\sin(\pi/m))>1\). Their bounding rays divide the plane into nonoverlapping wedges. Each disk meets the two bounding rays of its own wedge in two disjoint positive chords, giving the construction and embedding. The central hole is nonempty.

Fix the areas of **all** the petals and also the area of the central hole at their values in this flower. Define \(\rho\) as the infimum, over orientation-preserving rigid motions and increasing reparametrizations of corresponding oriented edges, of the maximum uniform edge distance to the regular flower. Use the fixed cyclic correspondence near that flower.

**Theorem 3.** For some \(k>0\) and all sufficiently \(C^1\)-close competitors,
\[
                         P-P_0\ge k\rho^4 .
\]
In particular the minimum is strict modulo rigid motions. There are noncongruent competitors tending to the flower with \(P-P_0=O(\rho^4)\); no smaller positive exponent works in such a lower bound.

**Proof.** Use the quantitative estimate of §5 in each actual frame, with \(\varepsilon=\sqrt{P-P_0}\). Write \(m_i\) for the actual first chord midpoint and \(u_i\) for its actual direction as in (2), and define approximate centers
\[
                    Z_i=m_i+\mathrm i u_i/2 .
\]
The second chord estimate yields \(Z_{i-1}=m_i-\mathrm i u_i/2+O(\varepsilon)\). Thus the closed polygon of \(Z_i\)'s has sides \(\mathrm i u_i+O(\varepsilon)\) and lengths \(1+O(\varepsilon)\).

The area of the central hole differs from the signed area of this polygon by a constant depending only on \(m\), up to \(O(\varepsilon)\). Here are details. Let \(L_i\) be the endpoint on the left loop, so \(L_i=m_i-\sqrt3 u_i/2+O(\varepsilon)\). Traverse the hole boundary from \(L_i\) to \(L_{i+1}\). Replacing this arc by the path through \(Z_i\) removes the signed sector contribution
\[
                     (\Delta_i-2\beta)/2+O(\varepsilon),
\]
since the left arc is traversed clockwise in this direction, on a unit circle in the approximating petal. The area error is \(O(\varepsilon)\) by the uniform edge estimate and bounded lengths: for closed curves at uniform distance \(s\) after parametrization the signed area difference is at most \(s\) times half the sum of lengths, by integration by parts in the area integral. Next replacing each path \(Z_{i-1}, L_i, Z_i\) by the straight side removes signed triangle area \(-\sqrt3/4+O(\varepsilon)\). The angles sum to \(2\pi\) by closeness to the regular directions. Thus the asserted constant is independent of the angular changes, and for the reference shape the error is zero. The prescribed central area now gives
\[
 \operatorname{area}(Z)=\operatorname{area}(Z^{\rm reg})+O(\varepsilon),
 \qquad {\cal E}(Z):=\sum |Z_i-Z_{i-1}|^2=m+O(\varepsilon).
\]

Write \(Z_j=\sum_{k=0}^{m-1}b_k\exp(2\pi\mathrm i k j/m)\). Orthogonality gives
\[
 \frac14\cot(\pi/m){\cal E}(Z)-\operatorname{area}(Z)=
 m\sum_{k=1}^{m-1}
 \sin^2(k\pi/m)\,[\cot(\pi/m)-\cot(k\pi/m)]\,|b_k|^2 .
\]
The left side vanishes for the reference polygon and so is \(O(\varepsilon)\). The weights for \(k\ge2\) are strictly positive, giving \(|b_k|=O(\sqrt\varepsilon)\) there. The side energy then gives \(|b_1|=1/(2\sin(\pi/m))+O(\varepsilon)\). After removing translation and rotation the centers are within \(O(\sqrt\varepsilon)\) of the regular polygon. This transfers to the directions by the side formula and to the entire network by the petal estimate, so \(\rho=O(\sqrt\varepsilon)\), as desired.

For sharpness, vary the \(m\) angles of the unit directions subject to \(\sum u_i=0\). This constraint has rank two. Choose a smooth motion with nonconstant angular velocities modulo common rotation. Equations (1)–(3) give embedded hinge shapes nearby with fixed petal areas and cost. Their center polygons have unit sides, and their hole areas differ from the regular value by \(O(t^2)\) at time \(t\), by the exact sector identity and the Fourier identity (all \(k\ge2\) modes are \(O(t)\)). Correct the hole area and the affected petal area by normal bumps on an inner exposed arc and the corresponding outer exposed arc, leaving all other areas fixed. The two derivatives in these bump parameters are independent, so the required parameters are \(O(t^2)\).

Each original hinge shape is stationary for perimeter minus the sum of petal areas, with no hole multiplier. The correction changes this action by \(O(t^4)\), uniformly by smoothness. Since the petal areas are restored, its perimeter excess is \(O(t^4)\). The correction does not move any separator endpoints; two directions with unequal angular velocities change their relative angle to first order. Hence \(\rho\) is bounded below by a positive multiple of \(|t|\), proving sharpness. \(\square\)

## References and scope

* S. J. Cox, M. F. Vaz and D. Weaire, [Topological changes in a two-dimensional foam cluster][CVW], *Eur. Phys. J. E* **11** (2003), 29–35, especially §2.
* M. A. Fortes, M. F. Vaz, S. J. Cox and P. I. C. Teixeira, [Instabilities in two-dimensional flower and chain clusters of bubbles][FVCT], especially the discussion of one-row clusters.
* F. Morgan, [The Space of Planar Soap Bubble Clusters][M], arXiv:1605.07423, §1.

These are results for a fixed local edge graph and the stated pressure and geometry hypotheses. No global foam optimum, physical prediction beyond the mathematical model, historical priority, external review or formal verification is claimed.

[CVW]: https://users.aber.ac.uk/sxc/WORK/epje02152.pdf
[FVCT]: https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf
[M]: https://arxiv.org/pdf/1605.07423
