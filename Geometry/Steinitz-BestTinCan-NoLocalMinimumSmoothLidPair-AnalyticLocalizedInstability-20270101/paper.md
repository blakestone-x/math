# Curvature separation is necessary for a locally optimal tin can: from smooth lids to arbitrary convex measures

**Blake Stone — January 1, 2027**

## Abstract

Steinitz's limiting prism problem asks for the convex body of minimum isoperimetric quotient whose extreme points lie in two parallel planes. We prove a necessary curvature-separation criterion for any local minimizer with two genuine convex lids. If \(R_\pm=h_\pm+h_\pm''\) are the lid curvature measures, write \(\sigma=R_++R_-\) and \(\mu=R_+\wedge R_-\) for their maximal common submeasure. At a local minimum the support of \(\mu\) must be strictly smaller than the support of \(\sigma\): there is an open angular interval on which the two lid curvature measures are mutually singular and not both zero. In particular no local minimizer can have mutually absolutely continuous lid curvature measures, two corner-free lids with \(C^2\) support functions, or two polygons with the same side-normal fan. The proof derives exact ruled-surface formulas for arbitrary support functions, a mixed-area stationarity identity, and negative second-variation directions localized on arbitrarily short arcs of common curvature support; finite common support is excluded by a lateral-edge chamfer. The obstruction concerns the geometry of hypothetical locally optimal cans, not the value of the infimum or the optimal nonsmooth lid shape.

## 1. Statement and geometric terminology

Let \(\mathcal C_{\rm lid}\) be the class of compact convex subsets \(P\subset\mathbb R^3\) of nonempty interior that are convex hulls of two compact convex planar bodies in distinct parallel planes. We consider cans with two genuine two-dimensional lids (each lid has nonempty relative interior), and allow arbitrary lateral developable sheets. By a similarity and rigid motion we may arrange the lid planes to be \(z=+1\) and \(z=-1\). Write
\[
 P=\operatorname{conv}\big((K_+\times\{1\})\cup(K_-\times\{-1\})\big)
\]
with planar convex bodies \(K_+,K_-\subset\mathbb R^2\). Let \(h_+,h_-\) be their \(2\pi\)-periodic support functions and let
\[
 \kappa(P)=S(P)^3/V(P)^2
 \tag{1}
\]
be the usual similarity-invariant isoperimetric quotient. A local minimum below is with respect to sufficiently small perturbations of the support numbers/shapes of both lids preserving their convexity and the same two fixed planes. In particular the explicit perturbations used in this proof converge to the original can in Hausdorff distance (indeed its support descriptions have stronger convergence). Thus a local minimum in the full geometric class would satisfy all the necessary conditions we derive.

For a \(C^2\) support function \(h\) on the unit circle, the curvature radius in normal-angle coordinates is
\[
 R_h(\theta)=h(\theta)+h''(\theta)\ge0.
 \tag{2}
\]
It may vanish even for a nondegenerate convex body. We say a planar lid has a corner if one of its boundary points has more than one supporting outer normal, equivalently a nontrivial interval of supporting normal directions. This does not include merely a nonzero curvature variation at a differentiable boundary point.

**Theorem 1.** No local minimizer in \(\mathcal C_{\rm lid}\) can have both \(h_+,h_-\in C^2(\mathbb R/2\pi\mathbb Z)\) and both sets
\[
 \{\theta:h_++h_+''>0\},\qquad
 \{\theta:h_-+h_-''>0\}
 \tag{3}
\]
dense in the angular circle. These sets are automatically open.

In particular, the class of cans with \(C^2\) support functions and everywhere strictly positive curvature radii contains no local minimizer. More generally, among cans whose two genuine lid support functions are \(C^2\), any attained local minimum has a corner in at least one lid: this follows from Theorem 1 as proved at the end.

Theorem 1 concerns the stated regularity class; Sections 7–8 prove stronger necessary conditions for arbitrary nonsmooth lid supports. None of these proves uniqueness, a numerical value of the optimal quotient, or that three rather than any other number of corners is optimal. The definition of corner above and the \(C^2\)-support qualification are essential to the last corollary. In particular we do not identify the different classes of regularity of a support function and of a boundary parametrized by arclength.

## 2. Historical scope

Steinitz's 1927–1928 work considered the isoperimetric quotient of polyhedra of various combinatorial prism types. The modern formulation in *Forgotten open questions I*, Hexagon 2612.07480v1, question 20, describes the limiting two-plane problem as the best tin can: all extreme points on two parallel lids joined by a developable sheet. The round can is not optimal; the source gives a two-oppositely-rotated-curved-triangles example with reported quotient approximately \(165.2565\), better than the round-can quotient \(54\pi\). It also records the oscillatory perturbation of the round cylinder showing that it is a saddle for such two-lid shape variations. Those examples and perturbative facts are antecedents.

The previous result on non-attainment for every finite combinatorial \(n\)-prism with parallel bases for \(n\ge6\) is related but mathematically separate: a finite polygonal lid need not have a \(C^2\) support function, and a general smooth can need not be understood by a fixed finite combinatorial prism type. The continuous argument here is based on the exact lateral sheet integral and localized variations. It rules out any local minimum satisfying (3), not merely the round cylinder.

## 3. Support-number area and the exact lateral sheet

Let \(e(\theta)=(\cos\theta,\sin\theta)\), and \(e^\perp(\theta)=(-\sin\theta,\cos\theta)\). For a \(C^2\) planar support function \(h\), its supporting point in direction \(e(\theta)\) is
\[
 x_h(\theta)=h(\theta)e(\theta)+h'(\theta)e^\perp(\theta),
 \qquad
 x_h'(\theta)=(h+h'')e^\perp(\theta).
 \tag{4}
\]
The support number defines a convex planar body exactly when its curvature radius is nonnegative (with the familiar possibility of a translation first harmonic). The formulas can be seen directly: the support map (4) is a closed oriented curve whose tangent direction is the increasing angle \(\theta+\pi/2\) wherever the speed is nonzero; its projection onto any fixed direction has the prescribed maximum and minimum because the projected derivative has the appropriate sign on each semicircle. Thus no extra convexity condition is needed for a sufficiently small \(C^2\) perturbation with nonnegative radius.

