# No finite collection of hyperplane X-rays determines convex bodies in R^n, n≥3

## A convex switching construction with volume-preserving sheared caps

### Theorem

Let \(n\ge3\), and let \(u_1,\ldots,u_m\) be an arbitrary finite list of nonzero covectors in \(\mathbb R^n\). There are two distinct full-dimensional compact convex polytopes \(K_+,K_-\) such that for every \(i\) and every real number \(s\),
\[
 \mathcal H^{n-1}(K_+\cap\{u_i\cdot x=s\})
 =
 \mathcal H^{n-1}(K_-\cap\{u_i\cdot x=s\}).
\tag{1}
\]
They may both be chosen origin-symmetric and arbitrarily close to the unit ball in Hausdorff distance. Section 8 also gives distinct origin-symmetric smooth positively curved bodies with the same prescribed X-rays, equally close to the ball. Thus no finite prescribed directions of \((n-1)\)-dimensional X-rays determine every convex body, even among origin-symmetric polytopes. In particular this answers the hyperplane-X-ray problem for \(\mathbb R^3\) posed explicitly in Gardner's *Unsolved Problems I*, slide 9, dated August 20, 2013 (https://aimath.org/pastworkshops/talks/gardner_richard.pdf#page=9). The second bullet on that slide is separate from Gardner's Problem 2.1 about ordinary line X-rays in general position; the latter is not answered here.

In fact the construction works for finite beam subspaces \(E_i\) of dimensions at least two whenever \(\dim(E_i\cap E_j)\ge1\) for all distinct \(i,j\). In that setting, the corresponding X-ray is the function on \(E_i^\perp\) giving \(\mathcal H^{\dim E_i}\) of each translated \(E_i\)-section. Hence it works in particular for arbitrary finite prescribed \(k\)-dimensional X-rays in \(\mathbb R^n\) whenever \(n/2<k<n\). The theorem is about arbitrary fixed finite collections, not the existence of a finite list chosen adaptively for a given body or uniqueness of a generic polytope in a bounded-vertex parameter family.

The proof starts from an ordinary Boolean switching pattern but takes a quadratic rather than a linear embedding of its vertices. This puts all switching sites in strictly exposed position. The local caps are *not* simply translated identical sets: their different orientations are necessary for global convexity. An explicit family of determinant-one shears makes their orientations compatible with the support geometry while preserving the exact relevant fiber measures along each Boolean edge.

## 1. Generic auxiliary linear data

We state the construction for the stronger subspace hypothesis. Let \(E_1,\ldots,E_m\) be linear subspaces of \(\mathbb R^n\) with
\[
 2\le \dim E_i\le n-1,\qquad E_i\cap E_j\ne\{0\}\quad(i\ne j).
\tag{2}
\]
Repeated subspaces may be removed; if the list is empty the conclusion is immediate from any distinct polytopes. Let \(m\ge1\) henceforth. Hyperplane X-rays correspond to \(E_i=u_i^\perp\); for \(n\ge3\) they satisfy (2) even for arbitrary nonparallel covectors.

Choose a unit vector \(e\) such that its orthogonal projection onto every \(E_i\) is nonzero and onto every \(E_i\cap E_j\) is nonzero. This is possible because each excluded condition specifies a proper linear subspace of possible \(e\)'s, and a finite union of proper linear subspaces cannot fill \(\mathbb R^n\). Let \(H=e^\perp\). Each \(E_i\cap H\) has dimension \(\dim E_i-1\ge1\).

Choose \(a\in H\) whose scalar product is not identically zero on any \(E_i\cap H\). Again this avoids a finite union of proper subspaces of \(H\). In particular, the restrictions of \(a\cdot x\) and \(e\cdot x\) to \(E_i\) are linearly independent: the latter is nonzero by the choice of \(e\), while the former is nonzero on its kernel \(E_i\cap H\).

Choose \(b>0\) such that
\[
 n_0=a+be
\tag{3}
\]
has nonzero projection onto every pair intersection \(E_i\cap E_j\). For each pair the condition that \(n_0\) vanish on that subspace excludes at most one \(b\), since \(e\) is nonzero as a functional there. For each \(i\), the restrictions of \(a\) and \(n_0\) to \(E_i\) are linearly independent, because \(b>0\). Thus \(a\) is nonzero on \(E_i\cap n_0^\perp\). Also \(n_0\notin E_i^\perp\), a fact used to handle sections on boundaries.

