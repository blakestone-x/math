# Equality rigidity for positively curved fixed submanifolds via weak equivariant cone smoothing

Blake Stone — January 1, 2027

## 1. Claims, inputs and exact scope

Let \((X^m,h)\) be a closed simply connected smooth connected Riemannian manifold, \(m\ge2\), and assume \(\mathcal R_h\ge I\) for the curvature operator on two-forms, normalized so that the unit round sphere has operator \(I\). Let a finite group \(G\) act isometrically on \(X\), and let \(Y^d\) be any connected component of the common fixed set, of dimension \(d\ge1\).

**Theorem A (equality classification).** The sharp fixed-volume inequality
\[
 \operatorname{Vol}_h(Y)\le \operatorname{Vol}(S^d,g_{\rm rd})
\tag{1}
\]
is an equality if and only if \((X,h)\) is isometric to the unit round sphere. In the equality case the nonempty positive-dimensional component is the round totally geodesic fixed sphere for the corresponding orthogonal action. In particular, in dimension three, a metric on \(S^3\) with \({\rm sec}\ge1\) and an isometric involution fixing a circle of length \(2\pi\) must itself be the unit round metric up to isometry.

We use the recent result of Bin Shen and Hui Zhang, *Fixed geodesics of involutions on 3-spheres*, [arXiv:2610.29796v1](https://arxiv.org/html/2610.29796v1) (21 October 2026), Theorem 1.3, with its marked analytic deformation and compactness ingredients as stated there. Their Theorem 1.2 gives (1) for finite groups and Theorem 1.1 answers Petrunin's original smooth length question. They give a round equality example, not the necessity of roundness. Their weak-curvature comparison in §4.3 passes to the limit only at the level of the inequalities by scaling \(h\); their equivariant smoothing Theorem 1.3 assumes \(\mathcal R_h>I\). Thus we do not claim a first bound or a first solution of the length inequality. The central additional step is to pass the **marked equivariant expanders themselves** to the weak-curvature limit, then use a holonomy argument that proves positive sectional curvature (not necessarily positive curvature operator) of any nonflat such expanding resolution.

More explicitly, we establish the following extension of their smoothing theorem.

**Theorem B (weak marked smoothing).** Under the hypotheses on \(X,h,G\), without any assumption about a fixed component, there is a complete normalized expanding gradient Ricci soliton \((M^{m+1},g,\nabla F)\), with \(\mathcal R_g\ge0\), and an isometric action \(\widehat\rho:G\to\operatorname{Isom}(M,g)\) extending the original action \(\rho\) in the exact asymptotic marking. There is an asymptotic chart
\[
 \Phi:(R_0,\infty)\times X\ \longrightarrow\ M\setminus K
\]
outside a compact set, with the canonical potential and radial flow
\[
 F\circ\Phi=r^2/4,\qquad
 d\Phi(\partial_r)=\frac r2\,\frac{\nabla F}{|\nabla F|^2}\circ\Phi,\qquad
 \widehat\rho(\sigma)\circ\Phi=\Phi\circ(\mathrm{id},\rho(\sigma)).
\tag{2}
\]
The rescaled metric is smoothly asymptotic at rate two to \(dr^2+r^2h\). The manifold \(M\) is diffeomorphic to \(\mathbb R^{m+1}\); if \(h\) is not unit round then \(g\) has **strictly positive sectional curvature everywhere**. No strict curvature-operator assertion is needed or made in the weak case.

The same two assertions also hold when \(G\) is a compact Lie group acting smoothly and isometrically. The finite group case uses Shen–Zhang's smoothing theorem directly; §5 explains why each part of their marked continuity proof works for compact group actions by Haar averaging and ordinary equivariant continuation. The result takes their recent smoothing theorem and cited deformation estimates as mathematical inputs; it is not an independent reconstruction of the analytic inverse-function theorem for strictly curved cones. No claim is made about nonsmooth Alexandrov metrics or merely sectional-curvature lower bounds in dimensions where these do not imply the operator bound.

## 2. Weak marked compactness without a strict limit margin

Set \(N=m+1\) and approximate by \(h_i=c_i^2h\), where \(0<c_i<1\), \(c_i\uparrow1\). Then \(\mathcal R_{h_i}\ge c_i^{-2}I>I\). The original group action is isometric for all these metrics and the fixed sets on the links do not change. Apply Shen–Zhang Theorem 1.3 to each \((X,h_i,\rho)\), obtaining complete equivariant expanders \(M_i,g_i,F_i\) and their exact marked Morse-flow charts \(\Phi_i\).

We verify precisely that their marked closure argument (Proposition 3.2, Steps 1–6) carries through without strict positivity of the limiting link. This distinction is the main analytic use of earlier work.

### 2.1. The actual compactness hypothesis is nonnegative in the expander

The compactness input is A. Deruelle, *Asymptotic estimates and compactness of expanding gradient Ricci solitons*, Ann. Sc. Norm. Super. Pisa Cl. Sci. (5) 17 (2017), 485–530, DOI 10.2422/2036-2145.201502_004, [author preprint](https://perso.imj-prg.fr/alix-deruelle/wp-content/uploads/deruelle-pub/Comp-Asy-EGS.pdf), Theorem 1.7. Its class consists of normalized asymptotically conical expanders with nonnegative curvature operator, single critical point of the potential, a positive common lower bound on asymptotic volume ratio, and links in a class with diameter at most \(\pi\), positive volume lower bound, and uniform curvature-derivative bounds of all orders. It asserts compactness in the smooth conical topology. There is no lower bound \(1+\epsilon\) for the link curvature operator among these hypotheses. The proof's global curvature estimates, in particular Proposition 4.3 and the bounds used in the compactness argument, are in terms of asymptotic curvature-derivative ratios, the bounded curvature and potential constants, all controlled in this class. This is also the precise input used in Shen–Zhang's Theorem 2.1 and the first step of Proposition 3.2.

All these hypotheses hold for our sequence. Indeed each \(h_i\) has \(\operatorname{diam}(X,h_i)\le\pi\) by Bonnet–Myers, the family including \(h\) is smoothly compact, and the conical volume relation gives
\[
 N\,\operatorname{AVR}(g_i)=\operatorname{Vol}_{h_i}(X)\ge v_0>0.
\tag{3}
\]
The potentials are strictly convex with
\(\operatorname{Hess}F_i=\operatorname{Ric}_{g_i}+g_i/2\ge g_i/2\).
Their unique minima \(p_i\) exist by properness and are nondegenerate. Thus the sequence, with integral normalization of potentials and then the canonical additive adjustment, has a subsequence converging smoothly on pointed compact subsets to a complete expander with \(\mathcal R_{g_\infty}\ge0\), and with the smooth conical controls of Deruelle. In particular the canonical radial variables \(r=2\sqrt{F_i}\), where
\[
 |\nabla F_i|^2+\operatorname{Scal}_{g_i}=F_i,
\tag{4}
\]
can be chosen with uniformly bounded constants and, outside a common large canonical radius,
\[
 |\nabla^j {\rm Rm}_{g_i}|_{g_i}\le C_j r^{-2-j},\qquad j\ge0 .
\tag{5}
\]
These are the same global rescaled bounds in Shen–Zhang equation (18), obtained from the compactness class, not from a strict positivity margin on the cone. They hold also in the limit. The canonical additive adjustment is obtained from the integral normalization by adding \(\operatorname{Scal}_{g_i}(p_i)-f_i(p_i)\), which stays bounded and converges by pointed smooth convergence.

The limiting potential still satisfies \(\operatorname{Hess}F_\infty\ge g_\infty/2\). Along a minimizing geodesic starting at its critical point \(p_\infty\) this gives \(F_\infty(x)\ge F_\infty(p_\infty)+d(p_\infty,x)^2/4\). Thus \(F_\infty\) is proper, has exactly one nondegenerate critical point, and its gradient flow past that minimum identifies its nested regular levels with Euclidean spheres, giving \(M_\infty\cong\mathbb R^N\). This part is explicitly independent of strict curvature in Shen–Zhang Proposition 3.2, Step 1.

### 2.2. Retaining the actual group marking

It is necessary to retain the specified action at infinity; unmarked smooth convergence of the asymptotic cones alone is not sufficient. We give the marked transport argument to specify exactly where strictness is not used.

Choose a common sufficiently large regular level radius \(R\), identify the limiting level \(X_0=\{F_\infty=R^2/4\}\) with corresponding levels of the approximants by smooth normal graphs \(j_i\), and transport by the canonical Morse flow \(W_i=\nabla F_i/|\nabla F_i|^2\):
\[
 E_i(r,x)=\operatorname{Fl}^{(r^2-R^2)/4}_{W_i}(j_i(x)).
\]
As in Shen–Zhang equation (22), these charts converge smoothly on finite radial annuli. Their existence and the full compact level identifications use only the strictly convex potential, which is guaranteed by nonnegative Ricci even in the limiting case.

Write \(q_i(r)=r^{-2}E_{i,r}^*g_i\) for the tangential metric on \(X_0\), and \(S_i=\operatorname{Scal}_{g_i}\circ E_i\). The metric expression and evolution identity (their equations (25)–(26)) follow exactly from (4), the soliton equation and the normal gradient-flow parametrization:
\[
 E_i^*g_i=\frac{r^2}{r^2-4S_i}\,dr^2+r^2q_i(r),
 \qquad
 \partial_rq_i=
 \frac{8S_i}{r(r^2-4S_i)}q_i+
 \frac{4}{r(r^2-4S_i)}E_{i,r}^*\operatorname{Ric}_{g_i}.
\tag{6}
\]
The scalar estimate \(S_i=O(r^{-2})\) follows from (5). The tangential Ricci tensor in (6) has \(q_i\)-norm \(O(1)\), since the ambient norm is \(O(r^{-2})\) and the tangential metric is divided by \(r^2\). Consequently \(|\partial_r q_i|_{q_i}\le Cr^{-3}\). Integrating gives two-sided uniform metric equivalence to a fixed background metric on \(X_0\).

For clarity, the higher norms can be controlled exactly as in Shen–Zhang's Step 3, using solely (5), not a positive lower curvature bound: the level shape endomorphism is
\[
 \frac{(\operatorname{Ric}_{g_i}|_{T\Sigma_r})^\sharp+\tfrac12\mathrm{id}}
 {|\nabla F_i|}=r^{-1}\mathrm{id}+O(r^{-3})
\]
in the induced metric, by (4) and the soliton equation. Gauss formulas and (5) control tangential derivatives with the scale factor \(r\) at every tangential derivative, giving
\[
 |(\nabla^{q_i})^j\partial_rq_i|_{q_i}\le C_jr^{-3},\qquad j\ge0 .
\]
The connection variation formula
\(\partial_r\Gamma(q_i)=\tfrac12q_i^{-1}*(\nabla^{q_i}\partial_rq_i)\)
and induction on derivatives give fixed-background \(C^j\) bounds of the same order (the coefficient \(r^{-3}\) is integrable). The initial norms at \(R\) are uniformly bounded by finite-annulus convergence. Thus, as in their equations (27)–(30), smooth metrics \(b_i\) on \(X_0\) exist such that
\[
 \|q_i(r)-b_i\|_{C^j}\le C_jr^{-2},\qquad b_i\to b_\infty
 \text{ smoothly}.
\tag{7}
\]
This is the uniform control allowing interchange of sequence and radial limits. All expressions use only upper curvature and derivative bounds, a nonnegative Ricci potential and uniform metric equivalence; no strict limit curvature is used.

The original marked charts \(\Phi_i\) can be extended inward to \(R\) by the same Morse flow, because there are no further critical points. Additive potential normalizations only change squared radii by constants and preserve the link, as in Shen–Zhang Step 2. The two charts now differ by a radius-independent diffeomorphism \(\psi_i:X_0\to X\):
\[
 E_i=\Phi_i\circ(\mathrm{id},\psi_i),\qquad b_i=\psi_i^*h_i .
\]
The second equality follows from taking tangential limits. Isometries between two smoothly convergent sequences of metrics on closed manifolds have a smoothly convergent subsequence with smoothly convergent inverses (their Lemma 2.2, by the first derivative metric identity and its Christoffel-symbol derivative). Hence \(\psi_i\to\psi_\infty\) with \(\psi_\infty^*h=b_\infty\). Since the approximate marks intertwine the original action exactly, maps \((r,x)\mapsto(r,\psi_i^{-1}\rho(\sigma)\psi_i(x))\) are isometries in the pulled-back metrics. Finite-annulus convergence and smooth convergence of the relabelings pass this to the limit for every group element. Thus the original group, rather than an unidentified limiting conjugacy class, acts isometrically on the end after restoring the marking by \(\psi_\infty^{-1}\).

The final part of their Step 5 does not depend on the first sentence of that step asserting strict positivity: by Ivey's theorem, any expanding Ricci soliton is real analytic in harmonic coordinates, including the weak limiting soliton. We have already established simple connectivity. Accordingly each of these local end isometries extends uniquely to a global isometry by the analytic extension theorem quoted as their Lemma 2.3 (complete connected analytic manifold with the relevant fundamental-group surjectivity). The fundamental-group requirement holds here because \(M_\infty\cong\mathbb R^N\). Uniqueness verifies the group law globally. These isometries preserve the canonical potential: they do so on the end, and the soliton equation implies the Hessian of its difference with its pullback vanishes globally. That difference has parallel gradient zero on the end, so it vanishes everywhere. The restored chart gives precisely (2) and the conical asymptotics. This proves the weak smoothing assertion for finite groups; it also isolates that strictness of the limiting link was used in the original marked closure solely to infer a strictly positive curvature operator, which is not invoked here.

## 3. The nonflat limiting expander has strictly positive sectional curvature

We justify this separately, because nonflatness and nonnegative curvature alone do not imply positive curvature.

First the curvature decay (5) implies \(|{\rm Rm}_g|\to0\) at infinity. If \(g\) were flat, its smooth asymptotic cone would be flat by smooth rescaled convergence. The cone curvature identity gives the link curvature operator \(I\) and hence constant sectional curvature one. A simply connected closed such link is the unit round sphere. Thus a nonround \(h\) yields nonflat \(g\).

Second, the nonflat complete simply connected \(M\) cannot be a nontrivial de Rham Riemannian product. Every positive-dimensional factor would be noncompact: restricting \(\operatorname{Hess}F\ge g/2\) to a totally geodesic compact factor and integrating its Laplacian would give a contradiction. In a nontrivial product at least one factor has a point of nonzero curvature (otherwise the product is flat). Keep that coordinate fixed and send another noncompact factor coordinate to infinity. The curvature tensor of the first factor remains unchanged on the product, contradicting \(|{\rm Rm}_g|\to0\). Here complete factors have unbounded distance to a fixed point by Hopf–Rinow. Therefore the metric is irreducible. It is also not locally symmetric: in that case \(\nabla{\rm Rm}=0\) would make curvature norm constant and the same decay would force flatness.

We use Hamilton's strong maximum principle for the nonnegative curvature operator under Ricci flow, and the Berger–Simons holonomy theorem in its transitivity form. To identify exactly what part of Hamilton is needed, the self-similar Ricci flow from an expanding gradient soliton exists for positive times, with bounded curvature on compact positive time intervals (by (5) and compact-region smoothness). At a suitable positive time in such an interval, the image of its nonnegative curvature operator is a spatially parallel Lie subalgebra of the skew endomorphisms, by Hamilton's tensor maximum principle; see R. S. Hamilton, *Four-manifolds with positive curvature operator*, J. Differential Geom. 24 (1986), 153–179, DOI 10.4310/JDG/1214440433, the strong maximum principle and holonomy conclusions. This is the same Hamilton holonomy argument used by Deruelle, *Smoothing out positively curved metric cones by Ricci expanders*, Geom. Funct. Anal. 26 (2016), 188–249, DOI 10.1007/s00039-016-0360-0, proof of Theorem 1.3. By Ambrose–Singer, the holonomy Lie algebra is generated by the parallel transported curvature endomorphisms, so a parallel image already a Lie subalgebra equals that Lie algebra. The property transfers back to \(g\), since the same soliton flow is homothetic to \(g\) through diffeomorphisms. In particular the holonomy algebra at each point is the image of \(\mathcal R_g\).

For a nonsymmetric irreducible Riemannian manifold, the restricted holonomy group acts transitively on each tangent unit sphere by Berger–Simons; see also C. Olmos, *A geometric proof of the Berger Holonomy Theorem*, Ann. Math. 161 (2005), 579–588, [Theorem at pp.579–580](https://annals.math.princeton.edu/wp-content/uploads/annals-v161-n1-p11.pdf), and the original Berger and Simons results. Our manifold is simply connected, so the restricted holonomy is the full holonomy group. If a real orthonormal plane \(\operatorname{span}(u,v)\) had zero sectional curvature, then
\[
 \langle\mathcal R_g(u\wedge v),u\wedge v\rangle=0 .
\]
Nonnegativity of the self-adjoint operator implies \(\mathcal R_g(u\wedge v)=0\). Thus \(u\wedge v\) is orthogonal to its image, namely the holonomy algebra. In the standard identification with skew endomorphisms this says
\[
 \langle Au,v\rangle=0\qquad\text{for every holonomy Lie algebra element }A.
\tag{8}
\]
But transitivity on the unit sphere implies that the tangent space of the holonomy orbit of \(u\) is all \(u^\perp\), and it is exactly the span of the vectors \(Au\). This contradicts (8) because \(v\) is a nonzero vector in \(u^\perp\). All sectional curvatures are therefore strictly positive. This does not assert positive curvature operator, whose kernel can contain nondecomposable forms (for example in the Kähler holonomy case). It is the precise pointwise positivity sufficient for equality rigidity.

## 4. Strict comparison and the equality case

Take the exactly equivariant chart (2) for the completed expander. The common fixed cylinder \(\Phi((R_0,\infty)\times Y)\) lies in a connected component \(\Sigma\) of the common fixed set in \(M\), of dimension \(d+1\). By equivariance and injectivity the fixed sets on the end are exactly the corresponding cylinders. The standard fixed-set theorem applies to every group of isometries: at a common fixed point the exponential map identifies the fixed set locally with the tangent subspace fixed by all differentials, and fixed geodesics remain fixed by uniqueness. Hence the component \(\Sigma\) is a closed embedded totally geodesic submanifold and is complete with its induced metric (all initial tangent vectors have complete geodesics). Restricting the asymptotic metric to the cylinder gives smooth conical asymptotics with link \(Y\). These facts are Shen–Zhang Lemmas 4.1–4.2, which require no strict curvature at all.

Let \(k=d+1\ge2\). If \(h\) is not unit round, §3 shows \(g\) has strictly positive sectional curvature everywhere. The Gauss equation for the totally geodesic \(\Sigma\) therefore gives \(\operatorname{Ric}_\Sigma>0\) at every point. Bishop–Gromov comparison gives a nonincreasing unnormalized ratio
\(\operatorname{Vol}B_\Sigma(p,R)/R^k\). At any point \(p\), its small positive-radius Taylor expansion in normal coordinates is
\[
 \frac{\operatorname{Vol}B_\Sigma(p,R)}{R^k}
 =\kappa_k\left(1-\frac{\operatorname{Scal}_\Sigma(p)}{6(k+2)}R^2+O(R^4)\right)
 <\kappa_k
\]
for sufficiently small \(R>0\), since \(\operatorname{Scal}_\Sigma(p)>0\). (Only an \(o(R^2)\) remainder is needed here.) Monotonicity therefore gives
\[
 \operatorname{AVR}(\Sigma)<\kappa_k.
\tag{9}
\]

The one conical end alone yields
\[
 \operatorname{AVR}(\Sigma)\ge \frac{\operatorname{Vol}_h(Y)}k ,
\tag{10}
\]
without a hypothesis about any other ends. Indeed on a far tail the metric lies between \(1-\epsilon\) and \(1+\epsilon\) times the cone metric. Distances from a fixed \(p\) to a compact cross-section are bounded; following a radial line then gives distance at most \(C_\epsilon+\sqrt{1+\epsilon}\,r\). Hence the intrinsic ball of radius \(R\) contains the tail up to radius \((R-C_\epsilon)/\sqrt{1+\epsilon}\), and integration of its conical lower volume density gives (10) after first \(R\to\infty\) and then \(\epsilon\to0\). This is their Lemma 4.3, unchanged. Combining (9)–(10) and \(k\kappa_k=\operatorname{Vol}(S^{k-1})\) gives strict inequality in (1) for every nonround link, including every positive-dimensional fixed component. If the link is unit round, any isometric action is conjugate by that isometry to an orthogonal action on the standard sphere; a common fixed set is its intersection with the linear common fixed subspace. Every positive-dimensional fixed component is thus a single great round sphere and attains equality. In dimension three every two-form is decomposable, so the curvature-operator hypothesis is equivalent to \({\rm sec}\ge1\). This proves Theorem A and the stated geodesic-length consequence.

## 5. Compact instead of finite groups

We record completely the group-related change in the smoothing input when \(G\) is a compact Lie group acting smoothly and isometrically instead of finite. No new analytic deformation theorem is assumed: the strict-link proof of Shen–Zhang can be used as follows.

Their invariant link path (Lemma 3.3) is built by normalized Ricci flow, whose uniqueness and naturality ensure invariance under each isometry, then by a smooth invariant interpolation with the round limit and an overall scalar adjustment. This requires no order or discreteness hypothesis on \(G\). At the round endpoint the conjugated group is orthogonal and acts on the radial rotationally symmetric Bryant expander, exactly as for a finite group.

For the local openness step (their Proposition 3.1), the reference expander data \(g_0,F_0\) and the reference marked chart are invariant. Pullback by any group element acts isometrically on the weighted spaces defined by these data. Their concrete reference extension of the link perturbation (radial cutoff times angular extension) is equivariant under all elements, and the gauge-fixed operator is natural. They explicitly build on A. Deruelle's deformation theorem (GAFA 2016, Theorem 3.6) and P. Gianniotis–F. Schulze, *Ricci flow from spaces with isolated conical singularities*, Geometry & Topology 22 (2018), 3925–3977, [DOI 10.2140/gt.2018.22.3925](https://doi.org/10.2140/gt.2018.22.3925), §6, whose free-finite-action case supplies the normal-graph equivariant antecedent. The local inverse supplied by the same Deruelle deformation therefore has invariant solution for invariant link data: its uniqueness neighborhood can be chosen invariant (an invariant norm ball, or equivalently the supremum over the compact group of any defining equivalent norm). No intersection of infinitely many shrinking neighborhoods is needed. The gradient potential can be replaced by its normalized Haar average
\[
 f^G=\int_G f\circ\widehat\rho(\sigma)\,d\sigma .
\]
The integral is smooth on compact sets, its Hessian is the same soliton Hessian by isometry invariance, and the new potential is invariant. It remains strictly convex by the soliton identity; a Hessian bound and completeness imply properness. Normal-graph identifications and the gradient flows in their Proposition 3.1 are unique and natural, hence intertwine every group element, including points with arbitrary stabilizers. Their metric convergence estimates are estimates on the manifold itself and do not involve finiteness of the acting group. Thus the strict-link openness statement is unchanged.

The marked closedness step proved in §2, with a strict link first to obtain the required strictly positive curvature operator via exactly the original strict argument, works simultaneously for all group elements: the subsequence, charts and relabelings \(\psi_i\) are extracted from metrics and potentials, not from a list of elements. For each \(\sigma\), the end action converges by that same relabeling; no element-dependent subsequence is taken. Analytic extension produces a global isometric group action by uniqueness. It is continuous as a homomorphism into the isometry Lie group: the value and differential at one fixed reference point of the end depend continuously on \(\sigma\), and these data determine an isometry and its continuous behavior on compact sets via normal coordinates and continuation along finite chains of geodesic balls in the connected manifold. A continuous homomorphism of Lie groups is smooth. Therefore the extended action is smooth, as required for the next openness step. The same argument works in the final weak limit.

Consequently the connected-path open-and-closed proof of Shen–Zhang Theorem 1.3 first applies to every strict link and compact group. Scaling and §2 then give our weak smoothing theorem for the compact group too. The remainder of the proof (§§3–4) does not use finiteness; the common fixed-set theorem in fact applies to arbitrary collections of isometries. Thus both Theorems A and B hold in this enlarged scope. For the weak-link step we still assert only positive sectional curvature in the nonround case, not positive operator.

## 6. Prior check and limits

The exact direct source arXiv:2610.29796v1 was read, including its Theorems 1.1–1.3, Proposition 3.2 Steps 1–6 and §4.3: the weak-link result there is the upper bound obtained by scaling, with an equality example, not the classification of equality or the present weak exactly marked smoothing statement. Its deformation and marked transport estimates are explicitly used as stated. Deruelle's compactness theorem and the Hamilton–Berger holonomy inputs are classical and credited, as is Ivey's analyticity and the analytic global isometry extension invoked by Shen–Zhang. Current searches for its equality rigidity and weak marked equivariant smoothing yielded the original preprint and unrelated work; the raw WRS 14,045-entry and AIRR 5,189-entry catalogs yielded no match under its exact arXiv ID, involution/fixed geodesic and equivariant expander/smoothing terms. Own searches under source ID, authors and fixed-geodesic equality likewise yielded no matching manuscript. This is a sharp rigidity upgrade using the earlier comparison machinery, not a first solution of Petrunin's smooth bound, nor an independent full proof of the recent strict equivariant smoothing/deformation theorem. The polyhedral Alexandrov version is not addressed.
