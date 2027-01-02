# Soltan's translated-boundary problem when one solid is a paraboloid: arbitrary convex boundaries in every dimension

## Abstract

We solve Soltan's 2024 Problem 8.11 for every line-free convex-solid pair in \(\mathbb R^n\), \(n\ge3\), when one member is known to be a solid elliptic paraboloid. The other member may be unbounded, nonsmooth, and not strictly convex. After an affine normalization, the translated paraboloid boundary is \(t=|z|^2+\ell(z)\), where \(\ell\) ranges over every affine function. Hyperplanarity of its intersections with a finite upper or lower boundary graph \(t=f(z)\) says that every affine level of \(F=f-|z|^2\) lies in a sphere or hyperplane. We prove a local Lipschitz rigidity theorem for this condition using spherical interpolation at differentiable points, connected signs on the two sides, antipodal sums, and mollification. Both finite boundary graphs are then quadratic isotropic graphs on the interior vertical projection. Exact comparison of their intersection planes rules out having both an upper and a lower finite graph; a side-wall argument rules out any truncation of the projection. The other solid is therefore a homothetic elliptic paraboloid, with possibly opposite opening. This handles dimension three and arbitrary boundary regularity in this single-paraboloid regime, without assuming homothety in advance.

## 1. Statement and antecedents

**Theorem 1.** Let \(n\ge3\), let \(K\subset\mathbb R^n\) be an arbitrary closed full-dimensional line-free convex solid, and let \(P\) be a solid elliptic paraboloid. Suppose that for every \(a\in\mathbb R^n\) with \(K\ne a+P\), the set
\[
                    \partial K\cap(a+\partial P)
\]
is contained in an affine hyperplane. Then \(K\) is a homothetic copy of \(P\), with a nonzero homothety factor of either sign. Conversely every such homothetic copy has the stated hyperplanarity property.

Line-free means that no complete affine line lies in the solid. A solid elliptic paraboloid is the closed convex region on the convex side of a genuine elliptic paraboloid graph, including the downward-opening version. We assume neither smoothness nor strict convexity of \(K\).

**Source.** This is a special case of the literal Problem 8.11 of V. Soltan, *Classes of homothetic convex sets*, Extracta Math. 39 (2024), 135–171, printed p.158, DOI 10.17398/2605-5686.39.2.135; actual author text https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . The problem asks whether the two solids must be homothetic convex quadrics if all intersections of their translated boundaries are hyperplanar. Source Theorem 8.9 gives Goodey's answer for two compact convex bodies; Theorem 8.10 addresses a single known homothetic pair (including unbounded solids). Neither directly gives Theorem 1, for which one solid is already a quadric but the other need not be homothetic or quadratic. Our preceding separate manuscripts handle both solids \(C^2\), then locally \(C^{1,1}\), in dimensions at least four. The present argument is independent of those regularity results and includes \(n=3\) in this subclass. We make no general pair claim.

The hyperplanarity condition and line-freeness are invariant under a common invertible affine map. Indeed such a map carries translates to translates by its linear part, affine hyperplanes to affine hyperplanes, and affine lines to affine lines. Homothetic-copy relations are also preserved by common affine changes. Thus throughout the proof normalize the known paraboloid to
\[
                 P=\{(z,t)\in\mathbb R^{m}\times\mathbb R:
                                      t\ge |z|^2\},\qquad m=n-1\ge2 .
 \tag{1}
\]
Every translate of its boundary is the graph
\[
                            t=|z|^2+\ell(z)
 \tag{2}
\]
for an arbitrary affine function \(\ell:\mathbb R^m\to\mathbb R\). In fact translating by \((a,b)\) yields \(|z-a|^2+b=|z|^2-2a\cdot z+|a|^2+b\), whose affine coefficients can be chosen arbitrarily. If \(K\) is already any translate of \(P\) the conclusion is trivial; hence in the necessity proof assume it is not a translate of \(P\). Then every affine \(\ell\) in (2) satisfies the hyperplanarity hypothesis.

## 2. Local rigidity of spherical affine levels

