# Soltan's corrected translated-boundary problem when one solid is a regular convex cone

## Abstract

We extend the corrected classification associated with Soltan's Problem 8.11 from an already-known convex quadric to a cone not assumed quadratic. Suppose a full-dimensional pointed convex cone has a compact \(C^{1,1}\) base, and another arbitrary line-free convex solid has hyperplanar intersections of its boundary with every noncoincident translate of that cone. In every \(n\ge3\), the cone must be elliptic and the other solid must be a cone or a two-sheeted elliptic hyperboloid solid from the same Lorentz family, allowing both orientations and mixed levels. In fact two distinct differentiable positive-curvature regular jets on the compact base suffice. Along their cone rays, scaled translated boundary graphs force two transverse families of exact elliptic paraboloid sections of the unknown solid. Matching their opposite-coordinate ellipsoid slices determines a single quadratic equation. Line-freeness excludes a potentially affine-in-one-coordinate degenerate case, and a flat-slice obstruction excludes truncation. Thus the other solid becomes a Lorentz quadric without having assumed the cone was elliptic; the known-Lorentz classification then applies in reverse.

## 1. Statement and scope

A line-free convex solid is a closed full-dimensional convex set containing no complete affine line. A cone here is a closed full-dimensional pointed convex cone, possibly translated to an arbitrary apex. Pointedness means its apex-translated recession cone contains no line. A compact base of a pointed cone about zero is a section by \(\ell(x)=1\), where \(\ell\) is a linear functional strictly positive on every nonzero cone vector. Such a base exists by the usual strict separation of the compact convex hull of the cone's unit directions from zero. It is a compact convex body in its \((n-1)\)-dimensional affine space.

**Theorem 1.** Let \(n\ge3\), let \(C\subset\mathbb R^n\) be a line-free convex cone with a compact base whose relative boundary is locally \(C^{1,1}\), and let \(K\subset\mathbb R^n\) be an arbitrary line-free convex solid. Suppose for every \(a\in\mathbb R^n\) such that \(K\ne a+C\), the set
\[
                            \partial K\cap(a+\partial C)
\]
is contained in an affine hyperplane. Then \(C\) is a solid elliptic cone, and \(K\) is a cone or a solid convex region bounded by one sheet of a two-sheeted elliptic hyperboloid sharing the same homogeneous Lorentz quadratic form as \(C\), with arbitrary translations and either orientation. Conversely all such pairs satisfy the condition. More generally the same conclusion holds if, instead of locally \(C^{1,1}\) boundary of the base everywhere, the base has just two distinct differentiability points with regular positive-definite second-order tangent graph jets. No other regularity of the cone or of \(K\) is used.

A **regular positive jet** of the base here means that in ordinary orthogonal coordinates on its affine space, with origin the given point, first coordinate transverse to the tangent plane, and remaining \(n-2\) coordinates \(\eta\) tangent, the boundary is locally a convex or concave Lipschitz graph differentiable at the origin, with second-order expansion of its signed height along the outward normal
\[
                           f(\eta)=-\tfrac12 B(\eta,\eta)+o(|\eta|^2),
                           \qquad B>0 .
 \tag{1}
\]
The supporting tangent plane is unique at a differentiable graph point. Thus the additional two-jet clause is an explicit pointwise assumption, weaker than requiring a \(C^2\) or \(C^{1,1}\) base.