Define the periodic quadratic and bilinear forms
\[
 \mathcal A(f)=\frac12\int_0^{2\pi}(f^2-f'^2)\,d\theta,
 \qquad
 \mathcal B(f,g)=\frac12\int_0^{2\pi}(fg-f'g')\,d\theta .
 \tag{5}
\]
For a support function, \(\mathcal A(h)\) is the area enclosed by its support curve; this follows from the determinant area formula using (4) and integration by parts. At positive-radius directions (4) parametrizes the boundary regularly, and the same area formula holds when the nonnegative radius has zeros. One can also approximate \(h\) by \(h+\epsilon\), whose radius is strictly positive, and pass to the limit in area and the integrals in (5). For two convex support functions \(f,g\), \(\mathcal B(f,g)\) is their classical mixed area, by polarization of the area formula under Minkowski addition. In particular it is strictly positive for two planar bodies of positive area: each body contains a translate of a positive-radius disk, and mixed area is translation invariant and monotone (or use the planar Minkowski inequality).

Write
\[
 c=\frac{h_++h_-}{2},\qquad
 t=\frac{h_+-h_-}{2},\qquad
 k=\sqrt{1+t^2}.
 \tag{6}
\]
At height \(z\in[-1,1]\) the cross section of \(P\) is the Minkowski interpolation
\[
 K_z=\frac{1+z}{2}K_+ +\frac{1-z}{2}K_- ,
 \qquad
 h_z=c+zt.
 \tag{7}
\]
Indeed every point of the convex hull of the two lifted convex lids is a convex combination of one point in each lid; its height fixes those two coefficients. The converse follows immediately by taking such combinations. This gives the exact volume
\[
 V= \int_{-1}^{1}\mathcal A(c+zt)\,dz
   =2\big[\mathcal A(c)+\tfrac13\mathcal A(t)\big].
 \tag{8}
\]

For each \(-1<z<1\), the lateral boundary at height \(z\) is exactly the planar boundary of \(K_z\). To justify this even without everywhere positive curvature, interior points of a slice are interior points of \(P\) at that height because the two genuine lids are convex bodies and the coefficients in (7) are positive. For instance an interior slice point can be represented by points of the two lid interiors (the Minkowski sum of their interiors equals the interior of their Minkowski sum); its surrounding open planar disks in each lid yield a small three-dimensional neighborhood by interpolation. Conversely a slice boundary point is not interior to \(P\), since there are points of the same slice arbitrarily close outside the slice. Thus the lateral sheet is parametrized by
\[
 X(\theta,z)=(h_z e+h_z' e^\perp,z).
 \tag{9}
\]
Under hypothesis (3), each \(h_z\) with \(-1\le z\le1\) has curvature radius
\((1+z)R_{h_+}/2+(1-z)R_{h_-}/2\) nonnegative and not identically zero on any open interval. Hence the support map has no repeated boundary point at distinct normal directions: if a point supported a convex body in two distinct directions, its normal cone would contain a nontrivial interval of directions and the support map would be constant there, forcing its curvature radius to vanish on that interval. In the plane, the normal cone of a positive-area convex body is contained in a semicircle with angular width strictly below \(\pi\) at each point; it therefore contains the minor arc joining any two of its normal directions. Thus the support map is one-to-one on the angular circle even when its derivative vanishes at some directions. It is also onto the boundary, since every boundary point of a convex body has a supporting normal and differentiability of the support function makes the support point in that direction unique. Parametrization (9) is \(C^1\) and one-to-one across distinct heights and angular directions modulo the angular period. It can be used in the surface area formula, with zero Jacobian harmless if it occurs. More formally, split the circle into a finite number of coordinate arcs with disjoint interiors, apply the area formula there, and observe that the finitely many seam curves have zero two-dimensional area.

Differentiating gives
\[
 X_\theta=((c+c''+z(t+t''))e^\perp,0),\qquad
 X_z=(t e+t'e^\perp,1).
\]
The surface Jacobian is therefore
\[
 |X_\theta\times X_z|
 = (c+c''+z(t+t''))\sqrt{1+t^2},
 \tag{10}
\]
where the first factor is nonnegative by convexity. The lateral area is exactly
\[
 S_{\rm lat}
 =2\int_0^{2\pi} k(c+c'')\,d\theta
 =4\mathcal B(c,k).
 \tag{11}
\]
The bases contribute
\(\mathcal A(c+t)+\mathcal A(c-t)=2\mathcal A(c)+2\mathcal A(t)\).
The full surface area is consequently
\[
 S=2[\mathcal A(c)+\mathcal A(t)+2\mathcal B(c,k)].
 \tag{12}
\]
Intersections of bases and lateral sheet are planar lid boundaries and have zero surface area, so the addition does not count any area twice.

These formulas require neither equal lid shapes nor a right circular can. They hold for arbitrary two lids under hypothesis (3), including non-everywhere positive curvature radii.

## 4. Local common-support variations force tangent-sphere geometry

Assume for a contradiction that a can with the hypotheses of Theorem 1 is a local minimum. The open sets (3) are dense, so their intersection
\[
 \mathcal O=\{\theta:c+c''>|t+t''|\}
 \tag{13}
\]
is open and dense. Let \(\varphi\) be an arbitrary smooth periodic function with compact support in any open arc compactly contained in \(\mathcal O\). Replace \(c\) by \(c+s\varphi\) for sufficiently small signed \(s\), holding \(t\) fixed. Both lid support functions remain \(C^2\) with nonnegative curvature radii because (13) gives a strict margin on the support of \(\varphi\), while outside it the original radii are unchanged. Their positive-radius sets stay dense, their areas remain positive by continuity, and these are admissible variations in the stated class. In fact within the region of modification both radii remain strictly positive. Neither the two base planes nor the Minkowski cross-section relation is changed.

Since \(k\) depends only on \(t\), differentiating (8), (12) at \(s=0\) gives
\[
 V'=4\mathcal B(c,\varphi),\qquad
 S'=4\mathcal B(c+k,\varphi).
\]
The first variation of \(3\log S-2\log V\) must vanish, so, setting
\[
 \lambda=\frac{2S}{3V}-1,
\]
we find
\[
 \mathcal B(k-\lambda c,\varphi)=0 .
 \tag{14}
\]
Because \(\varphi\) is supported compactly in \(\mathcal O\), integration by parts in (5) shows that
\[
 (k-\lambda c)''+(k-\lambda c)=0\quad\hbox{on }\mathcal O.
 \tag{15}
\]
Here \(c,t\) and hence \(k\) are \(C^2\). The left side of (15) is continuous, so the density of \(\mathcal O\) extends (15) to the entire circle. It follows that \(k-\lambda c\) is a first harmonic \(a\cos\theta+b\sin\theta\).

By (5), the first harmonics are in the kernel of \(\mathcal B\). Therefore
\[
 \mathcal B(c,k)=\lambda\,\mathcal A(c).
 \tag{16}
\]
The midpoint body \(K_0\) has positive area, so \(\mathcal A(c)>0\). Moreover
\[
 \mathcal B(c,k)=\tfrac12\int k(c+c'')\,d\theta>0,
\]
since \(k>0\) and the midpoint body's nonnegative curvature radius is not identically zero. Thus \(\lambda>0\).

Substituting (16) into (12), along with (8), rewrites the definition of \(\lambda\) as
\[
 \lambda+1=
 \frac{2[(1+2\lambda)\mathcal A(c)+\mathcal A(t)]}
      {3\mathcal A(c)+\mathcal A(t)}.
\]
The denominator is positive by \(V>0\). Rearrangement gives the simple exact identity
\[
 (1-\lambda)\big(\mathcal A(c)-\mathcal A(t)\big)=0 .
 \tag{17}
\]
The second factor is precisely
\(\mathcal B(c+t,c-t)=\mathcal B(h_+,h_-)>0\), the mixed area of the two genuine lids. Consequently \(\lambda=1\). We have proved
\[
 k-c=a\cos\theta+b\sin\theta .
\]
Translating the whole can horizontally by the vector \((a,b)\), which adds this first harmonic to both lid supports and leaves \(t\) unchanged, we may normalize further to
\[
 c=k=\sqrt{1+t^2}.
 \tag{18}
\]
This is exact sphere tangency, not a guess based on the round cylinder. Indeed the supporting lateral plane indexed by \(\theta\) has equation
\[
 e(\theta)\cdot x-t(\theta)z=c(\theta)
\]
and hence distance one from the origin in (18). Its inward halfspace contains the unit sphere; this also follows from
\(\sqrt{1-z^2}-zt(\theta)\le\sqrt{1+t(\theta)^2}\) for \(|z|\le1\) by the Euclidean Cauchy–Schwarz inequality. The cap planes \(z=\pm1\) are tangent to the same sphere. The cross-section description (7) as intersections of the supports \(h_z\) thus verifies sphere inclusion. Equations (8), (12) and (18) give \(S=3V\), consistently with this tangent-sphere geometry.

Notice that no global positivity margin for the radii was needed to obtain (18): the common positive arcs suffice, and their density plus \(C^2\) continuity extends the stationarity equation. This is why the theorem covers the larger class stated in (3).

## 5. A localized negative second variation

We now vary the difference support \(t\) while maintaining the exact tangency relation (18). For any small signed perturbation \(t_s=t+s v\), with \(v\) smooth and supported compactly in an arc of \(\mathcal O\), put
\[
 c_s=\sqrt{1+t_s^2},\qquad h_{\pm,s}=c_s\pm t_s .
\]
For each fixed \(v\), these are \(C^2\) functions and converge to the original supports in \(C^2\) as \(s\to0\). Outside the support of \(v\) all quantities are unchanged; on its compact support the original strict curvature-radius margin in (13) persists for sufficiently small signed \(s\). Thus the two perturbed lid supports remain convex, their radii stay positive on dense open sets, and they retain positive area by continuity. This is an admissible two-sided variation of the can. It also preserves the sphere-tangency relation and \(S_s=3V_s\).

Consequently, along these competitors, minimizing (1) is equivalent to minimizing the normalized half-volume
\[
 f(t):=\mathcal A(\sqrt{1+t^2})+\frac13\mathcal A(t).
\]
Using (5) and \(c'=(t/c)t'\) gives its scalar integral representation
\[
 f(t)=\pi+\frac23\int_0^{2\pi}t^2\,d\theta
       -\frac16\int_0^{2\pi} a(t)(t')^2\,d\theta,
 \qquad
 a(t)=\frac{1+4t^2}{1+t^2}\in[1,4).
 \tag{19}
\]
The negative derivative term is the source of the instability.

For fixed smooth \(v\) compactly supported in the chosen arc, direct differentiation of (19) twice at \(s=0\) gives
\[
 \left.\frac{d^2}{ds^2}f(t+sv)\right|_{s=0}
 = \frac43\int v^2
   -\frac16\int [ a''(t)(t')^2v^2
                +4 a'(t)t'vv'
                +2a(t)(v')^2 ] .
\]
The primes on \(a\) denote ordinary scalar derivatives. Integrating the cross term by parts (there is no boundary term) yields
\[
 \left.\frac{d^2}{ds^2}f(t+sv)\right|_{s=0}
 =
 -\frac13\int a(t)(v')^2
 +\int \left[\frac43+\frac16a''(t)(t')^2
                         +\frac13a'(t)t''\right]v^2 .
 \tag{20}
\]
The coefficient in square brackets is bounded above by a finite constant \(M\), on any fixed compact arc inside the chosen positive-radius arc, since \(t\in C^2\). As \(a(t)\ge1\), the second variation is at most
\[
 -\frac13\int(v')^2+M\int v^2 .
 \tag{21}
\]
There exists an admissible \(v\) making this strictly negative. For example, fix a smooth nonzero real bump \(\psi\) supported in \((-1,1)\), take an angular coordinate centered at any interior point \(\theta_0\) of the compact arc, and put \(v_\delta(\theta)=\psi((\theta-\theta_0)/\delta)\), extended by zero, for sufficiently small positive \(\delta\). Its support lies inside the common positive arc, and
\[
 \int v_\delta^2=\delta\int_{-1}^1\psi^2,\qquad
 \int (v_\delta')^2=\delta^{-1}\int_{-1}^1(\psi')^2.
\]
The second integral divided by the first tends to infinity as \(\delta\downarrow0\). Fixing a single sufficiently small \(\delta\) makes (21) strictly negative. For this fixed perturbation, the two signs of sufficiently small \(s\) are admissible by the strict radius margin. The local minimum hypothesis forces the first derivative to vanish and the second derivative to be nonnegative, a contradiction. This proves Theorem 1.

There is no uniform-in-\(\delta\) perturbation amplitude being assumed: we first fix one smooth bump with finite \(C^2\) norm and negative second variation, and then choose \(s\) sufficiently small for that fixed bump. Thus no hidden loss of admissibility from the high derivative in (21) enters the proof.

## 6. The corner obstruction and precise limitations

For a planar support function of class \(C^2\), its nonnegative curvature radius vanishes throughout a nonempty open interval if and only if the corresponding support point is constant on that interval. One implication is immediate from (4), and the other follows by differentiation of a constant support map. Such a constant interval of supporting directions is exactly a corner in the sense specified in Section 1. Conversely if the same boundary point has two different supporting unit normal directions, its normal cone gives the intervening interval of supporting directions, and the support map is constant on that interval because \(h\) is differentiable.

Therefore if a \(C^2\) support function belongs to a corner-free convex lid, its zero-radius set contains no open interval. Its continuous nonnegative radius is positive on an open dense subset. If both genuine lids have \(C^2\) support functions and are corner-free, they satisfy (3), contradicting Theorem 1. We obtain the announced corollary: any attained local minimizing can whose two lid support functions are \(C^2\) must have a corner in at least one lid. Equivalently, the theorem applies if the two support functions are \(C^2\) and their radius-zero sets are nowhere dense, including the case where both radii are strictly positive everywhere.

The theorem does not assert that all minimizing lids have \(C^2\) support functions. Flat sides, nonsmooth support functions, or other genuine regularity failures remain outside its obstruction. Nor do we conclude that corners are sufficient or that a particular corner count or optimal quotient follows. Those are separate, more demanding shape-optimization issues. Our result identifies the exact sphere-tangency and localized instability mechanisms in the smooth corner-free positive-curvature-radius regime of the continuous two-lid problem.

Direct modern historical source: [Forgotten open questions I, question 20](https://hexagonmath.org/pdf/2612.07480v1#page=42). The precursor on finite parallel-base prisms is a separate manuscript, [Nonattainment for parallel-base combinatorial prisms](https://github.com/blakestone-x/math/blob/40fa8ba145a44c09c0e30c437376248383bdb135/Geometry/Steinitz-ParallelBaseCombinatorialPrisms-NonattainmentAllNge6-ExactTiltHessian-20270101/paper.md). The broader measure criterion is developed in Sections 7–8.

## 7. A general nonsmooth obstruction: the common curvature measure cannot have full support

The argument admits a stronger structural form that does not require either support function to be \(C^2\), or even to have an absolutely continuous curvature measure. It is useful to state this separately from the elementary smooth argument above.

For an arbitrary genuine planar convex lid \(K\), its support function \(h\) is Lipschitz on the angular circle, and its curvature measure
\[
 R_h=h+h''
\]
(in the distributional sense, with the Lebesgue measure understood in the first summand) is a nonnegative finite Borel measure. These are standard planar support-function facts. Conversely, a continuous \(2\pi\)-periodic function with \(h+h''\) a nonnegative measure is a support function of a compact planar convex set, possibly with empty interior. For the converse, one may convolve with nonnegative smooth periodic approximate identities and add a positive constant tending to zero. The resulting smooth functions have strictly positive curvature radii and are support functions by (4); their uniform limit defines a support function, since the associated homogeneous sublinear extensions converge uniformly on the unit circle. The necessity follows either from the usual supporting-line characterization or by convolving support functions (which gives support functions of Minkowski averages of rotations); smooth support functions have nonnegative radii, and the distributional limit preserves positivity. Lipschitz regularity follows directly by bounding the support points in a fixed disk; thus all these distributional identities are well-defined.

For two lid curvature measures \(R_+,R_-\), let
\[
 \sigma=R_++R_-,\qquad
 \mu=R_+\wedge R_-:=
 \min\!\left(\frac{dR_+}{d\sigma},\frac{dR_-}{d\sigma}\right)\sigma .
 \tag{22}
\]
This is their maximal common nonnegative submeasure: \(\mu\le R_\pm\), and any nonnegative measure dominated by both is dominated by \(\mu\), by taking Radon–Nikodym densities with respect to \(\sigma\).

**Theorem 2 (common-curvature obstruction).** Suppose \(P\in\mathcal C_{\rm lid}\) has two genuine planar convex lids, with their arbitrary (possibly nonsmooth) support functions. If the measure \(\mu\) in (22) has full support on the angular circle, \(P\) is not a local minimizer of \(\kappa\). Consequently, at every attained local minimizer in the two-genuine-lid class there exists a nonempty open interval of normal directions \(I\) on which \(R_+|_I\) and \(R_-|_I\) are mutually singular.

Full support means that every nonempty open angular interval has positive \(\mu\)-measure. The necessity asserted in this theorem concerns common curvature *measure*, not the pointwise intersection of regular or curved boundary arcs.

The theorem subsumes the smooth result: if both radii are continuous, nonnegative and positive on dense open subsets, their minimum integrates to a positive number on every open interval. Another immediate consequence is that no local minimizer can have both support functions in \(W^{2,1}\) with curvature densities strictly positive almost everywhere. Among candidates with both support functions in \(W^{2,1}\), any attained local minimum must have at least one lid curvature density zero on a set of positive Lebesgue measure (indeed their densities have disjoint positive sets up to null sets on some nonempty open interval). This last assertion does not, without additional regularity, imply a corner. With two \(C^2\) support functions it does imply the corner obstruction as in Section 6: the two continuous zero sets cover an open interval, so at least one has nonempty interior.

### 7.1. Exact area and volume with measure curvature

Equations (8), (12) continue to hold for arbitrary genuine planar convex lids. To state them now, let the quadratic form (5) be defined for periodic Lipschitz functions with their weak first derivatives (which belong to \(L^\infty\)). The planar support-function area identity \(\mathcal A(h)=\frac12\int h\,dR_h\) is valid in this setting by smoothing and continuity; more explicitly, convolving \(h\) and adding positive constants tending to zero yields strictly positive-radius smooth support functions converging uniformly and in the first-derivative \(L^2\) norm. The associated convex bodies converge in Hausdorff distance, so planar area is continuous, and the smooth identity passes to (5). Polarization again gives the mixed-area formula for pairs of supports.

If \(g\) is Lipschitz with \(R_g=g+g''\) a finite signed measure, then
\[
 \mathcal B(f,g)=\frac12\int f\,dR_g\qquad(f\text{ Lipschitz})
 \tag{23}
\]
by distributional integration by parts (the first derivative of \(g\) has a representative of bounded variation and \(f\) is absolutely continuous). This also follows by integration against smooth approximations.

The Minkowski cross-section description (7) is independent of regularity, so the continuity of (5) gives (8). For (12) one may smooth both lid supports simultaneously as above. Their convex hulls converge in Hausdorff distance, and both volume and surface area of compact convex bodies are continuous under this convergence (equivalently, their Steiner coefficients are continuous). The functions \(c_j,t_j\) converge uniformly and in first-derivative \(L^2\) norm; \(k_j=\sqrt{1+t_j^2}\) converges uniformly to \(k\); and the nonnegative measures \(R_{c_j}\) converge weakly to \(R_c\) with bounded total masses. Consequently \(\int k_j\,dR_{c_j}\to\int k\,dR_c\). Applying (11)–(12) to the smooth approximants proves (12) for the original can, where its last term is now equivalently \(4\mathcal B(c,k)=2\int k\,dR_c\) by (23) and the symmetry of \(\mathcal B\). This avoids making any additional regularity assertion about a parametrization of the nonsmooth lateral sheets.

### 7.2. Feasible signed curvature variations are sufficiently dense

Assume now that \(\mu\) has full support and that the can is a local minimum. We use signed finite curvature variations \(\psi\) on the circle satisfying
\[
 |\psi|\le C_\psi\mu,\qquad
 \int\cos\theta\,d\psi(\theta)=
 \int\sin\theta\,d\psi(\theta)=0
 \tag{24}
\]
for some finite \(C_\psi\) depending on the variation. The total variation inequality is a domination by a nonnegative measure. The two moment conditions are exactly the solvability conditions for the periodic differential operator \(L=1+\partial_\theta^2\).

For clarity an inverse with useful continuity is provided by the real-valued periodic Green function
\[
 G(\theta)=\frac1{2\pi}
    \sum_{m\in\mathbb Z\setminus\{-1,1\}}
       \frac{e^{im\theta}}{1-m^2}.
 \tag{25}
\]
The series is uniformly absolutely convergent, so \(G\) is continuous; the Fourier coefficients of \(G'\) are square-summable, so \(G\in H^1\) (the periodic Sobolev space of functions with square-integrable first weak derivative). It satisfies in distributions
\[
 L G=\delta_0-\frac1\pi\cos\theta .
\]
For a finite signed measure \(\psi\) with zero first moments, define \(v=G*\psi\) by ordinary convolution \(\int G(\theta-\eta)\,d\psi(\eta)\). Then \(v\) is continuous and belongs to \(H^1\); moreover \(Lv=\psi\) in distributions. Since \(v''=\psi-v\,d\theta\) is a finite signed measure, its first weak derivative has a representative of bounded variation, hence is bounded. Thus \(v\) is Lipschitz. This verifies all required support-function regularity for the feasible variations.

When (24) holds, both changes
\[
 (c,t)\mapsto(c+s v,t),\qquad
 (c,t)\mapsto(c,t+s v)
 \tag{26}
\]
are admissible for sufficiently small signed \(s\). In the first case the two curvature measures become \(R_\pm+s\psi\); in the second they become \(R_\pm\pm s\psi\). Since \(\mu\le R_\pm\), for \(|s|C_\psi\le1/2\) these are nonnegative and in fact each is at least half its original measure. The converse support-function characterization above gives genuine convex lid shapes, with positive area for sufficiently small \(s\) by continuity. Supports vary uniformly and the cans vary continuously in Hausdorff distance. No requirement that the variations be smooth is imposed by the original two-lid minimization problem.

We next record a density fact including its topology. Every smooth signed density \(f(\theta)\,d\theta\) whose first moments vanish is a weak limit of measures satisfying (24) whose total variations are uniformly bounded. To construct them, partition the circle into half-open arcs of lengths tending uniformly to zero, each with positive length and hence positive \(\mu\)-measure. For a partition indexed by \(j\) define a signed measure which on each arc \(I\) equals
\[
 \frac{\int_I f(\theta)\,d\theta}{\mu(I)}\mu|_I .
\]
This is dominated in total variation by some finite constant times \(\mu\), and its total variation over the whole circle is at most \(\int |f|\). Its integrals against every continuous test function converge to those of \(f\,d\theta\) by uniform continuity of the test function on the small arcs. Its first moment vector thus tends to zero. Correct that vector exactly by adding a linear combination of \(\cos\theta\,d\mu\) and \(\sin\theta\,d\mu\). The Gram matrix
\[
 \int
 \begin{pmatrix}\cos\theta\\\sin\theta\end{pmatrix}
 \begin{pmatrix}\cos\theta&\sin\theta\end{pmatrix}
 \,d\mu(\theta)
\]
is positive definite by full support: every nonzero first harmonic has positive square on a nonempty open interval. Hence the correcting coefficients exist and tend to zero. They preserve the domination by some constant times \(\mu\), the uniform total-variation bound, and the weak convergence.

If \(\psi_j\to\psi\) weakly with uniformly bounded total variations, the inverse (25) also satisfies
\[
 G*\psi_j\longrightarrow G*\psi
 \quad\text{uniformly and in }H^1.
 \tag{27}
\]
Indeed uniform convergence follows from continuity and uniform continuity of \(G\), weak convergence at each angular point, and equicontinuity of these convolutions under the total-variation bound. For the derivative, approximate \(G'\) in \(L^2\) by trigonometric polynomials. Convolution of any such polynomial converges uniformly under weak convergence of the measures, while the \(L^2\) norm of the convolution of the approximation error is bounded by its \(L^2\) norm times the total variation, by Minkowski's integral inequality applied to translates of the approximation error. This gives strong \(L^2\) convergence of the weak derivatives and proves (27). The total-variation bound here can depend on the fixed target measure, which is all that is needed.

### 7.3. Exact tangency and admissible instability in the general case

Use the first change in (26), with \(v=G*\psi\). Equations (8), (12) and their first derivatives are as in Section 4, because the forms in (5) are bilinear/quadratic on Lipschitz functions; \(k\) stays fixed in this variation. Stationarity gives
\[
 \mathcal B(k-\lambda c,v)=
 \frac12\int(k-\lambda c)\,d\psi=0,\qquad
 \lambda=2S/(3V)-1.
 \tag{28}
\]
The density construction in Section 7.2 and continuity of \(k-\lambda c\) imply that its integral against every smooth density with zero first harmonics vanishes. Therefore \(k-\lambda c\) is a first harmonic. For instance smooth moment-zero densities are dense in the moment-zero subspace of \(L^2\), and this continuous function lies in \(L^2\), so the asserted orthogonality gives the result everywhere by continuity.

Since (16)–(17) use only mixed area, positive-area lids, and the exact formulas (8), (12), they apply unchanged. Thus \(\lambda=1\), and after horizontal translation \(c=k\) and \(S=3V\). This establishes exact tangent-sphere geometry in the nonsmooth full-support case as well.

For the second variation use the second change of (26), keeping \(c\) fixed and varying \(t+s v\). We need not impose tangent-sphere geometry on the perturbed cans: (26) already gives a two-sided genuinely feasible perturbation. Let \(k_s=\sqrt{1+(t+s v)^2}\). Equation (23), with \(R_c\) fixed nonnegative, permits differentiating the integral \(\mathcal B(c,k_s)=\frac12\int k_s\,dR_c\) twice; the scalar derivatives are bounded on the compact ranges of \(t,v\) and the measure has finite mass. The quadratic parts in (8), (12) can be differentiated directly. The second derivatives at \(s=0\) are
\[
 V''=\frac43\mathcal A(v),\qquad
 S''=4\mathcal A(v)+4\mathcal B(c,k_{tt}(t)v^2),\qquad
 k_{tt}(t)=(1+t^2)^{-3/2}.
\]
At the stationary point \(3S'/S=2V'/V\), and \(S=3V\). Thus the second derivative of \(\log\kappa\) is exactly
\[
 \begin{aligned}
 (\log\kappa)''
 &=\frac{4}{3V}\mathcal A(v)
    +\frac{4}{V}\mathcal B(c,k_{tt}(t)v^2)
    +\frac23\left(\frac{V'}{V}\right)^2.
 \end{aligned}
 \tag{29}
\]
Bilinear forms in this formula can be interpreted directly by the indicated integrals; the Lipschitz property of \(t,v\) suffices. Since \(|k_{tt}|\le1\), \(R_c\) is a finite nonnegative measure, and
\(V'=\frac43\mathcal B(t,v)=\frac23\int v\,dR_t\)
with the signed finite measure \(R_t=(R_+-R_-)/2\), there is a finite constant \(C\) depending only on the original body, not on \(v\) or its curvature variation, such that
\[
 (\log\kappa)''\le
 -\frac{2}{3V}\int_0^{2\pi}(v')^2\,d\theta
       + C\|v\|_\infty^2 .
 \tag{30}
\]
In detail, the positive \(\int v^2\) part of \(\mathcal A(v)\) is bounded by \(2\pi\|v\|_\infty^2\); the mixed-area term is bounded by \(\frac12 R_c(\mathbb S^1)\|v\|_\infty^2\); the squared first derivative is similarly bounded by the squared total variation of \(R_t\) times \(\|v\|_\infty^2\).

To make (30) strictly negative on a feasible variation, first choose a large integer \(N\ge2\) such that the smooth function \(v_0(\theta)=\sin(N\theta)\) has
\(-2\pi N^2/(3V)+C<0\). Its curvature variation \(Lv_0=(1-N^2)\sin(N\theta)\,d\theta\) has zero first moments. Approximate this fixed signed density by the feasible measures in (24) from Section 7.2, and put \(v_j=G*\psi_j\). Formula (25) gives \(G*(Lv_0)=v_0\), since \(v_0\) has no first harmonics, and (27) guarantees
\(\|v_j-v_0\|_\infty\to0\) and \(\|v_j'-v_0'\|_{L^2}\to0\).
Therefore for one sufficiently large fixed \(j\), the right side of (30) for \(v_j\) is strictly negative. Since that fixed variation is feasible for both signs of sufficiently small \(s\) by (26), local minimality contradicts its negative second derivative. There is no need for a uniform perturbation amplitude over \(j\) or \(N\): the selected fixed variation has some finite domination constant \(C_{\psi_j}\), sufficient for the local contradiction.

This proves that \(\mu\) cannot have full support at an attained local minimum. There is then a nonempty open interval \(I\) where \(\mu(I)=0\). From (22) the minimum of the two Radon–Nikodym densities with respect to \(\sigma\) vanishes \(\sigma\)-almost everywhere on \(I\). Their positive density sets on \(I\) are disjoint up to \(\sigma\)-null sets, which is precisely the mutual singularity claimed in Theorem 2.

The conclusion is substantive also for nonsmooth lids, but it does not determine how the curvature measures are apportioned across the interval, whether a particular minimizing nonsmooth candidate is optimal, or the value of the best-can infimum. The smooth corner corollary has its extra \(C^2\)-support hypothesis, and is not asserted for arbitrary nonsmooth support functions solely from mutual singularity.


## 8. Curvature separation on an occupied arc: the full common-support obstruction

The full-support hypothesis in Theorem 2 can be substantially weakened. It suffices that every direction occupied by either curvature measure is also in the support of their common submeasure. This yields a single obstruction which includes both smoothly curved lids and polygonal lids with identical normal fans.

**Theorem 3 (curvature separation).** Let \(P\) have two genuine convex planar lids and let \(\sigma,\mu\) be as in (22). If
\[
              \operatorname{supp}\mu=\operatorname{supp}\sigma ,
 \tag{31}
\]
then \(P\) is not a local minimum of \(\kappa\). Consequently, at every attained local minimum there is an open angular interval \(I\) such that
\[
 \mu(I)=0,\qquad \sigma(I)>0 .
 \tag{32}
\]
Equivalently, the two lid curvature measures restricted to \(I\) must be mutually singular, and at least one assigns positive mass to \(I\). In particular, the two measures cannot be mutually absolutely continuous. That last condition is a consequence of (32), not an equivalent reformulation: two non-mutually-absolutely-continuous measures can still satisfy (31).

### 8.1. Infinite common support

Assume (31) and write \(F=\operatorname{supp}\mu=\operatorname{supp}\sigma\). Suppose first that \(F\) is infinite and that \(P\) were a local minimum. All the feasible signed-curvature variations (24)–(26) apply without any full-circle support assumption. Their feasibility is a consequence of domination by \(\mu\) alone. The stationarity equation (28) therefore holds for every signed measure \(\psi=f\mu\), where \(f\) is bounded and orthogonal in \(L^2(\mu)\) to both first harmonics.

The two functions \(\cos\theta,\sin\theta\) have a positive definite Gram matrix in \(L^2(\mu)\), because a nonzero first harmonic vanishes at only two directions, whereas \(F\) is infinite. Let \(g=k-\lambda c\) and take \(f\) to be \(g\) minus its \(L^2(\mu)\) orthogonal projection onto the first harmonics. This \(f\) is continuous, hence bounded, and has the requisite two zero moments. Stationarity gives
\[
       0=\int g f\,d\mu=\int f^2\,d\mu .
\]
By continuity \(f=0\) on \(F\). Thus \(k-\lambda c\) agrees on \(F\) with some first harmonic. We do not assert that this agreement holds outside \(F\).

Since \(R_c=\sigma/2\) is supported on \(F\), equation (23) and the vanishing first moments of \(R_c\) give
\[
 \mathcal B(c,k)-\lambda\mathcal A(c)
 =\tfrac12\int (k-\lambda c)\,dR_c=0 .
\]
The mixed area of the two lids is positive, exactly as in (17). The algebra (17) consequently gives \(\lambda=1\), or \(S=3V\). We emphasize that global sphere tangency is not required for this conclusion. The exact second variation (29) and upper bound (30) apply unchanged to any feasible variation of \(t\) alone, since their derivation uses just stationarity and \(S=3V\).

Because \(F\) is an infinite compact set, open arcs of arbitrarily short length contain at least three distinct points of \(F\). Indeed an accumulation point has infinitely many support points in each neighborhood. Fix an arc \(I\) of length \(\delta<\pi\) with this property. Choose three pairwise disjoint closed subintervals strictly inside \(I\), each having one such support point in its interior, and let \(\mu_j\), \(j=1,2,3\), be the restrictions of \(\mu\) to those intervals. Each \(\mu_j\) has positive mass. Choose a nonzero vector of coefficients \((a_1,a_2,a_3)\) in the kernel of the two-by-three real matrix with columns
\[
          \left(\int\cos\theta\,d\mu_j,\ 
                 \int\sin\theta\,d\mu_j\right)^{\!T}.
\]
Then \(\psi=\sum_j a_j\mu_j\) satisfies (24), and is nonzero because the three nonzero measures have disjoint supports.

On the real angular coordinate containing \(I\), started at a point strictly before \(I\), define
\[
 v(\theta)=\int_{s<\theta}\sin(\theta-s)\,d\psi(s).
 \tag{33}
\]
This is continuous and Lipschitz: the function \(\sin(\theta-s)\mathbf1_{\theta>s}\) is uniformly Lipschitz in \(\theta\) with Lipschitz constant one. Its second distributional derivative plus itself equals \(\psi\), since the derivative of the one-sided sine kernel jumps from zero to one at \(s=\theta\). Before the support of \(\psi\) the integral vanishes; after that support it equals
\(\sin\theta\int\cos s\,d\psi(s)-\cos\theta\int\sin s\,d\psi(s)=0\).
Thus the function extends periodically to the circle, is supported strictly inside \(I\), and satisfies \(Lv=\psi\). It is nonzero because \(\psi\ne0\). Its two-sided feasible perturbations follow from (26), which needs only \(Lv=\psi\), not a particular choice of inverse modulo first harmonics.

At a point of maximal \(|v|\) in the arc, apply the Cauchy–Schwarz inequality to the integral of \(v'\) from the initial endpoint of \(I\), where \(v=0\). This gives
\[
             \int(v')^2\ge\frac{\|v\|_\infty^2}{\delta}.
 \tag{34}
\]
The constant \(C\) in (30) depends only on the original body. Choosing \(\delta>0\) sufficiently small therefore makes (30) strictly negative, since \(v\ne0\). First fix this variation and then take sufficiently small signed perturbation amplitudes, as in Section 7.3. This contradicts local minimality, completing the infinite-support case.

### 8.2. Finite common support

Suppose next that \(F\) is finite. By (31), all three measures are supported on the same finite list of angles, and each such direction has a strictly positive atom of both \(R_+\) and \(R_-\). The two lids are genuine polygons: on every interval between consecutive atoms \(h+h''=0\), so the unique supporting point is constant there, and the atom at an angle is the length of the edge whose outward normal is that angle. These facts follow from the standard support-map identity \(d(x_h)=e^\perp dR_h\), or by its distributional version and one-sided limiting support points. Each polygon has the identical ordered list of edge normals, with at least three directions. The hull is therefore a simple combinatorial prism with parallel caps: the support functions of all intermediate horizontal sections are the corresponding Minkowski interpolates (7), and each edge interval and each vertex has the same normal fan at every height. In particular each lateral face joins corresponding edges, and each genuine lateral edge joins two corresponding vertices in the opposite caps. Exactly two lateral faces and one cap meet at each of its endpoints.

Choose one such genuine lateral edge \(E\) of length \(l>0\). Let \(n_1,n_2\) be its adjacent outward unit normals in three dimensions, and \(b_1,b_2\) their support numbers, so that \(n_i\cdot x=b_i\) along \(E\). These two normals are linearly independent and perpendicular to the direction of \(E\), by the nondegeneracy of the lateral edge. For small \(\epsilon>0\), intersect \(P\) with the additional inward halfspace
\[
       (n_1+n_2)\cdot x\le b_1+b_2-\epsilon.
 \tag{35}
\]
This truncates only a neighborhood of \(E\). At every old vertex not on \(E\), at least one of the two defining inequalities is strict, and there are finitely many such vertices. Thus all those vertices remain strictly inside (35) for small enough \(\epsilon\). The new vertices are exactly the intersections of the new plane with the old edges having one endpoint on \(E\) and the other strictly inside (35): this elementary halfspace-cut description follows by taking the minimal old face containing a new vertex and intersecting it with the cutting plane. The minimal old face must have dimension one, since the plane strictly cuts the relative interior of that face and reduces dimension by one. Each endpoint of \(E\) is simple, so the two other edges incident to it lie in the corresponding cap. Hence every new vertex lies in a cap plane; the truncated polyhedron is again the convex hull of its two exposed planar caps, both of positive area for small enough \(\epsilon\). This is an admissible nearby two-lid can.

Here is the exact first-order change of area and volume. In the perpendicular plane to the direction of \(E\), use affine coordinates
\[
                u=b_1-n_1\cdot x,\qquad
                v=b_2-n_2\cdot x .
\]
Their linear parts form an invertible coordinate system on that plane, and both are constant along lines parallel to \(E\). The removed portion is described transversely by the triangle \(u\ge0,v\ge0,u+v<\epsilon\). At any transverse point of this triangle the length of its longitudinal interval segment within the original cap planes equals \(l+O(\epsilon)\), uniformly. Indeed both perpendicular offsets are \(O(\epsilon)\), the direction of \(E\) has nonzero vertical component because it joins the distinct parallel lids, and intersections with the two cap planes therefore depend affinely on the perpendicular offset. All other lateral face inequalities are strictly slack throughout the compact edge \(E\), including its endpoints, and remain inactive within this shrinking neighborhood. It follows that the removed volume is \(O(\epsilon^2)\). The removed portions of the original caps are also \(O(\epsilon^2)\) in area, by the same affine transverse coordinates on each cap.

In the Euclidean perpendicular plane, let \(\epsilon w_1,\epsilon w_2\) be the lengths of the respective two triangle segments from the old wedge vertex to the cut endpoints, and \(\epsilon w_0\) the distance between the cut endpoints. These constants are strictly positive and \(w_0<w_1+w_2\) by strict triangle inequality for the nondegenerate triangle. Each longitudinal swept segment is perpendicular to that transverse plane, so orthogonal slicing gives removed lateral areas
\[
        l\,\epsilon w_1+O(\epsilon^2),\qquad
        l\,\epsilon w_2+O(\epsilon^2)
\]
and new lateral face area \(l\,\epsilon w_0+O(\epsilon^2)\). Thus the change in total surface area is
\[
      -l(w_1+w_2-w_0)\epsilon+O(\epsilon^2),
\]
which is strictly negative to first order, while the volume loss is only \(O(\epsilon^2)\). The quotient \(S^3/V^2\) therefore strictly decreases for all sufficiently small positive \(\epsilon\). The truncated cans converge in Hausdorff distance (and their lids converge uniformly in support) to the original can. This contradicts local minimality in the full two-lid class. The argument adds a side to the lids, so it does not claim nonlocal optimality within a fixed finite combinatorial class.

The two cases show that (31) is incompatible with local minimality. Since \(\mu\le\sigma\), its support is always contained in the support of \(\sigma\); this containment must now be proper at a local minimum. Take a support point of \(\sigma\) outside the closed support of \(\mu\) and an open interval about it disjoint from the latter support. Equation (32) follows, with mutual singularity given by the density argument after (30). In particular mutually absolutely continuous measures would have strictly positive Radon–Nikodym densities relative to \(\sigma\) at \(\sigma\)-almost every direction; their common submeasure would then have the same support as \(\sigma\), which has been excluded. This concludes the proof of Theorem 3.

The combined obstruction still permits many nontrivial nonsmooth configurations, and neither the optimal shape nor the exact value of the unrestricted parallel-lid infimum has been determined.

## Source scope and verification

The exact historical question and the earlier rounded-triangle and oscillatory cylinder examples are recorded in the modern compilation above. The present necessary-curvature theorem concerns arbitrary convex lids with identical common and total curvature supports; neither the unrestricted optimal can nor its quotient is claimed. The contemporary targeted source search found the stated examples but no matching curvature-separation theorem; broader registry checks and the existing research repository did not surface a matching result. The already published companion concerns global infima restricted to fixed finite parallel-base combinatorial prism classes, not the local arbitrary-lid question here.

Independent cold mathematical reconstructions checked the smooth proof, the arbitrary-measure identities and feasible variations, and the strengthened infinite/finite common-support cases. The full-scope proof and its exact first- and second-order coefficients were also independently reconstructed in the final review. The proof is analytic, with no numerical optimization or computer-assisted inequality needed.