Set \(\lambda_i=2^i\), \(1\le i\le m\). Choose vectors
\[
 v_i\in E_i\cap H,\qquad W_i\in E_i\cap n_0^\perp,\qquad
 a\cdot v_i=a\cdot W_i=\lambda_i.
\tag{4}
\]
The preceding nonvanishing properties ensure these choices by scalar rescaling. They imply
\[
 e\cdot v_i=0,\qquad e\cdot W_i=-\lambda_i/b.
\tag{5}
\]
For every \(i<j\) choose \(w_{ij}\in E_i\cap E_j\) so that
\[
 n_0\cdot w_{ij}=-\lambda_i\lambda_j/b.
\tag{6}
\]
This is possible by the nonzero projection condition in (3). Finally choose an arbitrary vector \(w_0\) with
\[
 n_0\cdot w_0=-\frac1{2b}\sum_{i=1}^m\lambda_i^2.
\tag{7}
\]
No rationality is required for the theorem; for rational subspaces the choices can all be made rational, including a rational unit \(e\) by density of rational sphere points, and rational \(b\).

## 2. Quadratic Boolean sites and their exact strict support

Index \(2^m\) signs by \(\sigma=(\sigma_1,\ldots,\sigma_m)\in\{-1,1\}^m\); write \(\sigma^{(i)}\) for \(\sigma\) with its \(i\)-th sign reversed. Define
\[
 x_\sigma=\sum_i\sigma_i\lambda_i,\quad
 V_\sigma=\sum_i\sigma_i v_i,\quad
 U_\sigma=\sum_i\sigma_i W_i,\quad
 Q_\sigma=w_0+\sum_{i<j}\sigma_i\sigma_jw_{ij}.
\tag{8}
\]
The numbers \(x_\sigma\) are pairwise distinct. Indeed if a difference of two sums were zero, divide by two and take the largest index with nonzero coefficient in \(\{-1,0,1\}\); its power of two strictly exceeds the sum of all smaller powers. For a small real \(t>0\), define
\[
 p_\sigma=tU_\sigma+t^2Q_\sigma,\qquad
 n_\sigma=n_0-tx_\sigma e.
\tag{9}
\]
Flipping sign \(i\) changes \(U_\sigma\) by a multiple of \(W_i\in E_i\), and each changed quadratic summand \(w_{ij}\) belongs to \(E_i\). Hence
\[
 p_{\sigma^{(i)}}-p_\sigma\in E_i.
\tag{10}
\]
This is the switching property: the two sites lie in the same translated \(E_i\)-fiber.

The additional quadratic terms make every site strictly exposed, something the usual linear subset-sum switching pattern cannot accomplish with arbitrarily many directions in a fixed dimension. By (4)–(7),
\[
 \begin{aligned}
 n_0\cdot p_\sigma
  &=-\frac{t^2}{2b}\left(\sum_i\lambda_i^2+
                   2\sum_{i<j}\sigma_i\sigma_j\lambda_i\lambda_j\right)
    =-\frac{t^2 x_\sigma^2}{2b},\\
 e\cdot p_\sigma&=-t x_\sigma/b+t^2 e\cdot Q_\sigma.
 \end{aligned}
\tag{11}
\]
For any \(\tau\ne\sigma\), substitution into (9) yields the exact formula
\[
 n_\sigma\cdot(p_\tau-p_\sigma)
 =-\frac{t^2}{2b}(x_\tau-x_\sigma)^2
        -t^3 x_\sigma e\cdot(Q_\tau-Q_\sigma).
\tag{12}
\]
The first term is strictly negative. There are finitely many ordered pairs, and coefficients of the third-order remainder are fixed. Thus for all sufficiently small positive \(t\), simultaneously
\[
  n_\sigma\cdot(p_\tau-p_\sigma)<0\quad(\tau\ne\sigma).
\tag{13}
\]
For example, bound the absolute third-order coefficient by \(C\), take minimum squared difference \(\Delta>0\), and choose \(tC<\Delta/(4b)\) when \(C>0\). Also take \(t\) sufficiently small that \(n_\sigma\notin E_i^\perp\) for all \(\sigma,i\), by continuity from \(n_0\). We fix such a \(t\). Formula (13) proves every \(p_\sigma\) is distinct and an exposed vertex of their convex hull, with strict exposing normal \(n_\sigma\).

## 3. Compatible cap shears

Define an invertible linear map
\[
 M_\sigma=I+tV_\sigma\otimes e,
 \qquad (V\otimes e)(z)=V(e\cdot z).
\tag{14}
\]
Since \(e\cdot V_\sigma=0\), its rank-one perturbation squares to zero, so
\[
 M_\sigma^{-1}=I-tV_\sigma\otimes e,\qquad
 \det M_\sigma=1,\qquad M_\sigma^{-T}n_0=n_0-te(V_\sigma\cdot n_0)=n_\sigma.
\tag{15}
\]
Here \(V_\sigma\cdot n_0=a\cdot V_\sigma=x_\sigma\). Also
\[
 \operatorname{im}(M_{\sigma^{(i)}}-M_\sigma)\subset E_i.
\tag{16}
\]
The difference is a scalar multiple of \(v_i\otimes e\).

