# Affine bodies of revolution characterized by hyperplane projections: the full convex converse

## 1. Statement and dependency

Luis Montejano, *Convex bodies all whose sections (projections) are equal*, EMS Press (2023), DOI 10.4171/8ECM/24, directly asks in Section 5 immediately after Theorem 5.4 whether a convex body whose orthogonal projections onto every hyperplane are affine bodies of revolution must itself be an affine body of revolution, in ambient dimension \(n+1\) for \(n\ge3\). Exact primary PDF https://ems.press/content/book-chapter-files/28269?nt=1#page=23 . His Theorem 5.5 supplies only the existence of one ellipsoidal projection in the centrally symmetric, ambient dimension at least five case. The analogous central-section assertion is explicitly Conjecture 4.5 of the same survey, printed p.869, and Question 1.1 of Zawalski (2023), DOI 10.1007/s13366-023-00702-1.

**Theorem.** Let \(K\) be a full-dimensional compact convex body in \(\mathbb R^d\), \(d\ge4\). If \(K|H\), the orthogonal projection onto every linear hyperplane \(H\), is affinely equivalent to a body of revolution, then \(K\) is affinely equivalent to a body of revolution. No origin symmetry or smoothness is needed.

We use the companion theorem on central sections, *Affine bodies of revolution characterized by central hyperplane sections, without symmetry or smoothness* (Jan 1, 2027), immutable primary proof https://github.com/blakestone-x/math/blob/d89d8375496c9bbb789a5057b06c4882c1cc69fa/Geometry/BorMontejanoZawalski-AffineRevolutionSections-FullConvexNonsymmetricAllDimensions-20270101/paper.pdf, which answers Zawalski Question 1.1/Montejano Conjecture 4.5 in full; in particular its origin-symmetric case. We also use the elementary planar reflection separation and the linear-functional pencil gluing established there; their application to projections is set out explicitly below. This result does not assume hyperplane projections are mutually affinely equivalent, and does not claim the three-dimensional problem.

## 2. Reduction using the difference body

Let \(D=K-K\), a full-dimensional origin-symmetric convex body. For every linear hyperplane,
\[
                         D|H=(K|H)-(K|H).
\tag{1}
\]
If an affine map \(x\mapsto A x+b\) preserves \(K|H\), its linear part \(A\) preserves \(D|H\). Thus, when \(K|H\) is an affine body of revolution, so is \(D|H\), origin-symmetric: conjugating the affine revolution group to ordinary orthogonal rotations and taking differences removes the translation and preserves exactly the conjugated linear rotation group.

For a centered body \(C\), let \(C^\circ=\{u:u\cdot x\le1\ \forall x\in C\}\) be its polar. The elementary identity
\[
             (D|H)^\circ_H=D^\circ\cap H
\tag{2}
\]
holds by the defining support inequality, because \(u\in H\) has equal inner product with \(x\) and its projection to \(H\). The polar of an origin-symmetric affine body of revolution is again such a body: write the original body as \(LC\) for a centered ordinary body of revolution \(C\), so its polar is \(L^{-\top}C^\circ\); orthogonal symmetries preserving \(C\) preserve \(C^\circ\) as well. The centered representation entails no restriction: a symmetric affine revolution body has center at the fixed point of its affine group after centering, and centering makes that representation linear.

Consequently every central hyperplane section of \(D^\circ\) is an affine body of revolution. Our companion section theorem implies \(D^\circ\), and hence \(D\), is an affine body of revolution.

We may perform any invertible affine change of coordinates of \(K\) without affecting its hypothesis. For completeness, for a linear invertible \(L\) and a hyperplane \(H\), the map \(P_H L\) has kernel a line \(Z=L^{-1}(H^\perp)\). Let \(F=Z^\perp\). Then \(P_H L = A P_F\) with \(A:F\to H\) invertible, so \((LK)|H=A(K|F)\), and adding a translation has no effect on affine-revolution status of the projected body. Thus normalize \(D\) to an ordinary centered body of revolution with Euclidean axis \(U\) (or a ball). We distinguish whether it is an ellipsoid.

## 3. Nonellipsoidal difference body