The following lemma isolates the main geometric step. "Sphere or hyperplane" refers to containment of a set, not equality. An empty affine level causes no issue, and a zero-radius sphere (a singleton) may be allowed without changing anything.

**Lemma 2.** Let \(\Omega\subset\mathbb R^m\), \(m\ge2\), be a nonempty open convex set and \(F:\Omega\to\mathbb R\) locally Lipschitz. Suppose that for every affine \(\ell:\mathbb R^m\to\mathbb R\), the set
\[
                        \{z\in\Omega:F(z)=\ell(z)\}
 \tag{3}
\]
is contained in a Euclidean sphere or in an affine hyperplane. Then for real \(a,c\) and \(b\in\mathbb R^m\),
\[
                            F(z)=a|z|^2+b\cdot z+c
                            \quad(z\in\Omega).
 \tag{4}
\]

### 2.1 Spherical interpolation

Fix a center \(p\in\Omega\) and a radius \(r>0\) with the closed ball \(\overline B(p,r)\) contained in \(\Omega\). For almost every such \(r\), the sphere \(\Sigma=S(p,r)\) has surface-almost every point a differentiability point of \(F\). Indeed \(F\) is differentiable almost everywhere in \(\Omega\) by local Lipschitz continuity and Rademacher's theorem (use a countable local cover); polar-coordinate Fubini about \(p\) gives the assertion for almost every radius. Fix such a radius, and let \(G\) be the full-area dense set of differentiability points on \(\Sigma\). Any proper affine subspace has intersection with this sphere of surface measure zero, so any two distinct good points can be supplemented by good points to an affinely independent list of \(m+1\) points, and such lists exist.

For each affinely independent list \(z_0,\ldots,z_m\in G\), let \(\ell\) be the unique affine interpolation of the values \(F(z_i)\). There are two alternatives.

**Alternative A:** there exists such a list for which, at some \(z_i\), \(\nabla F(z_i)\ne\nabla\ell\). Then the function \(g=F-\ell\) vanishes at all \(m+1\) selected points. By (3) its entire zero set is contained in a sphere or a hyperplane. The selected points cannot lie in any affine hyperplane, and they determine their unique Euclidean sphere, namely \(\Sigma\). (The equation of a sphere is \(|z|^2=L(z)\) for an affine \(L\); its coefficients are uniquely determined by \(m+1\) affinely independent points.) Thus
\[
                           \{g=0\}\subset\Sigma .
 \tag{5}
\]
It follows that \(g\) is nowhere zero on each of the two open sets \(B(p,r)\) and \(\Omega\setminus\overline B(p,r)\). Both sets are connected. The first is a ball; for the second, since the closed ball is a compact subset of \(\Omega\), a slightly larger closed ball \(\overline B(p,r+\delta)\) is still in \(\Omega\). Each point of \(\Omega\setminus\overline B(p,r)\) connects along its radial direction to the sphere of radius \(r+\delta/2\), staying in the exterior of the smaller ball and in \(\Omega\) by convexity (if the initial radius is smaller, use the radial segment in the larger ball). That sphere is path connected since \(m\ge2\). This proves exterior connectivity.

Therefore \(g\) has one constant sign on the inner ball and one constant sign on the exterior. At the chosen differentiability point \(z_i\), \(g(z_i)=0\) but \(\nabla g(z_i)\ne0\), so both positive and negative values occur arbitrarily near \(z_i\), by the differentiability expansion along a direction with nonzero directional derivative and its negative. These values may be taken off the sphere: any nonzero value persists in an open neighborhood by continuity, and the sphere has empty interior. The two signs must therefore occur in different connected regions from the previous paragraph. The signs are opposite on these two regions. Taking limits radially from inside and outside at every point of \(\Sigma\), continuity implies \(g=0\) at all such points. Hence \(F|_\Sigma=\ell|_\Sigma\).

