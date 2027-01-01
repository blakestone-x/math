# Carnot's theorem characterizes exactly the classical types of projective-metric planes

## A resolution of Kurusa's Open Question 7.7.6

### Abstract

Árpád Kurusa (2024, Open Question 7.7.6) asks whether the size-ratio version of Carnot's theorem holds in a projective-metric plane other than a Minkowski plane. We show that it holds in every hyperbolic and elliptic model as well, and in no other projective-metric plane in Kurusa's class. In fact the forward Carnot implication on all nondegenerate conics alone already forces both the full Ceva and Menelaus properties. The necessity reduces a six-point incidence condition to a one-variable multiplicative functional equation and then invokes Kurusa's established 2019 classification of the Ceva property. The sufficiency uses a single homogeneous quadratic-form calculation, valid for every projective conic and not just circles.

## 1. Formulation and exact scope

In *Metric Characterizations of Projective-Metric Spaces*, *Surveys in Geometry II*, 2024, printed pp. 251–252, Kurusa states the projective affine-ratio version of Carnot's theorem (7.7.1), its metric size-ratio analogue (7.7.2), establishes the latter for circles in all three constant-curvature models (Theorem 7.7.5), and asks in Open Question 7.7.6 whether Carnot's theorem in this form is valid outside Minkowski geometry.

We use exactly his projective-metric class and size-ratio convention, as detailed also in his 2019 primary paper *Ceva's and Menelaus' theorems in projective-metric spaces*, J. Geom. 110:39, §2. The space is respectively of parabolic type (an entire affine plane), hyperbolic type (a proper open convex domain in an affine plane), or elliptic type (the entire real projective plane). Straight geodesics are complete and isometric to real lines; elliptic geodesics are isometric to circles and their circumference is normalized to \(\pi\). The type-dependent size function is
\[
\nu(r)=r,\quad \sinh r,\quad \sin r
\tag{1}
\]
respectively. This is not the unmodified metric-distance ratio in curved spaces.

For distinct points \(A,B\) on a line, choose an affine chart containing the points under consideration. For a point \(Z\) on that line distinct from both vertices, its signed affine ratio is
\[
t_{AB}(Z)=\frac{\overrightarrow{AZ}}{\overrightarrow{ZB}},
\]
and its signed size ratio is
\[
s_{AB}(Z)=\operatorname{sgn}(t_{AB}(Z))
\frac{\nu(d(A,Z))}{\nu(d(Z,B))}.
\tag{2}
\]
Thus the sign is positive on the chosen affine segment and negative outside. In a projective plane the chart can be chosen to omit a line avoiding the finite configuration. All incidence products below are independent of this chart choice: if the vertex representatives are renormalized by a different affine coordinate functional, \(t_{AB}\) is multiplied by the quotient of the new normalization factors for \(B\) and \(A\), independent of \(Z\); the sign of \(s_{AB}\) changes by the sign of that same quotient. The factors telescope in cyclic products. This is also consistent with Kurusa's 2019 reduction to an affine chart in the elliptic case (proof of Lemma 3.1). For the elliptic type, the positive size \(\sin d\) is unchanged if the complementary arc length is used, since the entire line circle has length \(\pi\).

A triangle \(ABC\) is assumed nondegenerate. Consider two points on each of its three side lines, distinct from the vertices. All points are in the metric domain; the common projective conic need not be contained wholly in that domain, as the condition is about incidence of the given six points. Initially take the six points distinct and the conic nondegenerate. We say the forward Carnot property holds if every such six-point conic configuration satisfies
\[
s_{AB}(Z_1)s_{AB}(Z_2)\,
s_{BC}(X_1)s_{BC}(X_2)\,
s_{CA}(Y_1)s_{CA}(Y_2)=1.
\tag{3}
\]
This is precisely the forward implication of (7.7.2).

**Theorem.** A projective-metric plane in Kurusa's class has the forward Carnot property if and only if it is a Minkowski plane or a model of hyperbolic or elliptic geometry, with the normalizations implicit in (1). In each of these planes the full Carnot equivalence holds: (3) is equivalent to the projective affine-ratio Carnot condition, and hence to incidence on a common quadratic curve (with the usual nonsingular-conic qualification if the term conic is restricted to irreducible quadratics). The necessity is valid even when one starts only with nondegenerate conics.

Thus the answer to the existential question is yes, and the sharper classification is exactly the same three types as in the previously established metric Ceva and Menelaus characterization.

## 2. The algebraic conic condition, including limit configurations