Let \(D\) be a full-dimensional, shallow simplex with base an \((n-1)\)-simplex in \(n_0^\perp\) containing zero in its relative interior, and apex \(h e\) for \(h>0\). Because \(n_0\cdot e=b>0\), the apex is strictly above the base. Choose the base fixed and initially \(h\) a small variable. Write
\[
 D=\{z:n_0\cdot z\ge0,\ \ell_j(h)\cdot z\le c_j(h),\ 1\le j\le n\},
\tag{17}
\]
where the \(\ell_j(h)\) are outward normal covectors of its \(n\) nonbase facets. One can choose their scale so
\[
  \ell_j(h)\longrightarrow n_0,\qquad c_j(h)>0,\qquad h\downarrow0 .
\tag{18}
\]
To see this directly, let \(\varphi_j:n_0^\perp\to\mathbb R\) be the linear functionals describing the fixed base simplex by \(\varphi_j(y)\le1\) (each facet constant can be made 1 because zero is strictly interior). Extend each \(\varphi_j\) linearly to \(\mathbb R^n\) by \(\varphi_j(e)=0\), a valid extension because \(e\notin n_0^\perp\). Every point has unique coordinates \(z=y+re\) with \(y\in n_0^\perp\), \(r=(n_0\cdot z)/b\). The cap is precisely \(r\ge0,\ \varphi_j(y)+r/h\le1\). Indeed these inequalities force \(r/h\le1\) (the base is bounded, so no vector has all \(\varphi_j(y)<0\)), and for \(r/h<1\) they mean \(y/(1-r/h)\) lies in the base. At \(r/h=1\) they force \(y=0\). Multiplying by \(hb\) gives
\(\ell_j(h)=n_0+hb\varphi_j\), \(c_j(h)=hb>0\), with (18).

For each \(\sigma\), define \(\ell_{\sigma j}=M_\sigma^{-T}\ell_j(h)\). By (15), (18), \(\ell_{\sigma j}\to n_\sigma\) as \(h\downarrow0\). By the finite strict inequalities (13), choose positive \(h\) small enough that
\[
 \ell_{\sigma j}\cdot(p_\tau-p_\sigma)<0
 \quad(\tau\ne\sigma,\ 1\le j\le n).
\tag{19}
\]
The same choice can keep every \(\ell_{\sigma j}\notin E_i^\perp\) if desired, but only the base normal nonannihilation \(n_\sigma\notin E_i^\perp\) is necessary below. Fix the reference cap \(D\) and \(h\).

For a scale \(\varepsilon>0\), put
\[
 D_\sigma=p_\sigma+\varepsilon M_\sigma D.
\tag{20}
\]
Its base outward halfspace (the side containing the simplex) is
\(B_\sigma^+=\{x:n_\sigma\cdot(x-p_\sigma)\ge0\}\);
the opposite closed halfspace is \(B_\sigma^-=\{x:n_\sigma\cdot(x-p_\sigma)\le0\}\).
The other \(n\) defining halfspaces are
\[
 L_{\sigma j}=\{x:\ell_{\sigma j}\cdot(x-p_\sigma)\le\varepsilon c_j(h)\}.
\tag{21}
\]
Thus \(D_\sigma=B_\sigma^+\cap\bigcap_jL_{\sigma j}\), exactly.

Choose \(\varepsilon>0\) sufficiently small that the simplices are pairwise disjoint (even their closures), and such that for \(\sigma\ne\tau\) every point of \(D_\tau\) lies strictly in \(B_\sigma^-\) and strictly in every \(L_{\sigma j}\). This follows uniformly from (13), (19) and the fact each \(D_\tau\) converges to \(p_\tau\) as \(\varepsilon\downarrow0\); all families are finite.

