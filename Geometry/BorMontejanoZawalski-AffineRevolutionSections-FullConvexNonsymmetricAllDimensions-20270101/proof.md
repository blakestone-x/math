# Affine bodies of revolution characterized by central hyperplane sections, without symmetry or smoothness

## 1. Problem and statement

Bor, Hernández-Lamoneda, Jiménez de Santiago and Montejano-Peimbert, *On the isometric conjecture of Banach*, Geometry & Topology 25 (2021), 2621–2642, Remark 2.9, ask about the converse to their lemma on hyperplane sections of affine bodies of revolution. Zawalski, *On star-convex bodies with rotationally invariant sections*, Beiträge Algebra Geom. 65 (2024), 495–509, DOI 10.1007/s13366-023-00702-1, states the question explicitly:

**Question 1.1.** Let \(K\subset\mathbb R^n\), \(n\ge4\), be a convex body containing the origin in its interior. If every hyperplane section of \(K\) through the origin is a body of affine revolution, is \(K\) itself a body of affine revolution?

Direct primary https://link.springer.com/article/10.1007/s13366-023-00702-1 (also arXiv:2304.07074). The identical assertion is also Montejano, *Convex bodies all whose sections (projections) are equal*, EMS Press (2023), DOI 10.4171/8ECM/24, Conjecture 4.5, printed p. 869: https://ems.press/content/book-chapter-files/28269?nt=1#page=13 . Its Corollary 4.4 already proves uniqueness of the revolution hyperplane for nonellipsoidal affine-revolution bodies in dimension at least three, and Lemma 4.6 states the induced direction property for sections. We include independent elementary proofs of these facts for self-containment; the new contribution is the pencil gluing and resulting global rigidity, not those preliminary lemmas. Zawalski proves this for sufficiently smooth origin-symmetric star-convex bodies, and explicitly notes that removing smoothness or central symmetry in that approach is difficult. We prove the complete convex-body statement, by a different method using a single nonelliptic two-plane and gluing horizontal spaces.