This is a new regime of the corrected classification problem associated with Problem 8.11 of Soltan, *Classes of homothetic convex sets*, Extracta Math. 39 (2024), 135–171, actual printed p.158, DOI 10.17398/2605-5686.39.2.135, author text https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . That literal problem asks for homothetic convex quadrics; the cone/hyperboloid pair of distinct levels for the same Lorentz quadratic form gives a negative answer to homothety. The separate note [N] records it. We retain the weaker corrected quadratic classification in the above subclass. We explicitly credit source Theorem 8.9 (Goodey's already known two compact bodies) and Theorem 8.10 and Soltan 2015 Proposition 2.3 (known homothetic copies of one quadric). The single-cone homothetic-copy characterizations do not assume the initial arbitrary pair here; we do not claim their results as new.

Our independent one-known-Lorentz-quadric theorem [L] proves the exact classification if either member is already an elliptic cone or a two-sheeted hyperboloid solid, with the other member completely arbitrary. The difference in Theorem 1 is that we start with a cone **not assumed elliptic** and prove the other solid is already a Lorentz quadric by using just two regular positive jets of the cone base. We then apply [L] in the reverse direction to identify the cone. We do not assert the conclusion for wholly arbitrary nonsmooth cones without those two jets, or for two unknown arbitrary solids in general.

## 2. Obtaining two nondegenerate tangent jets of the cone

Translate the cone apex to zero by a common translation of the ambient coordinates. Choose its compact base \(D=C\cap\{\ell=1\}\), and first assume the base has locally \(C^{1,1}\) relative boundary, a hypersurface of dimension \(d=n-2\ge1\) in the base space. Its Gauss map to the unit sphere of that affine space is locally Lipschitz. At almost every base boundary point its local graph gradient is differentiable with positive semidefinite signed shape operator, and the graph has second-order Taylor expansion there (integrate the gradient expansion). The set where these jets are absent has zero surface measure and hence null Gauss image in dimension \(d\) by the local Lipschitz null-set property. The set of regular jet points where the Gauss Jacobian vanishes also has zero sphere-area image by the Lipschitz area formula applied on countably many relatively compact graph charts. The full Gauss image is the entire unit normal sphere of the base because every support function of the compact base is attained, and at a \(C^1\) boundary point the supporting normal is unique. Consequently almost every such unit normal is realized by a regular jet point of nonzero Gauss determinant, so the signed second form is positive definite, since it is nonnegative. Choose two distinct good unit normals, possible even when \(d=1\) because the unit normal circle has positive-dimensional area. They correspond to two distinct differentiable base points (unique outward normal at each). This supplies two positive jets (1). If the second hypothesis of Theorem 1 is given directly, use those two points instead.

Write \(w_1,w_2\) for the two corresponding base points as vectors in the original ambient space (hence \(\ell(w_i)=1\)); their rays are boundary rays of \(C\). At a regular positive jet of the base, its support face is a singleton: if another base point belongs to its tangent support plane, the segment to that point lies in the boundary support face, and (1) along this segment would have a nonzero tangent direction of zero quadratic height, contradicting \(B>0\). Let \(L_i\) be the tangent support hyperplane **direction** of the cone at \(w_i\), through zero. It is the span of \(w_i\) and the tangent direction space of the base boundary at \(w_i\), and it supports the entire cone since the support plane of the base is unique and the cone is generated by nonnegative multiples of base points. Because the support base face for \(w_i\) is just that point, the cone's supported face is just its ray. In particular
\[
                            w_1\notin L_2,\qquad w_2\notin L_1 .
 \tag{2}
\]
The two \(L_i\) are distinct hyperplane directions.

We need the precise second-order expansion of the cone about either \(w_i\). Work at one \(w=w_i\); let \(T\) be the tangent direction space of the base boundary at \(w\) (inside \(\ker\ell\)), with dimension \(d=n-2\). Let \(e\in\ker\ell\) be the outward unit normal within the base space, so \(T+\mathbb R e=\ker\ell\). We use a transversal \(e\) to the cone tangent plane \(L=\mathbb R w\oplus T\); it need not be the Euclidean perpendicular to \(L\). In the base, the local graph is
\[
                           w+\eta+f(\eta)e
\]
with \(\eta\in T,\ f(0)=0,\ D f(0)=0\) and (1). Multiplying base points by the positive cone parameter \(1+\sigma\), near \(1\), gives a local graph of \(\partial C\) about \(w\) over \(L\):
\[
       w+\sigma w+\eta+g(\sigma w+\eta)e,
           \qquad g(\sigma w+\eta)=(1+\sigma)f(\eta/(1+\sigma)).
 \tag{3}
\]
Indeed every point of the cone boundary near \(w\) has scale \(\ell(x)=1+\sigma>0\) and comes from the base boundary near \(w\) by this scaling. Substitution of (1) in (3) yields
\[
               g(h)=-\tfrac12 Q_L(h)+o(|h|^2)\quad(h\to0\text{ in }L),
       \qquad Q_L(\sigma w+\eta)=B(\eta,\eta).
 \tag{4}
\]
Here the factor \((1+\sigma)^{-1}\) in the quadratic term tends to one; the remainder is \(o(|h|^2)\) because the coordinates \((\sigma,\eta)\) are equivalent to a norm on \(L\) and the base remainder is \(o(|\eta|^2)\). Thus the homogeneous quadratic form \(Q_L\) is positive semidefinite of rank \(n-2\), with kernel exactly \(\mathbb R w\). Only the one-point jet is needed; no derivatives of the curvature or surrounding positive-curvature patch appear.

## 3. Two tangent-parallel families of sections of the unknown solid

We show that for each \(i=1,2\), every affine hyperplane \(H=b+L_i\) meeting \(\operatorname{int}K\) has an exact solid elliptic paraboloid section of \(K\), with axis parallel to \(w_i\) and transverse quadratic form proportional to the restriction of \(Q_{L_i}\). This is a two-tangent-plane version of the null-limit argument from [L].

Fix \(w,L,e,g,Q_L\) from (3)–(4). Translate \(C\) by \(b-Rw\) with \(R>0\) large. Since the cone is scale invariant, the portion of its translated boundary in any fixed bounded neighborhood of \(b\) has the exact graph equation
\[
                   x=b+h+\tau e,\quad h\in L,\qquad
                   \tau=R g(h/R).
 \tag{5}
\]
Indeed the corresponding point before translation divided by \(R\) equals \(w+h/R+(\tau/R)e\), in the chart (3) for bounded \(h,\tau\) and large \(R\). By (4), \(R g(h/R)\to0\) and more precisely
\[
                         R^2 g(h/R)\longrightarrow -\tfrac12 Q_L(h)
 \tag{6}
\]
uniformly for \(h\) in any compact subset of \(L\). Uniformity follows directly from the little-oh definition in (4). Thus the signed equation \(\tau-R g(h/R)=0\) of the translated reference boundary tends locally uniformly to the equation \(\tau=0\) of \(H\), with the next-order quadratic correction specified by (6).

For every \(x\in\partial K\cap H\), there exist approximating points \(x_R\) of \(\partial K\cap(b-Rw+\partial C)\) with \(x_R\to x\) along all sufficiently large \(R\) except any coincident translate. Here is the precise radial argument. Pick an inner point \(p\in H\cap\operatorname{int}K\). The gauge of \(K-p\) is continuous sublinear and positive on an open spherical neighborhood of the direction \(u=(x-p)/|x-p|\), because \(x\) is a finite radial endpoint there. The radial map \(v\mapsto p+v/\operatorname{gauge}(v)\) into the boundary is continuous on that neighborhood. Take two nearby unit directions on opposite sides of the linear hyperplane \(L\), and a short connecting angular path close to \(u\). Their radial endpoints on \(\partial K\) are on opposite sides of \(H\), with the path staying arbitrarily close to \(x\). The exact signed graph equation in (5), by its locally uniform convergence to \(\tau\), has opposite strict signs at those two endpoints for every sufficiently large \(R\). By continuity and the intermediate value theorem along the boundary path there is a common boundary point arbitrarily close to \(x\), on the actual translated graph chart. Shrink the neighborhood successively and increase the thresholds to obtain \(x_R\to x\).

Coincident translated solids do not obstruct this argument. If \(K=b-Rw+C\) for two distinct \(R\), then \(C\) would be invariant under the nonzero translation of their difference along \(w\). This implies both that vector and its negative are recession directions (iteration of the translation gives the full line through each point), contradicting line-freeness. Thus at most one \(R\) is excluded for the fixed \(b,w\). We may ignore it. This detail handles the initially possible situation that \(K\) is itself a translate of the unknown cone \(C\); we do not assume ellipticity in that case.

The relative boundary of \(K\cap H\) is exactly \(\partial K\cap H\) since the plane meets interior. It affinely spans \(H\): if that whole boundary were in some proper hyperplane of \(H\), the two complementary connected halfspaces in \(H\) would contain no boundary points, and one of them would be contained in the interior of the full-dimensional section; as \(\dim H=n-1\ge2\) such a halfspace contains lines, contradictory to line-freeness. Choose \(n\) affinely independent points \(x_1,\ldots,x_n\) of this section boundary and the approximations \(x_i(R)\) above. For large \(R\) they are independent; the assumed hyperplane containing the translated boundary intersection is therefore their affine span \(H_R\).

Write \(x_i(R)=b+h_i(R)+\tau_i(R)e\), \(h_i(R)\in L\), so \(h_i(R)\to x_i-b\), an independent list in \(L\). As their projections onto \(L\) are independent, \(H_R\) is the graph of one affine function \(\tau=\psi_R(h)\) over \(L\). Equation (5) at those points and (6) yield
\[
                        R\psi_R(h_i(R))
                             \longrightarrow -\tfrac12 Q_L(x_i-b).
\]
By affine interpolation on this moving independent list, the affine functions \(R\psi_R\) converge coefficientwise to the unique affine function \(\psi\) interpolating the displayed limiting values. For every other \(x\in\partial K\cap H\), choose \(x_R=b+h_R+\tau_Re\to x\) as before. That point lies in \(H_R\) since the entire translated intersection does. Taking the limit in \(R\tau_R=R\psi_R(h_R)\) and using (5)–(6) gives
\[
                              Q_L(x-b)+2\psi(x-b)=0.
 \tag{8}
\]
Thus the entire relative boundary of the section satisfies one equation whose quadratic part is the fixed \(Q_L\), with kernel the single ray direction \(w\).

In coordinates \((\rho,y)\) on \(L=\mathbb R w\oplus T\), this equation has the form
\[
                           B(y,y)+b'\cdot y+\gamma \rho+c'=0,
                   \qquad B>0.
 \tag{9}
\]
We must have \(\gamma\ne0\). Otherwise choose a relative interior point of the section whose \(y\) avoids the zero set of the nonzero quadratic in (9), possible because that polynomial has empty-interior zero set and the section has interior in \(L\). The complete \(\rho\)-line through it meets no point of \(\partial_H(K\cap H)\) by (8), and so lies entirely in the section by connectedness, contradicting line-freeness. Hence (9) is a genuine elliptic paraboloid graph along \(w\). Its complement in \(H\) has two connected open sides; neither meets the relative boundary of the section. One of them is inside the section by full dimension; not both since the section is line-free. Closedness and convexity force the closure of the convex one of these two sides: the other side of a strictly definite quadratic graph is nonconvex, as seen by two symmetric transverse points and their midpoint. This proves that the entire section is the solid elliptic paraboloid with the stated axis and transverse form.

In particular the recession of every such section is one of the rays \(\mathbb R_+w\) or \(\mathbb R_+(-w)\). For a plane section meeting \(K\) its recession is \(\operatorname{rec}K\cap L\): the forward inclusion and converse direct inclusion of recession directions follow from existence and addition of rays, using the elementary limiting convex-combination argument noted above. Hence the sign of the axis is the same for every offset \(b\) with direction \(L\) meeting interior. Let \(e_r\) be a fixed generator of the resulting positive recession ray along the first chosen direction \(w_1\), and \(e_s\) one along the second \(w_2\). They are linearly independent with
\[
               e_r\in L_1,\quad e_s\in L_2,\quad
               e_r\notin L_2,\quad e_s\notin L_1
 \tag{10}
\]
by (2), regardless of their signs.

## 4. Compatibility of the two transverse paraboloid foliations

Set \(W=L_1\cap L_2\), dimension \(d=n-2\). By (10),
\(\mathbb R^n=\mathbb R e_s\oplus\mathbb R e_r\oplus W\). Use linear coordinates \(x=s e_s+r e_r+y\), \(y\in W\). The planes \(s=\text{constant}\) are translates of \(L_1\), and \(r=\text{constant}\) are translates of \(L_2\). Since \(e_s,e_r\in\operatorname{rec}K\), the interiors of both scalar projection intervals are upper intervals \(I_s=(s_0,\infty)\), \(I_r=(r_0,\infty)\), with lower endpoints possibly \(-\infty\). Every interior projected value gives a plane cutting \(\operatorname{int}K\), by the elementary convex lifting argument: extend the scalar segment from a projected inner point a little past the desired interior value, lift that endpoint to \(K\), and use a strict convex combination with the inner point. No closedness of the projections is assumed.

Let \(H_1=Q_{L_1}|_W\), \(H_2=Q_{L_2}|_W\). Each is positive definite, since \(W\) avoids the respective one-dimensional kernel by (10). From Section 3, at every \(s\in I_s\) the solid section is
\[
           r\ge a(s) H_1(y)+b(s)(y)+c(s),
                   \quad y\in W,\quad a(s)>0,
 \tag{11}
\]
where \(b(s)\) is a linear functional on \(W\). Indeed modulo the kernel \(e_r\), \(W\) is the transverse complement, and the sign of the opening is positive \(r\) by our choice of recession-ray generator. At every \(r\in I_r\) the other family is
\[
           s\ge A(r) H_2(y)+B(r)(y)+C(r),
                   \quad y\in W,\quad A(r)>0 .
 \tag{12}
\]
The two transverse forms are fixed up to the positive scalar in each section; this is exactly what the limiting quadratic part \(Q_{L_i}\) of (8) established.

### 4.1 Fixed common transverse form and center

For any fixed \(s\in I_s\), take \(r\in I_r\) sufficiently large to exceed the minimum of the right side of (11) over \(y\). The set \(\{y:(s,r,y)\in K\}\) is then a positive-dimensional full ellipsoid in \(W\) with nonempty interior, from both (11) and (12). Each has a unique center, and its centered ellipsoid is determined by its positive definite quadratic form normalized by the positive squared-radius parameter. Equality of those ellipsoids implies equality of their centers and proportionality of \(H_1,H_2\). This can also be seen by comparing radial distances about the common center in every direction. It includes \(d=1\), where the two ellipsoids are intervals and their centers and lengths still determine the normalized form. Thus after an invertible linear change of \(y\) and absorption of a fixed positive constant into \(A(r)\), we may replace both \(H_i(y)\) by \(|y|^2\).

Compare any two \(s\)-values using the same sufficiently large \(r\) exceeding both minima; equality of ellipsoid centers shows the centers of all \(s\)-paraboloid transverse quadratics equal a fixed \(y_0\). For any \(r\in I_r\) take \(s\in I_s\) sufficiently large to exceed the minimum of the right side of (12), then the same center comparison applies. Thus both families have the same fixed center. Translate \(y\) to that center and rename the minimum functions; the exact inequalities are now
\[
                  r\ge a(s)|y|^2+c(s),\qquad
                  s\ge A(r)|y|^2+C(r),\qquad a(s)>0,\quad A(r)>0 .
 \tag{13}
\]
The minima \(c(s)\), \(C(r)\) are finite convex functions on their respective open intervals, by convexity of \(K\) and examining the boundary points at \(y=0\) as in [L, Section 4.1]. In particular \(c(s)\) is continuous and bounded on every compact interval of \(I_s\).

### 4.2 Scalar affine compatibility

For \(s\in I_s\), \(r\in I_r\), \(r>c(s)\), equality of the positive squared radii of the two transverse balls in (13) gives
\[
                            p(s)r-q(s)=P(r)s-T(r),
            \qquad p(s)=1/a(s)>0,\quad q(s)=c(s)/a(s),\quad
                   P(r)=1/A(r)>0,\quad T(r)=C(r)/A(r).
 \tag{14}
\]
Fix any compact nondegenerate interval \(J\subset I_s\). Choose two distinct sufficiently large \(r_1,r_2\in I_r\), larger than \(\sup_{s\in J}c(s)\). Subtraction in (14) makes \(p(s)\) affine on \(J\); substitution makes \(q(s)\) affine there. Applying on all such intervals and using equality on overlaps proves
\[
                           p(s)=\alpha s+\beta,\qquad
                           q(s)=\gamma s+\delta\quad(s\in I_s),
 \tag{15}
\]
with fixed real coefficients. Since \(s\) runs upwards indefinitely and \(p(s)>0\), \(\alpha\ge0\). By (13) the solid for all \(s\in I_s\) is exactly
\[
                          (\alpha s+\beta)r
                              \ge |y|^2+\gamma s+\delta,\qquad
                              \alpha s+\beta>0.
 \tag{16}
\]

### 4.3 The zero-slope case is impossible by line-freeness

We cannot use a predetermined Lorentz recession cone to fix \(\alpha\): the cone \(C\) is still unknown ellipticity. Instead show \(\alpha\ne0\) directly.

Suppose \(\alpha=0\), so \(p(s)=\beta>0\). For any sufficiently large fixed \(r\in I_r\), and then sufficiently large \(s\in I_s\) with \(s>C(r)\), the transverse ball from the \(r\)-section is positive radius (13), so the ball from the \(s\)-section is also positive and (14) applies. In fact this holds for all sufficiently large \(s\) for each such fixed \(r\) (and similarly any \(r\in I_r\)). Inserting (15) into (14) gives equality of two affine functions of \(s\) on that tail:
\[
                        \beta r-\gamma s-\delta=P(r)s-T(r).
\]
Hence
\[
                              P(r)=-\gamma>0,\qquad T(r)=\delta-\beta r.
\]
In particular \(\gamma<0\).

At every \(s>s_0\) equation (16) is now precisely
\[
                              r\ge (|y|^2+\gamma s+\delta)/\beta.
 \tag{17}
\]
There are no points with \(s<s_0\), and \(K\) is the closure of its region at \(s>s_0\): if a point with \(s=s_0\) exists, approximate it by convex combinations with a fixed interior point whose \(s>s_0\); conversely closedness includes all limits from the interior projected interval. If \(s_0\) were finite, (17) has no singularity at \(s_0\) and the closure would include the same inequality there. For large fixed \(r\) the exact opposite slice would therefore be
\[
                          s\ge
              \max\left\{s_0,\ (|y|^2+\delta-\beta r)/(-\gamma)\right\}.
\]
For sufficiently large \(r\), at \(y=0\) the second expression is strictly less than \(s_0\), and the lower graph is flat on an open ball of \(y\)-values, contradicting the genuine elliptic paraboloid required by (13) on that interior projected \(r\)-level. That level indeed cuts interior (take \(s>s_0\) larger than the second expression at \(y=0\) so both inequalities are strict). Thus \(s_0=-\infty\).

But then (17) is the full epigraph over all \(s,y\), and it contains complete affine lines. For example with \(y=0\) and \(s\in\mathbb R\), the graph \(r=(\gamma s+\delta)/\beta\) is one such line. This contradicts line-freeness. Therefore \(\alpha>0\).

### 4.4 Positive slope gives exactly the Lorentz family

Make the affine coordinate change
\[
          S=\alpha s+\beta,\qquad
          R=r-\gamma/\alpha,\qquad
          c=\delta-\gamma\beta/\alpha .
\]
Because \(\alpha>0\), the interior projection onto \(S\) is \((S_0,\infty)\), where \(S_0=\alpha s_0+\beta\ge0\) by positivity of \(p(s)\) (and \(s_0\) must be finite). Equation (16) is now
\[
                           R\ge (|y|^2+c)/S,\qquad S>S_0 .
 \tag{18}
\]
As before the entire solid is the closure of this region, by approximating any projected endpoint point with convex combinations with an interior point. By convexity its lower graph along \(y=0\), \(c/S\), is convex on \((S_0,\infty)\), hence \(c\ge0\) (if negative its second derivative is strictly negative).

If \(S_0>0\), the closure is simply (18) with \(S\ge S_0\), since no denominator degenerates there. At any sufficiently large fixed \(R\), with \(R S_0>c\), the opposite slice would be
\[
                      S\ge \max\{S_0,(|y|^2+c)/R\}.
\]
It meets the interior as just explained, and its lower graph is flat on the nonempty open transverse ball \(|y|^2<R S_0-c\). This is incompatible with the elliptic paraboloid section required by (13) on every interior \(r\) level (the affine change of \(r\) is a mere translation, and \(s\mapsto S\) has positive scale). Therefore \(S_0=0\).

If \(c>0\), the closure of (18) with \(S>0\) has no finite point at \(S=0\), because \(R\ge c/S\); it is exactly \(S>0,R>0,SR\ge |y|^2+c\). If \(c=0\), its finite points at \(S=0\) are precisely \((0,R,0)\) with \(R\ge0\), by taking limits of \(R\ge |y|^2/S\ge0\) and conversely using \(y=0,S\downarrow0\). Thus the closure is \(S\ge0,R\ge0,SR\ge |y|^2\). In coordinates \(t'=(S+R)/2,\ z'_1=(R-S)/2,\ z'=(z'_1,y)\) these sets are precisely
\[
                           t'\ge\sqrt{|z'|^2+c}