The local simplex geometry has been oriented to respect strictly exposing normals. Crucially it still has the exact switching X-ray property. For fixed index \(i\), the affine map from \(D_\sigma\) to \(D_{\sigma^{(i)}}\) is
\[
 A_{\sigma i}(x)=p_{\sigma^{(i)}}+
 M_{\sigma^{(i)}}M_\sigma^{-1}(x-p_\sigma).
\tag{22}
\]
Equations (10), (16) show \(A_{\sigma i}(x)-x\in E_i\) for every \(x\), because
\(M_{\sigma^{(i)}}M_\sigma^{-1}-I=(M_{\sigma^{(i)}}-M_\sigma)M_\sigma^{-1}\)
has image in \(E_i\). And \(\det DA_{\sigma i}=1\) by (15). Hence it preserves each translated fiber of \(E_i\) individually and preserves Euclidean \(\dim E_i\)-volume on the fiber. For the latter assertion, decompose orthogonally \(\mathbb R^n=E_i^\perp\oplus E_i\): the linear part has block form \(\begin{pmatrix}I&0\\ C&D_i\end{pmatrix}\) because the first orthogonal projection remains unchanged, so its total determinant is \(\det D_i=1\). The restriction to any affine fiber has that same determinant with respect to orthonormal coordinates on \(E_i\). In particular, for every \(y\in E_i^\perp\),
\[
 \mathcal H^{\dim E_i}(D_\sigma\cap(y+E_i))
 =
 \mathcal H^{\dim E_i}(D_{\sigma^{(i)}}\cap(y+E_i)).
\tag{23}
\]
This holds on every fiber, without relying on distributional or almost-everywhere equality.

## 4. Exact convex gluing and parity cancellation

Choose a large closed cube \(C\) with every \(D_\sigma\) in its interior. Define the common host
\[
 P=C\cap\bigcap_{\sigma,j} L_{\sigma j}.
\tag{24}
\]
This is a compact convex polyhedron. Every \(D_\sigma\) lies in \(P\) by the self-inequalities (21) and the strict other-site properties. Moreover
\[
 P\cap B_\sigma^+=D_\sigma
\tag{25}
\]
for every site. The inclusion \(\subset\) follows from the own \(n\) side halfspaces in (24) together with the base halfspace, which by (17)–(21) already define exactly the cap. The opposite inclusion follows from containment in \(P\) and the base inequality.

Let \(\chi(\sigma)=\prod_i\sigma_i\). Construct two compact convex polytopes by truncating alternating caps:
\[
 K_+=P\cap\bigcap_{\chi(\sigma)=-1}B_\sigma^-,
 \qquad
 K_-=P\cap\bigcap_{\chi(\sigma)=+1}B_\sigma^-.
\tag{26}
\]
Both are full dimensional: the average of all \(p_\sigma\) satisfies each base inequality strictly by (13), since there are \(2^m\ge2\) sites, and satisfies each side inequality strictly by (19) and the positivity of \(\varepsilon c_j(h)\) at its own site. It lies in the interior of \(C\); thus a small open ball about the average lies in both polytopes.

By (25) and the strict disjointness properties, removing a cap affects no other cap. More precisely, on the complement of the union of base hyperplanes \(\{n_\sigma\cdot(x-p_\sigma)=0\}\) we have the pointwise identity
\[
 {\bf1}_{K_+}(x)-{\bf1}_{K_-}(x)
       =\sum_\sigma\chi(\sigma){\bf1}_{D_\sigma}(x).
\tag{27}
\]
Indeed if \(x\notin P\) all terms vanish, if \(x\in P\) is in none of the \(D_\sigma\) both polytopes contain it, and otherwise it belongs to exactly one cap strictly above its base and is retained by precisely the specified sign. The polytopes are distinct since each cap has nonempty interior and there are both signs.

For any index \(i\), every base hyperplane has intersection of \(\dim E_i\)-volume zero with every translated \(E_i\)-fiber, since \(n_\sigma\notin E_i^\perp\) makes its restriction to \(E_i\) a nonzero functional. Therefore integrate (27) on any fiber \(y+E_i\), pair \(\sigma,\sigma^{(i)}\), use opposite parity and (23), and obtain
\[
 \mathcal H^{\dim E_i}(K_+\cap(y+E_i))
 =
 \mathcal H^{\dim E_i}(K_-\cap(y+E_i)).
\tag{28}
\]
This proves equality at every fiber, including any exceptional endpoint slices. In the hyperplane case \(E_i=u_i^\perp\), every affine hyperplane \(u_i\cdot x=s\) is one such translated fiber, giving (1).

Thus the prescribed finite X-rays cannot determine the convex body even in the subclass of polytopes. In \(\mathbb R^2\) our intersection hypothesis fails for two distinct line beams; this is consistent with the classical four-direction uniqueness theorem in the plane.

## 5. Origin-symmetric refinement

