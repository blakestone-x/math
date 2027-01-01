# The median identity characterizes classical projective geometry: a finite-rank distance-kernel proof

## 1. Exact question and theorem

Á. Kurusa, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), pp. 225–256, DOI https://doi.org/10.1007/978-3-031-43510-2_7, printed p. 240, Open Question 7.4.3 asks whether a projective-metric plane is a model of a classical geometry if its reference-function median identity (7.4.2) holds on every median ray. The source defines the reference functions in Section 7.2.2, with
\[
\begin{array}{c|ccc}
\text{type}&\text{hyperbolic}&\text{parabolic}&\text{elliptic}\\
\sigma(t)&\sinh t&t&\sin t\\
\eta(t)&\cosh t&1&\cos t
\end{array}
\]
and the curvature-normalized elliptic metric has geodesic circumference \(\pi\). In the notation of a side pair \(A,B\), its midpoint \(M\), an arbitrary point \(P\) on a median ray, \(r=d(M,A)=d(M,B)\) and \(p=d(M,P)\), its (7.4.2) is
\[
 2\sigma^2(p/2)-\sigma^2(d(A,P)/2)-\sigma^2(d(B,P)/2)
       =-2\eta(p)\sigma^2(r/2).                                 \tag{1}
\]
The source's own proof of Lemma 7.4.2 rewrites this using the cosine addition equations in the classical models.

**Theorem.** A complete continuous projective-metric plane satisfying (1) for every median ray is a classical geometry of its stated reference type. No Finsler or differentiability assumption is required. More strongly, the hypothesis restricted to all sufficiently small median configurations locally in an affine chart forces local isometry to the reference constant-curvature model. The proof uses only finite-dimensional linear algebra, topology, and the metric midpoint relation, not differential metric regularity.

For straight type the classical Euclidean and hyperbolic metrics satisfy the global identity. In elliptic type the local median identity holds for sufficiently small configurations; the literal full-projective-plane shortest-distance identity may fail at distant configurations even in the classical elliptic model, as explained at the end. The source asks the forward implication; our proof establishes that implication in all types, and states the classical converse only in its valid range.

## 2. Local reformulation of the midpoint identity

Fix a convex affine coordinate chart and a sufficiently small closed nondegenerate affine triangle \(T\) contained in the chart. In the elliptic type choose it so that all distances involved are small, for instance all its pairwise distances are below \(\pi/4\). Every straight segment in \(T\) is then a minimizing metric segment (in elliptic type it is the short projective-line arc, since its metric diameter is smaller than half the line circumference). Metric midpoints lie on these segments. Since the metric is continuous in the standard topology, arbitrary off-side points \(P\) in the triangle are on median rays from \(M\) (take the third vertex to be \(P\)), and the identity then extends also to collinear configurations by continuity. Thus (1) holds for every \(A,B,P\in T\), with its metric segment midpoint \(M\); the degenerate \(A=B\) case is immediate.

For the curved reference types \(\kappa=\pm1\), use
\[
 \eta(t)=1-2\kappa\sigma(t/2)^2
\]
to rewrite (1) as
\[
 \eta(d(A,P))+\eta(d(B,P))
    =2\eta(r)\eta(d(M,P)),\qquad r=d(A,B)/2 .                   \tag{2}
\]
Indeed multiplying (1) by \(2\kappa\) and substituting expresses the left as \(\eta(d(A,P))+\eta(d(B,P))-2\eta(p)\), and the right as \(-2\eta(p)(1-\eta(r))\). Rearranging yields (2). The coefficient \(\eta(r)\) is strictly positive for all configurations in \(T\) (for hyperbolic type always, for elliptic by the small chart choice).

In the flat type \(\sigma(t)=t,\eta(t)=1\), multiply (1) by four to obtain
\[
 d(M,P)^2=\frac{d(A,P)^2+d(B,P)^2}{2}-\frac{d(A,B)^2}{4}.        \tag{3}
\]
This is the exact squared-distance midpoint equality, stronger than the usual convexity inequality.

## 3. The curved case: a projectivized rank-three symmetric kernel

Define, for each \(X\in T\), the continuous real function on \(T\)
\[
 k_X(Y)=\eta(d(X,Y)).
\]
All the functions belong to \(C(T)\) in its uniform norm. The map \(X\mapsto k_X\) is continuous: the triangle inequality gives a uniform distance bound \(|d(X,Y)-d(X',Y)|\le d(X,X')\), and \(\eta\) is uniformly continuous on the compact distance range. Its normalization is \(k_X(X)=1\).