\]
with \(c>0\) (hyperboloid solid) or \(c=0\) (Lorentz cone). All coordinate changes were invertible common affine changes. Consequently \(K\) itself is now a known line-free Lorentz quadric solid, without having assumed that about the original cone \(C\).

## 5. Applying the one-known-Lorentz theorem in reverse

The translated-boundary hypothesis is symmetric in the two solids: translating \(\partial K\cap(a+\partial C)\) by \(-a\) gives \(\partial C\cap(-a+\partial K)\), and the coincident cases correspond exactly. Thus with \(K\) just proved a Lorentz quadric, the fully nonsmooth one-known-Lorentz classification [L] applies with \(K\) as the reference and \(C\) as the other arbitrary line-free solid. In common affine coordinates both must be cone or hyperboloid solids with the same Lorentz quadratic part, allowing translations, either orientation and different levels including zero.

The original \(C\) is a cone. It has nontrivial boundary rays from its apex; for example every nonzero boundary point of its compact base generates one. It therefore cannot be a positive-level hyperboloid solid, whose boundary is strictly convex. In particular [L] now forces \(C\) to be an elliptic cone (zero level), and identifies \(K\) as a cone or a hyperboloid solid with the same homogeneous Lorentz quadratic form as asserted. The converse follows from [L] or directly by subtracting the common homogeneous Lorentz boundary equations with different constants and translations; nonzero translation gives an affine hyperplane by nondegeneracy, aligned different levels give no intersection, aligned opposite cones meet only at the apex, and aligned equal same-orientation solids are the expressly excluded coincident case. This completes Theorem 1.