We retain the notation of Sections 1–3, choosing the already small \(t\) additionally so \(n_\sigma\cdot e> b/2>0\) for all sites. Let \(R>0\) be large. Translate all sites and caps by \(Re\), and add their reflections through the origin:
\[
 p_{\sigma,+}=Re+p_\sigma,\quad n_{\sigma,+}=n_\sigma,\qquad
 p_{\sigma,-}=-p_{\sigma,+},\quad n_{\sigma,-}=-n_\sigma .
\]
Similarly use side normals \(\ell_{\sigma j,+}=\ell_{\sigma j}\), \(\ell_{\sigma j,-}=-\ell_{\sigma j}\), and use the same side offsets \(\varepsilon c_j(h)\). Because \(\ell_{\sigma j}\to n_\sigma\) as \(h\downarrow0\), choose the shallow parameter \(h\) in Section 3 also with \(\ell_{\sigma j}\cdot e>b/4\) for all \(\sigma,j\). Then for a positive cluster site and any negative cluster site the base and side normal scalar product inequalities (13), (19) are strict for all sufficiently large \(R\), as each cross difference has term \(-2Re\) plus a fixed bounded difference, and the positive-cluster normals have positive \(e\)-component. The reflected inequalities hold by negation. Within-cluster inequalities are unchanged. The normals at negative sites still do not annihilate \(E_i\).

Choose \(\varepsilon\) small enough for the cross-site strict containment as well as the previous same-cluster requirements. Use the translated caps \(D_{\sigma,+}=Re+D_\sigma\) and reflected caps \(D_{\sigma,-}=-D_{\sigma,+}\). The host intersection of all side halfspaces and large centered cube is origin-symmetric; give both reflected sites the same parity \(\chi(\sigma)\). The average of all sites is now zero; the strict inequalities ensure an open neighborhood of zero in both truncations. The affine pairing (22) translated to the positive cluster and reflected to the negative cluster still preserves each translated \(E_i\)-fiber and its measure separately (conjugating an affine map by negation preserves the property \(A(x)-x\in E_i\) and determinant1). Thus parity cancellation holds within each cluster. Both polytopes are origin-symmetric, distinct and have the same prescribed X-rays. This is a stronger conclusion than nonuniqueness up to translation or central reflection.

## 6. Optional rational data and proximity to a round ball

If all \(E_i\) are rational subspaces, the construction may make all choices rational: choose a rational unit \(e\) using density of rational sphere points and the finite strict avoidance conditions; then the generic \(a,b\), rational linear solutions (4),(6),(7), and small \(t,h,\varepsilon\) can all be rational. Pick rational base vertices in \(n_0^\perp\), a rational bounding cube and rational translation length \(R\) in the symmetric case. All halfspace inequalities have rational coefficients and resulting vertices are rational (as intersections of rational independent active constraints). No complexity bound is asserted.

The proof can also place nonuniqueness examples arbitrarily close to a round ball; here is a precise modification avoiding a false claim of exact ambiguity *with* the ball itself. Write \(z_0=n_0/|n_0|\), a point of the unit sphere. For the symmetric construction translate the positive cluster by \(z_0\) instead of \(Re\), and reflect. For all sufficiently small \(t\), cross-cluster inequalities are automatic since the dominating scalar products tend to \(-2n_0\cdot z_0=-2|n_0|\) (and similarly side normals after making \(h\) sufficiently small). Each positive site \(z_0+p_\sigma\) tends to \(z_0\), all its base and side normals tend to \(n_0\) as \(t,h\to0\), and the negative sites and normals tend to their negatives. The side and base hyperplanes tend to the supporting tangent planes of the unit ball at \(\pm z_0\). In particular for any prescribed \(\delta>0\), all these closed inward halfspaces contain \((1-\delta)B^n\) once \(t,h,\varepsilon\) are sufficiently small, by continuity of their signed support distances from zero and positive limiting distance 1. Here \(t\) is chosen first to meet (13), then \(h\) for (19), then \(\varepsilon\) for strict cap containment; each can be taken arbitrarily small. All caps themselves lie inside \((1+\delta/2)B^n\) for sufficiently small parameters. Replace the bounding cube by an origin-symmetric compact polytope \(C_\delta\) containing \((1+\delta/2)B^n\) and contained in \((1+\delta)B^n\). Such a polytope is obtained from finitely many symmetric supporting halfspaces with directions forming a sufficiently fine spherical net; the radius ratio tends to one as the net mesh tends to zero. Then the exact proof of (25) persists, as all caps are contained in \(C_\delta\). Both truncations contain \((1-\delta)B^n\) and lie in \((1+\delta)B^n\). Their Hausdorff distances to the unit ball are at most \(\delta\). They are distinct from each other and origin-symmetric, and have equal X-rays in the prescribed finite directions. This does not assert that either one shares the exact X-rays of the ball.

## 7. Source and distinction