We give a short derivation so that there is no dependence on a tacit generic conic assumption. Use barycentric homogeneous coordinates \((x:y:z)\) for the triangle \(ABC\). Represent its vertices by \((1:0:0),(0:1:0),(0:0:1)\). Choose representatives of the six side points so that on \(AB\) they are \((1:t_j:0)\), on \(BC\) they are \((0:1:u_j)\), and on \(CA\) they are \((v_j:0:1)\), for \(j=1,2\). The real nonzero finite parameters are exactly the signed affine ratios in the chosen chart when the three vertices have the same affine normalization. Values \(-1\) represent the excluded point at infinity on a side in this chart.

A homogeneous quadratic through the points has matrix
\[
Q(x,y,z)=a x^2+b y^2+c z^2+2d xy+2e yz+2f zx.
\tag{4}
\]
On \(AB\) its restriction is \(a+2dt+bt^2\). If the two points are distinct, it has roots \(t_1,t_2\); similarly on the other two side lines. For a nondegenerate conic through six distinct nonvertex points, none of the diagonal coefficients vanish: otherwise a side restriction would have three roots (including the vertex) or be identically zero, which would make the conic contain the entire line. Thus the product of the six ratios is
\[
t_1t_2u_1u_2v_1v_2=\frac ab\frac bc\frac ca=1.
\tag{5}
\]
Conversely if (5) holds, take \(a,b,c\ne0\) in the indicated proportionalities (e.g. \(a=1,\ b=1/(t_1t_2),\ c=b/(u_1u_2)\)); choose the off-diagonal coefficients to give precisely the indicated roots on each side. This gives the common projective quadratic curve, which might in special cases be a pair of lines. The same formulas remain valid when roots on one or more sides coincide as prescribed tangencies.

The nondegenerate configurations are dense in every open set of allowed nonzero ratio tuples satisfying (5). Indeed solve for \(v_2=1/(t_1t_2u_1u_2v_1)\) in the other five variables, so the determinant of the matrix in (4) is a rational function of them with no singularities on the domain arising from nonzero ratios. It is not identically zero: at all six ratios equal to 1 the normalized quadratic has \(a=b=c=1\), \(d=e=f=-1\), determinant \(-4\). A nonzero polynomial cannot vanish on any open subset of \(\mathbb R^5\). The equal-root restrictions on each side also cut out nonzero polynomial zero sets; they have empty interior. Therefore every allowed configuration satisfying (5), including repeated side pairs, is the limit of configurations with six distinct points on a nondegenerate conic. This approximation uses a sufficiently small open neighborhood in the five variables so all six points remain in the metric domain, which is open, and in the same affine chart. Vertices and point-at-infinity values are still excluded.

The forward Carnot property and continuity now imply (3) for every allowed tuple satisfying (5), including repeated-root and degenerate-quadratic limits. This extension uses only forward implications and is essential for the next argument.

## 3. From the six-point condition to the three-point laws

Fix a nondegenerate triangle in the domain and chart. On each side \(AB,BC,CA\), every positive affine ratio \(t\in(0,\infty)\) is available in the open segment. For straight spaces this follows from convexity of the domain. For elliptic spaces the entire projective plane is the domain and the chosen finite affine segment is available.

For each directed side, write \(\varphi_1(t),\varphi_2(t),\varphi_3(t)\) for the signed size ratio (2) at affine ratio \(t\), initially on \(t>0\). Each is positive, continuous and strictly increasing. In a straight space, distance along a segment is additive and strictly increases with the coordinate; both \(r\) and \(\sinh r\) are strictly increasing on positive arguments, so the numerator grows and the denominator decreases. In the elliptic case, the chosen affine segment is one of the two arcs between the endpoints of the geodesic circle. Let its length be \(D\in(0,\pi)\). A point at oriented arc distance \(x\in(0,D)\) from the first endpoint has positive size ratio \(\sin x/\sin(D-x)\), even if one of these arc lengths is not the shorter arc distance. Its derivative with respect to \(x\) is \(\sin D/\sin^2(D-x)>0\). The arc parameter increases continuously along the segment. This proves the monotonicity with precisely the size function, not an unjustified monotonicity of \(\sin r\) on an arbitrary arc-length interval.

