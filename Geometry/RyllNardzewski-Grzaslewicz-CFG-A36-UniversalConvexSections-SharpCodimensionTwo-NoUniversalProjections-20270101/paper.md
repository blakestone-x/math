# Universal convex sections require two extra dimensions, and universal projections are impossible in finite dimension

## 1. Results and exact historical questions

C. Ryll-Nardzewski asked whether a compact planar-section host in \(\mathbb R^3\) can represent every compact full-dimensional planar convex set up to affine isomorphism. This is the question quoted verbatim in R. Grząślewicz, *A universal convex set in Euclidean space*, Eighth Winter School on Abstract Analysis (1980), pp. 90–93; primary text https://dml.cz/bitstream/handle/10338.dmlcz/701184/WSAA_08-1980-1_24.pdf , printed p. 90. Grząślewicz proves a positive construction in ambient dimension \(n+2\) for sections congruent to every convex subset of the \(n\)-dimensional unit ball, and explicitly leaves the three-dimensional convex host question open at printed p. 92. The journal version is *Colloq. Math.* 45 (1981), 41–44, DOI https://doi.org/10.4064/cm-45-1-41-44 .

Croft–Falconer–Guy, *Unsolved Problems in Geometry* (1991), Problem A36, printed pp. 45–46, repeats this question in its congruent, similar and affine versions and asks if permitting an unbounded host changes the answer. The same problem separately asks for a finite-dimensional convex set having a plane projection similar, or even congruent, to every plane convex set. The actual A36 text is available in the scanned edition at https://www.scribd.com/document/722412493/Unsolved-Problems-in-Geometry-Unsolved-Problems-in-Intuitive-Mathematics-1-Hallard-T-Croft-Kenneth-Falconer-Etc-1991-Z-Library ; publisher DOI https://doi.org/10.1007/978-1-4612-0963-8 .

The following answers give the minimal ambient dimension for the section problem and a complete negative answer for the projection problem. Throughout \(n\ge2\); the corresponding interval case \(n=1\) does not have this section-dimension obstruction.

**Theorem A (universal section dimension).** Let \(K\) be any convex subset of \(\mathbb R^{n+1}\), even if unbounded or nonclosed. The collection of sections \(K\cap H\) by affine \(n\)-planes \(H\), considered up to arbitrary invertible affine equivalence within their \(n\)-dimensional affine hulls, cannot include every compact full-dimensional convex body of \(\mathbb R^n\). In fact there is some finite \(m\) such that even the \(n\)-polytopes with exactly \(m\) vertices, contained in the unit ball, cannot all be represented in this way.

Consequently the least possible ambient dimension of a fixed universal convex section host for all compact \(n\)-dimensional convex bodies, up to affine equivalence or similarity, is exactly
\[
                                  n+2.
\]
The same least dimension holds for congruence of all compact convex subsets of the unit ball (lower-dimensional ones included in the upper construction). The upper bound is Grząślewicz's classical result; the lower bound here excludes not only compact hosts but also arbitrary unbounded or nonclosed convex subsets. In particular the three-dimensional question of Ryll-Nardzewski has a negative answer even if similarity is replaced by arbitrary affine equivalence and compactness of the host is dropped.

**Theorem B (no finite-dimensional universal projections).** Fix any finite \(d\) and any convex subset \(K\subset\mathbb R^d\), bounded or unbounded, closed or not. There is no collection of orthogonal projections of \(K\) onto \(n\)-planes that contains a compact representative of every compact full-dimensional convex body of \(\mathbb R^n\) up to arbitrary invertible affine equivalence. This remains impossible even if all linear images of \(K\) into \(\mathbb R^n\), followed by arbitrary translations, are allowed instead of orthogonal projections. In fact the compact images cannot include all \(n\)-polytopes of some fixed finite number of vertices, even when the target polytopes are restricted to the unit ball.