* R. J. Gardner, *Unsolved Problems I*, AIM workshop presentation, slide 9, dated August 20, 2013, https://aimath.org/pastworkshops/talks/gardner_richard.pdf#page=9 . The precise second bullet asks whether finitely many directions in \(\mathbb R^3\) can determine every convex body via its two-dimensional X-rays orthogonal to those directions. The first bullet is a separate ordinary line-X-ray problem in general position; no solution of that first bullet is claimed. 
* R. J. Gardner, *Geometric Tomography*, 2nd edition (Cambridge, 2006), author update version 3.0, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf . The book's Problem 2.1, cited in Gardner–Kiderlen's Oberwolfach account, is about ordinary line X-rays in seven directions in general position, not the hyperplane question. It remains distinct and is not solved here. Our exact historical source is the second bullet of AIM slide 9.
* Classical switching components are standard in discrete tomography; the affine Boolean subset-sum pattern alone does not put exponentially many points in strictly exposed position in fixed dimension. The decisive extra features here are the quadratic correction (11)–(13), the volume-preserving orientation shears (14)–(16), and the exact host gluing (24)–(27). The usual planar uniqueness theorem is not contradicted because distinct line subspaces of dimension one fail (2).
* Our earlier Gardner finite generic-polytope result, immutable own source aed21131a21d09ac700e9bc333640b05efc491ad, Geometry/Gardner-TwoXRayProblem-ExactPolygonDecision-AlgebraicGenericPolytopeReconstruction-20270101/paper.md, directly inspected, treats algebraically generic labeled \(N\)-vertex polytopes determined by \(n\) independent hyperplane X-rays among polytopes with at most \(N\) vertices. The current construction produces special nongeneric polytopes and imposes no vertex bound. It is consistent with that theorem and distinct from it. 
* Source-current scope: direct indexed AIM primary slide9 expressly asks the hyperplane question and bears the August 20, 2013 date. The direct PDF URL was accessible via the indexed primary text but shell downloading was blocked; the exact bullet and date were visible. Current targeted independent searches for arbitrary finite hyperplane X-rays and smooth convex nonuniqueness found no exact result. Live WRS 14,045 and AIRR 5,298 registry broad X-ray aliases produced only the adjacent AIRR ARR-2026-40F2JGWPWE9PR905 (Daurat–Gardner ridge-function and planar four-direction switching, abstract explicitly concerns convex versus arbitrary measurable/nonconvex sets), not the present two-convex-body hyperplane result. Classical discrete switching and planar convex uniqueness are credited as antecedents. The own repository head aed21131a21d09ac700e9bc333640b05efc491ad broad Gardner/X-ray/tomography path screen found only the exact earlier generic finite-vertex reconstruction scope cited above, not this result. No unrestricted uniqueness theorem for lower-dimensional subspace X-rays is claimed.

## 8. Smooth positively curved switching bodies

The polytope construction also gives genuinely smooth, positively curved counterexamples; no rounding of the finished polytopes (which could change their X-rays) is used.

**Theorem (smooth strengthening).** Under (2), the two convex bodies with equal prescribed X-rays can both be chosen origin-symmetric, of class \(C^\infty_+\) (a smooth boundary with strictly positive principal curvatures everywhere), and arbitrarily close to the unit Euclidean ball in Hausdorff distance. They are distinct. No claim of closeness of every derivative of their support functions to the sphere is made.

### 8.1. A smooth convex maximum preserving isolated branches

For a finite number \(N\) of real coordinates, take an even, permutation-invariant \(C^\infty\) nonnegative probability kernel \(\mu_\rho\) supported in \(\{w:\max_j |w_j|\le\rho\}\), for example a product of identical even compactly supported scalar mollifiers. Set
\[
 S_\rho(z_1,\dots,z_N)=\int_{\mathbb R^N}\max_j(z_j+w_j)\,\mu_\rho(w)\,dw .
\tag{29}
\]
It is smooth by convolution, convex and nondecreasing in each coordinate, and invariant under coordinate permutations. It satisfies \(S_\rho(z+c{\bf1})=S_\rho(z)+c\), and Jensen's inequality with zero mean of \(w\), together with the support bound, gives
\[
 \max_j z_j\le S_\rho(z)\le\max_j z_j+\rho.
\tag{30}
\]
If one coordinate \(z_j\) exceeds all other coordinates by more than \(2\rho\), it remains the maximizing coordinate throughout the kernel support, so
\[
 S_\rho(z)=z_j+\int w_j\,\mu_\rho(w)\,dw=z_j .
\tag{31}
\]
In particular, if all smooth functions \(F_j:\mathbb R^n\to\mathbb R\) have Hessians bounded below by a common positive multiple \(\mu I\), the function \(S_\rho(F_1,\ldots,F_N)\) has the same Hessian lower bound. Indeed each \(F_j-\mu|x|^2/2\) is convex, monotonicity and convexity of \(S_\rho\) imply their composition is convex (apply coordinatewise convexity at a line segment, then convexity of \(S_\rho\)), and the common translation identity of \(S_\rho\) adds back \(\mu|x|^2/2\).