Define \(F_j(x)=\log\varphi_j(e^x)\) for \(x\in\mathbb R\). Applying (3) to the extended conic configurations in §2 yields
\[
\sum_{j=1}^3\big(F_j(x_j)+F_j(y_j)\big)=0
\quad\text{whenever}\quad
\sum_{j=1}^3(x_j+y_j)=0.
\tag{6}
\]
Set all six variables to zero to obtain \(\sum_j F_j(0)=0\), and put \(G_j(x)=F_j(x)-F_j(0)\). Taking \(y_j=0\) and \(x_1=x,\ x_2=y,\ x_3=-x-y\) gives
\[
G_1(x)+G_2(y)+G_3(-x-y)=0.
\tag{7}
\]
With first \(y=0\), then \(x=0\), we learn \(G_1=G_2\) and \(G_3(-x)=-G_1(x)\). Equation (7) is therefore the additive Cauchy equation \(G_1(x+y)=G_1(x)+G_1(y)\). Its continuous solutions are \(G_1(x)=\alpha x\), with the same for \(G_2,G_3\); strict monotonicity gives \(\alpha>0\). Thus for all positive ratios,
\[
\varphi_j(t)=c_jt^\alpha,\qquad c_j>0,\qquad c_1c_2c_3=1.
\tag{8}
\]
Here \(\alpha,c_j\) are allowed to depend on the fixed triangle, which is sufficient.

The formula extends to every available negative ratio on a side. Suppose \(t<0\) is represented by an interior point of the metric domain on the extended side \(j\). Its ratio belongs to an open subset of the negative real axis (excluding \(-1\) in the finite chart) because the domain is open. Choose another available negative ratio \(u\) on the same side; ultimately one may take \(u=t\) by the extension to repeated roots in §2. Choose the other four ratios positive so their product is \(1/(tu)\), which is possible since all positive ratios on each other side are available. The extended forward Carnot law applies. Compare this law with the one using the same four ratios and the two positive ratios \(|t|,|u|\) on side \(j\). Both tuples have product 1, and the product of the two negative signs is positive. Taking absolute values and canceling the other positive factors gives
\[
|\varphi_j(t)\varphi_j(u)|=\varphi_j(|t|)\varphi_j(|u|).
\tag{9}
\]
Setting \(u=t\) (or taking that limit) gives \(|\varphi_j(t)|=\varphi_j(|t|)\). By the prescribed sign convention the full formula is
\[
\varphi_j(t)=c_j\,\operatorname{sgn}(t)|t|^\alpha
\tag{10}
\]
for every available nonvertex finite ratio on that side.

Consequently, for every three-point triplet with one point on each side line of the fixed triangle,
\[
s_{AB}(Z)s_{BC}(X)s_{CA}(Y)=
\operatorname{sgn}(t_{AB}(Z)t_{BC}(X)t_{CA}(Y))
\,|t_{AB}(Z)t_{BC}(X)t_{CA}(Y)|^\alpha.
\tag{11}
\]
This gives equivalence of the metric product being \(+1\) with the affine product being \(+1\), and likewise of both being \(-1\). In the projective incidence conventions of Kurusa (2019, §2), these are precisely the Ceva and Menelaus properties: the usual affine ratio product criterion describes concurrence of the three projective cevians, respectively collinearity. The argument works in a chart adapted to any given finite triplet, and the cyclic products are chart-independent as noted above. In particular, it implies the full Ceva property, and also its internal-cevian instance directly without any external sign issue. The external-ratio extension in (9) ensures no restriction to internal triples persists.

## 4. Classification by the known Ceva theorem

We now use, not reprove, Árpád Kurusa's Theorem 4.1 in *Ceva's and Menelaus' theorems in projective-metric spaces*, J. Geom. 110:39 (2019), DOI https://doi.org/10.1007/s00022-019-0495-x. This theorem classifies his projective-metric spaces with the Ceva property as exactly the Minkowski, hyperbolic, and elliptic geometries. Its §2 definition of the Ceva/Menelaus properties uses precisely the size ratio (2), with the size functions (1), not arbitrary functions of distances; Theorem 4.2 gives the analogous classification via Menelaus. The proof invokes his Lemma 3.1 and Theorems 3.3–3.5 to reduce to the three types with Hilbert geometry in the proper-domain case, and then Kozma–Kurusa's 2015 Hilbert Ceva characterization to obtain the hyperbolic model. We have proved the required properties in §3, hence the claimed necessity. No independent new proof of the Ceva classification or of the Hilbert subtheorem is claimed.

## 5. Sufficiency for every projective conic in the three types

The affine ratio condition and size-ratio condition agree for each of the three types, not merely for circles.

In a Minkowski plane, distance along a straight line is the norm of a scalar multiple of its fixed direction, so \(s_{AB}(Z)=t_{AB}(Z)\). Thus (3) is the original affine Carnot identity (5).