**Alternative B:** for every affinely independent list of good points, the interpolant has \(\nabla\ell=\nabla F(z_i)\) at each of its points. Fix one good point \(z_0\). For any other \(z\in G\) with \(z\ne z_0\), extend \(z_0,z\) to such a list as above. Its interpolant is necessarily the one fixed tangent affine function \(F(z_0)+\nabla F(z_0)\cdot(\,\cdot-z_0)\), since it has this gradient and this value at \(z_0\). Thus \(F\) equals that affine function at every \(z\in G\). Density and continuity give the same equality at every point of \(\Sigma\).

These alternatives are exhaustive. Hence for each fixed center \(p\) and for almost every small radius whose closed ball is in \(\Omega\), the restriction \(F|_{S(p,r)}\) is the restriction of some affine function. The result extends to every such radius by continuity: if \(r_j\to r>0\) are good radii, interpolate on \(m+1\) fixed affinely independent spherical directions of \(S^{m-1}\). The interpolating affine coefficients on \(S(p,r_j)\) depend continuously on \(r_j\) and the selected values of \(F\), by inversion of the nondegenerate interpolation matrices (their limit is nondegenerate since \(r>0\)). Consequently they converge to the corresponding coefficients at \(r\), and taking limits in the pointwise equality on every direction gives the claimed affine restriction at \(r\). The allowable positive radii form an interval and the good set has full measure therein, so every \(r\) is a limit of good ones.

We have proved
\[
      \text{for every closed ball in }\Omega,\quad
       F|_{\partial B(p,r)}\text{ is the restriction of an affine function}.
 \tag{6}
\]
In particular for every such center and radius,
\[
          F(p+r\theta)+F(p-r\theta)\ \text{is independent of }\
                   \theta\in S^{m-1}.
 \tag{7}
\]
This is the antipodal-sum condition, including the case where all chosen interpolating points happened to be tangent in Alternative B.

### 2.2 Mollification and quadratic rigidity

For \(\epsilon>0\), let \(\Omega_\epsilon=\{z\in\Omega:\operatorname{dist}(z,\mathbb R^m\setminus\Omega)>\epsilon\}\); if \(\Omega=\mathbb R^m\), take the whole space. It is open and convex (it is the set of centers of balls of a slightly larger radius contained in the convex domain, or use the distance-to-complement ball characterization); whenever nonempty it is connected. Let \(F_\epsilon\) be a smooth mollification with an approximate identity supported in the radius-\(\epsilon\) ball, defined on \(\Omega_\epsilon\).

For each center \(p\in\Omega_\epsilon\) and sufficiently small \(r>0\), every shifted closed ball \(\overline B(p-w,r)\), \(|w|\le\epsilon\), is contained in \(\Omega\). Apply (7) to \(p-w,r\), and integrate with the mollifier. It follows that
\[
             F_\epsilon(p+r\theta)+F_\epsilon(p-r\theta)
                \text{ is independent of }\theta .
\]
Taylor expand at \(p\) and let \(r\downarrow0\) after subtracting \(2F_\epsilon(p)\) and dividing by \(r^2\). We get \(\theta^t D^2F_\epsilon(p)\theta\) independent of the unit vector \(\theta\), hence
\[
                             D^2F_\epsilon(p)=\beta_\epsilon(p) I.
\]
Since \(F_\epsilon\) is smooth and \(m\ge2\), the scalar \(\beta_\epsilon\) is constant on \(\Omega_\epsilon\). Indeed for each coordinate \(j\), select \(i\ne j\); then \(\partial_j\beta_\epsilon=\partial_j\partial_{ii} F_\epsilon=\partial_i\partial_{ij} F_\epsilon=0\), using the zero off-diagonal second derivatives. Integration on the connected convex domain gives
\[
                    F_\epsilon(z)=a_\epsilon |z|^2+
                                  b_\epsilon\cdot z+c_\epsilon .
\]
Finally these coefficients converge as \(\epsilon\downarrow0\). To see this explicitly select a small ball compactly contained in \(\Omega\); for all small \(\epsilon\) it is contained in \(\Omega_\epsilon\). The \(m+2\) functions \(1,z_1,\ldots,z_m,|z|^2\) are linearly independent on that ball, so there are \(m+2\) evaluation points for which their value matrix is invertible (otherwise the span of all evaluation rows would be proper and a nontrivial polynomial combination would vanish on the ball). Uniform local convergence of mollifications gives convergence of the coefficient vector by inverting this fixed matrix at the selected points. For each \(z\in\Omega\), eventually \(z\in\Omega_\epsilon\), so taking the pointwise limit proves (4). \(\square\)