### 8.2. Site quadratics and exact local perturbations

Fix a desired \(0<\delta<1/4\). Use the sites and normals of Sections 1–2 and their determinant-one shears, with \(t\) sufficiently small. For symmetry use the two clusters centered at \(\pm z_0\), \(z_0=n_0/|n_0|\), as at the end of Section 6. Denote their sites by \(P_{\sigma,+}=z_0+p_\sigma\), \(P_{\sigma,-}=-P_{\sigma,+}\), and their normals by \(n_{\sigma,+}=n_\sigma\), \(n_{\sigma,-}=-n_\sigma\). We use the same shears with the sign convention
\[
 G_{\sigma,+}(z)=P_{\sigma,+}+M_\sigma z,\qquad
 G_{\sigma,-}(z)=-G_{\sigma,+}(z).
\tag{32}
\]
All cross-site strict exposure inequalities hold, as shown in Section 6. The affine map \(G_{\sigma^{(i)},s}\circ G_{\sigma,s}^{-1}\), \(s=\pm\), preserves each translated \(E_i\)-fiber and its \(\dim E_i\)-volume exactly as before; in the negative cluster this is conjugation of the positive-cluster map by \(-I\). No assumption about the sign of the determinant of \(G_{\sigma,-}\) is necessary: the pairing determinant is still exactly 1.

Define a reference smooth strictly convex function
\[
 F(z)=n_0\cdot z+\kappa |z|^2,\qquad \kappa>0.
\tag{33}
\]
Each site constraint is \(F_{\sigma,s}(x)=F(G_{\sigma,s}^{-1}(x))\). Its linear term equals \(n_{\sigma,s}\cdot(x-P_{\sigma,s})\), by (15),(32). For distinct site labels \(j,k\), the strict exposure inequalities say the linear term of \(F_j(P_k)\) is strictly negative. Since the list is finite, choose \(\kappa>0\) sufficiently small that \(F_j(P_k)<0\) for every \(j\ne k\). (The quadratic term is nonnegative, finite at each of these pairs.) Meanwhile \(F_j(P_j)=0\). Include also the common constraint
\[
 F_0(x)=|x|^2-(1+\delta/2)^2 .
\tag{34}
\]
Every site is inside the latter ball for sufficiently small \(t\), so \(F_0(P_j)<0\).

We require all site constraints to be strictly negative on the closed inner ball of radius \(1-\delta\). At \(t=0\) each linear constraint is \(n_0\cdot (x-z_0)\) or its reflected version, bounded above by \(-\delta|n_0|\) on that ball. Since the lists of parameters (9),(32) converge to their \(t=0\) values, choose \(t>0\) sufficiently small that the linear terms are uniformly at most \(-\delta |n_0|/2\) there. Then choose \(\kappa\) small as above and additionally so that all the quadratic terms of (33) at these transformed points are at most \(\delta|n_0|/4\), possible since all affine inverse maps are bounded on the compact inner ball. The extra constraint (34) is also strictly negative on the inner ball. Thus these constraints have a common strictly negative margin there.

Choose a small radius \(r>0\) in reference coordinates so that all sets \(G_j(\overline{B(0,r)})\) are pairwise disjoint and are contained in neighborhoods of their sites on which their own constraint \(F_j\) dominates every other \(F_k\), including \(F_0\), by a fixed positive number \(\gamma\). This follows from the strict site values, continuity and finiteness. Take \(r\) also small enough that these neighborhoods avoid \((1-\delta)B^n\), possible because all site norms tend to 1 and were chosen larger than \(1-\delta\). Fix a nonnegative smooth function \(\psi\) supported in \(B(0,r)\), with \(\psi(0)>0\). 

For each parity assignment, modify the site constraints by
\[
 \begin{array}{ll}
 F_{j,+}=F_j+\eta\psi(G_j^{-1}(\cdot))\text{ if }\chi(\sigma)=-1,
 &F_{j,+}=F_j\text{ otherwise},\\
 F_{j,-}=F_j+\eta\psi(G_j^{-1}(\cdot))\text{ if }\chi(\sigma)=+1,
 &F_{j,-}=F_j\text{ otherwise}.
 \end{array}
\tag{35}
\]
Here \(j=(\sigma,s)\), and reflected sites are assigned the same parity. The common \(F_0\) is unchanged. Select \(\eta>0\) sufficiently small that \(F+\eta\psi\) is strongly convex: its Hessian is \(2\kappa I+\eta\nabla^2\psi\), so a uniform lower bound \(\kappa I\) holds if \(\eta\sup\|\nabla^2\psi\|\le\kappa\). The unmodified \(F\) is also strongly convex. Composition with the fixed finite family of invertible affine maps means every function in (35), and \(F_0\), has Hessian bounded below by some common \(\mu I>0\). On the support of a modified constraint all other perturbation terms vanish by support disjointness. The modified constraint is increased, so it still dominates all other unchanged ones by at least \(\gamma\). This also holds for the unmodified assignment at that site.