In an elliptic projective model, take the ambient positive-definite scalar product on \(\mathbb R^3\) representing the absolute. Choose nonzero homogeneous representatives \(a,b,z\) for \(A,B,Z\) of common affine normalization, so that \(z=\lambda a+\mu b\), with \(\lambda,\mu\ne0\) and \(t_{AB}(Z)=\mu/\lambda\). The distance satisfies
\[
\sin d([a],[z])=\frac{\sqrt{(a\cdot a)(z\cdot z)-(a\cdot z)^2}}{|a|\,|z|}.
\]
The square root is area of the parallelogram spanned by \(a,z\), hence equals \(|\mu|\) times the corresponding area from \(a,b\). The numerator for \(d([z],[b])\) is \(|\lambda|\) times that same positive area. Therefore the signed ratio is
\[
s_{AB}(Z)=t_{AB}(Z)\frac{|b|}{|a|}.
\tag{12}
\]
This calculation is valid irrespective of the choice of affine chart and of which of the complementary arcs is shorter.

In a hyperbolic projective model use instead a Lorentz scalar product \(J\) of signature \((2,1)\), choosing representatives of timelike points so that \(q(a)=\sqrt{-J(a,a)}>0\) and likewise for \(b,z\). The distance of their projective classes obeys
\[
\sinh d([a],[z])=
\frac{\sqrt{J(a,z)^2-J(a,a)J(z,z)}}{q(a)q(z)}.
\]
Here absolute value of the Gram expression is represented by the displayed nonnegative root; for two distinct timelike lines it is positive. Substituting \(z=\lambda a+\mu b\) gives numerator \(|\mu|\sqrt{J(a,b)^2-J(a,a)J(b,b)}\), and the reciprocal calculation with \(b\) gives the factor \(|\lambda|\) times the same root. Consequently,
\[
s_{AB}(Z)=t_{AB}(Z)\frac{q(b)}{q(a)}.
\tag{13}
\]
This holds for interior points on any complete model chord, even beyond a vertex, with sign from the affine ratio.

Equations (12)–(13) give a factor depending only on the endpoints and not on the side point. In the six-point product (3), the endpoint factors telescope twice:
\[
\left(\frac{q(b)}{q(a)}\frac{q(c)}{q(b)}\frac{q(a)}{q(c)}\right)^2=1,
\]
with the positive-definite norm replacing \(q\) in the elliptic case. Hence the metric product is exactly the affine product, for every six-point configuration. The conic equivalence is exactly (5) with the usual convention on degenerate quadratics. In particular any nondegenerate projective conic, not just a metric circle, satisfies the forward implication. If one restricts the term conic to nondegenerate ones, product 1 alone can of course also describe a degenerate pair of lines; this is the identical classical algebraic caveat and is not a metric discrepancy.

## 6. Sources and precise advance

Árpád Kurusa, *Metric Characterizations of Projective-Metric Spaces*, in Athanase Papadopoulos (ed.), *Surveys in Geometry II*, Springer, 2024, printed pp. 225–256, DOI https://doi.org/10.1007/978-3-031-43510-2_7. The actual indexed chapter pp. 251–252 contains (7.7.1), (7.7.2), Theorem 7.7.5 for circles, and Open Question 7.7.6. Full-text indexed reproduction: https://dokumen.pub/surveys-in-geometry-ii-2024nbsped-3031435095-9783031435096.html .

Árpád Kurusa, *Ceva's and Menelaus' theorems in projective-metric spaces*, J. Geom. 110:39 (2019), DOI https://doi.org/10.1007/s00022-019-0495-x . Primary open PDF https://link.springer.com/content/pdf/10.1007/s00022-019-0495-x.pdf , §2 size-ratio and triplet definitions, §3 Lemma 3.1 and Theorems 3.3–3.5, §4 Theorems 4.1 and 4.2. Its classification of the three-point laws is used as a black box, and is not new here.

József Kozma and Árpád Kurusa, *Ceva's and Menelaus' theorems characterize the hyperbolic geometry among Hilbert geometries*, J. Geom. 106, 465–470 (2015), DOI https://doi.org/10.1007/s00022-014-0258-7, credited antecedent to the 2019 theorem.

The new reduction is from the six-point forward conic condition to the entire three-point size-ratio law, using (6)–(10), together with the all-projective-conic sufficiency calculation in the curved types. It supplies the full classification for Kurusa's 2024 question, rather than limiting the curved case to its previously stated circle theorem. No claim is made for arbitrary altered size functions or incomplete projective metrics.


## Audit and prior receipt (January 1, 2027)

Independent cold reconstructions by the root, discovery, combinatorics and prior-art lanes all passed the complete mathematical argument. The contemporary primary-source comparison found the exact open question and the credited 2019 Ceva/Menelaus classification, not a prior Carnot classification. The raw WRS index (14,045 records), live AIRR index (5,260 records) and own repository tree at d873fd6 were screened for the precise author and Carnot/size-ratio scope, without a matching result. This is a scoped literature check, not a claim of externally certified priority.