**Theorem.** Let \(n\ge4\) and \(K\subset\mathbb R^n\) be compact, convex, full-dimensional, with \(0\in\operatorname{int}K\). Suppose every section \(K\cap H\), with \(H\) a linear hyperplane, is affinely equivalent to a body of revolution, meaning a body invariant under the orthogonal group fixing an affine line pointwise (equivalently the source's Definition 2.3 with \(k=1\)). Then \(K\) is itself affinely equivalent to a body of revolution. No regularity, strict convexity or symmetry is imposed.

The proof for \(n\ge5\) is relatively direct. Dimension four uses a separate gluing argument across intersecting three-planes and a local pencil enlargement. We do not address the source's distinct Question 1.3 on all affine two-plane sections in dimension three; indeed the source already gives a central-plane counterexample there.

## 2. Elementary facts about affine bodies of revolution

### 2.1 Horizontal spaces and induced sections

In an \(m\)-dimensional affine space, \(m\ge2\), an affine body of revolution admits coordinates consisting of a scalar coordinate \(t\), an \((m-1)\)-dimensional horizontal space \(W\) (kernel of the linear part of \(t\)), an inner product \(q\) on \(W\), and an affine axial line \(a(t)\) parametrized by its scalar coordinate. Each nonempty level section of the body is a closed \(q\)-ball about \(a(t)\) in \(t=\text{constant}\), allowing radius zero. This is precisely the consequence of conjugating the action of the orthogonal group on the horizontal coordinates; convexity and compactness ensure the radial sections are disks, not annuli, and their nonempty parameter set is a compact interval. Conversely this disk property gives the required group of affine symmetries.

Let \(L\) be a linear subspace of dimension at least two of the ambient linear space of such a body, containing an interior point (in our uses, 0). If its restriction of the linear level coordinate is zero, \(K\cap L\) is an ellipsoid in \(L\): it is a subspace section of a horizontal disk and has nonempty relative interior. If the restriction is nonzero, there is an induced affine body of revolution on \(L\), with horizontal space \(W\cap L\). Indeed, on a level \(t\) the slice of \(L\) is an affine plane with direction \(W\cap L\); the restriction of a \(q\)-ball centered at \(a(t)\) to that plane is either empty or a \(q|_{W\cap L}\)-ball centered at the \(q\)-orthogonal projection of \(a(t)\) to the affine plane. The projected center varies affinely with \(t\), because both the plane offset and the original axial line do. This proof does not require \(L\) to meet the original axis. If \(\dim L=2\), the induced symmetry is an affine reflection whose \(-1\) eigendirection is precisely the horizontal line \(W\cap L\).

The scalar level coordinate can be shifted by a constant. For linear spaces containing the origin we henceforth use a linear coordinate, with the affine axial line expressed at those levels.

### 2.2 Uniqueness in dimension at least three

For a full-dimensional compact convex body \(D\) in dimension \(m\), its centroid \(c_D\) and positive covariance matrix \(C_D\), defined using uniform volume probability, are equivariant under invertible affine maps. Consequently, after the affine normalization \(x\mapsto C_D^{-1/2}(x-c_D)\), every affine symmetry of \(D\) acts orthogonally, with common fixed center the origin. An affine revolution group becomes a standard orthogonal \(O(m-1)\) acting on a horizontal hyperplane and fixing its orthogonal axis. This follows because the normalized action is orthogonal, and its fixed line and invariant \((m-1)\)-dimensional summand correspond to the standard action under the conjugating affine map; orthogonality makes the two summands mutually orthogonal.

If a nonellipsoidal body \(D\) has dimension \(m\ge3\) and is a body of affine revolution, its horizontal space is unique. To see this, if two distinct horizontal spaces existed, normalize as above. Their axes \(u,v\) would be nonparallel, and \(D\) would be invariant under two orthogonal groups fixing those lines. Their connected rotation subgroups generate a dense subgroup of \(SO(m)\), as follows directly from their infinitesimal generators. Take \(u=e_1\), \(v=\cos\theta\,e_1+\sin\theta\,e_2\), with \(\sin\theta\ne0\). Rotations fixing \(u\) give all skew generators \(e_i\wedge e_j\) with \(i,j\ge2\). Those fixing \(v\) include \((-\sin\theta\,e_1+\cos\theta\,e_2)\wedge e_3\). Subtracting the known \(e_2\wedge e_3\) term yields \(e_1\wedge e_3\); its commutators with \(e_3\wedge e_j\) give all other \(e_1\wedge e_j\). Thus the Lie algebra of the closed symmetry group contains all of \(\mathfrak{so}(m)\) and the group contains \(SO(m)\). A convex body invariant under all these rotations is a ball about the origin, contradicting nonellipsoidality. This proves uniqueness of the horizontal hyperplane in the normalized body, hence in the original body.

Here and below this Lie-algebra statement can also be understood using the standard fact that a closed subgroup of the orthogonal group is a Lie group and its Lie algebra is closed under real linear combinations and brackets. No assumption about differentiability of the body's boundary enters.

### 2.3 Continuity and planar separation

Central sections of \(K\) depend continuously on their linear subspaces in the Hausdorff topology after identifying nearby subspaces by orthogonal maps tending to the identity. Indeed the radial function is positive continuous on the Euclidean sphere because \(0\) lies in the interior of a compact convex body, and the radial function of a central section is exactly its restriction. Thus the sets of ellipsoidal sections are closed locally: if ellipsoids converge to a body between two fixed positive-radius balls, their centers and positive quadratic matrices have bounded, nondegenerate subsequences, and the limit is an ellipsoid. Equivalently one may use continuous centroid/covariance normalization, after which full ellipsoids are the same Euclidean ball of fixed radius depending on the dimension.

Centroids and covariance matrices are continuous under Hausdorff convergence of full-dimensional convex bodies with a common interior ball, by convergence of volume integrals (the boundary of a convex body has Lebesgue measure zero, and indicators converge away from the limit boundary). The unique horizontal hyperplanes of nonellipsoidal affine-revolution sections of dimension at least three depend continuously on the section: normalize to centroid zero and scalar covariance as in Section 2.2, pass to a convergent subsequence of candidate horizontal planes, and observe that their \(O(m-1)\) stabilizers converge to the stabilizer of the limiting plane. More explicitly, conjugate by orthogonal maps tending to the identity that send the limiting plane to the candidate plane; every group element is then a limit of symmetries of the approximating bodies, hence preserves the limiting body. Uniqueness from Section 2.2 identifies the limiting horizontal plane. Undoing the continuous normalization proves the assertion in the original spaces.

A planar nonelliptic convex body (full-dimensional in its plane) has only finitely many possible horizontal directions of affine reflections. In the centroid-covariance normalization these are the \(-1\) eigendirections of ordinary orthogonal reflections. If infinitely many such lines existed, some pair of distinct lines would be arbitrarily close. The product of the two corresponding reflections gives a nonzero rotation angle tending to zero. Integer powers of such rotations approximate any prescribed plane rotation: choose an integer multiple of the signed small angle within its absolute value of the target angle. Closedness of the symmetry group yields invariance under every rotation, so the normalized body is a disk, contradiction.

The same argument gives the following uniform version, which we will need: if planar convex bodies \(D_s\) tend to a fixed nonelliptic body \(D_0\) with interior, two distinct horizontal directions of their affine reflections cannot tend to the same line. Indeed after the continuously varying centroid-covariance normalization, the distinct orthogonal reflection lines would still approach a common line. Products would be small nonzero rotations, and suitable powers would converge to every rotation. Since a limit of symmetries of \(D_s\) is a symmetry of \(D_0\) in normalized coordinates, \(D_0\) would be a disk in that normalization. This includes varying planes identified by convergent orthogonal frames. In particular, whenever two induced horizontal lines of reflections on the same nearby planar body converge to the same line of a fixed nonelliptic body, those lines are equal for all sufficiently close bodies.

## 3. Find a nonelliptic plane and glue the level coordinate

Let \(p\) be the Minkowski gauge of \(K\) about 0. It is continuous, positive off 0, and positively homogeneous of degree one; we do not assume \(p(x)=p(-x)\). We record a useful criterion. On a two-plane \(F\), if \(K\cap F\) is an ellipsoid, it can be written
\[
     K\cap F=\{x\in F: q_F(x)+l_F(x)\le1\},
\]
where \(q_F\) is a positive-definite quadratic form and \(l_F\) a linear functional; the constant can be normalized to one since 0 is interior. Substituting the boundary point \(x/p(x)\) into the equation gives \(p(x)^2-l_F(x)p(x)-q_F(x)=0\), whose two roots are the positive \(p(x)\) and the negative \(-p(-x)\). Hence
\[
           l(x):=p(x)-p(-x)=l_F(x),\qquad
           Q(x):=p(x)p(-x)=q_F(x)\quad (x\in F).
\tag{1}
\]
If every two-plane section is an ellipse, these identities on the span of every pair of vectors give global additivity and homogeneity of \(l\), and the parallelogram identity for \(Q\), so \(l\) is linear and \(Q\) is a positive-definite quadratic form. The same root equation gives \(K=\{Q+l\le1\}\), an ellipsoid. (For a positive gauge, \(p(x)\le1\) is equivalent to evaluating its monic quadratic with roots \(p(x),-p(-x)\) at 1 being nonnegative.) Thus we may assume there is a fixed two-plane \(P\) such that \(K\cap P\) is not an ellipse.

Let \(\mathcal P\) be the pencil of all hyperplanes containing \(P\). Every \(K\cap H\), \(H\in\mathcal P\), is nonellipsoidal because its section on \(P\) is nonelliptic. Let \(W_H\) denote its unique horizontal hyperplane and \(\ell_H\) a nonzero linear functional on \(H\) with kernel \(W_H\). The restriction to \(P\) is nonzero: otherwise \(K\cap P\) would lie in a horizontal ellipsoid. We claim that these level functionals can be normalized to agree on \(P\).

For \(n\ge5\), two distinct \(H,H'\in\mathcal P\) meet in a space \(L\) of dimension \(n-2\ge3\) containing \(P\). By Section 2.1, both induce affine bodies of revolution with horizontal planes \(W_H\cap L\) and \(W_{H'}\cap L\), since \(K\cap L\) is nonellipsoidal. Uniqueness from Section 2.2 gives equality of those planes. In particular their intersections with \(P\) are equal.