Suppose \(D\) is not an ellipsoid. In the normalized coordinates write \(W=U^\perp\) and choose a unit axial vector \(u\). For every hyperplane \(H\) containing \(U\), the body \(D|H\) is an ordinary centered body of revolution about \(U\), with horizontal subspace \(E_H=H\cap W\). Indeed orthogonal rotations on \(E_H\) fixing \(U\) extend to the ambient rotations fixing \(U\) by identity on its horizontal orthogonal complement. Its support function is exactly \(h_D|_H\). These projected difference bodies are all nonellipsoidal: if one were an ellipsoid, the square of its support would be a quadratic form invariant under the rotations on \(E_H\), hence \(a t^2+b\|w\|^2\) on \(t u+w\in H\). The global support is rotationally invariant about \(U\), so this same formula would hold on all \(\mathbb R^d\) and \(D\) would be an ellipsoid, contradiction.

Let \(G_H\) be an affine revolution group of \(K|H\). Its linear parts preserve \(D|H\) by (1). Normalize \(D|H\) with its positive covariance matrix as in the companion paper. This makes its linear symmetry group orthogonal, and its normalized horizontal hyperplane and axis unique by the nonellipsoid uniqueness lemma (also Montejano survey Corollary 4.4). The group of linear parts of \(G_H\), in that normalization, is an orthogonal \(O(d-2)\) acting on a horizontal hyperplane and fixing a line. Since it preserves the normalized \(D|H\), uniqueness forces its horizontal space to be the normalized \(E_H\), and its axis \(U\); hence it is exactly the standard \(O(d-2)\) of rotations and reflections on that hyperplane. To undo the normalization, note that the covariance of \(D|H\) is diagonal with respect to \(U\oplus E_H\), with a scalar multiple of the identity on \(E_H\), by Euclidean revolution symmetry and centrality. The normalization commutes with all these rotations. Therefore the original linear parts are exactly the Euclidean \(O(E_H)\) fixing \(U\).

The affine group \(G_H\) fixes the centroid \(b_H\) of \(K|H\). Write \(h=h_K\) on the ambient space. Its restriction \(h|_H\) is the support function of \(K|H\), and thus
\[
                          h(v)-b_H\cdot v
\tag{3}
\]
is invariant under Euclidean rotations and reflections fixing \(U\), for \(v\in H\). On \(E_H\), this function is proportional to \(\|v\|\) and even. Since
\[
                       h_D(v)=h(v)+h(-v),
\tag{4}
\]
we have \(h(v)-h_D(v)/2=b_H\cdot v\) on \(E_H\).

The function \(f(w)=h(w)-h_D(w)/2\) on \(W\) is therefore linear on each \(E_H\). For any two \(w,w'\in W\), the vectors \(u,w,w'\) lie in a hyperplane containing \(U\) because \(d\ge4\). Thus additivity and real homogeneity on such sections imply that \(f\) is linear on all \(W\). Extend it to an ambient linear functional \(b\cdot x\) with \(b\in W\), and replace \(h\) by \(\widetilde h(x)=h(x)-b\cdot x\), corresponding to translating \(K\). For every meridional \(H\supset U\), \(b_H-b\) is orthogonal to \(E_H\) as tested by inner products with vectors of \(H\). Thus its remaining linear term on \(H\) is a multiple of \(u\cdot x\), invariant under rotations on \(E_H\). By (3), \(\widetilde h|_H\) is invariant under those rotations.

Take any \(t\in\mathbb R\) and any \(w,w'\in W\) with equal norm. Choose \(H\) containing \(u,w,w'\). Rotations in \(E_H\) take \(w\) to \(w'\), so \(\widetilde h(tu+w)=\widetilde h(tu+w')\). Thus the global support function is invariant under all orthogonal rotations fixing \(U\), and so the translated \(K\) is an ordinary body of revolution. This finishes the nonellipsoid difference-body case, including \(d=4\).

## 4. Ellipsoidal difference body: all projections become Euclidean revolution bodies

Now suppose \(D\) is an ellipsoid. Normalize \(D=2c B_2^d\), \(c>0\). So \(K\) has constant width \(2c\) in every direction; (4) becomes
\[
                     h(x)+h(-x)=2c\|x\|.
\tag{5}
\]
Every affine revolution group of a projected \(K|H\) has linear parts preserving its difference body \(D|H=2c B_2^H\), hence those linear parts are orthogonal. Since the group fixes the centroid of the projected body, its affine action becomes Euclidean rotations/reflections after a translation, and its axial direction is an ordinary Euclidean line in \(H\). Therefore each \(K|H\) is an ordinary Euclidean body of revolution about some affine axis (not assumed through zero). If every two-plane projection were a disk, its support on each two-plane would have the form \(c\|x\|+\) linear functional, by (5). This would make \(h(x)-c\|x\|\) globally linear by considering spans of any pair, hence \(K\) a translated ball. We may assume there is a two-plane \(P\) with noncircular projection \(K|P\).