## 3. The finite boundary graphs of a line-free solid

Write \(e\) for the vertical unit vector in (1), and \(\pi(z,t)=z\). Let
\[
           D_0=\pi(K),\qquad \Omega=\operatorname{int}D_0 .
\]
The projection \(D_0\) is a convex set with nonempty interior but is **not assumed closed**. For every \(z\in\Omega\) its vertical fiber is a nonempty closed interval or ray (possibly a single point in an arbitrary projection, but here it has nonempty relative interior). In fact there is a point of \(\operatorname{int}K\) projecting to that \(z\): choose an interior point \(p\) of \(K\); unless \(z=\pi(p)\), extend the segment from \(\pi(p)\) through \(z\) past \(z\) by a small distance still in \(\Omega\), and lift its endpoint to a point of \(K\). The convex combination with \(p\), at a coefficient strictly between zero and one, projects to \(z\) and is interior since \(p\) has a small ball in \(K\). This proves the claim and in particular a positive fiber gap whenever both endpoints are finite.

Let \(R=\operatorname{rec}K\). Recall that if a ray parallel to a vector \(v\) belongs to any fiber of a closed convex set, then \(v\in R\): a ray from \(x_0\in K\) gives the ray from any \(x\in K\) by the limit of convex combinations \((1-s/t)x+(s/t)(x_0+t v)\) for \(t\to\infty\). Conversely a recession ray adds to every point. Thus:
- if \(-e\notin R\), every nonempty vertical fiber has a finite lower endpoint \(f_-(z)\);
- if \(e\notin R\), every nonempty vertical fiber has a finite upper endpoint \(f_+(z)\);
- if \(e\in R\), there is no upper finite endpoint and all fibers are upward rays (or entire lines if also \(-e\in R\));
- similarly for \(-e\in R\).
Line-freeness excludes both directions belonging to \(R\), so at least one endpoint graph is finite throughout \(\Omega\). The lower finite endpoint is convex as a function on \(\Omega\) by convexity of \(K\), and the upper finite endpoint is concave. A finite convex or concave function on an open convex domain is locally Lipschitz. The entire graph of each such function on \(\Omega\) belongs to \(\partial K\), since at a finite vertical endpoint the point cannot be interior.

For any one of these graphs \(f\), set \(F(z)=f(z)-|z|^2\). For each affine \(\ell\), the projected zero set \(\{F=\ell\}\subset\Omega\) corresponds to graph points of \(\partial K\cap\{t=|z|^2+\ell(z)\}\). By (2) and the hypothesis these graph points lie in some affine hyperplane of \(\mathbb R^{m+1}\). Write its equation as \(\gamma\cdot z+\beta t=\delta\), with \((\gamma,\beta)\ne0\). If \(\beta=0\), projection is a hyperplane in \(\mathbb R^m\). If \(\beta\ne0\), substituting the known paraboloid graph gives a relation \(|z|^2=L(z)\) for an affine \(L\); its solution is a sphere (possibly empty or a point). Hence \(F\) satisfies Lemma 2.

We conclude that every finite endpoint graph on \(\Omega\) has the exact form
\[
                        f(z)=a|z|^2+b\cdot z+c
 \tag{8}
\]
with real coefficients. The scalar \(a\) is nonnegative for the lower convex graph, nonpositive for the upper concave graph, since \(\Omega\) is open and the Hessian is \(2a I\).

We next determine how such a graph intersects a translated paraboloid **when the projected intersection is regular at some point**. This elementary observation controls both the two-graph and side-wall cases.

