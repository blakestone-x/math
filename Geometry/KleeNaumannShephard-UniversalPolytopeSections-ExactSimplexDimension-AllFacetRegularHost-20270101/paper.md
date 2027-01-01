# Universal similar sections of polytopes: the exact Klee dimension for every facet count

Blake Stone — January 1, 2027

## Abstract

Victor Klee's 1960 Problem K22 asks for the smallest dimension \(S_f(n,r)\) of a fixed bounded convex polyhedron containing every \(n\)-polytope with \(r+1\) facets as a proper section up to Euclidean similarity. We determine it exactly:
\[
S_f(n,r)=r+n-\left\lfloor\frac{r}{n+1}\right\rfloor\qquad(2\le n\le r).
\]
Moreover, if the host is required to be a regular simplex, the exact dimension is \(r+n\). The lower bound for arbitrary hosts uses flattened target polytopes to force a finite family of projected host cones in a space smaller by \(n-1\) dimensions. The projected sections shrink to the cone vertices, making homothety a redundant parameter; Klee's affine-class dimension theorem then yields the exact lower bound. For the matching construction, positively rescaled slack functions are grouped around a common anchor to yield independent homogeneous dependencies with finitely many sign patterns. A single bounded host has vertex neighborhoods realizing this finite family of slack cones, and graph completion of the induced Gram matrix adds only \(n-1\) Euclidean directions. In particular all \(n\)-simplexes require and admit a \(2n\)-dimensional bounded polyhedral host, extending the triangle obstruction of G. C. Shephard.

## 1. Statements and historical scope

Throughout a polytope means a compact convex polyhedron, and the dimension of each body is the dimension of its affine hull. A proper section \(P\cap E\), where \(E\) is an affine flat, is one for which \(E\) intersects the relative interior of the host \(P\). Two bodies are similar if a positive scalar times a Euclidean isometry followed by translation carries one onto the other, including the possibility of an ambient change of dimension through an isometric affine inclusion. Facets are the maximal proper faces.

Write \(S_f(n,r)\) for Klee's least dimension of a bounded convex polyhedron which contains every \(n\)-polytope with \(r+1\) facets, up to similarity, as a proper section. It is not required that the host have only \(r+1\) facets. Set \(m=r+1\), so \(m\ge n+1\). For the analogous least dimension restricted to regular-simplex hosts write \(S_f^{\rm reg}(n,m)\), where here \(m\) is the number of target facets (not minus one). We keep the distinction between the regular and unrestricted hosts explicit.

