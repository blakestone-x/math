# Finite higher-dimensional tomography with prescribed slice moments and silhouettes still does not determine convex bodies

## 1. Statements and scope

This companion strengthens our two January 1, 2027 parent results: the [continuous Gardner theorem](https://github.com/blakestone-x/math/tree/6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9/Geometry/Gardner-FiniteHyperplaneXRays-NegativeAllDimensions-ConvexQuadraticSwitchingShearedCaps-20270101) (immutable main commit 6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9), and the [discrete Gardner–Gritzmann theorem](https://github.com/blakestone-x/math/tree/2d5e320981cea7a233320d1b56a6443b7aceac37/Geometry/GardnerGritzmann-DiscreteTomography-FiniteHigherDimensionalXRays-NegativeConvexLatticeSwitching-20270101) (immutable main commit 2d5e320981cea7a233320d1b56a6443b7aceac37; exact folder verified from the canonical commit tree). The continuous historical source is Gardner, *Unsolved Problems I*, August 20, 2013, slide 9, second bullet, https://aimath.org/pastworkshops/talks/gardner_richard.pdf#page=9 (finite two-dimensional X-rays in R³), not the separate book Problem 2.1 about ordinary line X-rays. The discrete source is Gardner–Gritzmann, *Uniqueness and Complexity in Discrete Tomography*, 1999, §4.5.1, p.108, https://mediatum.ub.tum.de/doc/1369311/1369311.pdf#page=24 (two-dimensional lattice X-rays). The parent results already solve both named finite-X-ray questions. The new strengthening incorporates all polynomial moments up to arbitrary fixed degree on each fiber and finitely many exact silhouettes.

**Theorem A (continuous).** Let \(n\ge3\). Let \(E_1,\ldots,E_m\) be a nonempty finite family of proper linear subspaces of \(\mathbb R^n\), each of dimension at least two and with \(E_i\cap E_j\ne\{0\}\) for distinct \(i,j\). Let \(F_1,\dots,F_\ell\) be any finite family of proper linear subspaces (no further dimension or intersection restriction on this second list). Fix an integer \(D\ge0\) and any tolerance \(\epsilon>0\). There are two distinct origin-symmetric convex bodies \(K_+,K_-\) of class \(C^\infty_+\) (smooth boundaries with positive principal curvatures everywhere), each at Hausdorff distance less than \(\epsilon\) from the unit Euclidean ball, with both:

* for every physical beam \(E_i\), every affine fiber \(T=y+E_i\) with \(y\in E_i^\perp\), and every real polynomial \(P\) on \(\mathbb R^n\) of total degree at most \(D\),
\[
 \int_{K_+\cap T}P(x)\,d\mathcal H^{\dim E_i}(x)
 =\int_{K_-\cap T}P(x)\,d\mathcal H^{\dim E_i}(x);
\tag{1}
\]
* for every \(j\) the complete orthogonal silhouettes coincide:
\[
                   \Pi_{F_j}K_+=\Pi_{F_j}K_- .
\tag{2}
\]

No rationality is assumed. For hyperplane X-rays in any \(n\ge3\) the hypothesis on the \(E_i\) is automatic. This shows exact slice areas, centroids, inertias, arbitrarily high fixed polynomial moments, and separately prescribed additional silhouettes still do not determine all origin-symmetric smooth positively curved bodies. The geometry depends on \(D\) and on the prescribed beams and silhouettes. It is an information obstruction, not a practical reconstruction algorithm. If there are no beam measurements, insert an arbitrary hyperplane dummy beam.

**Theorem B (discrete).** Let \(n\ge3\), and now let \(E_1,\ldots,E_m\) be any finite collection of proper **rational** subspaces of dimensions at least two, without an intersection hypothesis. Let \(F_1,\ldots,F_\ell\) be any finite list of proper **rational** subspaces. Fix an integer \(D\ge0\). For all sufficiently large \(R\), there exist at least
\[
           \exp\big(c_n R^{\alpha_n}\big),\qquad
           \alpha_n=\frac{n(n-1)}{n+1}=n-2+\frac2{n+1},
\tag{3}
\]
distinct full-dimensional symmetric convex lattice sets \(S=-S\subset\mathbb Z^n\cap RB^n\), whose hulls are pairwise affinely inequivalent, with identical discrete fiber polynomial moments up to degree \(D\) for every \(E_i\), and identical full orthogonal silhouettes of their convex hulls on every \(F_j\). Every member has
\[
           (R-\sqrt n-1)B^n\subset\operatorname{conv}S\subset RB^n .
\tag{4}
\]
The constant \(c_n>0\) depends only on dimension; the threshold in \(R\) may depend on the measurement families and \(D\). The logarithmic exponent in (3) is sharp, by the parent discrete upper count of all lattice hulls in \(RB^n\). Here the silhouettes are projections of the convex hulls, not necessarily equality of the discrete sets \(\Pi_{F_j}S\) themselves. No statement about ordinary one-dimensional beams, arbitrary adaptive scans, or real-analytic convex boundaries is made.

Section 2 uses the parent continuous theorem's exact switching and smooth-cap identities as a dependency. Section 3 is a short enlargement of the discrete parent's counting proof.

## 2. Repeated continuous switching labels

Replace each physical beam \(E_i\) by \(L=2D+1\) identical labeled copies. Index the expanded list by \(a\), and call \(I_i\) the group of labels corresponding to physical beam \(E_i\). The parent continuous construction does not need to drop repeated subspaces: the dimensions remain at least two; intersections of two copies of the same beam are the beam itself, and intersections between groups are nonzero by hypothesis. Its generic linear choices remain valid, and the distinct powers of two still distinguish every Boolean sign combination.

For silhouettes, add to the parent's first generic choice that the unit vector \(e\) is not in any \(F_j\), possible by avoiding a finite union of proper linear subspaces. When choosing the parent normal \(n_0=a_0+be\) with \(b>0\), require also \(n_0\notin F_j\). For each \(j\), at most one scalar \(b\) is excluded, since two such values would imply \(e\in F_j\). This is compatible with all of the parent's other finite exclusions.

For signs \(\sigma\in\{-1,1\}^{mL}\), the sites and shears have the form of parent Eqs. (8),(9),(14):
\[
 \begin{aligned}
 p_\sigma&=t\sum_a\sigma_a W_a+
      t^2\left(w_0+\sum_{a<b}\sigma_a\sigma_b w_{ab}\right),\\
 M_\sigma&=I+t\left(\sum_a\sigma_a v_a\right)\otimes e,
 \end{aligned}
\tag{5}
\]
where \(W_a,v_a\in\widetilde E_a\), \(w_{ab}\in\widetilde E_a\cap\widetilde E_b\), with \(v_a\perp e\). Flipping sign \(a\) changes \(p_\sigma\) by a vector of \(\widetilde E_a\) and changes \(M_\sigma\) by a map whose image lies in \(\widetilde E_a\); all \(\det M_\sigma=1\). All strict exposure inequalities of the parent apply unchanged to the expanded finite list.

Set \(z_0=n_0/|n_0|\). The symmetric smooth two-cluster affine maps in parent Eq. (32) are
\[
 G_{\sigma,+}(z)=z_0+p_\sigma+M_\sigma z,\qquad
 G_{\sigma,-}(z)=-G_{\sigma,+}(z).
\tag{6}
\]
For each fixed reference point \(z\), every Cartesian coordinate of \(G_{\sigma,s}(z)\) is a polynomial of total degree at most two in the signs, for either cluster \(s\).

For any prescribed small \(\delta>0\), the parent Section 8 produces distinct symmetric \(C^\infty_+\) bodies with
\[
       (1-\delta)B^n\subset K_\pm\subset(1+\delta/2)B^n,
\tag{7}
\]
and one fixed bounded measurable reference difference region \(A\) of nonempty interior, such that
\[
 {\bf1}_{K_+}(x)-{\bf1}_{K_-}(x)
   =\sum_{\sigma,s}\chi(\sigma){\bf1}_{G_{\sigma,s}(A)}(x),
 \qquad\chi(\sigma)=\prod_a\sigma_a .
\tag{8}
\]
This is the exact pointwise identity of parent Eq. (39); the reference region is \(\{z:F(z)\le0<F(z)+\eta\psi(z)\}\), so there is no missing boundary term. The difference patches lie in arbitrarily small neighborhoods of their respective signed sites \(\pm(z_0+p_\sigma)\): as \(t\downarrow0\) the sites tend to \(\pm z_0\); after choosing \(t\) and the reference quadratic curvature, the bump support in the parent's smooth construction can be chosen arbitrarily small. Every parameter choice is over a finite list and retains the strict margins.

### 2.1. Exact polynomial moments on each fiber

Fix a beam \(E_i\), a translated fiber \(T=y+E_i\), a cluster \(s\), and all signs outside its group \(I_i\). For assignments \(\sigma,\tau\) agreeing outside the group, and every reference point \(z\),
\[
                 G_{\tau,s}(z)-G_{\sigma,s}(z)\in E_i
\tag{9}
\]
because each elementary group flip has this property by (5),(6). Thus the affine inverse fiber
\(H=G_{\sigma,s}^{-1}(T)\) is the same for all assignments of these signs. It has dimension \(k_i=\dim E_i\).

The affine transition \(G_{\tau,s}\circ G_{\sigma,s}^{-1}\) preserves each translated \(E_i\)-fiber and has full determinant 1, since both maps in a fixed cluster have the same determinant (\(1\) or \((-1)^n\)). In the orthogonal coordinates \(E_i^\perp\oplus E_i\) it has linear block form \(\begin{pmatrix}I&0\\ C&B\end{pmatrix}\) by (9), hence \(\det B=1\). It preserves Euclidean \(k_i\)-volume on each individual fiber. It follows that the constant affine \(k_i\)-Jacobian \(J>0\) of \(G_{\sigma,s}|_H\) is the same for all these assignments.

For any polynomial \(P\) of degree at most \(D\), affine change of variables gives
\[
 \int_{G_{\sigma,s}(A)\cap T}P(x)\,d\mathcal H^{k_i}(x)
 =J\int_{A\cap H}P(G_{\sigma,s}(z))\,d\mathcal H^{k_i}(z).
\tag{10}
\]
The right side is a finite integral over a common bounded measurable region; empty or lower-dimensional intersections are harmless. For each fixed \(z\), the integrand is a polynomial in the \(2D+1\) varying signs of total degree at most \(2D\), because (6) has coordinate degree at most two. Every monomial therefore omits at least one of the group signs. Summing such a monomial times the product of all signs over the group cube gives zero, by canceling the two values of a missing sign. Fixing the outer signs just contributes a common factor to \(\chi\). Thus
\[
 \sum_{\sigma_{I_i}\in\{-1,1\}^{2D+1}}
       \chi(\sigma)P(G_{\sigma,s}(z))=0.
\tag{11}
\]
Interchange the finite sum and integral in (10), then sum over all assignments of outer signs and both clusters. The exact signed indicator identity (8) proves (1) on every fiber. This includes slice centroids and raw and central inertia tensors where these are defined (positive slice volume); the central formulas use only volume and first and second moments. More generally one may take polynomial weights in fiber coordinates with arbitrary dependence of their coefficients on the base variable, as the equality is pointwise per fiber.

An equivalent consequence is exact finite-order invisibility on every prescribed dual frequency subspace. For \(f={\bf1}_{K_+}-{\bf1}_{K_-}\), write \(\widehat f(\xi)=\int e^{-i\xi\cdot x}f(x)\,dx\). For any multi-index \(\alpha\) with \(|\alpha|\le D\) and \(\xi\in E_i^\perp\), bounded support and Fubini give
\[
 \partial^\alpha\widehat f(\xi)
 =(-i)^{|\alpha|}\int_{E_i^\perp}e^{-i\xi\cdot y}
          \left(\int_{y+E_i}x^\alpha f(x)\,d\mathcal H^{k_i}(x)\right)dy=0.
\tag{12}
\]
This does not say the Fourier transforms agree on an open frequency set, nor that all orders agree; no such assertion for distinct compactly supported densities is possible by analyticity.

### 2.2. Exact silhouettes

Because \(n_0\notin F_j\), \(|\Pi_{F_j}z_0|<1\). For the nonempty list put \(\beta=\max_j|\Pi_{F_j}z_0|<1\). Choose \(\delta<\min(\epsilon,1/4,(1-\beta)/4)\), omitting the last restriction if the list is empty. In the parent construction (7),(8), take \(t\) and the patch radius small enough that every difference patch lies within Euclidean distance \(\delta\) of its limiting center \(s z_0\). Then every point \(x\) in any patch has
\[
 |\Pi_{F_j}x|\le|\Pi_{F_j}z_0|+\delta\le\beta+\delta<1-\delta.
\]
Both bodies contain the ball \((1-\delta)B^n\) whose projection onto \(F_j\) is the radius-\((1-\delta)\) ball in that subspace. Thus if \(x\in K_+\) but \(x\notin K_-\), identity (8) puts \(x\) in one of the difference patches, and its projection already comes from the common inner ball. Points common to both bodies plainly have common projections. This proves the inclusion \(\Pi_{F_j}K_+\subseteq\Pi_{F_j}K_-\), and the reverse follows identically. Equations (7) and (8) ensure the Hausdorff tolerance and distinctness. The two requirements are achieved simultaneously.

## 3. Discrete sharp entropy with additional measurements

We use the parent discrete Theorem A and its proof. Let
\[
 Q_R=\mathbb Z^n\cap RB^n,\quad P_R=\operatorname{conv}Q_R,\quad
 V_R=\operatorname{vert}(P_R).
\]
By Bárány–Larman 1998, Thm1 Eq(1.2), \(|V_R|\ge c'_n R^{\alpha_n}\). All sets
\[
             S_U=(Q_R\setminus V_R)\cup U,\qquad U\subseteq V_R,
\tag{13}
\]
are convex lattice sets, because a removed extreme point cannot enter the convex hull of the retained points. Their hulls satisfy (4), as proved in the parent via integer unit-cube corners of points in the smaller ball: every corner \(z\) with \(|z|\le R-1\) is the midpoint of \(z\pm e_1\in Q_R\), so is a common nonvertex. Restrict \(U=-U\), selecting independently whether to retain each antipodal vertex pair; there are \(2^{|V_R|/2}\) distinct origin-symmetric full-dimensional sets.

For any rational beam \(E_i\), the parent Eq.(A6) bounds the number of translated \(E_i\)-fibers meeting \(Q_R\) by \(C_i R^{n-k_i}\), using a fixed full-rank integer row matrix with kernel \(E_i\). For every multi-index \(\alpha\in\mathbb N^n\) with \(|\alpha|\le D\), each possible moment
\[
                \sum_{x\in S_U\cap(y+E_i)}x^\alpha
\tag{14}
\]
is an integer, possibly negative, of absolute value at most \((2R+1)^n\max(1,R)^D\). For fixed \(n,D\), the number of such monomials is fixed. Thus the logarithm of the total number of possible arrays of all such moment coordinates over each fiber and each beam is
\[
              O_{\mathcal E,n,D}(R^{n-2}\log R)
              =o(R^{\alpha_n}).
\tag{15}
\]
Here \(k_i\ge2\), and \(\alpha_n>n-2\). Equal monomial moments imply equal moments for every polynomial of degree at most \(D\) by finite real linear combinations. The fact the arbitrary-polynomial values themselves may be real causes no increase in the number of arrays, since the comparisons are encoded by the integer monomial coordinates.

Now consider a prescribed silhouette subspace \(F\) of dimension \(q<n\), rational as in Theorem B. If \(q=0\), the projection is always \(\{0\}\). If \(q>0\), orthogonal projection onto \(F\) sends \(\mathbb Z^n\) into a lattice in \(F\). More explicitly, choose a rational full-rank column matrix \(B\) with image \(F\). Then \(\Pi_F=B(B^TB)^{-1}B^T\) is a rational matrix. The coordinate map
\[
       \Pi_F x\longmapsto (B^TB)^{-1}B^T x
\]
expresses the projection in the fixed basis of \(F\), and has rational coefficients. Clear its denominators by a fixed positive integer to obtain coordinates in \(\mathbb Z^q\). This is an invertible linear coordinate map on \(F\) followed by scalar multiplication; it sends every projected lattice point into \(\mathbb Z^q\) and the projection of \(RB^n\) into a box \([-C_F R,C_F R]^q\). Equality of projected hulls is equivalent to equality after this fixed coordinate map.

The projected hull \(\Pi_F\operatorname{conv}S_U\) is a full \(q\)-dimensional convex lattice polytope in those coordinates (projection of a convex hull is the convex hull of projections, and the parent common inner ball ensures full dimension). If \(q=1\), it is an interval with integer endpoints in a fixed \(O(R)\) range; hence only \(O(R^2)\) possibilities. For \(q\ge2\), the primary Bárány–Vershik 1992 Thm1 fixed-volume count, as applied in parent Eq.(A9) in dimension \(q\), bounds the total number in this box by
\[
              \exp\big(O_{F,n}(R^{\alpha_q})\big),\qquad
                 \alpha_q=q(q-1)/(q+1).
\tag{16}
\]
For completeness the application sums over \(O(R^q)\) possible lattice-polytope volumes (integer multiples of \(1/q!\)) and uses at most polynomially many representatives of each lattice-affine class in the box by the images of \(q+1\) affinely independent vertices. The dominant logarithm is \(O(R^{q(q-1)/(q+1)})\). One could also use their direct box-count Theorem 4. Since \(\alpha_q=q-2+2/(q+1)\) is strictly increasing for \(q\ge1\), and \(q<n\), this is \(o(R^{\alpha_n})\); the \(q=1\) logarithmic count is also \(o(R^{\alpha_n})\). A finite product over the silhouette list retains that estimate. The use of rational projection subspaces is essential to this discrete entropy argument; it was not required for the continuous construction.

Combine (15) and (16): the logarithm of the number of all joint measurement arrays (fiber monomial moments plus projected convex hulls) is \(o(R^{\alpha_n})\). The logarithm of the number of symmetric choices (13) is at least \((\log2)c'_n R^{\alpha_n}/2\). Pigeonhole therefore gives a single array realized by \(\exp(c_n''R^{\alpha_n})\) distinct full-dimensional origin-symmetric lattice-convex sets for all sufficiently large \(R\). As in the parent proof, a given affine equivalence class of their hulls has at most \(|Q_R|^{n+1}\) distinct representatives in \(RB^n\), since an invertible affine map is determined by the images in \(Q_R\) of \(n+1\) fixed affinely independent vertices. Dividing by this polynomial and choosing one representative per class gives (3). The parent upper bound of \(\exp(C_n R^{\alpha_n})\) for all full-dimensional lattice hulls in the ball is unaffected by adding data, hence the order is sharp.

This completes the discrete theorem. It compares complete convex hull projection silhouettes; it does not assert projected lattice-point sets agree. Empty or zero-dimensional silhouettes are trivial. Neither statement changes the classical ordinary-line X-ray uniqueness results.

## 4. Source and scope

The original continuous and discrete finite-X-ray problems and their volume/cardinality-only first answers are already credited in the two immutable parent notes. The added finite-degree parity observation and simultaneous silhouettes in Theorem A were proposed by an independent background research pass and independently reconstructed here; the polynomial finite-difference identity itself is elementary. The discrete theorem uses the already cited classical I. Bárány–D. G. Larman, *The convex hull of the integer points in a large ball*, Math. Ann. 312 (1998), 167–181, Thm1 Eq(1.2), actual PDF https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Barany/Baranyrpdcg.pdf , and I. Bárány–A. M. Vershik, *On the number of convex lattice polytopes*, GAFA 2 (1992), 381–393, Thm1, actual PDF https://users.renyi.hu/~barany/cikkek/52.pdf . The classical counting results are not new; the present companion preserves the same exact-data multiplicity while adding richer data. Fresh current targeted scope found no exact fixed finite higher-dimensional polynomial-slice-moment plus simultaneous silhouette nonuniqueness theorem. Live WRS 14,045 and AIRR 5,298 broad aliases were checked at 23:21; adjacent AIRR ARR-2026-79HZHAG1VW8AKTS6 concerns planar algebraic switching and Legendre moment vanishing, not the present convex higher-dimensional bodies and silhouettes. The own canonical tree at 2d5e320981cea7a233320d1b56a6443b7aceac37 had both parent results but no competing enriched-moment/silhouette companion. Independent cold audit by the parent and all three comb, discovery and prior lanes reached HARD on the exact 18,603-byte body: repeated labels preserve all subspace hypotheses, affine transitions fix the quotient and have unit determinant so the restricted Jacobian is constant, Boolean degree count and parity identity are exact, common inner-ball silhouettes retain every projection, discrete integer moment arrays and rational hull coordinate lattice give the stated lower-dimensional entropy gap. No analytic-boundary or ordinary-line-X-ray claim is made.