**Lemma 3 (unique intersection plane).** Suppose (8) holds on \(\Omega\), and let \(g(z)=|z|^2+\ell(z)\), where an intersection \(z_*\in\Omega\) satisfies \(f(z_*)=g(z_*)\) and \(\nabla(f-g)(z_*)\ne0\). Then the local points \((z,f(z))=(z,g(z))\) of intersection near \(z_*\) affinely span an \(m\)-dimensional hyperplane \(H(f,\ell)\) in \(\mathbb R^{m+1}\), which is therefore the only affine hyperplane containing that local intersection. Explicitly:
- for \(a\ne1\),
\[
                       H(f,\ell):\
                t=\frac{a\ell(z)-b\cdot z-c}{a-1};
 \tag{9}
\]
- for \(a=1\), the hyperplane is vertical:
\[
                       H(f,\ell):\ b\cdot z+c=\ell(z).
 \tag{10}
\]

Proof. In the first case the projected intersection equation \((a-1)|z|^2+b\cdot z+c-\ell(z)=0\) is a round sphere equation. At a noncritical solution it has positive radius, and its portion near \(z_*\) is open relative to that sphere. An open patch of a positive-radius sphere in \(\mathbb R^m\) spans the whole \(\mathbb R^m\) affinely for \(m\ge2\), since a hyperplane meets a sphere in a set with empty relative interior (for example the restriction of a nonconstant affine function to a sphere cannot vanish on an open patch). On the intersection, substituting its sphere equation into \(t=g(z)\) gives (9). The graph over a set affinely spanning \(\mathbb R^m\) of this affine function spans the entire hyperplane, proving uniqueness. In the second case the projection is a genuine affine hyperplane of \(\mathbb R^m\), since the affine \(f-g\) has nonzero gradient at the intersection. Near \(z_*\) its graph under \(g\) is a piece of a strictly quadratic function on that \((m-1)\)-dimensional plane, which has positive dimension. It affinely spans the corresponding vertical \(m\)-plane: projection has full dimension \(m-1\) there, and if the graph were contained in a smaller affine subspace then it would be an affine graph on an open subset of its projected plane, contrary to strict quadratic dependence along every nonzero projected direction. This gives (10) and completes the proof. \(\square\)

## 4. Two finite graphs cannot both occur

Suppose both lower and upper endpoint graphs are finite on \(\Omega\). Write
\[
       f_i(z)=a_i|z|^2+b_i\cdot z+c_i,\quad
        i\in\{-,+\},\qquad a_-\ge0,\ a_+\le0 .
\]
Their gap is strict, \(f_-(z)<f_+(z)\) for every \(z\in\Omega\), by the nonempty interior fiber property proved above.

Choose two distinct points \(z_-,z_+\in\Omega\) and impose on an affine function \(\ell\) the two independent scalar conditions
\[
                 \ell(z_i)=f_i(z_i)-|z_i|^2,\qquad i=-,+.
 \tag{11}
\]
They are solvable (evaluation at two distinct points is surjective on affine functions), and the affine space of solutions has dimension \(m-1\ge1\). For each of the two chosen points the failure of transversality \(\nabla(f_i-g)(z_i)=0\) prescribes the full linear part of \(\ell\), and its value at \(z_i\) is already fixed. Hence it excludes at most one affine function per point from this solution space. We can choose \(\ell\) so that both intersections are transverse. Lemma 3 then yields two local intersection pieces of the given translated boundary with \(\partial K\), each spanning its stated hyperplane.

We can also choose \(\ell\) to make these two hyperplanes different:
- If \(a_-=1\), the lower intersection spans a vertical plane (10) and the upper one a nonvertical plane (9), since \(a_+\le0\ne1\). Thus they are automatically different. (The upper coefficient cannot be 1.)
- If \(a_-\ne1\) and \(a_+\ne1\), both planes are graphs (9). If \(a_-\ne a_+\), equality of their affine graph functions specifies at most one \(\ell\): the coefficient of \(\ell\) in the difference is
\[
                    \frac{a_-}{a_--1}-\frac{a_+}{a_+-1}\ne0 ,
\]
since the function \(a\mapsto a/(a-1)\) is injective on its domain (cross multiplication gives equality only for equal \(a\)). At most one additional affine function must be excluded.
- If \(a_-=a_+\), their convexity and concavity signs force both equal to zero. In that case the two plane graphs (9) are just \(t=f_-(z)\) and \(t=f_+(z)\), respectively; they are distinct because of the positive fiber gap.