Equation (2) is the following exact midpoint relation of functions on \(T\):
\[
 k_M=\frac{k_A+k_B}{2\eta(d(A,B)/2)}.                            \tag{4}
\]
Consequently all \(k_Z\) with \(Z\) on the segment \(AB\) belong to the linear span of \(k_A,k_B\). This follows first by iterating (4) along the dyadic metric arclength subdivisions of the segment, all of whose midpoints lie in the segment. The dyadic points are dense in the whole metric segment (the ordinary affine segment, with continuous strict arclength parameter). By uniform-norm continuity of the kernel map and closedness of a finite-dimensional subspace of \(C(T)\), it follows for every segment point. No parameter identification between metric arclength and affine coordinate is needed for this argument.

Let \(A_1,A_2,A_3\) be the affine vertices of \(T\). Every point \(X\in T\) lies on a segment from one vertex to the opposite side, including the boundary cases. Hence \(k_X\) belongs to
\[
 V=\operatorname{span}\{k_{A_1},k_{A_2},k_{A_3}\}
   =\operatorname{span}\{k_X:X\in T\},\qquad\dim V\le3.           \tag{5}
\]
There is a well-defined symmetric bilinear form \(B\) on \(V\) characterized by
\[
 B(k_X,k_Y)=k_X(Y)=\eta(d(X,Y)).
                                                                    \tag{6}
\]
To check this independently of the choice of spanning representation, if \(f=\sum_i a_i k_{X_i}\), \(g=\sum_j b_j k_{Y_j}\), define \(B(f,g)=\sum_{i,j}a_i b_j k_{X_i}(Y_j)=\sum_j b_j f(Y_j)\). This is independent of the representation of \(f\); by symmetry of the kernel it is also \(\sum_i a_i g(X_i)\), independent of the representation of \(g\). It is nondegenerate: if \(B(f,k_Y)=0\) for every \(Y\in T\), then \(f(Y)=0\) for every \(Y\in T\), so \(f=0\). Also \(B(k_X,k_X)=1\) for every \(X\).

Consider the map to projective space
\[
 \Psi:X\in T^\circ\longmapsto[k_X]\in\mathbb P(V).
\]
It is continuous and injective. For injectivity, if \(k_X=c k_Y\), evaluating at \(X\) and \(Y\) gives \(1=c\eta(d(X,Y))\) and \(\eta(d(X,Y))=c\), hence \(\eta(d(X,Y))^2=1\). In the curved types, with the chosen small-distance range in the elliptic case, this implies \(X=Y\). The topology on finite-dimensional \(V\) is the usual one (all norms equivalent, or finitely many evaluation functionals separate a basis), so its projectivization is the usual finite-dimensional projective manifold. If \(\dim V<3\), the continuous injection from a nonempty open planar triangle into projective space of dimension at most one is impossible by invariance of domain: restrict about any point to a coordinate chart of the lower-dimensional target, then embed that chart into \(\mathbb R^2\) and obtain an injective map of an open planar set whose image is not open. Hence \(\dim V=3\). The same invariance-of-domain theorem now gives that \(\Psi(T^\circ)\) is open in \(\mathbb P(V)\) and \(\Psi\) is a homeomorphism onto this image.

We determine the signature of \(B\) using only this openness. Fix \(X\in T^\circ\), \(f=k_X\) so \(B(f,f)=1\), and a nonzero \(v\in f^\perp=\{v:B(f,v)=0\}\) (a two-dimensional plane since \(B\) is nondegenerate). For all sufficiently small real nonzero \(t\), \([f+tv]\) belongs to the open image, so equals \([k_{Y(t)}]\) for a unique \(Y(t)\in T^\circ\). By the inverse homeomorphism \(Y(t)\to X\). The normalization \(B(k_{Y(t)},k_{Y(t)})=1\), together with the continuity \(k_{Y(t)}\to f\), chooses the positive scalar and gives
\[
 k_{Y(t)}=\frac{f+tv}{\sqrt{1+t^2B(v,v)}} .
\]
Since \(v\ne0\) and \(v\perp f\), \([f+tv]\ne[f]\), hence \(Y(t)\ne X\). Therefore
\[
 \eta(d(X,Y(t)))=B(f,k_{Y(t)})
               =(1+t^2B(v,v))^{-1/2}.                         \tag{7}
\]
In the hyperbolic case the left side is strictly greater than one, so \(B(v,v)<0\) for every nonzero \(v\in f^\perp\). Consequently the signature of \(B\) is \((+,-,-)\). In the elliptic case the left side is strictly below one and positive for small \(t\ne0\), so \(B(v,v)>0\) for every nonzero \(v\in f^\perp\). Consequently \(B\) is positive definite.