If the initially unknown cone happened to be already a translate of \(K\), the argument remains valid: the only coincident translates in the asymptotic construction were excluded at most at one scale for each chosen ray, as shown in Section 3. Thus there is no circular assumption of nonhomothety or known ellipticity.

## 6. Scope and references

The proof uses two positive regular jets of a compact base, available for a \(C^{1,1}\) base by area formula. It does not assert that an arbitrary nonsmooth pointed cone (for example a polyhedral cone with no such jets) automatically has those points; that case is outside this extension. The same common quadratic form conclusion holds without regularity of the other solid, including dimension three. The argument genuinely rules out nonelliptic cones with the stated regularity, rather than merely classifying possible partners of an already-known elliptic cone.

[L] B. Stone, *The corrected translated-boundary classification when one solid is an elliptic cone or hyperboloid*, January 2, 2027, companion manuscript, exact all-dimensional one-known-Lorentz classification. Immutable parent: https://github.com/blakestone-x/math/blob/889032320978055e8417748fe0782c9867e88218/Geometry/Soltan-Problem811-OneLorentzQuadric-ExactCorrectedClassification-ArbitraryLineFreeSolids-AllDimensions-NullSectionAsymptotics-20270102/proof.md . Our Section 5 uses its result; Sections 2–4 independently identify the other solid as a Lorentz quadric by two tangent-direction families.