**Corollaries (exact finite-vertex thresholds).** In codimension one the largest universally representable vertex count up to affine equivalence is exactly \(n+2\): one fixed bounded polyhedral host realizes all \(n\)-polytopes with at most \(n+2\) vertices, whereas no convex host in \(\mathbb R^{n+1}\) realizes every \(n\)-polytope with exactly \(n+3\) vertices. The existing upper host is our separate Klee K22 result cited in Section 4. For projections up to affine equivalence, the least ambient dimension of a fixed host representing all \(n\)-polytopes with exactly \(m\ge n+1\) vertices is precisely \(m-1\). The latter statement holds also for the at-most-\(m\)-vertex family.

The obstruction for transverse sections is a finite-dimensional local regularity statement. Supporting sections require a separate argument: in codimension one, full-dimensional supporting sections are facets, of which any fixed convex host has at most countably many. The upper construction in codimension two is possible precisely because that countability obstruction no longer applies to all its boundary sections.

## 2. A finite-dimensional obstruction in the space of convex bodies

Write \(\mathcal K_n\) for the metric space of all nonempty compact convex subsets of \(\mathbb R^n\), with Hausdorff distance, and \(\mathcal K_n^\circ\) for its full-dimensional members. The support function \(h_B(u)=\max_{x\in B}u\cdot x\) of \(B\in\mathcal K_n\) satisfies the standard identity
\[
                d_H(B,C)=\max_{|u|=1}|h_B(u)-h_C(u)|.                \tag{1}
\]
For completeness, \(d_H(B,C)\le\delta\) is equivalent to both \(B\subset C+\delta B_2^n\) and \(C\subset B+\delta B_2^n\), where \(B_2^n\) is the Euclidean closed unit ball. The support function of a Minkowski sum is the sum of support functions, and support inequalities are equivalent to containment by the separating hyperplane theorem. This yields (1).

For arbitrarily large integers \(m\) there is a bi-Lipschitz patch of dimension \(nm\) in \(\mathcal K_n^\circ\), consisting of polytopes with exactly \(m\) vertices contained in \(B_2^n\). We verify the statement rather than relying on the topological dimension of the space of bodies.

Choose \(m\ge n+1\) distinct points \(v_1,\ldots,v_m\) on the sphere of radius \(1/2\), affinely spanning \(\mathbb R^n\). Such a configuration exists for arbitrarily large \(m\) because \(n\ge2\). At \(u=v_i/|v_i|\), the point \(v_i\) strictly maximizes \(u\cdot v_j\) over the \(m\) points. Consequently we can choose \(n\) linearly independent unit vectors \(u_{i,1},\ldots,u_{i,n}\) sufficiently close to this outward direction so that \(v_i\) is still the strict maximizer for each. All the finitely many strict comparisons persist under sufficiently small perturbations of all the points. The affine-span condition likewise persists, and all perturbed points still lie in the open unit ball.