By linear algebra identify \(V\) with the standard Lorentzian three-space of signature \((+,-,-)\) or ordinary Euclidean three-space, respectively. The map \(X\mapsto k_X\) then takes values on one sheet of the unit hyperboloid in the hyperbolic case (the triangle is connected and \(B(k_X,k_Y)=\cosh d>0\)), or on the unit sphere in the elliptic case. Formula (6) gives exactly their standard hyperbolic or short spherical distance:
\[
 d(X,Y)=\operatorname{arcosh}B(k_X,k_Y)
 \quad\text{or}\quad
 d(X,Y)=\arccos B(k_X,k_Y).
\]
Thus the original metric on \(T^\circ\) is isometric to an open subset of the appropriate reference model. Openness follows either from the projective open image and local positive normalization to the unit quadric, or from invariance of domain again.

The projectivized kernel map sends every segment in \(T^\circ\) into the projective line spanned by its endpoint kernels, by (4) and dyadic continuation. The map is continuous, open and injective, so by the classical local fundamental theorem of projective geometry in dimension two it is a projective map in the corresponding straight model coordinates. In particular this local isometry is smooth in the given projective atlas. Alternatively its being an isometry of local space-form metrics suffices to recover the corresponding smooth atlas. The former observation directly identifies the standard projective coordinates.

## 4. Flat case: an affine rank-two squared-distance kernel

Use (3). Choose an interior point \(O\in T^\circ\) and define the symmetric centered squared-distance kernel
\[
 \varphi_X(Y)=\frac{d(O,X)^2+d(O,Y)^2-d(X,Y)^2}{2},
 \qquad X,Y\in T.
\]
This is again a continuous map \(X\mapsto\varphi_X\in C(T)\), by the metric triangle inequality and boundedness of the distance on \(T\). Applying (3) with \(P=Y\) and with \(P=O\) makes their equal subtraction constants cancel, giving
\[
 \varphi_M=(\varphi_A+\varphi_B)/2.                              \tag{8}
\]
By repeated dyadic midpoint interpolation and uniform continuity, the map sends each straight segment into the affine line through its endpoint functions, and its image on that segment consists of all affine interpolations with the metric arclength ratio as parameter. For the dimension bound we only need containment in that affine line.

Every point of \(T\) lies on a segment from a vertex to the opposite side, so all \(\varphi_X\) lie in the affine span of the three vertex functions. This affine span contains \(\varphi_O=0\) because \(O\) is an interior point, hence is a linear subspace \(V_0\) of dimension at most two, which is the linear span of all \(\varphi_X\).

As in (6), the symmetric evaluations define a bilinear form \(B_0\) on \(V_0\) with \(B_0(\varphi_X,\varphi_Y)=\varphi_X(Y)\). The explicit well-definedness check is identical: expand both functions in finite spans, use evaluation for one argument and kernel symmetry for the other. It is nondegenerate because \(B_0(f,\varphi_Y)=f(Y)\) for all \(Y\in T\). Directly,
\[
 B_0(\varphi_X-\varphi_Y,\varphi_X-\varphi_Y)=d(X,Y)^2.           \tag{9}
\]
The map \(X\mapsto\varphi_X\) is therefore injective. Restricted to \(T^\circ\), invariance of domain implies \(\dim V_0=2\) and its image is open in the usual finite-dimensional topology. From any \(X\) in this interior image, an arbitrary nonzero vector \(v\in V_0\) occurs as a small displacement \(t v=\varphi_Y-\varphi_X\) to another image point for all sufficiently small \(t\ne0\). Equation (9) yields
\[
 t^2 B_0(v,v)=d(X,Y)^2>0.
\]
Thus \(B_0\) is positive definite. Identifying \((V_0,B_0)\) with Euclidean two-space, equation (9) is precisely the distance equality. This proves that the flat-type metric is locally Euclidean, again without any differentiability hypothesis. As before the straight-segment preservation and local projective mapping theorem identify the local isometry with a smooth map in the given projective coordinates.

This argument proves the needed midpoint rigidity directly. No CAT(0) or Ptolemy implication is an additional assumption.

## 5. Global conclusion and reference-type normalization