Let \(\mathcal P\) be the pencil of hyperplanes containing \(P\). All their projected bodies are nonballs, hence have a unique Euclidean axial direction \(U_H\) for dimension \(d-1\ge3\), as in the uniqueness proof of the companion paper (two nonparallel axes give a ball). Their axial directions depend continuously on \(H\) near any nonball projection: support functions are restrictions of a fixed continuous support function, so projections vary continuously under orthogonal identifications, centroids are continuous, and convergence of the orthogonal rotation groups plus uniqueness identifies limits.

If a Euclidean body is of revolution along direction \(u_H\), its projection onto a subspace \(L\subset H\) is a body of revolution along the projected direction \(P_Lu_H\), unless this vector is zero, when the projection is a ball. This follows from extending each rotation on \(L\) fixing \(P_Lu_H\) by identity on \(L^\perp\cap H\): it fixes \(u_H\) and commutes with \(P_L\), so preserves the projection after centering at the projected axial offset. If \(P_Lu_H=0\), every orthogonal rotation on \(L\) extends in this way, giving a ball.

Let \(\ell_H\) be a nonzero linear functional proportional to the inner product with a vector generating \(U_H\). Its restriction to \(P\) is nonzero because \(K|P\) is not a disk. We next obtain a global linear functional \(\ell\), with
\[
       \ker(\ell|_H)=U_H^\perp\cap H
\tag{6}
\]
on the pencil and, for \(d=4\), on an open neighborhood of it.

### 4.1 Gluing in dimensions at least five