As the solution set of (11) has positive dimension, finitely many exclusions leave some admissible \(\ell\). For that translate, any affine hyperplane containing the entire \(\partial K\) intersection must contain each local piece and hence equal each of two different hyperplanes. This is impossible. Therefore there cannot be both finite graphs. Exactly one of \(e,-e\) is in \(R\), and \(K\) has one finite endpoint graph on \(\Omega\) and vertical-ray fibers.

## 5. A proper truncated projection is impossible

Take first the case \(e\in R\), so the finite endpoint is the convex lower graph
\[
                         f(z)=a|z|^2+b\cdot z+c,\qquad a\ge0.
\]
Put \(D=\overline\Omega=\overline{\pi(K)}\), the latter equality holding since a convex set with nonempty interior is the closure of its interior after closure. Here is the precise description of \(K\), including the possibly missing projection boundary:
\[
                     K=\{(z,t):z\in D,\ t\ge f(z)\}.
 \tag{12}
\]
For every \(z\in D\), take \(z_j\in\Omega\) tending to \(z\); by continuity of the polynomial graph and closedness, \((z,f(z))\in K\). Then \(e\in R\) gives all heights \(t\ge f(z)\). Conversely if \((z,t)\in K\), then \(z\in D\). Convexly combine this point with a fixed interior point of \(K\) with coefficients tending to one on \((z,t)\). The intermediate points lie in \(\operatorname{int} K\), with projection in \(\Omega\), and their heights are at least \(f\) of their projections. Passing to the limit yields \(t\ge f(z)\). This proves (12) without assuming \(\pi(K)\) closed in advance. In particular it proves closedness in this case. For any \(z_b\in\partial D\), all points of \(K\) above \(z_b\) are boundary points (the projection of an interior point is interior in the projection, which by (12) is \(D\)).

Suppose \(D\ne\mathbb R^m\). A nonempty proper closed convex subset of full dimension has a boundary point \(z_b\). Choose a real number \(t_b>f(z_b)\), and a point \(z_i\in\Omega\), necessarily distinct from \(z_b\). Select \(\ell\) to satisfy
\[
            \ell(z_b)=t_b-|z_b|^2,\qquad
            \ell(z_i)=f(z_i)-|z_i|^2,
 \tag{13}
\]
and such that the intersection at \(z_i\) is transverse. As in Section 4 these two distinct point constraints give an affine space of dimension \(m-1\ge1\), and failure of transversality excludes at most one function; thus this is possible. In the translated paraboloid graph \(g(z)=|z|^2+\ell(z)\), the local intersection with the lower graph at \(z_i\) spans the unique affine plane \(H(f,\ell)\) of Lemma 3. The additional side-wall point \((z_b,t_b)=(z_b,g(z_b))\) is also in the intersection with \(\partial K\) by (12) and \(z_b\in\partial D\).

It is not in \(H(f,\ell)\). If \(a=1\), (10) evaluated at \(z_b\) is equivalent to \(f(z_b)=g(z_b)\), which is false. If \(a\ne1\), the difference between \(g(z_b)\) and the height prescribed by (9) is
\[
             g(z_b)-\frac{a\ell(z_b)-b\cdot z_b-c}{a-1}
                      =\frac{f(z_b)-g(z_b)}{a-1}\ne0.
\]
Thus the complete intersection cannot be contained in any hyperplane, contradiction. We have \(D=\mathbb R^m\). By (12), \(K\) is the full epigraph of \(f\); if \(a=0\), it contains entire affine lines in its boundary graph, contrary to line-freeness. Hence \(a>0\).