For \(n=4\), the pencil \(\mathcal P\cong \mathbb R\mathrm P^1\) is connected. By Section 2.3 the horizontal spaces \(W_H\) depend continuously on \(H\), so their lines of intersection with \(P\) vary continuously—the codimension-one restriction \(\ell_H|_P\ne0\) ensures this. By Section 2.1 these are horizontal directions of affine reflections of the fixed planar body \(K\cap P\). The last part of Section 2.3 gives only finitely many such directions; thus continuity and connectedness force the line to be constant. This proves the claim also in dimension four.

Choose \(p_0\in P\) off that common horizontal line, and uniquely normalize \(\ell_H(p_0)=1\). Then all \(\ell_H\) agree exactly on \(P\), and, for \(n\ge5\), on the intersections of pencil hyperplanes by the uniqueness and common normalization. Denote the common horizontal line in \(P\) by \(\mathbb R w_0\), with \(w_0\ne0\).

For \(n\ge5\), define a global \(\ell(v)=\ell_H(v)\) for any hyperplane containing \(P\) and \(v\). Existence follows from \(\dim\operatorname{span}(P,v)\le3<n\), and independence follows by agreement on intersections. Any two vectors \(v,w\) and \(P\) together span dimension at most four, so lie in one hyperplane when \(n\ge5\). Linearity there proves global linearity and \(\ell|_H=\ell_H\) for all pencil hyperplanes, with \(\ell(p_0)=1\).

For \(n=4\), we give the required stronger pencil enlargement next.

## 4. The four-dimensional pencil enlargement