Choose a nonempty open Euclidean box \(U\subset(\mathbb R^n)^m\) about the original vertex array small enough to preserve all these properties, and send \(V=(v_i')_{i=1}^m\in U\) to
\[
                        B_V=\operatorname{conv}\{v_1',\ldots,v_m'\}.
\]
Each \(v_i'\) remains an exposed vertex, and the resulting polytope has precisely these \(m\) vertices and nonempty interior. For \(V,W\in U\), corresponding convex combinations give
\[
                 d_H(B_V,B_W)\le\max_i|v_i'-w_i'|.
\]
Conversely \(h_{B_V}(u_{i,j})=u_{i,j}\cdot v_i'\), and the analogous statement holds for \(B_W\). Equation (1) and invertibility of the matrix with rows \(u_{i,j}^T\) show that
\[
              |v_i'-w_i'|
             \le C_i \max_j|u_{i,j}\cdot(v_i'-w_i')|
             \le C_i d_H(B_V,B_W).
\]
Taking the maximum over \(i\) proves bi-Lipschitzness for the finite-array max metric (equivalent to its Euclidean metric). Since a nonempty open subset of \(\mathbb R^{nm}\) has Hausdorff dimension \(nm\), this patch has Hausdorff dimension \(nm\).

We shall repeatedly use the following immediate consequence. A countable union of Lipschitz images of subsets of Euclidean spaces of dimensions at most \(D<\infty\) cannot cover these patches when \(nm>D\): Lipschitz maps do not increase Hausdorff dimension, and the dimension of a countable union is the supremum of those of its members. All dimensions here are Hausdorff dimensions in the actual Hausdorff metric (1), not parameter-counting assertions about affine equivalence classes.

These statements apply just as well to families closed under affine changes of coordinates. In particular, if \(B(p)\) is a uniformly bounded, Lipschitz family in \(\mathcal K_n\) depending on \(r\) real parameters in a bounded set, then all its invertible affine images form a countable union of Lipschitz images of subsets of
\[
                              \mathbb R^{r+n^2+n}.                 \tag{2}
\]
Indeed use the joint map \((p,A,b)\mapsto A B(p)+b\), where \(A\in GL(n,\mathbb R)\) and \(b\in\mathbb R^n\); restrict \(A,b\) to countably many bounded boxes. If all \(B(p)\subset R B_2^n\), the elementary estimate
\[
 d_H(AB(p)+b, A'B(p')+b')
       \le \|A\|\,d_H(B(p),B(p'))+R\|A-A'\|+|b-b'|               \tag{3}
\]
proves the desired joint Lipschitzness on every such box. No lower bound on \(\det A\) is needed. The same reasoning holds when \(r=0\), for the affine orbit of a single fixed body.

## 3. Lipschitz charts for transverse hyperplane sections

We first take a fixed full-dimensional compact convex set \(K\subset\mathbb R^{n+1}\). If \(H_0\) is an affine \(n\)-plane meeting \(\operatorname{int}K\), choose orthonormal coordinates with \(H_0=\{(x,z):z=0\}\) and the origin at an interior point of \(K\cap H_0\). By compactness and interiority choose \(0<r<R\) with
\[
                       r B_2^{n+1}\subset K\subset R B_2^{n+1}. 
\]
Nearby hyperplanes are uniquely graphs
\[
                    H_{\alpha,\beta}=\{(x,z):z=\alpha\cdot x+\beta\},
                        \qquad (\alpha,\beta)\in\mathbb R^n\times\mathbb R.
\]
For each such parameter define the section in fixed \(n\) coordinates,
\[
 B(\alpha,\beta)=\{x\in\mathbb R^n:(x,\alpha\cdot x+\beta)\in K\}.    \tag{4}
\]
The coordinate projection from \(H_{\alpha,\beta}\) to \(\mathbb R^n\) is an affine isomorphism, so using it loses no desired affine-equivalence information.

Restrict to a parameter neighborhood where \(|\beta|<r/4\) and \(\alpha,\beta\) are bounded. Each section contains the point \(p=(0,\beta)\in K\) with an ambient Euclidean ball of radius \(r/2\) about \(p\) still contained in \(K\). Thus, as sections in their planes, they have nonempty relative interior; their coordinate bodies lie in \(RB_2^n\).

Let \(s=(\alpha,\beta)\) and \(s'=(\alpha',\beta')\) be two such parameters, and let \(x\in B(s)\). Put \(y=(x,\alpha\cdot x+\beta)\in K\cap H_s\). The point
\[
                              y_t=(1-t)y+t(0,\beta)
\]
lies in \(H_s\) and has the closed ambient ball of radius \(tr/2\) about it contained in \(K\), by convexity applied to \(y\) and the interior ball about \((0,\beta)\). Its horizontal coordinate is \((1-t)x\). On the new hyperplane \(H_{s'}\) take the point \(y'_t\) with that same horizontal coordinate. The vertical difference obeys
\[
  |y'_t-y_t|
     =|(\alpha'-\alpha)\cdot(1-t)x+\beta'-\beta|
     \le (R+1)|s-s'|.                                             \tag{5}
\]
If \(2(R+1)|s-s'|/r\le1\), choose \(t=2(R+1)|s-s'|/r\). Equations (5) and the contained ball give \(y'_t\in K\). Hence \((1-t)x\in B(s')\) and
\[
                    \operatorname{dist}(x,B(s'))
                         \le tR = \frac{2R(R+1)}r |s-s'|.
\]
Interchanging the parameters yields the opposite one-sided estimate. For larger \(|s-s'|\) the trivial bound \(d_H(B(s),B(s'))\le2R\) gives the same inequality after increasing the constant by a factor of two. Thus (4) is Lipschitz in the Hausdorff metric throughout this neighborhood.

The space of affine hyperplanes in a Euclidean space is second countable, for example by its unit-normal/offset coordinates modulo simultaneous sign reversal, or its usual graph charts as above. The open family of hyperplanes meeting \(\operatorname{int}K\) is therefore covered by countably many of the preceding neighborhoods: every open cover of a second-countable space has a countable subcover. Each chart has \(n+1\) parameters, and the coordinates of the sections in (4) are uniformly bounded on that chart. By (2), all affine images of all transverse \(n\)-sections belong to a countable union of Lipschitz images of sets of Euclidean dimension at most
\[
                    D_{\mathrm{section}}=(n+1)+n^2+n=(n+1)^2.      \tag{6}
\]
The estimates did not presume smoothness, curvature, polyhedrality, or any regularity of \(\partial K\).

## 4. Supporting hyperplanes and arbitrary convex hosts

A hyperplane meeting a full-dimensional closed convex set \(K\) but not its interior is a supporting hyperplane. Indeed, if points of \(K\) lay on opposite open sides, approximate each point by an interior point of \(K\) on the same side (dilate toward a fixed interior point), then the interior segment would cross the hyperplane. This works also for unbounded \(K\).

If a supporting hyperplane \(H\) has an \(n\)-dimensional section \(K\cap H\), its relative interior is nonempty and is a relatively open subset of \(\partial K\). Here is a local proof of that openness, valid without compactness. At a relative interior point \(p\) choose an \(n\)-dimensional disk of positive radius centered at \(p\) in \(K\cap H\). There is an interior point \(z\) strictly on the side of \(H\) containing \(K\). The cone fragment \(\operatorname{conv}(\{z\}\cup D)\), where \(D\) is that disk, lies in \(K\). In coordinates with \(H=\{x_{n+1}=0\}\), \(p=0\) and \(z_{n+1}<0\), its slice at height \(t<0\) near zero is a horizontal disk centered at \((t/z_{n+1})z'\), with radius \((1-t/z_{n+1})\operatorname{rad}(D)\). Thus a sufficiently small ambient ball about \(p\) has its entire open half on the inward side of \(H\) contained in \(\operatorname{int}K\), and the opposite half lies outside \(K\). The boundary in this ball is exactly the flat disk of \(H\), proving the claimed relative openness.

Relative interiors of distinct such facets are disjoint: if a neighborhood of a point in \(\partial K\) lies in each of two distinct hyperplanes and contains an \(n\)-disk in one of them, the hyperplanes coincide. The boundary of \(K\), as a subspace of finite-dimensional Euclidean space, is second countable. A pairwise disjoint family of nonempty open subsets of a second-countable space is countable (choose for each a contained basis element). It follows that \(K\) has at most countably many supporting hyperplanes with \(n\)-dimensional faces. The affine orbit of each compact such face has dimension at most \(n^2+n\) by (2) with \(r=0\).

For a general convex host \(K\) of full ambient dimension, possibly unbounded and nonclosed, put \(\bar K=\overline K\). Its interior is nonempty and is contained in \(K\); moreover \(\operatorname{int}\bar K=\operatorname{int}K\) for any full-dimensional convex set. One elementary proof of the inclusion of the closure's interior is to place a small simplex with vertices in \(\operatorname{int}\bar K\) strictly surrounding a given interior point, then approximate its vertices by points of \(K\). The convex hull of the approximating vertices still contains an ambient neighborhood of the point; convexity of \(K\) gives the desired inclusion. The reverse inclusion is immediate.

Consider an affine \(n\)-plane \(H\) for which \(K\cap H\) is a compact full-dimensional body in \(H\). If \(H\) meets \(\operatorname{int}\bar K\), then
\[
                                  K\cap H=\bar K\cap H.             \tag{7}
\]
Indeed choose \(p\in H\cap\operatorname{int}\bar K\). For any \(x\in\bar K\cap H\), all strict interpolants \((1-t)x+tp\), \(0<t\le1\), lie in \(\operatorname{int}\bar K\) by the interior ball at \(p\), and therefore belong to \(K\cap H\). They converge to \(x\); compactness (closedness) of the target section gives \(x\in K\cap H\). The other inclusion is automatic.

Choose a sufficiently large integer \(N\) such that the compact set in (7) lies in the open ball \(NB_2^{n+1}\), and \(N\) also contains some ambient interior point of \(\bar K\). The fixed compact convex body
\[
                                  K_N=\bar K\cap NB_2^{n+1}
\]
then has nonempty interior, \(H\) meets its ambient interior (it contains \(p\) strictly within the ball), and \(K_N\cap H=K\cap H\). Thus all compact transverse sections of an unbounded or nonclosed \(K\) are included among the transverse sections of the countable family of compact bodies \(K_N\). Estimate (6) consequently remains valid for the union of their affine images.

If \(H\) does not meet \(\operatorname{int}\bar K\), it supports \(\bar K\) as proved above, and \(\bar K\cap H\) contains the given \(n\)-dimensional body. The countability of the supporting hyperplanes of \(\bar K\) applies. At each of those countably many hyperplanes there is just one fixed section \(K\cap H\); if it is compact and \(n\)-dimensional, its affine orbit is again covered by the finite-dimensional family (2). There is no need to assume \(K\cap H=\bar K\cap H\) in this boundary case, or to make the nonclosed host closed. Countability of the hyperplanes is enough.

If the affine dimension of \(K\) is less than \(n\), it has no full-dimensional \(n\)-sections. If its affine dimension is exactly \(n\), any full-dimensional \(n\)-section must use the affine hull of \(K\) itself, so at most the affine orbit of one compact body occurs. These lower-dimensional cases also obey (6).

Combining everything, all compact full-dimensional \(n\)-sections of any convex host in \(\mathbb R^{n+1}\), with all their arbitrary affine images in \(\mathbb R^n\), have Hausdorff dimension at most \((n+1)^2\) in \(\mathcal K_n^\circ\). Choose an integer
\[
                         m\ge n+1,\qquad nm>(n+1)^2 .
\]
The \(nm\)-dimensional patch of exactly \(m\)-vertex polytopes from Section 2 cannot be covered. This proves the negative statement of Theorem A, with the finite-vertex witness family entirely inside the unit ball. In fact for every \(n\ge2\) one can take \(m=n+3\), since \(n(n+3)-(n+1)^2=n-1>0\). In particular for \(n=2\) one can take \(m=5\): \(10>9\). Thus no fixed convex set in \(\mathbb R^3\), even unbounded or nonclosed, has sections affinely equivalent to every convex pentagon. This finite-vertex statement strengthens the usual all-convex-body negative conclusion. It also exactly complements our previously established [Klee K22 vertex-count theorem, Sections 2–4 and Theorem 1](https://github.com/blakestone-x/math/blob/46c6b722107590b5b92cee0103f13284ebc25bda/Geometry/KleeNaumann-UniversalPolytopeSections-ExactNPlusTwoVertexHostDimensions-CircuitCone-20270101/paper.md) (immutable source, directly checked). That theorem constructs one bounded convex polytope in \(\mathbb R^{n+1}\) with proper sections affinely equivalent to every \(n\)-polytope with at most \(n+2\) vertices. The present obstruction shows that the vertex threshold \(n+2\) is optimal even when the class of hosts is enlarged from bounded polyhedra to entirely arbitrary convex subsets of \(\mathbb R^{n+1}\).

The upper bound is the classical result of Grząślewicz cited in Section 1. To recall its mechanism, the compact space of nonempty compact convex subsets of \(B_2^n\) is a continuous image of a compact Cantor set (equivalently one may use Grząślewicz's Peano curve, since that space is also locally arcwise connected by Minkowski interpolation). Write such a continuous onto map as \(t\mapsto B_t\), with \(t\) ranging over a compact subset of a circle arc in \(\mathbb R^2\), whose points we denote \(e_t\). The set
\[
                     \bigcup_t B_t\times\{e_t\}
\]
is compact by the Hausdorff continuity. Its convex hull \(Q\) is compact in \(\mathbb R^{n+2}\), by Carathéodory's theorem. Every \(e_t\) is an exposed point of the unit disk, so intersecting the hull with \(\mathbb R^n\times\{e_t\}\) gives exactly \(B_t\times\{e_t\}\): every term in a convex combination projecting to \(e_t\) must have that same circular coordinate. Hence the compact host has congruent sections equal to all these bodies, and by rescaling the target before embedding, it has sections similar to every compact full-dimensional \(n\)-body. This is the known codimension-two existence mechanism, not a new upper construction. The lower bound establishes its sharpness. In dimension \(n\) or less no universal host exists by the lower-dimensional argument above (or by embedding into \(\mathbb R^{n+1}\)). The proof of Theorem A is complete. \(\square\)

## 5. No universal linear images in finite dimension

Let \(K\subset\mathbb R^d\) be any nonempty set; we will apply the argument to convex \(K\). Define the set of bounded linear directions
\[
              E=\left\{u\in\mathbb R^d:
                    \sup_{x\in K}|u\cdot x|<\infty\right\}.        \tag{8}
\]
It is a real linear subspace: the triangle inequality preserves boundedness under addition, and multiplication by any fixed scalar preserves it. In finite dimension it is therefore closed and has a finite orthonormal basis \(e_1,\ldots,e_k\). For each basis vector, the defining supremum in (8) is finite, so the orthogonal projection \(P_EK\) is bounded, by the Euclidean norm sum of the \(k\) squared coordinate bounds. Consequently
\[
                                  C=\overline{P_EK}
\]
is compact; for convex \(K\) it is also convex.

Suppose \(T:\mathbb R^d\to\mathbb R^n\) is a linear map with \(TK\) bounded. Every row of its matrix is an element of \(E\), by boundedness of the corresponding coordinate on \(TK\); hence \(T=T P_E\). The restricted map \(L=T|_E\) is a linear map \(E\to\mathbb R^n\). If \(TK\) is compact, it follows that
\[
                                     TK=L C.                     \tag{9}
\]
Indeed the continuous image of the compact \(C=\overline{P_EK}\) is compact and equals the closure of the image of its dense subset \(P_EK\); that image is \(TK\), already closed. This reduction also applies if \(K\) is unbounded or not closed.

Identify \(E\) isometrically with \(\mathbb R^k\) and let \(C\subset R B_2^k\). The family of compact sets \(LC+b\), for arbitrary \(n\times k\) real matrices \(L\) and translations \(b\in\mathbb R^n\), satisfies
\[
                 d_H(LC+b,L'C+b')
                         \le R\|L-L'\|+|b-b'|.                   \tag{10}
\]
Thus it is a Lipschitz image of a Euclidean space of dimension \(nk+n\le nd+n\). If \(C\) is convex, it is a family in \(\mathcal K_n\); by Section 2 it cannot contain all polytopes of a sufficiently large prescribed vertex number \(m\) with \(nm>nd+n\).

Every bounded orthogonal projection of \(K\) onto an \(n\)-plane, followed by any invertible affine map from that plane to \(\mathbb R^n\), is one of the sets just described if it is compact. Indeed the combined linear part is a linear map \(T\) with bounded image; conversely no additional linear-image possibility invalidates the obstruction. Formula (9) proves that all such images are already images of a single compact \(C\), and (10) gives the finite-dimensional restriction. This proves Theorem B. \(\square\)

For the exact finite-vertex projection dimension, take any integer \(m\ge n+1\). If \(d<m-1\), the dimension bound \(nd+n<nm\) excludes the entire patch of exactly \(m\)-vertex polytopes, giving the lower bound \(d\ge m-1\). Conversely take any fixed \((m-1)\)-simplex in \(\mathbb R^{m-1}\). Every target with exactly \(m\) vertices is its affine image by the unique affine map sending its \(m\) affinely independent vertices to the vertices of the target; the image equals the target by convexity. For fewer vertices repeat some of the target vertices in this assignment. Since the target is full-dimensional, the linear part \(T\) of that map has rank \(n\). Its factorization through orthogonal projection onto the \(n\)-plane \((\ker T)^\perp\), followed by the invertible restricted linear map and the translation, realizes precisely an affine equivalence of that projection with the target. This gives the upper bound \(m-1\) and proves the second finite-vertex corollary.

## 6. Distinctions from earlier work

D. V. Feldman, [*Qualitative convexity and universal cross-sections*](https://arxiv.org/html/2609.26129v1), arXiv:2609.26129v1 (2026), is a particularly relevant recent antecedent. Lemma 3.1 and Corollary 3.2 give the local Lipschitz property for parallel interior sections and their normalized shapes. Our chart argument allows the whole affine-hyperplane parameter to vary jointly. Feldman's Theorems 6.6 and 6.10 construct nearly universal exposed points with all normalized shapes in their cross-section tail, even densely many such points. These are approximate (subsequential limit) universality results, not exact representability by an individual section. They are consistent with, and explicitly distinguished from, Theorem A.

The dimension upper bound and its exposed-circle construction are directly credited to Grząślewicz (1980/1981). The lower-bound mechanism here concerns a fixed arbitrary convex host and all compact target sections (and even all targets in one sufficiently large vertex-number stratum), not just section families of polyhedral hosts or centrally symmetric central sections. The classical Mazur–Grünbaum–Bessaga negative central symmetric section results are separate, and are mentioned in original A36. Klee's polyhedral section dimension questions also have different hypotheses: the substantial new distinctions here are the arbitrary convex-host codimension-one bound and the unbounded-host projection reduction.

The proof makes no claim that sections of any finite-dimensional host always form a finite-dimensional family: Grząślewicz's codimension-two boundary construction explicitly disproves that without the codimension-one or transversality condition. In codimension one, supporting sections of full dimension are facets and can be isolated by the local cone argument; those exceptional countably many sections cannot overcome the finite-dimensional metric obstruction for transverse hyperplanes. For projections, boundedness alone forces all relevant linear directions into a single space on which the host projection is bounded, so no such boundary mechanism occurs.

### Source and independent-check status (January 1, 2027)

Direct primary Grząślewicz 1980 printed pp. 90, 92 and actual CFG A36 printed pp. 45–46 were checked. The exact codimension-two existence is classical and explicitly credited; the recent Feldman near-universal limit construction and locally Lipschitz parallel-section result are distinguished. The Jan 1 current source search and full raw research-registry screens (WRS 14,045 entries, AIRR 5,280 at 20:35 UTC) identified no exact overlapping arbitrary-host codimension-one lower or finite-dimensional projection obstruction. The preceding own K22 at-most-(n+2)-vertex proper polyhedral host theorem is checked at its immutable repository pin and used as antecedent for the finite-vertex threshold, not re-claimed. The complete mathematical core and both finite-vertex corollaries were independently reconstructed by three separate research reviewers with no mathematical objection. This is a scoped source and proof-check receipt, not an assertion of exhaustive historical priority.