Take a smoothing radius \(\rho<\gamma/2\), additionally smaller than the common strict negative margin of the unmodified constraints on the inner ball. There are no perturbations on the latter. Form the two smooth functions and their sublevel sets
\[
 \mathcal F_+(x)=S_\rho(F_0(x),\{F_{j,+}(x)\}_j),\quad
 \mathcal F_-(x)=S_\rho(F_0(x),\{F_{j,-}(x)\}_j),\qquad
 K_\pm^{\rm sm}=\{x:\mathcal F_\pm(x)\le0\}.
\tag{36}
\]
All functions are globally smooth and strongly convex with modulus at least \(\mu\) by Section 8.1. They are even, because negation permutes the reflected site constraints and preserves \(F_0\), and \(S_\rho\) is permutation-invariant. Equation (30) gives
\[
 (1-\delta)B^n\subset\operatorname{int}K_\pm^{\rm sm},\qquad
 K_\pm^{\rm sm}\subset (1+\delta/2)B^n .
\tag{37}
\]
The first inclusion uses strict negativity of every constraint plus \(\rho\), and the second uses \(S_\rho\ge F_0\). Thus both bodies are compact and have nonempty interiors. Their defining functions have nonzero gradients on the zero levels: a zero gradient of a differentiable convex function would be a global minimum, whereas their values are strictly negative on the inner ball. The implicit function theorem gives smooth boundaries and their second fundamental forms with the outward unit normal are the Hessian restricted to the tangent space divided by the gradient norm. Strong convexity makes those forms positive definite. So they belong to \(C^\infty_+\).

### 8.3. Exact fiber comparison

Outside the disjoint patch supports \(G_j(\operatorname{supp}\psi)\), all modified and unmodified constraint lists agree, so the two bodies agree. Inside each patch, its own constraint dominates by more than \(2\rho\); (31) makes the appropriate smooth maximum equal to precisely that constraint, in both assignments. Define the *same* bounded measurable reference difference set
\[
 D^{\rm sm}=\{z:F(z)\le0,\ F(z)+\eta\psi(z)>0\}.
\tag{38}
\]
It is contained in \(\operatorname{supp}\psi\), and has a nonempty open subset: \(\psi(0)>0\) and \(F(0)=0\) with \(\nabla F(0)=n_0\ne0\), so nearby points slightly below the surface have \(F<0<F+\eta\psi\).

The above branch identity proves the exact pointwise equality
\[
 {\bf1}_{K_+^{\rm sm}}(x)-{\bf1}_{K_-^{\rm sm}}(x)
   =\sum_{\sigma,s}\chi(\sigma){\bf1}_{G_{\sigma,s}(D^{\rm sm})}(x).
\tag{39}
\]
This includes boundaries because (38) uses the correct closed versus strict inequalities for the difference of the two closed sublevel sets. Under the affine pairing of (32) the regions \(G_{\sigma,s}(D^{\rm sm})\) and \(G_{\sigma^{(i)},s}(D^{\rm sm})\) correspond exactly. The affine map preserves every translated \(E_i\)-fiber and its Euclidean \(\dim E_i\)-volume, independent of the shape of the set being transported. Thus integration of (39) on every fiber and pairing opposite parities gives (28), now for \(K_\pm^{\rm sm}\) identically everywhere. They are distinct because the patches are disjoint and (38) has nonempty interior. Equation (37) proves arbitrary Hausdorff closeness to the ball. This completes the smooth strengthening without modifying the exact data by a rounding step.

## Verification receipt

The mathematical core of Sections 1–6 (21,695 bytes before date and attribution editorial) was independently cold reconstructed by the parent, comb, prior and discovery lanes; all HARD. The integrated Sections 1–8 (31,314 bytes before this attribution-only editorial) were independently reconstructed in full by the parent, and the new smooth-max argument was separately cold reconstructed by prior and discovery; HARD. The precise issues checked were generic subspace choices, exact quadratic exposure (12), rank-one determinant and all-fiber Jacobian, shallow simplex facet normals and host equality, boundary-null and symmetric cases, strong convexity of convolution maximum and exact isolated branches, perturbation supports and regular positive-curvature levels, and exact parity difference identity on every fiber. No analytic real-boundary claim is made: the exact localized smooth perturbations are not analytic and no analytic replacement has been established.