Assume \(n=4\) throughout this section. Select two distinct pencil hyperplanes \(H_1,H_2\). Their intersection is exactly \(P\), so since their normalized functionals agree there, there exists a unique linear functional \(\ell\) on \(H_1+H_2=\mathbb R^4\) whose restrictions are \(\ell_{H_1},\ell_{H_2}\). In particular \(\ell(p_0)=1\).

Let \(H_3\in\mathcal P\) be any other pencil hyperplane, distinct from \(H_1,H_2\). Consider nearby hyperplanes \(H\) containing \(p_0\) but not \(P\), tending to \(H_3\). Such perturbations exist: choose a defining linear form for \(H_3\), add a small form vanishing at \(p_0\) but not on all of \(P\). For all sufficiently nearby \(H\), \(K\cap H\) is nonellipsoidal by Section 2.3, so it has its unique continuous horizontal space \(W_H\), with a corresponding functional \(\ell_H\) normalized at \(p_0\) (possible by continuity). The intersections \(L_i=H\cap H_i\) for \(i=1,2\) are two-planes tending to \(P=H_3\cap H_i\).

On \(L_i\), the restrictions of \(\ell_H\) and \(\ell_{H_i}\) are nonzero by continuity as \(H\to H_3\), since both limiting restrictions to \(P\) are nonzero and normalized there. Hence each induces an affine reflection of \(K\cap L_i\), with horizontal lines \(W_H\cap L_i\) and \(W_{H_i}\cap L_i\). Both lines converge to the same horizontal line \(\mathbb R w_0\subset P\), by continuity and the pencil restriction agreement already proved. The uniform planar separation in Section 2.3 forces equality for all sufficiently close \(H\). The functionals restricted to \(L_i\) are proportional, and their common normalized value at \(p_0\in L_i\) is one, so they agree. The two planes \(L_1,L_2\) are distinct: if equal, they would equal \(P\) since both lie in \(H_1\cap H_2=P\), contradicting \(P\not\subset H\). Hence they span \(H\), and agreement on both proves \(\ell_H=\ell|_H\). Taking the limit to \(H_3\), with \(\ell_H\) normalized continuously at \(p_0\), proves \(\ell_{H_3}=\ell|_{H_3}\). This holds for every pencil hyperplane (including the original pair by definition).

We next show there is an open neighborhood \(\mathcal U\) of the entire pencil in the Grassmannian of hyperplanes for which
\[
                         W_H=H\cap\ker\ell .
\tag{2}
\]
Fix any pencil \(H_3\), and choose two distinct pencil hyperplanes \(H_1',H_2'\), neither equal to \(H_3\). We now know both restrictions are those of \(\ell\). For any nearby hyperplane \(H\), the two planes \(L_i'=H\cap H_i'\) tend to \(P\), and all the continuity and planar separation arguments just given apply to show that \(\ell_H|_{L_i'}\) is proportional to \(\ell|_{L_i'}\); no normalization at \(p_0\) is needed for this projective assertion. For generic \(H\) near \(H_3\), \(H\notin\mathcal P\) and its intersection \(J=H\cap P\) is a line different from \(\mathbb R w_0\); such hyperplanes are dense because the exclusions are proper linear algebraic restrictions on their defining covectors. Then \(\ell\) does not vanish on \(J=L_1'\cap L_2'\), so the two proportionality constants agree by evaluating at a nonzero point of \(J\). Since \(L_1',L_2'\) span \(H\), \(\ell_H\) is proportional to \(\ell|_H\). This is precisely (2); the latter equality extends by continuity to all nearby \(H\), because \(\ell|_H\ne0\) there (it is nonzero on the limit \(H_3\)). Taking the union of these neighborhoods yields the desired open \(\mathcal U\). All its members can be chosen nonellipsoidal.

The assertions used for generic \(H\) apply on an actual neighborhood, not merely along a selected sequence: failure of equality arbitrarily close to \(H_3\) would provide a sequence of distinct near-coincident induced planar reflection lines on sections converging to \(K\cap P\), contradicting Section 2.3.

## 5. The common horizontal body is an ellipsoid

Put \(W=\ker\ell\), so \(\mathbb R^n=W\oplus\mathbb R p_0\). We show that \(K_0=K\cap W\) is an ellipsoid (not necessarily centered at 0).

For \(n\ge5\), every two-plane \(F\subset W\) lies in a pencil hyperplane \(H\) containing \(P,F\) by dimension count. Since \(W_H=W\cap H\), \(F\) lies in a horizontal ellipsoid of \(K\cap H\). Thus \(K\cap F\) is an ellipse. Formula (1) on \(W\) gives \(l\) linear and \(Q\) quadratic as in Section 3.