The problem is V. Klee, *Unsolved Problems in Intuitive Geometry*, October 1960, Problem K22, printed p.56, [reproduced with B. Grünbaum's comments](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=60). The related primary article is Klee, *Polyhedral sections of convex bodies*, Acta Math. 103 (1960), 243–267, [DOI 10.1007/BF02546358](https://doi.org/10.1007/BF02546358). The latter states in its introduction (printed p.243) that a convex body is bounded, closed and convex, defines similarity universality using proper sections, and defines its dimension functions for polyhedral bodies of the prescribed face and vertex counts. K22 states the upper bound from Naumann and Klee
\[
S_f(n,r)\le2^n(n+1)(r+1)
\]
and asks in particular for the exact value \(S_f(2,2)\).

The classical lower obstruction in ambient dimension three is due to G. C. Shephard, *On a conjecture of Melzak*, Canad. Math. Bull. 7 (1964), 561–563, [DOI 10.4153/CMB-1964-052-5](https://doi.org/10.4153/CMB-1964-052-5), [original full text](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/5D5EBF4F38BEB5F94E2CD1920C1D2DE0/S0008439500052425a.pdf/on-a-conjecture-of-melzak.pdf). His result is precisely that no bounded convex polyhedron in dimension three contains similar copies of every triangle as plane sections. Grünbaum's comments to K22 expressly credit this proof and correct Klee's own earlier argument.

Our principal statements are as follows.

**Theorem 1 (exact regular-simplex host dimension).** For every \(n\ge2\) and integer \(m\ge n+1\), every \(n\)-polytope with exactly \(m\) facets is similar to a proper section of the same regular simplex of dimension \(m+n-1\). No regular simplex of smaller dimension has this universality property. Thus
\[
\boxed{S_f^{\rm reg}(n,m)=m+n-1.}
\tag{1}
\]
The upper bound also works for every \(n\)-polytope with at most \(m\) facets in the same host.

**Theorem 2 (exact arbitrary bounded-polyhedral host dimension).** For every \(n\ge2\) and \(m\ge n+1\),
\[
\boxed{\quad S_f(n,m-1)=m+n-1-\left\lfloor\frac{m-1}{n+1}\right\rfloor.\quad}
\tag{2}
\]
Equivalently, in Klee's original parameter,
\[
\boxed{\quad S_f(n,r)=r+n-\left\lfloor\frac{r}{n+1}\right\rfloor\qquad(2\le n\le r).\quad}
\tag{3}
\]
A single bounded polytope of that dimension works for every \(n\)-polytope with \(m\) facets. In particular
\[
S_f(n,n)=2n,\qquad S_f(n,n+1)=2n .
\tag{4}
\]
The first equality also gives \(S_v(n,n)=2n\) for Klee's vertex-count function, because an \(n\)-polytope with \(n+1\) vertices is an \(n\)-simplex. In dimension two the original triangle question is thus \(S_f(2,2)=4\); the older lower obstruction of Shephard is credited. The general formula determines the entire \(S_f\) function in K22, not the separate vertex-count or affine-universal functions or the corresponding dimension over arbitrary nonpolyhedral compact convex hosts.

## 2. Exact similarity by completing a positively balanced slack map

Represent the target full-dimensional polytope \(K\subset\mathbb R^n\) by its \(m\) distinct facet inequalities
\[
K=\{x:a_i\cdot x\le b_i,\ 1\le i\le m\},\qquad |a_i|=1.
\tag{4}
\]
Here all \(a_i\) are outward unit normals, and each inequality is irredundant. Translate the origin to the interior of \(K\), so \(b_i>0\) for every \(i\). Such a translation does not affect the target similarity class.

There exist weights \(\lambda_i>0\) with
\[
\sum_{i=1}^m\lambda_i a_i=0.
\tag{5}
\]
For example, take \(\lambda_i\) to be the \((n-1)\)-dimensional area of the corresponding facet. The divergence theorem for constant vector fields gives (5), and all face areas are positive. This is the familiar balancing identity for facet normals. Put \(b=\sum_i\lambda_i b_i>0\), and let \(A\) be the \(m\times n\) matrix whose \(i\)-th row is \(\lambda_i a_i^T\).

Since the facet normals span \(\mathbb R^n\) (otherwise the body contains a full line), the symmetric matrix
\[
G=A^TA
\]
is positive definite. Let \(c\) be its largest eigenvalue. The matrix
\[
H=c I_n-G
\tag{6}
\]
is positive semidefinite and has rank at most \(n-1\). There is an \(n\times n\) real matrix \(B\) with
\[
B^TB=H,\qquad \mathbf 1^T B=0,
\tag{7}
\]
where \(\mathbf 1\in\mathbb R^n\) denotes the all-ones vector. Indeed, choose a linear isometry from the range of \(H\) into the \((n-1)\)-dimensional subspace \(\mathbf 1^\perp\), and compose it with the positive square root of \(H\), defining zero on the kernel. If \(H=0\), simply set \(B=0\).

In the Euclidean space \(\mathbb R^{m+n}\), let \(\Delta^{m+n-1}\) be the regular simplex
\[
\{z:z_j\ge0\ (1\le j\le m+n),\quad \textstyle\sum_j z_j=1\},
\tag{8}
\]
the convex hull of the \(m+n\) standard coordinate vectors. We construct a similarity inclusion \(\Phi\) of all of \(\mathbb R^n\) into its affine hyperplane \(\sum_j z_j=1\). With a small parameter \(\varepsilon>0\), define
\[
\begin{aligned}
\Phi_i(x)&=\varepsilon\lambda_i(b_i-a_i\cdot x),&&1\le i\le m,\\
\Phi_{m+j}(x)&=\frac{1-\varepsilon b}{n}+\varepsilon(Bx)_j,
&&1\le j\le n.
\end{aligned}
\tag{9}
\]
By (5) and (7) the coordinate sum is identically one. Since \(K\) is compact, choose \(\varepsilon>0\) small enough that each of the last \(n\) coordinates is strictly positive on the whole of \(K\): for example, let \(L=\max_{x\in K,j}|(Bx)_j|\) and impose \(\varepsilon b+n\varepsilon L<1\).

The derivative of \(\Phi\) is the block matrix \(\varepsilon(-A;B)\). Its Gram matrix, using the Euclidean metric in the hyperplane containing the simplex, is
\[
(D\Phi)^TD\Phi=\varepsilon^2(A^TA+B^TB)
=\varepsilon^2 c I_n.
\tag{10}
\]
Therefore \(\Phi\) is injective and multiplies every Euclidean distance by the common factor \(\varepsilon\sqrt c>0\). It is exactly a similarity from \(\mathbb R^n\) to its affine image \(E\).

By (9), nonnegativity of the first \(m\) coordinates is exactly the condition \(x\in K\). On \(K\), the remaining \(n\) coordinates were chosen strictly positive. It follows that
\[
E\cap\Delta^{m+n-1}=\Phi(K).
\tag{11}
\]
At any point in the interior of \(K\), all first \(m\) coordinates are positive as well. Thus the section is proper, and not merely a boundary section. This realizes precisely the target Euclidean similarity class, not only its affine equivalence class. The construction depends on the target through the flat \(E\); the regular simplex itself is fixed for the entire class.

For a target with fewer than \(m\) facets, split one or more of the original slack coordinates into identical positive fractional copies, using the same total weight and their own Gram contribution. More explicitly, replace an original term \(\lambda_i(b_i-a_i\cdot x)\) by finitely many positive fractions whose sum is that term, until there are exactly \(m\) original terms. This leaves balancing and the nonnegativity condition unchanged. Compute \(G\) with the resulting row list (the rows still span \(\mathbb R^n\)) and repeat (6)–(11). This keeps the same dimension and preserves properness, even though the list of first \(m\) coordinate inequalities may now contain duplicate target facets. The upper bound in Theorem 1 is proved. A different construction in Section 6 reduces the dimension for arbitrary bounded-polyhedral hosts.

The affine slack embedding of polytopes into simplex sections is classical (Davis and Naumann). The distinction here is exact Euclidean similarity, obtained by the common scalar upper-envelope completion (6)–(7), using only \(n\) additional nonnegative coordinates and one affine sum condition.

## 3. The sharp lower bound for regular-simplex hosts

We begin with a flattening construction that will also be used for arbitrary hosts. For any \(n\)-polytope \(K_0\) with \(m\) facets, rotate it so that all its facet normals have nonzero first coordinate; this is possible because only finitely many hyperplanes of possible first axes are excluded. In these coordinates let
\[
K_t=T_t K_0,\qquad T_t(x_1,x_2,\ldots,x_n)=(t x_1,x_2,\ldots,x_n),\quad t>0.
\tag{12}
\]
The facet normals of the flattened body are proportional to \(T_t^{-T}a_i\). Thus for every prescribed \(\delta>0\), for sufficiently small \(t\) they all satisfy the common narrow-cone condition
\[
|a_{i,\perp}|\le\delta |a_{i,1}|,
\qquad a_{i,\perp}=a_i-(a_i\cdot e_1)e_1 .
\tag{13}
\]
Here and below this condition is unchanged by positive rescaling of a normal. The target remains full-dimensional and has exactly \(m\) facets. Such a starting polytope exists for each \(n\ge2,m\ge n+1\): for example take the convex hull of \(m\) distinct points on the unit sphere that include an \(n\)-simplex containing the origin in its interior; every point is exposed by its radial normal, and its polar is an \(n\)-polytope with exactly \(m\) facets. A smaller adjustment allows all remaining points to be distinct. We need no prescribed combinatorial type of the target.

Suppose a regular simplex of dimension \(N-1\) is a host for the flattened body. Without loss of generality it is the standard simplex \(\Delta^{N-1}\subset\mathbb R^N\). Let \(\Phi:\mathbb R^n\to E\subset\{\sum z_j=1\}\) be the similarity realizing a proper section. Write its coordinate gradients as \(g_1,\ldots,g_N\in\mathbb R^n\). Then for some \(c>0\),
\[
\sum_{i=1}^N g_i=0,\qquad
\sum_{i=1}^N g_i g_i^T=c I_n.
\tag{14}
\]
The first identity differentiates the affine coordinate sum, and the second expresses the similarity inclusion in the standard Euclidean metric.

Every one of the \(m\) distinct target facets must come from nonnegativity of at least one coordinate of \(\Phi\). To see this, take a point in its relative interior: some defining coordinate inequality must be active there and must support the target along that facet. One can equivalently take a generic relative interior point avoiding the other defining hyperplanes. A host coordinate identically zero on the section cannot occur because the section is proper. Distinct facets of the target correspond to distinct coordinates. Consequently \(N\ge m\), and we may relabel \(m\) coordinate gradients as \(u_i\), one per actual target facet. Each \(u_i\ne0\) is a scalar multiple (with possibly the inward sign) of the normal of its target facet, so it satisfies (13). Write the remaining \(k=N-m\) gradients as \(v_1,\ldots,v_k\). These remaining gradients are completely unrestricted; they may correspond to redundant inequalities, to duplicates of active ones, or to constants. Our lower bound does not assume they are redundant geometrically.

If \(k=0\), choose any unit \(w\in e_1^\perp\) (nonempty by \(n\ge2\)). Then (13) and (14) give
\[
c=\sum_i (u_i\cdot w)^2
\le\delta^2\sum_i(u_i\cdot e_1)^2\le\delta^2 c,
\]
impossible when \(\delta<1\).

If \(1\le k\le n-1\), choose a unit vector \(w\) in \(e_1^\perp\) orthogonal to \(v_1,\ldots,v_{k-1}\). This is possible as there are at most \(n-2\) additional linear conditions in the \((n-1)\)-dimensional space \(e_1^\perp\), and it includes the case \(k=1\), with no such conditions. The same narrow-cone estimate gives
\[
\sum_{i=1}^m (u_i\cdot w)^2\le\delta^2 c.
\tag{15}
\]
The sum identity in (14) now implies
\[
v_k\cdot w=-\sum_{i=1}^m u_i\cdot w,\qquad
(v_k\cdot w)^2\le m\sum_{i=1}^m (u_i\cdot w)^2\le m\delta^2 c.
\]
Apply the Gram identity in (14) to \(w\). Since the first \(k-1\) extra rows vanish on this vector, it gives
\[
c\le (m+1)\delta^2 c,
\]
which is impossible for \(\delta^2<1/(m+1)\). Hence any regular simplex admitting this sufficiently flattened target must satisfy \(k\ge n\), equivalently
\[
N-1\ge m+n-1.
\tag{16}
\]
Together with (11) this proves the exact equality (1).

The role of the sum-zero identity in (14) is essential for the last one-dimensional improvement: merely completing a positive Gram matrix would allow \(n-1\) extra rows. For a proper section of a regular simplex the sum-zero requirement prevents these \(n-1\) rows from repairing all transverse directions of a sufficiently thin target.

## 4. An obstruction for arbitrary bounded polyhedral hosts

Now let \(P\subset\mathbb R^d\) be any fixed full-dimensional bounded polytope, not necessarily a regular simplex, that is proposed as a universal host for the \(m\)-facet targets. Choose any \(n\)-dimensional \(m\)-facet polytope \(K_0\) and rotate/flatten it as in (12). Let \(t_j\downarrow0\), and suppose each \(K_{t_j}\) occurs up to similarity as the proper section
\[
S_j=P\cap E_j,\qquad E_j=x_j+\operatorname{im} U_j,
\]
where \(U_j:\mathbb R^n\to\mathbb R^d\) is an isometric linear inclusion; more precisely, the realizing similarity has the form \(x\mapsto x_j+\eta_j U_jx\) with \(\eta_j>0\). Thus the order of the target facet normals is fixed from \(K_0\), and the frame incorporates any orthogonal transformations used by the similarity.

As in Section 3, each target facet comes from at least one distinct facet of \(P\), by taking a point in its relative interior and using the host's finite facet representation. Properness excludes any host hyperplane containing all of \(E_j\). Among the finitely many choices of ordered host facets, pass to an infinite subsequence where the same \(m\) host facets realize the \(m\) target facets. Write their fixed ambient outward normals and offsets as \(a_i',b_i'\), so their inequalities are \(a_i'\cdot y\le b_i'\), \(1\le i\le m\). On \(E_j\) these inequalities alone describe \(S_j\): pulled back by the similarity, they are positive multiples of precisely the target's \(m\) facet inequalities, whose intersection is the target itself. No other host inequality is needed to describe the section.

The isometric frames \(U_j\) lie in a compact Stiefel manifold. Pass to a further subsequence with \(U_j\to U\), also an isometric frame. Restricted host normals \(U_j^T a_i'\) are proportional to the corresponding target normals. Given (13) with \(\delta_j\to0\), their limiting projections \(U^T a_i'\) lie in \(\mathbb R e_1\); some may be zero, which causes no problem. Indeed the lengths are uniformly bounded by \(|a_i'|\), so their transverse components tend to zero. Therefore the \((n-1)\)-dimensional subspace \(U(e_1^\perp)\) is orthogonal to every selected host normal.

Let
\[
W=\operatorname{span}\{a_1',\ldots,a_m'\},\qquad \ell=\dim W.
\]
We have the exact rank bound
\[
n\le\ell\le d-(n-1).
\tag{17}
\]
The lower bound holds because the restricted normals of any target span \(\mathbb R^n\) by boundedness, and they are projections of the selected ambient normals. The upper bound follows from the orthogonal \((n-1)\)-subspace just found.

Let \(\pi_W\) be orthogonal projection onto \(W\). It is injective on the direction spaces \(\operatorname{im}U_j\): a vector there in \(W^\perp\) is orthogonal to every selected host normal, hence its pullback would be orthogonal to every target facet normal, forcing zero. Define the fixed, possibly unbounded, polyhedron
\[
Q_W=\{w\in W:a_i'\cdot w\le b_i'\ (1\le i\le m)\}.
\tag{18}
\]
Since the inequalities depend only on \(W\), on each subsequence section we have
\[
\pi_W(S_j)=Q_W\cap\pi_W(E_j).
\tag{19}
\]
The restriction of \(\pi_W\) to \(E_j\) is an affine bijection onto its \(n\)-dimensional image, by the preceding injectivity. Equation (19) uses the fact that the selected inequalities already describe the entire section on \(E_j\).

We now use the full geometric consequence of flattening, beyond the rank bound. Translate \(K_0\) initially so that \(0\) lies in its interior. Then \(x_j\in S_j\subset P\), so by compactness take a subsequence on which \(\pi_W x_j\) converges to a point \(w_0\in W\). The similarity factors \(\eta_j\) are bounded: the diameter of \(K_{t_j}\) stays bounded below by the positive diameter of its projection onto \(e_1^\perp\) (recall \(n\ge2\)), and each \(S_j\) has diameter at most that of \(P\). Furthermore
\[
\big\|\pi_W U_j T_{t_j}\big\|\longrightarrow0.
\tag{20}
\]
Indeed the first column contains the factor \(t_j\to0\), and for every other column \(U_j e_k\to Ue_k\in W^\perp\) by the rank argument (17). Since \(K_0\) is bounded, the sets
\[
\pi_W(S_j)=\pi_W x_j+\eta_j\pi_W U_jT_{t_j}(K_0)
\]
therefore converge uniformly to the singleton \(w_0\). Every selected ambient hyperplane supports \(S_j\) along its corresponding facet; thus its projected hyperplane \(\{w:a_i'\cdot w=b_i'\}\) contains a point of \(\pi_W(S_j)\) for every \(j\). Letting \(j\to\infty\) shows
\[
a_i'\cdot w_0=b_i'\quad\hbox{for every }i=1,\ldots,m.
\]
Consequently the fixed polyhedron (18) is not just any quotient polyhedron. It is exactly a translate of the polyhedral cone
\[
Q_W=w_0+C_J,\qquad C_J=\{z\in W:a_i'\cdot z\le0\ (1\le i\le m)\},
\tag{21}
\]
where \(J\) denotes the selected host facets. This cone is pointed, since its lineality space would be orthogonal to all selected normals in \(W\), whose span is \(W\). It is full-dimensional: any interior point of a target section has all selected inequalities strict, and its projected point has the same strict inequalities in \(W\). The apex \(w_0\), as the common intersection of the selected hyperplanes within \(W\), is unique because the selected normals span \(W\).

Every projected copy in (19) is an affinely equivalent proper bounded \(n\)-section of this fixed apex-translated cone whose affine class is that of \(K_0\). It is proper because the projected image of an interior target point satisfies all selected inequalities strictly. After translating by \(-w_0\), we obtain an \(n\)-section of \(C_J\). These sections are bounded because the restriction of projection was an affine bijection from the bounded \(S_j\). In particular a proper bounded \(n\)-section of \(C_J\) cannot have its plane contain the apex, because any nonzero point in an apex-through affine flat extends on its whole ray within that flat and cone, making the section unbounded.

The key feature in (20)–(21) was shrinkage of the projected copies to a point, not merely a volume or diameter estimate on the original sections. The finite choice of host facets, the limit of their transverse projections, and the all-facet representation of each section are crucial.

## 5. Exact lower bound for arbitrary polyhedral hosts

Apply the preceding argument separately to every affine equivalence class of \(n\)-polytopes with \(m\) facets. For each target \(K_0\) choose its own generic rotation and sequence of flattenings. Because the host \(P\) is fixed and has finitely many facets, the selected cone \(C_J\) from (21) belongs to a fixed finite family, one cone for each possible subset of \(m\) host facets, translated to its unique apex if the selected hyperplanes concur in their normal span. No dependence of the cone on the continuous target is allowed beyond this finite choice. Its dimension \(\ell\) satisfies
\[
n\le\ell\le d-n+1.
\tag{22}
\]
A full-dimensional cone in dimension \(n\) itself has no proper bounded \(n\)-section, so only \(\ell\ge n+1\) actually arise.

We need a dimension estimate for the affine equivalence classes of proper bounded \(n\)-sections of one fixed full-dimensional cone \(C\subset\mathbb R^\ell\). Write an \(n\)-flat as \(E=L+x\), where \(L\) is an \(n\)-dimensional linear subspace and \(x\in L^\perp\). If \(C\cap E\) is proper and bounded, then \(x\ne0\) as shown above. The homothety of ratio \(1/|x|\) about the apex of \(C\) sends \(C\cap E\) onto \(C\cap(L+x/|x|)\) without changing the similarity or affine equivalence class. We may therefore use only flats of distance one from the apex. Their natural parameter space is the unit-sphere bundle of the orthogonal complement of the tautological \(n\)-plane over the real Grassmannian:
\[
\mathcal F_{\ell,n}=\{(L,x): L\in\operatorname{Gr}(n,\ell),\ x\in L^\perp,\ |x|=1\}.
\tag{23}
\]
It is a smooth manifold of dimension
\[
n(\ell-n)+(\ell-n-1)=(n+1)(\ell-n)-1.
\tag{24}
\]

For clarity, the map from these parameters to affine equivalence classes of proper bounded sections is locally Lipschitz on its domain, in Klee's Macbeath metric used in his dimension theorem. Here is an elementary local reduction to the local Lipschitz property for the affine-class map established by Klee in Theorem 2.7. Near a fixed \((L_0,x_0)\) with proper bounded section, choose smooth local orthonormal coordinate frames \(V_L:\mathbb R^n\to L\). Such frames are obtained, for example, by projecting a fixed basis to the nearby subspace and Gram–Schmidt orthonormalizing on the neighborhood where the projections are independent. The section in coordinates is given by finitely many inequalities
\[
a_i\cdot(x+V_L z)\le0,
\]
with fixed \(a_i\). There is a strict feasible point \(z_0\) for the original parameter, from properness. It remains strictly feasible under sufficiently small perturbations, with a uniform margin. There is also a uniform bound on the coordinate section near that parameter: otherwise take a sequence of feasible coordinate vectors of norms tending to infinity, divide the inequalities by their norms, and pass to a unit limit. This would yield a nonzero recession direction in the original bounded section, a contradiction. The coefficients vary locally in a Lipschitz manner with the parameters. Thus for a feasible \(z\) in one nearby section, the inequalities in another are violated by at most a fixed constant times the parameter distance. Interpolating \(z\) with the common strict point \(z_0\) by a weight of order that distance eliminates the violations, while moving \(z\) by at most a constant times the distance, by the uniform bound. The reverse comparison is identical. This proves a local Hausdorff-Lipschitz estimate for the coordinate sections. These are full-dimensional bounded convex bodies locally; by Klee's local Lipschitz affine-class map in his Macbeath metric, their affine classes are locally Lipschitz functions of the flat parameters. One may also truncate the cone by any sufficiently large cube for this local estimate, since the local sections are uniformly bounded.

A locally Lipschitz image of an open subset of a finite-dimensional smooth manifold has Hausdorff dimension at most the manifold dimension (use a countable atlas and countably many local neighborhoods). Thus the space of affine classes of proper bounded \(n\)-sections of \(C\) has Hausdorff dimension at most (24). This estimate explicitly saves one whole parameter from the ordinary space of proper section flats, which has dimension \((n+1)(\ell-n)\).

We now use Klee's classical primary dimension theorem for target affine classes. In *Polyhedral sections of convex bodies* (1960), Proposition 3.5 and the proof of Theorem 4.2, Klee shows that under the Macbeath metric the space of affine classes of \(n\)-polytopes with \(r+1\) facets has Hausdorff dimension \((r-n)n\); he uses the local Lipschitz affine-class map from Theorem 2.7 for section families. These results are used as his theorems here. The finite-cone coverage proved in Section 4 implies, since a finite union has Hausdorff dimension at most the maximum,
\[
n(m-1-n)\le(n+1)(d-2n+1)-1.
\tag{25}
\]
In this estimate \(m=r+1\) and we used (22). Rearranging and using integer dimensions gives the exact lower bound
\[
\begin{aligned}
d&\ge n-1+\left\lceil\frac{nm+1}{n+1}\right\rceil\\
 &=m+n-1-\left\lfloor\frac{m-1}{n+1}\right\rfloor.
\end{aligned}
\tag{26}
\]
The last equality uses \((nm+1)/(n+1)=m-(m-1)/(n+1)\), and is exact including the divisibility cases. For \(m=n+1\), this gives \(d\ge2n\), generalizing Shephard's lower bound for universal triangular sections to all simplex dimensions. No genericity or affine normalization of the original bodies beyond the chosen flattening rotation is assumed. Boundedness and polyhedrality of the host are both used; the argument is not a lower bound for arbitrary nonpolyhedral compact convex hosts.

## 6. Matching arbitrary-host construction by finite slack cones

We now construct a single bounded polytope attaining (26). Fix \(n\ge2,m\ge n+1\) and put
\[
s=\left\lfloor\frac{m-1}{n+1}\right\rfloor,\qquad q=m-s.
\tag{27}
\]
The construction has two stages. First all target affine classes are realized as arbitrarily small sections in vertex neighborhoods of a fixed \(q\)-polytope. Then a Gram completion by \(n-1\) further coordinates realizes their similarity classes in one fixed bounded host of dimension \(q+n-1\).

### 6.1. A finite family of full-dimensional pointed slack cones

For any target \(K\) use its affine slack functions \(f_i(x)=b_i-a_i\cdot x\), \(1\le i\le m\), from (4), again with \(0\) in its interior, so every \(f_i(0)>0\). Distinguish index 1 as a common anchor. Partition \(s(n+1)\) of the other \(m-1\) indices into \(s\) fixed pairwise disjoint blocks \(I_j\) of size \(n+1\); there are fewer than \(n+1\) remaining indices, which are left unused for dependencies. If \(s=0\), there are no blocks, and all the formulas below just describe the full nonnegative orthant.

For each block, the \(n+2\) affine functions indexed by \(\{1\}\cup I_j\) lie in an \((n+1)\)-dimensional linear space and have a nonzero real dependence
\[
\sum_{i\in\{1\}\cup I_j}\nu_{ji} f_i(x)=0\quad\hbox{identically in }x.
\tag{28}
\]
Extend each coefficient row by zero on the other indices. A nonzero dependence cannot be supported on the anchor alone, since \(f_1\) is nonzero. It also must contain positive and negative coefficients, because evaluating at \(0\) gives a vanishing sum with all \(f_i(0)>0\).

When \(\nu_{j1}\ne0\), rescale the row by the positive factor \(1/|\nu_{j1}|\). If it is zero, no rescaling is needed. Thus every nonzero anchor coefficient has absolute value one. Define positive coordinate multipliers \(\lambda_1=1\), and for each private block index \(i\in I_j\) put \(\lambda_i=|\nu_{ji}|\) if this number is nonzero, and \(\lambda_i=1\) otherwise, using the rescaled coefficients. For the unused indices set \(\lambda_i=1\). These choices are simultaneous and consistent precisely because different blocks share only the one normalizable anchor coefficient.

Let \(c_{ji}=\operatorname{sgn}\nu_{ji}\in\{-1,0,1\}\), with \(\operatorname{sgn}0=0\). The affine slack embedding
\[
Z(x)=(\lambda_i f_i(x))_{i=1}^m
\tag{29}
\]
satisfies all the fixed-sign relations \(\sum_i c_{ji}Z_i(x)=0\) by (28). For each row \(j\) there is at least one nonzero private entry in \(I_j\), and every other sign row is zero at that private coordinate. Hence the sign rows are linearly independent. Define
\[
V_{\mathcal C}=\{z\in\mathbb R^m:\mathcal C z=0\},\qquad
D_{\mathcal C}=V_{\mathcal C}\cap\mathbb R_+^m,\qquad
\mathcal C=(c_{ji})_{j,i}.
\tag{30}
\]
The vector \(Z(0)\) is strictly positive in every coordinate and satisfies the relations, so \(D_{\mathcal C}\) has full relative dimension in \(V_{\mathcal C}\), which has dimension \(q=m-s\). It is a closed pointed polyhedral cone, since the nonnegative orthant is pointed. The positive linear functional \(\sum_i z_i\) is strictly positive on every nonzero point of the cone. There are only finitely many possible sign matrices at the given \(m,n\). Retain just the rank-\(s\) matrices with a strictly positive vector in their kernel, and the fixed block support patterns; the empty-row case \(s=0\) is included.

The map \(Z\) is an affine injection because the facet normals span and all \(\lambda_i>0\). The entire target is characterized by
\[
Z(\mathbb R^n)\cap D_{\mathcal C}=Z(K),
\tag{31}
\]
directly from positive slack weights and (4). An interior target point has strictly positive coordinates in \(V_{\mathcal C}\), so the section meets the relative interior of the cone. This proves that a finite family of \(q\)-dimensional pointed polyhedral cones suffices for the desired affine sections. No assertion that their sections already have the desired Euclidean metric is used.

### 6.2. Realizing finitely many cones at vertices of one bounded host

Here is an explicit finite geometric construction. Given any finite collection of full-dimensional pointed polyhedral cones \(D_i\) of a common dimension \(q\ge2\), each with a strictly positive functional on its nonzero points, one can realize linearly isomorphic copies of all of them at distinct vertices of a single full-dimensional bounded \(q\)-polytope, with an exact cone neighborhood at each vertex.

Identify their vector spaces individually with \(\mathbb R^q\). Choose distinct unit vectors \(v_i\in S^{q-1}\), one for each cone; any finite number is possible. Let \(l_i\) be a linear functional that is strictly positive on \(D_i\setminus\{0\}\), and choose \(e_i\) in the interior of \(D_i\) normalized by \(l_i(e_i)=1\). Every vector has a unique representation \(t e_i+w\), \(w\in\ker l_i\), \(t=l_i(t e_i+w)\). Choose a linear isomorphism \(J_i:\ker l_i\to v_i^\perp\). For a parameter \(R_i>0\), the invertible linear map
\[
L_i(t e_i+w)=-t v_i+R_i J_iw
\tag{32}
\]
maps \(D_i\) onto a pointed full-dimensional cone \(\widehat D_i\) in the inward halfspace \(-v_i\cdot y\ge0\), with \(-v_i\cdot y>0\) for all nonzero cone points.

For every other candidate vertex \(v_j\), \(j\ne i\), the direction \(v_j-v_i\) has strictly positive inward component \(t_{ij}=1-v_i\cdot v_j>0\). Its inverse image under (32) is \(t_{ij}e_i+R_i^{-1}J_i^{-1}\) applied to its transverse component. As \(R_i\to\infty\) this inverse image tends to the interior cone point \(t_{ij}e_i\). Choose \(R_i\) large enough for all finitely many other vertices simultaneously. Then
\[
v_j-v_i\in\operatorname{int}\widehat D_i,\qquad j\ne i.
\tag{33}
\]
If the cone family has only one member, any \(R_i>0\) works.

For each \(i\) let
\[
P_i=v_i+\{y\in\widehat D_i:-v_i\cdot y\le\delta_i\},
\tag{34}
\]
where \(\delta_i>0\). This is a bounded full-dimensional polytope: the strictly positive functional on the cone has positive minimum on its compact intersection with the unit sphere, so the displayed truncation is uniformly bounded, and it contains truncated interior points. As \(\delta_i\downarrow0\) the whole piece shrinks uniformly to \(v_i\). By (33), choose each \(\delta_i\) so small that \(P_i\subset v_j+\operatorname{int}\widehat D_j\) for every \(j\ne i\) simultaneously. Set
\[
P_0=\operatorname{conv}\bigcup_i P_i.
\tag{35}
\]
This is one bounded full-dimensional \(q\)-polytope. For each \(i\), every \(P_j\) lies in the closed convex translate \(v_i+\widehat D_i\), including \(P_i\) itself, and hence \(P_0\subset v_i+\widehat D_i\). Conversely \(P_i\subset P_0\). Therefore
\[
P_0\cap\{v_i+y:-v_i\cdot y\le\delta_i\}
=P_i.
\tag{36}
\]
In particular the cone geometry is exact in a neighborhood of \(v_i\) inside the body; \(v_i\) is an exposed vertex since the linear functional \(v_i\cdot x\) attains its maximum there and only there. This completes the finite geometric construction. The case \(q=1\) would need only the two possible half-line cones; in our application \(q\ge n+1\ge3\).

Apply the construction to the finite cone family in (30). The functionals \(\sum_i z_i\) restricted to their respective \(V_{\mathcal C}\)'s are strictly positive, as checked. Let \(P_0\) be the resulting fixed \(q\)-polytope, and for the sign matrix of the current target use its corresponding cone vertex \(v\) and linear isomorphism \(L:V_{\mathcal C}\to\mathbb R^q\) with cone image \(\widehat D\). The normalization in (32) does not have to preserve the metric; it is used just for affine universality.

Because \(Z(K)\) is compact and lies in \(D_{\mathcal C}\), for every sufficiently small \(\rho>0\),
\[
v+\rho LZ(K)
\]
lies entirely in the exact truncated cone neighborhood (34), including strictness of its cap inequality. For arbitrary points \(x\in\mathbb R^n\), membership of \(v+\rho LZ(x)\) in \(P_0\) implies membership in \(v+\widehat D\), which by invertibility implies \(Z(x)\in D_{\mathcal C}\), hence \(x\in K\). Conversely for \(x\in K\) the smallness just ensured and (36) give membership in \(P_0\). Thus the affine image of the target is exactly a section of \(P_0\). It is proper because an interior target point maps into the interior of the cone, strictly within the truncation, and hence into the interior of \(P_i\subset P_0\). Moreover these copies can be scaled arbitrarily small about the selected vertex. That last fact is useful for the metric completion.

### 6.3. Exact metric completion with \(n-1\) extra dimensions

Use the fixed bounded polytope
\[
P=P_0\times[-1,1]^{n-1}
\tag{37}
\]
in the product Euclidean space. Its dimension is \(q+n-1=m+n-1-s\). For a target \(K\) with the selected affine map \(LZ\) from the preceding construction, let \(A\) be the derivative of \(LZ:\mathbb R^n\to\mathbb R^q\). Its rank is \(n\) because \(Z\) is injective and \(L\) is invertible on its range. Put \(G=A^TA>0\), \(c=\lambda_{\max}(G)\). As before \(cI_n-G\) is positive semidefinite of rank at most \(n-1\). Choose a linear map \(B:\mathbb R^n\to\mathbb R^{n-1}\) with
\[
B^TB=cI_n-G
\tag{38}
\]
by an orthogonal factorization into that many additional dimensions. There is no sum-zero constraint in the product coordinate block.

Define
\[
\Psi(x)=(v+\rho L Z(x),\,\rho Bx).
\tag{39}
\]
Choose \(\rho>0\) small enough both for the previous cone-neighborhood condition and so that \(\rho Bx\) lies strictly inside \([-1,1]^{n-1}\) for every \(x\in K\), possible by compactness. The derivative has Gram
\[
(D\Psi)^TD\Psi=\rho^2(A^TA+B^TB)=\rho^2 c I_n.
\]
Thus \(\Psi\) is a similarity inclusion into its affine image \(E\). For \(x\in K\), both components of (39) are in the host. For \(x\notin K\), the first component is not in \(P_0\) by the cone representation. Therefore \(E\cap P=\Psi(K)\) exactly. This section is proper by the interior target point and the strict cube-coordinate condition. The host \(P\) is fixed once \(n,m\) are fixed; choosing sign pattern, affine map and shrinkage parameter only chooses a section. Its dimension is
\[
q+n-1=m+n-1-\left\lfloor\frac{m-1}{n+1}\right\rfloor.
\tag{40}
\]
This equals the lower bound (26) for every integer \(m\ge n+1\), proving the full formula (2)–(3). In contrast, among regular-simplex hosts the aggregate coordinate-sum constraint forces an additional \(\lfloor(m-1)/(n+1)\rfloor\) dimensions, as established in Sections 2–3.

## 7. The specific dimensional subquestions in K22

The formula (3) resolves the triangle question \(S_f(2,2)=4\) as well as the whole prescribed-facet similarity-universality function. The same source, K22 printed p.56, also highlights the analogous unanswered compact-convex-host value \(\xi_{s,f}(2,3)\) (all quadrilaterals), and the prescribed-vertex value \(S_v(3,3)\) (all three-dimensional simplexes). These follow directly as well.

Indeed \(S_v(3,3)=S_f(3,3)=6\), since having four vertices and three-dimensional affine hull means being a tetrahedron. More generally \(S_v(n,n)=2n\) for each \(n\ge2\). The source's lower bound for arbitrary compact convex hosts (not necessarily polyhedral) is
\[
\xi_{s,f}(n,r)\ge \left\lceil \frac{n(r+2)}{n+1}\right\rceil.
\]
A bounded polyhedral host is a particular compact convex host, so \(\xi_{s,f}(n,r)\le S_f(n,r)\). In the planar case with \(r=3\), (3) gives the same upper bound as the displayed lower bound. Thus the explicitly asked compact-convex-host value is
\[
\boxed{\xi_{s,f}(2,3)=4.}
\]
The two bounds in fact coincide for every planar \(r\) divisible by three: if \(r=3k\), then \(\xi_{s,f}(2,r)=S_f(2,r)=2k+2\). We use Klee's original dimension lower bound for these nonpolyhedral-host conclusions, not the flattening argument which requires a finite host facet list.

## 8. References and limitations

* C. Davis, *Remarks on a previous paper*, Michigan Math. J. 2 (1953), 23–25. Classical affine simplex-section representation credited by Klee.
* H. Naumann, *Beliebige konvexe Polytope als Schnitte und Projektionen höherdimensionaler Würfel, Simplizes und Maßpolytope*, Math. Z. 65 (1956), 91–103, [DOI 10.1007/BF01473872](https://doi.org/10.1007/BF01473872), [zbMATH 0073.39203](https://zbmath.org/3122843). The existence of regular-simplex (and other) Euclidean section/projection representations and earlier dimension estimates are credited to this paper. Its bibliographic record and the description of its results were checked, though its original full scan was not retrieved; Klee's primary Proposition 4.3 and Theorem 4.4 give the earlier cube-section dimension bound directly.
* V. Klee, *Polyhedral sections of convex bodies*, Acta Math. 103 (1960), 243–267, [DOI 10.1007/BF02546358](https://doi.org/10.1007/BF02546358), [archived full text](https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/5905-11511_2006_Article_BF02546358.pdf). Introduction, Proposition 3.5 and Theorem 4.2. The affine-class dimension estimates in Section 5 above are explicitly his.
* V. Klee, *Unsolved Problems in Intuitive Geometry* (October 1960), K22, printed p.56, [reproduction with B. Grünbaum's comments](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=60). Gives the original exact-dimension question, older bounds, and the triangle subcase.
* Z. A. Melzak, *A property of convex pseudopolyhedra*, Canad. Math. Bull. 2 (1959), 31–32. The three-dimensional nonpolyhedral universal triangle example and associated conjecture are antecedents, as explicitly described by Shephard.
* G. C. Shephard, *On a conjecture of Melzak*, Canad. Math. Bull. 7 (1964), 561–563, [DOI 10.4153/CMB-1964-052-5](https://doi.org/10.4153/CMB-1964-052-5). His negative result for universal triangular sections of bounded three-dimensional polyhedra is credited exactly.

The principal conclusions are the exact similarity-universal dimension \(S_f(n,r)\) for bounded polyhedral hosts for every facet count, and the separate exact dimension when hosts are restricted to regular simplexes. The general existence of Euclidean simplex-section models is not claimed to be new. This resolves the full prescribed-facet similarity-universality function in K22, and the highlighted triangle, tetrahedron, and compact-host quadrilateral subquestions. The general functions for affine equivalence, prescribed vertex counts beyond simplexes, and arbitrary nonpolyhedral compact convex hosts remain separate problems not claimed to be determined here.

## 9. Source and mathematical audit

The full proof, including the final cone-rank and parameter-dimension argument, sign-block construction, and finite vertex-cone assembly, was independently reconstructed by four mathematical readers. The exact Klee K22 printed p.56 statement, the superscript in its prior bound \(2^n(n+1)(r+1)\), and the compact convex lower bound were checked against the original reproduced page; the primary Klee 1960 article's definitions and Theorem 2.7, Proposition 3.5, Theorems 4.2 and 4.4 were inspected directly. Shephard's original 1964 text was checked for its bounded three-dimensional host scope. The earlier Naumann representation result is credited via its bibliographic record, abstract description and Klee's directly checked Proposition 4.3; no first existence claim is made. Current exact-topic searches, repository and public research-register checks did not disclose the formula (3) or the sharp regular-simplex dimension (1). The paper's proof concerns the precise stated host class and target class; the original K22 contains other functions not resolved by this theorem.