Every point of the original plane lies in the interior of a small convex triangle of the kind used above. Thus the metric locally has its reference constant curvature \(K=-1,0,+1\) according to its type (the chosen reference functions determine the scale). To justify the global conclusion explicitly, the local model isometries are smooth in the original projective charts by their line-preserving property as above. The local pullbacks of the standard Riemannian metrics agree on overlaps: their length of every tangent vector is recovered by the same infinitesimal local distances, or by the smooth local isometry transition between the two models. This produces a global smooth Riemannian metric of the same constant curvature. The original metric agrees with its global intrinsic distance: divide an original minimizing projective geodesic segment into finitely many pieces in local model neighborhoods, whose Riemannian lengths agree with the original distances, and add them to obtain one curve realizing the given endpoint distance. Conversely the length of any piecewise smooth curve bounds the endpoint metric distance by the local formulas and the triangle inequality.

In straight type the domain is a convex open affine domain, so is simply connected. Completeness in the source hypothesis gives a complete simply connected Riemannian space form and hence the full Euclidean or hyperbolic model of the stated curvature. In elliptic type the underlying manifold is the projective plane. Its universal Riemannian cover is complete, simply connected and of constant curvature \(+1\), hence is the unit round sphere. Its deck group has order two; the nontrivial deck isometry is a fixed-point-free orthogonal involution, necessarily antipodal because a \(+1\) eigenvector would give a fixed point. The quotient is the standard elliptic real projective plane. This proves the forward answer to Open Question 7.4.3 in every stated type.

The Euclidean and hyperbolic global converse identities are classical median formulas, exactly the preceding derivation of source Lemma 7.4.2. The corresponding local elliptic identity holds on small lifted spherical configurations, since the ordinary cosine addition formula applies to their short distances. There is a global-definition qualification if one demands (1) for all median-ray points on the entire real projective plane with shortest elliptic metric distances. In the standard elliptic model choose unit lifts \(A=(\cos r,\sin r,0)\), \(B=(\cos r,-\sin r,0)\), \(M=(1,0,0)\) with \(0<r<\pi/4\). Choose a unit lift \(P=(x_1,x_2,x_3)\) with \(x_1,x_3>0\) and \(x_2>0\) sufficiently large relative to \(x_1\) that \(B\cdot P<0<A\cdot P\). This is a noncollinear point with all three distances from \(A,B,M\) strictly below \(\pi/2\). The elliptic cosine distances are \(|A\cdot P|,|B\cdot P|,|M\cdot P|\), so
\[
 \cos d(A,P)+\cos d(B,P)
     =2\sin r\,x_2>2\cos r\,x_1
     =2\cos r\cos d(M,P).
\]
It violates the literal global (2). Thus if the source's hypothesis is read globally with shortest distances on real projective lines, no elliptic-type metric can satisfy it, since the forward theorem would first force the standard elliptic model. This does not affect the requested forward implication, and does not contradict the local lifted classical cosine identity on a chosen short chart. We do not assert the weaker equal-radius Thales condition (7.4.4) alone implies the median identity or the same conclusion.

## 6. References and scope of the method

* Á. Kurusa, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), DOI https://doi.org/10.1007/978-3-031-43510-2_7, Section 7.2.2 for the reference functions and Lemma 7.4.2 / Open Question 7.4.3 (printed pp. 239–240). The classical median identity and its type-normalized functions are used exactly as printed.
* The classical finite-dimensional space-form models, the local fundamental theorem of projective geometry, invariance of domain, and the ordinary symmetric distance-kernel linear algebra are the imported tools. In particular Schoenberg-type distance kernels and the flat squared-distance equality are classical; we do not claim novelty for those identities themselves.

The substantive point is that a full metric median relation forces the entire local family of distance kernels to have finite rank via segment dyadic interpolation and affine triangular spanning. No a priori smoothness or curvature bounds are needed. The signature comes from an open projective image and the metric's strict pairwise inequalities, and the local model follows immediately. This is a separate mechanism from the Crofton regularity theorem for Ptolemy and the BV theorem for quadratic spheres.

## Independent audit and source receipt (January 1, 2027)

Root, discovery, combinatorics and prior-art lanes independently reconstructed and passed the complete 17,298-byte mathematical argument. The exact indexed source was checked for the type-specific reference functions in Section 7.2.2, Lemma 7.4.2 and its equation (7.4.2), and the literal Open Question 7.4.3 on printed p. 240. The direct current searches for classical Busemann/Blumenthal-style median identities found the model formulas and the cited standard ingredients, not an exact general continuous projective-metric classification via the stated hypothesis. Fresh complete raw WRS (14,045 records), AIRR (5,265 records, 19:31 UTC) and own repository broad aliases were screened without matching theorem scope, apart from credited classical antecedents. This is a scoped literature screen, not externally certified priority.