For \(n=4\), \(W\) has dimension three. The horizontal planes \(E_H=H\cap W\) with \(H\in\mathcal U\) form an open family \(\mathcal V\) of two-planes of \(W\) containing all two-planes through \(\mathbb R w_0\). Indeed write an ambient hyperplane near the pencil as
\[
              H=\{\,t p_0+w:\ h(w)+b t=0\,\}
\tag{3}
\]
where \(h\in W^*\) is nonzero, and \(b\) is real; the data \((h,b)\) are defined up to a common nonzero scale. Then \(H\cap W=\ker h\), and the projection from these open covector charts to the projective \(h\)-coordinate is open. For the pencil, \(b=0\) and \(h(w_0)=0\), giving all two-planes through \(w_0\). By (2), each \(K\cap E_H\) is an ellipse, so (1) gives that the restrictions of \(l\) and \(Q\) to every plane in \(\mathcal V\) are a linear and a quadratic polynomial.

We justify why this smaller set of planes suffices. Let \(f=l|_W\), \(m=1\), or \(f=Q|_W\), \(m=2\). For any \(x_0\in W\setminus\{0\}\), choose a plane in \(\mathcal V\) containing \(x_0\) (take one containing \(w_0,x_0\)) and a vector \(v_0\) in it independent of \(x_0\). There are open neighborhoods \(B\) of \(x_0\), a small ball avoiding zero, and \(V\) of \(v_0\) so that \(\operatorname{span}(x,v)\in\mathcal V\) for every \(x\in B,v\in V\), by openness and independence. For each fixed \(v\in V\), every restriction of \(f\) to a line segment in \(B\) parallel to \(v\) is a polynomial of degree at most \(m\): use the plane spanned by any point of the segment and \(v\). In distributions on \(B\), \(D_v^{m+1}f=0\), by Fubini along these lines and one-variable integration by parts. For any compactly supported smooth test function, the expression obtained by expanding \(D_v^{m+1}\) into coordinate derivatives is a real polynomial in the components of \(v\) vanishing on open \(V\). All its coefficients vanish. Hence every distributional partial derivative of order \(m+1\) vanishes on \(B\).

Consequently \(f\) coincides on \(B\) with a polynomial of degree at most \(m\). One elementary justification is to convolve \(f\) with a smooth approximate identity on each smaller concentric ball; the convolution has all derivatives of order \(m+1\) zero and is thus a polynomial of degree at most \(m\) by Taylor's theorem. The polynomials converge uniformly to \(f\) there and the finite-dimensional polynomial space is closed in the uniform norm. Exhaustion and overlapping balls yield the claim. The local polynomials agree on nonempty open overlaps, and \(W\setminus\{0\}\) is connected, so a single polynomial holds everywhere off zero and then at zero by continuity. Positive homogeneity of degrees one and two respectively removes the lower-degree components. Thus \(l|_W\) is globally linear and \(Q|_W\) globally quadratic also when \(n=4\).

In both cases \(Q(w)=p(w)p(-w)>0\) for all \(w\ne0\), giving a positive-definite form. By the root equation,
\[
                         K_0=\{w\in W: Q(w)+l(w)\le1\}.
\tag{4}
\]
We use the associated Euclidean inner product \(q\) on \(W\) (polarization of \(Q\)) and write \(P_E\) for its orthogonal projection onto a linear subspace \(E\subset W\).

For every pencil hyperplane, and also every \(H\in\mathcal U\) if \(n=4\), its horizontal space is \(E_H=H\cap W\). Its own revolution metric on \(E_H\) is proportional to \(q|_{E_H}\). To see this, at level zero its horizontal disk is exactly \(K\cap E_H\), which by (4) is the ellipsoid with quadratic form \(Q|_{E_H}\) in the translated-to-center equation. Indeed completing the square in (4) leaves the same positive quadratic form up to a positive scalar factor. A full-dimensional ellipsoid determines its positive-definite shape form up to scalar if its radius is unspecified. The radius at zero is positive since 0 is an interior point of \(K\). Thus all the horizontal level disks of \(K\cap H\) may be treated as \(q|_{E_H}\)-balls.

## 6. Glue the affine axial centers