If \(-e\in R\) instead, the upper finite graph has \(a\le0\) and the same proof with inequalities reversed gives
\[
                    K=\{(z,t):z\in D,\ t\le f(z)\}.
\]
The equality uses closure of the polynomial graph and \(-e\in R\) just as before. If \(D\) is proper, choose a side point at \(z_b\in\partial D\) with \(t_b<f(z_b)\), choose a transverse interior intersection by (13), and again obtain the same nonzero difference from (9) (or the vertical plane argument). Therefore \(D=\mathbb R^m\), and line-freeness forces \(a<0\).

We have proved that \(K\) is either the epigraph of (8) with \(a>0\) or the hypograph of (8) with \(a<0\), over the entire \(\mathbb R^m\). Both are homothetic copies of \(P\): the dilate \(\lambda P\) with \(\lambda=1/a\) has boundary \(t=a|z|^2\), opening upward for \(\lambda>0\) and downward for \(\lambda<0\). A horizontal translation \(z\mapsto z-h\) with \(h=-b/(2a)\), followed by a vertical translation chosen to adjust the constant, gives precisely \(f(z)=a|z|^2+b\cdot z+c\). This proves necessity.

## 6. Converse and scope

Conversely, given a homothetic copy \(K\) of \(P\), write its boundary in the normalized coordinates as \(t=a|z|^2+b\cdot z+c\), \(a\ne0\), with the appropriate convex side. A translate of \(P\) has boundary \(t=|z|^2+\ell(z)\). If \(a\ne1\), every boundary intersection point satisfies both equations and thus lies in the affine plane (9). If \(a=1\) and the affine functions \(b\cdot z+c\) and \(\ell(z)\) differ, their equality defines an affine hyperplane in the \(z\) variables, or the empty set if the difference is a nonzero constant, so intersection lies in (10) or is empty. In the remaining case the two boundary functions coincide, and both solids open upward because \(a=1>0\); then \(K\) equals that translated \(P\), which is expressly excluded. Thus every noncoincident translated intersection is hyperplanar, as claimed.

This theorem is a complete answer for one elliptic paraboloid and arbitrary line-free other solid, in every \(n\ge3\). It does not assume the other solid initially has any regularity, nor that their projection domains are closed or equal, nor that their axes are already aligned. It does not resolve the general case of two arbitrary solids, or the case of a known nonparaboloid quadric paired with an arbitrary solid. Those distinctions matter because the arbitrary affine \(\ell\) parameterization (2) is a specific feature of the translated elliptic paraboloid graph.

## References

[S] V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, DOI 10.17398/2605-5686.39.2.135, actual Problem 8.11 and preceding Theorems 8.9 and 8.10, pp.157–158. https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf .

[S2] V. Soltan, *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22 (2015), 145–159. This is the prior single-body/homothetic-copy theorem, not an assumption on the initially arbitrary pair. https://journalofconvexanalysis.com/articles/jca22008/jca22008.pdf .

The local spherical interpolation lemma and the exclusion of both finite graphs and projected side walls above constitute the proof mechanism. The standard ingredients are local Lipschitz continuity of finite convex functions on open domains, Rademacher differentiation and polar Fubini, mollification, elementary convex recession geometry, and affine interpolation on Euclidean spheres.

## Verification and prior scope receipt

Independent cold mathematical reconstruction: director/root, prior, combinatorics and discovery all returned HARD on the exact 26,764-byte mathematical text. The checks covered both alternatives in spherical interpolation, connected signs and mollification, convex-recession finite-fiber representation without assuming closed projection, the unique plane from a transverse quadratic intersection, both finite graph exclusion, side wall contradiction, and signed homothety/converse. Current exact source screening distinguishes the actual Soltan 2024 Problem 8.11, known Goodey compact theorem and 2015 single known homothetic-copy case. Fresh statement-only dual-ranked WRS 14,045 and AIRR 5,391 prior screening found no matching one-paraboloid arbitrary-solid result. This is scoped novelty screening, not exhaustive priority or external peer review. The arbitrary other-solid class and (nge3) are part of the theorem; no general pair claim is made.