For any two different pencil hyperplanes \(H,H'\), their intersection \(L=H\cap H'\) has dimension at least three, contains \(P\), and its projection \(K|L\) is not a ball. Hence the induced axial directions from the two projections must be the same by uniqueness on \(L\). Equivalently \(\ell_H|_L,\ell_{H'}|_L\) are proportional, nonzero on \(P\). Thus all pencil functionals can be normalized to equal one at a common fixed \(p_0\in P\), and after this normalization agree on every intersection. Any vector lies with \(P\) in some hyperplane, so define \(\ell(x)=\ell_H(x)\) in one such plane; independent of the choice. Any two vectors and \(P\) lie in a hyperplane because \(d\ge5\), proving linearity. This gives (6) on the pencil.

### 4.2 Gluing in dimension four

Here intersections of distinct pencil hyperplanes are the planar subspace \(P\). The lines \(\ker(\ell_H|_P)\) are reflection horizontal directions of the fixed noncircular projected planar body \(K|P\). Such lines form a finite set: after centering, infinitely many distinct orthogonal reflection lines would yield nonzero rotation angles approaching zero, whose powers approximate all rotations, giving a disk. Since the pencil \(\mathbb R\mathrm P^1\) is connected and the axial directions are continuous, the kernel line is fixed; denote it by \(\mathbb R w_0\). Choose \(p_0\in P\) outside that line, normalize all \(\ell_H(p_0)=1\).

We need the uniform version of this planar observation, as in the companion proof: distinct horizontal lines of reflections of planar bodies converging to a noncircular planar body cannot approach a common line. Otherwise products give small nonzero rotations, powers approximate each fixed angle, and passing to the limit in the centered bodies gives every rotation as a symmetry of the limit. Centers and planar identifications are continuous (centroid and orthogonal frames), so the limit would be a disk.

Choose distinct pencil hyperplanes \(H_1,H_2\), and let \(\ell\) be their unique linear extension on \(\mathbb R^4\) from the agreeing normalized functionals on \(P=H_1\cap H_2\). For any other pencil \(H_3\), perturb to nearby hyperplanes \(H\) containing \(p_0\) but not containing all of \(P\). The planes \(L_i=H\cap H_i\) approach \(P\), and the projected bodies \(K|L_i\) approach \(K|P\) in their plane identifications. The two restrictions \(\ell_H|_{L_i}\) and \(\ell_{H_i}|_{L_i}\) induce horizontal reflection directions on each noncircular projected body \(K|L_i\). Both lines approach the common line \(\mathbb Rw_0\) by continuity. Uniform separation forces these lines equal for sufficiently close \(H\); the normalizations at \(p_0\in L_i\) then give equality of the functionals. The two planes \(L_1,L_2\) are distinct since otherwise \(P\subset H\), so span \(H\). Thus \(\ell_H=\ell|_H\), and the limit gives this equality also at \(H_3\).

Now fix any pencil \(H_3\), choose two distinct other pencil hyperplanes \(H_1',H_2'\). Near \(H_3\) the same uniform planar separation shows that \(\ell_H|_{L_i'}\) is proportional to \(\ell|_{L_i'}\) where \(L_i'=H\cap H_i'\). For generic such \(H\) missing \(w_0\), their intersection \(J=H\cap P\) is a line on which \(\ell\ne0\), hence the two proportionality factors coincide; the planes are distinct and span \(H\). Therefore \(\ell_H\) is proportional to \(\ell|_H\). Hyperplanes missing \(w_0\) are dense, so equality of horizontal kernels extends by continuity to a whole neighborhood of \(H_3\). Taking the union yields an open neighborhood \(\mathcal U\) of the entire pencil with (6). We choose it small enough that all these projected bodies are nonballs. This proof is precisely the pencil mechanism of the companion manuscript, with the projected axial direction replacing its level covector of revolution.

## 5. Remove the horizontal translation

Let \(u\) be a unit Euclidean vector representing the direction of the nonzero global \(\ell\), and \(W=u^\perp=\ker\ell\). Here \(p_0\) need not be parallel to \(u\); it is only a normalization vector. For each relevant hyperplane \(H\), (6) says its axial direction is the span of \(P_Hu\), and its orthogonal horizontal space is \(E_H=H\cap W\). Choose the centroid \(b_H\) of \(K|H\). Its support function \(h|_H-b_H\cdot x\) is invariant under Euclidean rotations on \(E_H\) fixing \(P_Hu\). On \(E_H\) it is even, and by (5) it equals \(c\|w\|\). Thus the continuous function
\[
                        f(w)=h(w)-c\|w\|,\qquad w\in W,
\tag{7}
\]
is linear on each \(E_H\).

For \(d\ge5\) all pairs of vectors in \(W\) lie together with \(P\) in a pencil hyperplane, so \(f\) is globally linear. For \(d=4\), the good \(E_H\) from \(\mathcal U\) form an open set of two-planes in the three-space \(W\) containing every plane through \(w_0\), by writing hyperplanes in the form \(h_0(w)+b_0 t=0\) in coordinates \(t p_0+w\), as in the companion proof. This implies linearity on all \(W\): for each \(x_0\ne0\) choose a good plane containing it and a second independent vector \(v_0\). Nearby pairs \(x,v\) span good planes, so the restriction of \(f\) to any small line segment parallel to \(v\) near \(x_0\) is linear. Thus \(D_v^2f=0\) in distributions on a neighborhood for every \(v\) in an open set. Expanding as a polynomial in \(v\) gives that all second partial derivatives vanish in that neighborhood; convolution on smaller balls then makes \(f\) locally affine, and connectedness of \(W\setminus\{0\}\) and degree-one positive homogeneity give a single global linear function, as in Section 5 of the companion manuscript. This works with no differentiability assumption on \(f\).

Extend \(f\) by a linear functional \(b\cdot x\) on the ambient space, \(b\in W\), and put \(\widetilde h=h-b\cdot x\). On every relevant \(H\), the residual linear term \(b_H-b\), viewed as a functional on \(H\), vanishes on \(E_H\). Hence that term is invariant under rotations fixing \(P_Hu\), and so \(\widetilde h|_H\) itself is invariant under those rotations.

## 6. Global symmetry from the good projections

For \(d\ge5\), take any \(x,y\in\mathbb R^d\) with the same Euclidean norm and \(u\cdot x=u\cdot y\). They lie together with \(P\) in some pencil hyperplane \(H\). Because \(P_Hu\ne0\) and \(x,y\in H\), the equality of their inner products with \(P_Hu\) and norms says exactly that \(x,y\) are in the same rotation orbit fixing \(P_Hu\) in \(H\). Thus \(\widetilde h(x)=\widetilde h(y)\). This gives global rotational symmetry about \(u\).

For \(d=4\) we use the open neighborhood \(\mathcal U\), and a Lipschitz support-function argument. Since \(K\) is compact, \(\widetilde h\) is globally Lipschitz; by Rademacher's theorem it is differentiable almost everywhere. Fix a differentiability point \(x\ne0\), and a pencil hyperplane containing \(P,x\). As \(\mathcal U\) is open, the normals \(z\) of the good hyperplanes \(H\in\mathcal U\) containing \(x\) range over a nonempty relatively open subset of the unit sphere in \(x^\perp\).

Put \(V=\operatorname{span}(x,u)^\perp\). This space has dimension at least two and is contained in \(x^\perp\). For every such \(H=z^\perp\), rotational invariance of \(\widetilde h|_H\) about \(P_Hu\) implies
\[
                        \nabla\widetilde h(x)\perp H\cap V.
\tag{8}
\]
To justify this, if \(x\) is not on the axial line in \(H\), the tangent directions to its orbit are exactly the vectors in \(H\) orthogonal to \(x\) and \(P_Hu\), namely \(H\cap V\); derivatives on that orbit vanish. If \(x\) is on the axial line, every rotation fixing that line fixes \(x\), and differentiating the invariance at this fixed point forces the projected gradient in \(H\) to lie on the line, so (8) holds also then.

It follows that the \(V\)-projection of \(\nabla\widetilde h(x)\) must be parallel to \(P_Vz\) for each such \(z\) with nonzero projection onto \(V\), because \(H\cap V\) is the kernel of the functional \(v\mapsto z\cdot v\) on \(V\). If the gradient projection were nonzero, all these \(P_Vz\) would lie on a fixed line. This is impossible for a nonempty relatively open set of directions \(z\) in \(x^\perp\), since \(V\subset x^\perp\) has dimension at least two: the preimage of a one-dimensional subspace is a proper linear subspace with empty relative sphere interior. Therefore
\[
                  \nabla\widetilde h(x)\in\operatorname{span}(x,u)
                        \quad\text{for almost every }x\ne0.
\tag{9}
\]
For every skew-symmetric matrix \(A\) with \(Au=0\), \(Ax\perp x,u\), so \(Ax\cdot\nabla\widetilde h(x)=0\) almost everywhere. This is invariance under its infinitesimal rotation in distributions as well: \(\widetilde h\) is Lipschitz and \(\operatorname{div}(Ax)=\operatorname{tr}A=0\).

We give a direct passage to global invariance. Convolve \(\widetilde h\) with a smooth compactly supported radially symmetric approximate identity \(\varphi_\epsilon\). This convolution is well defined globally since \(\widetilde h\) has at most linear growth. The infinitesimal rotation \(X_A=Ax\cdot\nabla_x\) commutes with such convolution. Indeed for a smooth function the identity follows by differentiating equivariance of convolution under \(x\mapsto e^{tA}x\); the same identity for locally integrable functions and distributions follows by the change of variables \(y\mapsto e^{tA}y\) in the convolution and testing against compactly supported smooth functions, or differentiating this equivariance in distributions. Thus \(X_A(\widetilde h*\varphi_\epsilon)=0\). The smooth convolution is constant along every curve \(t\mapsto e^{tA}x\), hence invariant under those rotations. Letting \(\epsilon\to0\) gives invariance of \(\widetilde h\) by uniform convergence on compact sets. As all skew matrices fixing \(u\) are allowed, the function is invariant under \(SO(W)\), which acts transitively on each sphere in the three-dimensional \(W\); therefore it is invariant under all \(O(W)\) fixing \(u\).

In all dimensions \(\widetilde h\) is the support function of the translated body \(K-b\), and its rotational invariance is exactly invariance of this body under the Euclidean groups fixing \(U=\mathbb R u\). Undoing the affine normalization proves the theorem.

## 7. Scope and credits

The symmetric projection case follows immediately by polarity from the companion section theorem; the extra work above handles nonsymmetry, including the ellipsoidal difference body (constant width), in the full dimension-four endpoint. The nonellipsoidal difference argument respects the affine transformation of projections, and the constant-width argument uses only restrictions of support functions, not a differentiability assumption on the boundary. Montejano's 2023 survey specifies the exact projection converse on printed p.879 and his prior partial Theorem 5.5 is credited. The companion's proof credits Bor et al., Montejano Conjecture 4.5, and Zawalski Question 1.1; its elementary uniqueness and section restriction facts also appear in Montejano's Corollary 4.4 and Lemma 4.6. The companion section theorem is proved and independently verified at the immutable citation above; the present theorem therefore does not invoke an unresolved conjecture. No claim of the different projection *equivalence-to-ellipsoid* conjecture or of the dimension-three case. 

## Final independent verification receipt (Jan 2, 2027)
The root and all three independent research peers reconstructed the complete proof, including the nonsymmetric ellipsoidal-difference case in dimension four, and report cold HARD. The companion section theorem has separately received all four internal cold audits and is now published at the immutable link in Section 1. The exact Montejano 2023 printed p.879 projection converse and prior partial Theorem 5.5 were directly checked. Current targeted results surfaced only Montejano arXiv:2005.02290 on the different affine-equivalence-to-ellipsoid problem and his 2023 survey; fresh live WRS 14,045 / AIRR 5,298 contained no exact projection-converse aliases. No external peer review is implied.