At level \(\ell(x)=t\) write \(x=t p_0+w\), \(w\in W\). For a pencil hyperplane \(H\), its horizontal slice has \(w\in E_H\). Its rotational axis gives an affine center \(c_H(t)\in E_H\) of the level disk whenever nonempty, and we extend the affine center on its axial line to all real \(t\). For sufficiently small \(|t|\), every pencil slice has interior because \(t p_0\in\operatorname{int}K\). If \(H,H'\) contain \(P\), their common section at these small levels also contains \(t p_0\), so its center is the \(q\)-orthogonal projection of either center to \(E_H\cap E_{H'}\). In particular,
\[
       q(c_H(t),v)=q(c_{H'}(t),v)
                   \quad\text{for }v\in E_H\cap E_{H'}.
\tag{5}
\]
Both sides are affine functions of \(t\), so equality holds for every real \(t\).

For \(n\ge5\), define a functional \(\phi_t(v)=q(c_H(t),v)\) for \(v\in W\) using any pencil hyperplane containing \(v\). Equation (5) gives independence. Any pair \(v,w\) and \(P\) span dimension at most four, so can be put in one pencil hyperplane; linearity there gives global linearity. Let \(a(t)\in W\) be the unique vector representing \(\phi_t\) under \(q\). It is affine in \(t\), since each \(\phi_t(v)\) is and the space is finite-dimensional. Therefore
\[
                     c_H(t)=P_{E_H}a(t)
          \quad(H\in\mathcal P,\ t\in\mathbb R).
\tag{6}
\]
This suffices in \(n\ge5\).

For \(n=4\), we must extend (6) to the open family \(\mathcal U\). For such nearby hyperplanes, use coordinates (3). Write the affine plane of its level-\(t\) slice in \(W\) as \(z_H(t)+E_H\), where \(z_H(t)\in E_H^{\perp_q}\) is its unique perpendicular offset. This vector depends linearly on \(t\) and continuously on \(H\), since \(h\ne0\). Let its axial center in \(w\)-space be \(z_H(t)+c_H(t)\), where \(c_H(t)\in E_H\) is affine in \(t\) and agrees with the earlier \(c_H(t)\) for pencil hyperplanes. The disk metric is \(q|_{E_H}\), by Section 5. For \(H\) near any fixed pencil hyperplane and small \(|t|\), the disk has interior because the point \(t p_0+z_H(t)\) is close to zero; the bound can be chosen uniformly nearby since the offset is a continuous linear function of \(t\). The center \(c_H(t)\) depends continuously on \(H\) at each such \(t\): the affine slice tends to one with an interior point of \(K\), so its intersections converge in Hausdorff distance after identifying the planes. This follows, for example, from convexity and a fixed interior ball: any point of the limit intersection can be pulled slightly toward its strictly interior point, then perturbed to the nearby plane while remaining in \(K\); the reverse Hausdorff inclusion follows by compactness. The centers of nondegenerate disks in the common metric converge, by compatibility of the offsets and the uniqueness of the centers. Since the centers are affine \(t\)-functions, convergence at two fixed distinct small values \(t\) also proves continuity of their affine coefficients and hence at every \(t\).

Select distinct pencil hyperplanes \(H_1,H_2\). Their horizontal planes \(E_{H_1},E_{H_2}\) in the three-space \(W\) meet in \(\mathbb Rw_0\) and span \(W\). The two linear functionals \(q(c_{H_i}(t),\cdot)\) agree on the common line by (5). Hence they extend uniquely to a linear functional \(\phi_t\) on \(W\); its representing vector \(a(t)\) is affine in \(t\). We show it represents every pencil center.

Let \(H_3\) be another pencil hyperplane distinct from \(H_1,H_2\). Choose \(H\) nearby off the pencil, containing \(p_0\) but not \(w_0\), as in Section 4, so \(H\in\mathcal U\). Its two intersections \(L_i=H\cap H_i\) tend to \(P\). Their level-\(t\) planes have direction \(E_H\cap E_{H_i}\), which is a line in \(W\). For small \(|t|\) they contain \(t p_0\in\operatorname{int}K\), so restriction of the two full disks to the common affine line gives the same disk. By orthogonal projection of centers to that affine line,
\[
           q(c_H(t),v)=q(c_{H_i}(t),v)=\phi_t(v)
                \quad(v\in E_H\cap E_{H_i}).
\tag{7}
\]
The offset terms vanish in the inner product with \(v\) since they are perpendicular to the respective horizontal planes. (Equivalently two centers having the same orthogonal projection to a common affine line have identical inner products with its direction.) Because \(H\) does not contain \(w_0\), the two lines \(E_H\cap E_{H_i}\) are distinct and span \(E_H\): if equal they would lie in \(E_{H_1}\cap E_{H_2}=\mathbb R w_0\), which is not in \(E_H\). Thus (7) proves \(c_H(t)=P_{E_H}a(t)\). Passing to the limit \(H\to H_3\) gives the same identity for \(H_3\) at small levels, hence for all \(t\) by affine dependence. This proves (6) for the entire pencil.

Now around any pencil \(H_3\), choose two different pencil hyperplanes \(H_i'\ne H_3\), so that their center representations have just been proved. For generic \(H\in\mathcal U\) near \(H_3\) with \(w_0\notin H\), the common two-planes \(H\cap H_i'\) approach \(P\); their level-\(t\) intersections contain interior points for small \(|t|\). Indeed their restrictions of \(\ell\) tend to its nonzero restriction on \(P\), so at small \(t\) one can choose a point of norm \(O(|t|)\) in each common plane and inside \(K\), uniformly near \(H_3\). Thus projection of their disk centers again gives (7) on the two distinct common horizontal lines. It follows that \(c_H(t)=P_{E_H}a(t)\) at small levels, hence all levels. By density of hyperplanes missing \(w_0\) and continuity of the affine center coefficients, this equality extends to every such near \(H\). Shrinking \(\mathcal U\) to the union of these neighborhoods if needed, we obtain
\[
       c_H(t)=P_{E_H}a(t)
                     \quad(H\in\mathcal U,\ t\in\mathbb R)
\tag{8}
\]
as well as (2). In particular the actual center in the affine level plane \(z_H(t)+E_H\) is the orthogonal projection of \(a(t)\) to that affine plane. We have not assumed the ambient axial line lies in any of the hyperplanes.

## 7. Global rotation symmetry

Write the ambient level section in \(W\)-coordinates as
\[
               S_t=\{w\in W:t p_0+w\in K\}.
\]

### 7.1 Dimensions \(n\ge5\)

Take any \(w,w'\in W\) with \(q(w-a(t),w-a(t))=q(w'-a(t),w'-a(t))\). There is a pencil hyperplane containing both \(t p_0+w,t p_0+w'\), since these two vectors together with \(P\) span dimension at most four. Thus \(w,w'\in E_H\). By (6), the disk of \(S_t\) in \(E_H\) is centered at \(P_{E_H}a(t)\) whenever it is nonempty. The two points are equidistant from this center, by the orthogonal decomposition
\[
       \|w-a(t)\|_q^2
            =\|w-P_{E_H}a(t)\|_q^2+\|(I-P_{E_H})a(t)\|_q^2
\]
and the analogous identity for \(w'\). Therefore \(w\in S_t\) if and only if \(w'\in S_t\); this also covers empty or zero-radius disks. Consequently \(S_t\) is either empty or a \(q\)-ball centered at \(a(t)\), by convexity, compactness and radial symmetry. This proves the theorem for \(n\ge5\).

### 7.2 Dimension four: the supporting-normal argument

We have good hyperplanes \(H\in\mathcal U\) in an open neighborhood of the pencil, with the common level coordinate, metric and projected centers. Now \(W\) is a three-dimensional inner product space. Fix \(t\) strictly between the minimum and maximum of \(\ell\) on \(K\). The slice \(S_t\) has nonempty interior in \(W\). Indeed the linear image of \(\operatorname{int}K\) under \(\ell\) is the open interval of extreme values: convex combinations of an interior point with points near an extreme yield interior points with any intermediate level. Let \(w\in\partial S_t\), and choose any nonzero outer supporting normal \(n\in W\) using the inner product \(q\), so \(q(n,y-w)\le0\) for all \(y\in S_t\). Put \(r=w-a(t)\). If \(r=0\) we will not need a constraint on the normal.

Suppose \(r\ne0\). Choose a pencil hyperplane containing \(P\) and \(x=t p_0+w\); such a hyperplane exists since they span dimension at most three. All hyperplanes near it lie in \(\mathcal U\). Vary \(H\) within this open family subject to \(x\in H\), writing its form as in (3). Identify \(h\) with its \(q\)-dual vector \(u\), so \(E_H=u^\perp_q\). When \(t\ne0\), the condition \(x\in H\) becomes \(b=-q(u,w)/t\). Thus the projective \(u\)-directions of nearby \(H\ni x\) range over a nonempty open set of the unit sphere of \(W\). When \(t=0\), \(w\ne0\) because 0 is in the interior of \(S_0\), and the condition is \(q(u,w)=0\) with \(b\) unrestricted. The directions now range over a nonempty relatively open arc of the unit circle \(w^\perp_q\). These assertions follow directly by perturbing the coordinates \((u,b)\) of the chosen hyperplane in (3).

For any such \(H\) with \(P_{E_H}r\ne0\), its level-\(t\) ball contains \(w\) because \(w\in S_t\) and \(x\in H\). It cannot be a point: by (8) its projected center is the projection of \(a(t)\) to the affine level plane, and the displacement of \(w\) from this center is exactly \(P_{E_H}r\), nonzero by assumption. Hence it is a nondegenerate disk in that plane. If also \(P_{E_H}n\ne0\), the disk has \(P_{E_H}n\) as a supporting normal at \(w\), since it is a subset of \(S_t\). The normal of a nondegenerate disk at a support point is a positive multiple of its centered radial vector, so
\[
           P_{E_H}n=\lambda_H P_{E_H}r,\qquad \lambda_H>0 .
\tag{9}
\]
Both excluded projections vanish only if \(u\) is parallel to \(r\) or \(n\), respectively. Removing these finitely many directions from the open sphere set or circle arc leaves a nonempty open set. Thus the two projected vectors are parallel for that set of directions. In oriented \(q\)-orthonormal coordinates in \(W\), this is
\[
                            (n\times r)\cdot u=0.
\tag{10}
\]
When \(t\ne0\), a linear functional vanishing on an open patch of the sphere vanishes identically, so \(n\times r=0\). When \(t=0\), it vanishes on an open circle arc in \(w^\perp_q\), hence \(n\times r\) is parallel to \(w\). But \(q(n,w)>0\), because the origin is strictly inside \(S_0\) and \(n\) is supporting at \(w\). The vector \(n\times r\) is orthogonal to \(n\), so a multiple of \(w\) with this property must be zero. Thus in either case \(n\) is parallel to \(r\); equation (9) for a surviving direction proves the scalar is positive.

We have shown: at each boundary point \(w\ne a(t)\), all outer supporting normals \(n\) are positive multiples of \(w-a(t)\). This forces \(S_t\) to be a ball about \(a(t)\). For a complete short justification, consider the support function
\[
       h(u)=\max_{w\in S_t} q(u,w-a(t)),\qquad \|u\|_q=1 .
\]
It is Lipschitz on the unit sphere. At almost every direction it is differentiable in sphere coordinates, with tangential gradient the tangential projection of any maximizing point \(w-a(t)\). This derivative formula follows from the usual supporting inequality of the maximum of linear functionals: the maximizing vector gives a subgradient of the homogeneous support function, and at sphere differentiability its tangent component is the derivative. If \(w=a(t)\) that component is zero; otherwise the supporting normal \(u\) is parallel to \(w-a(t)\) by the preceding paragraph and again the tangent component is zero. Every such maximizing point is a relative boundary point because \(S_t\) has interior. Hence the Lipschitz function has zero gradient almost everywhere on the connected sphere, so is constant. For example in coordinate charts its distributional derivatives are the almost-everywhere derivatives and vanish, giving local constants by convolution; connectedness yields a single constant. The constant is positive because \(S_t\) is full-dimensional. A body with constant support function is the centered ball of that radius, proving the claim.

All interior levels are thus \(q\)-balls about \(a(t)\). End levels follow by closed convexity: if \(t\) is an extreme level and \(x=t p_0+w\in K\), approximate \(x\) by its convex combinations with a fixed interior point. Their levels lie in the open interval, and they tend to \(x\). For any fixed orthogonal transformation \(O\) of \(W\) in the \(q\)-metric, the map
\[
         t p_0+w\longmapsto t p_0+a(t)+O(w-a(t))
\tag{11}
\]
is continuous affine (because \(a(t)\) is affine), and preserves all interior-level disks. Taking limits, it sends every point of an end level into \(K\). Applying \(O^{-1}\) gives equality. This supplies the full symmetry group on all levels, including possibly degenerate extreme disks.

Finally (11) is an action conjugate by an invertible affine map to the ordinary orthogonal action on \(n-1\) horizontal coordinates fixing the remaining axis. It therefore says exactly that \(K\) is a body of affine revolution. This completes the proof also for dimension four.

## 8. Attribution and exact scope

Zawalski's Question 1.1 asks exactly the convex all-dimensional \(n\ge4\) assertion. Its earlier symmetric smooth star-convex theorem is credited; the present result does not claim the nonsmooth general star-convex version (the convexity hypotheses are used for disk slices, section continuity and the support-normal argument). The proof is independent of the isometric Banach conjecture or any claim that all sections are affinely equivalent. It uses only that each section separately has some affine revolution group, which may initially depend entirely on the section. No assumption that the axial lines intersect \(P\), pass through the origin or agree is made. No claim of the dimension-three all-affine-section question. 

## Final verification receipt (Jan 2, 2027)
Root and all three independent research peers cold reconstructed the complete argument, including the four-dimensional endpoint, and report HARD. Direct Zawalski Question 1.1 and Montejano Conjecture 4.5, Corollary 4.4 and Lemma 4.6 were checked; the strongest old geometric result in the exact nonsymmetric convex scope was partial, with Zawalski's full result requiring smooth origin-symmetric star-convex bodies. Current targeted searches and live WRS 14,045 / AIRR 5,298 found no exact removal of both restrictions. Root fresh canonical own tree 1390e1357fbf21833d3f692bb8c21c24495ad36a had no matching Zawalski/Bor/affine revolution section result. Adjacent 2026 *Characterizations of generalized convex bodies of revolution* concerns global Euclidean symmetry axes/hyperplanes, and Lu–Yang arXiv:2608.13536 concerns linearly equivalent central sections; neither matches the section-by-section revolution condition here. These are internal independent mathematical checks, not external peer review.