[N] B. Stone, *A negative answer to Soltan's Problem 8.11 as stated*, January 2, 2027, https://github.com/blakestone-x/math/blob/60ad84f13be5e1116e1d5d5da49ad8928c59f2a2/Geometry/Soltan-Problem811-LiteralNegativeAnswer-LorentzConeHyperboloidSameQuadraticPart-20270102/proof.md . The cone/hyperboloid level-pair counterexample to the homothety conjunction is already established there.

[S] V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, actual Problem 8.11, pp.157–158. https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf .

[S2] V. Soltan, *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22 (2015), 145–159; single-body homothetic-copy theorem and Proposition 2.3. https://journalofconvexanalysis.com/articles/jca22008/jca22008.pdf .

The standard ingredients of this extension are the locally Lipschitz Gauss map area formula on the compact base, differentiability of its gradient at selected points, elementary conic perspective graph expansion, recession and radial approximation, and affine interpolation. The two-family scalar compatibility and line-free zero-slope exclusion above are the substantive classification steps beyond the previously known elliptic-cone hypothesis.

## Verification and source screen

Four independent mathematical cold readings (root, prior, discovery, and comb) reconstructed the proof without identifying a gap. Focused current source searches and dual normalized full-corpus screening of WRS (14,045 entries) and AIRR (5,391 entries) on January 2, 2027 returned no exact match for this scope. The cited Soltan 2015 single-body theorem does not establish the arbitrary second-solid statement here. These are internal checks and scoped literature screening, not external peer review or an exhaustive priority certification.
